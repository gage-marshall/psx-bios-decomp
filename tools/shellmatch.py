#!/usr/bin/env python3
"""Multi-BIOS shell matching, diffing, batch checking, promotion, and micro-sweeping.

    tools/shellmatch.py status [--all] [--ready] [--skip-cc20]
    tools/shellmatch.py diff FUNC [--bios TARGET | --all]
    tools/shellmatch.py check [FILE_OR_FUNC ...]
    tools/shellmatch.py promote FUNC [FUNC ...] [--apply]
    tools/shellmatch.py sweep FUNC [--bios TARGET | --all] [--ops join,decl,cmp] [--write]

Deduplicates the 24 shell-bearing BIOS targets into their distinct shell builds and compiles
in parallel with cc2.11 using each target's exact build.ninja flags.
"""
import argparse
import collections
import concurrent.futures
import os
import re
import struct
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
# the toolchain cannot write under the system temp directory on every host (as splicecc.py)
TMP = os.path.join(ROOT, "build/tmp")
sys.path.insert(0, ROOT)
sys.path.insert(0, os.path.join(ROOT, "tools"))

import configure   # noqa: E402
import ecoff2bin   # noqa: E402
import nmstatus    # noqa: E402
import splicecc    # noqa: E402

CC = ["env", "NEWSCC_TIME=0", os.path.join(ROOT, "build/newscc/usr/bin/cc2.11")]
NM = ["env", "NEWSCC_TIME=0", os.path.join(ROOT, "build/newscc/usr/bin/nm2.11"), "-B"]
MAX_WORKERS = min(12, os.cpu_count() or 4)


def shell_groups():
    """Return ordered list of distinct shell groups:
    [{id, rep, bioses, ninja, keys, define}]
    """
    by_id = collections.OrderedDict()
    for t in configure.TARGETS:
        if t == "dtlh2000":
            continue
        sid = "default" if t == configure.DEFAULT else configure.SHELLS.get(t)
        if not sid:
            continue
        by_id.setdefault(sid, []).append(t)

    groups = []
    for sid, bioses in by_id.items():
        rep = bioses[0]
        nf = os.path.join(ROOT, "build.ninja" if rep == configure.DEFAULT else f"build/{rep}/build.ninja")
        if not os.path.exists(nf):
            continue
        nin = open(nf).read()
        m = re.search(r"--build-keys (\S+)", nin)
        keys = [k for k in m.group(1).split(",") if k] if m else []
        define = f"-DBIOS_{rep.upper()}"
        # Parse all shell scc rules in this target's build.ninja
        entries = {}
        for obj, src, vars_ in re.findall(
            r"build (\S+\.o): scc (\S+\.c) \|[^\n]*\n((?:  [^\n]*\n)*)", nin
        ):
            if "/shell/" not in ("/" + src):
                continue
            em = re.search(r"  extra = ([^\n]*)", vars_)
            extra = em.group(1).split() if em else []
            entries[src] = extra
        groups.append(dict(id=sid, rep=rep, bioses=bioses, ninja=nf, keys=keys, define=define, entries=entries))
    return groups


def marked_for_target(src, define, extra):
    """Functions marked /* NON_MATCHING */ in src after preprocessing for a target."""
    cppflags = [define, "-I" + os.path.join(ROOT, "include")] + [
        x for x in extra if x.startswith(("-I", "-D", "-U"))
    ]
    r = subprocess.run(CC + ["-E", "-C"] + cppflags + [os.path.join(ROOT, src)],
                       capture_output=True, text=True, cwd=ROOT)
    if r.returncode != 0:
        return []
    text = re.sub(r'(?m)^# \d+ "[^"\n]*"[^\n]*\n', "", r.stdout)
    return splicecc.marked(text)


def compile_source(src, define, extra, override_text=None):
    """Compile src (or override_text as a temp .c with -I<srcdir>) -> {func: [words]} or None."""
    base_flags = ["-c", "-EL", "-O2", "-G", "0", define, "-I" + os.path.join(ROOT, "include")] + list(extra)
    os.makedirs(TMP, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=TMP) as td:
        o = os.path.join(td, "x.o")
        if override_text is not None:
            cpath = os.path.join(td, os.path.basename(src))
            open(cpath, "w").write(override_text)
            inc = ["-I" + os.path.dirname(os.path.join(ROOT, src))]
            cmd = CC + base_flags + inc + ["-o", o, cpath]
        else:
            cmd = CC + base_flags + ["-o", o, os.path.join(ROOT, src)]
        r = subprocess.run(cmd, capture_output=True, text=True, cwd=ROOT)
        if r.returncode != 0:
            return None
        tx = next((d for name, v, d in ecoff2bin.sections(o) if name == ".text"), None)
        if tx is None:
            return None
        syms = {}
        nm_out = subprocess.run(NM + [o], capture_output=True, text=True, cwd=ROOT).stdout
        for line in nm_out.splitlines():
            p = line.split()
            if len(p) == 3 and p[1] in "Tt":
                syms[p[2]] = int(p[0], 16)
    starts = sorted(set(syms.values()) | {len(tx)})
    out = {}
    for n, a in syms.items():
        b = next(s for s in starts if s > a)
        out[n] = list(struct.unpack_from(f"<{(b - a) // 4}I", tx, a))
    return out


def is_cc20_locked(src, func):
    """Heuristic: check whether the NON_MATCHING comment notes cc 2.0 compiler lock."""
    path = os.path.join(ROOT, src)
    if not os.path.exists(path):
        return False
    txt = open(path).read()
    m = re.search(rf"(?m)^(?!/\*)[A-Za-z][^\n;=]*?\b{re.escape(func)}\(", txt)
    if not m:
        return False
    head = txt[max(0, m.start() - 600):m.start()]
    return "cc 2.0" in head or "CC.200" in head


def norm(w):
    op = w >> 26
    if op in (2, 3):
        return w & 0xFC000000
    rs = (w >> 21) & 31
    if op in nmstatus.RELOC_I and rs != 29 and not (op in (9, 13) and rs == 0):
        return w & 0xFFFF0000
    return w


def compare(rom, dr):
    while dr and dr[-1] == 0 and len(dr) > len(rom):
        dr = dr[:-1]
    import difflib
    sm = difflib.SequenceMatcher(None, [nmstatus.shape(x) for x in rom], [nmstatus.shape(x) for x in dr], autojunk=False)
    ops = sm.get_opcodes()
    edits = sum(max(i2 - i1, j2 - j1) for t, i1, i2, j1, j2 in ops if t != "equal")
    regs = sum(1 for t, i1, i2, j1, j2 in ops if t == "equal" for k in range(i2 - i1)
               if norm(rom[i1 + k]) != norm(dr[j1 + k]))
    return dr, ops, edits, regs


def rom_words(path):
    """The function's words from its words file: .word lines, jal/j, and 2-word `la $r, sym`."""
    out = []
    for line in open(path):
        m = re.match(r"\s*\.word\s+0x([0-9A-Fa-f]+)", line)
        if m:
            out.append(int(m.group(1), 16))
            continue
        m = re.match(r"\s*(jal|j)\s+\w+", line)
        if m:
            out.append(0x0C000000 if m.group(1) == "jal" else 0x08000000)
            continue
        m = re.match(r"\s*la\s+\$(\d+)\s*,\s*\w+", line)
        if m:
            r = int(m.group(1))
            out.append((0x0F << 26) | (r << 16))                 # lui $r, %hi(sym)
            out.append((0x09 << 26) | (r << 21) | (r << 16))     # addiu $r, $r, %lo(sym)
    return out


def eval_pair(group, src, extra, filter_funcs=None):
    """Compile one (group, src) and evaluate all NON_MATCHING functions in it."""
    abs_src = os.path.join(ROOT, src)
    names = marked_for_target(src, group["define"], extra)
    if filter_funcs is not None:
        names = [n for n in names if n in filter_funcs]
    if not names:
        return []
    # Keep only functions that actually have a committed words file for this target
    targets = []
    for n in names:
        wpath, _ = splicecc.committed_block(abs_src, n, group["keys"])
        if wpath is not None:
            targets.append((n, wpath))
    if not targets:
        return []
    compiled = compile_source(src, group["define"], extra)
    results = []
    for n, wpath in targets:
        rom = rom_words(wpath)
        if compiled is None or n not in compiled:
            results.append(dict(
                shell=group["id"], rep=group["rep"], bioses=group["bioses"],
                src=src, func=n, words=os.path.relpath(wpath, ROOT),
                rom=len(rom), draft=0, edits=999999, regs=999999, err="compile error"
            ))
            continue
        dr, _ops, edits, regs = compare(rom, compiled[n])
        results.append(dict(
            shell=group["id"], rep=group["rep"], bioses=group["bioses"],
            src=src, func=n, words=os.path.relpath(wpath, ROOT),
            rom=len(rom), draft=len(dr), edits=edits, regs=regs, err=None
        ))
    return results


def scan_all(groups, filter_srcs=None, filter_funcs=None):
    """Evaluate all (group, src) pairs in parallel."""
    jobs = []
    for g in groups:
        for src, extra in g["entries"].items():
            if filter_srcs is not None and src not in filter_srcs:
                continue
            jobs.append((g, src, extra))
    all_res = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=MAX_WORKERS) as ex:
        futs = [ex.submit(eval_pair, g, src, extra, filter_funcs) for g, src, extra in jobs]
        for f in concurrent.futures.as_completed(futs):
            all_res.extend(f.result())
    return all_res


def cmd_status(args):
    groups = shell_groups()
    res = scan_all(groups)
    by_fn = collections.defaultdict(list)
    for r in res:
        by_fn[(r["src"], r["func"])].append(r)

    rows = []
    for (src, fn), items in by_fn.items():
        cc20 = is_cc20_locked(src, fn)
        if args.skip_cc20 and cc20:
            continue
        bios_count = sum(len(x["bioses"]) for x in items)
        ready = sum(1 for x in items if x["err"] is None and x["edits"] == 0 and x["regs"] == 0)
        if args.ready and ready == 0:
            continue
        best = min(items, key=lambda x: (x["edits"], x["regs"]))
        worst = max(items, key=lambda x: (x["edits"], x["regs"]))
        rows.append(dict(
            src=src, func=fn, shells=len(items), bioses=bios_count, ready=ready,
            best_e=best["edits"], best_r=best["regs"], best_s=best["shell"],
            worst_e=worst["edits"], worst_r=worst["regs"], worst_s=worst["shell"],
            rom=best["rom"], cc20=cc20, items=items
        ))

    rows.sort(key=lambda r: (r["cc20"], r["best_e"], r["best_r"], -r["bioses"]))
    print(f"{'file':34s} {'function':32s} {'sh':>2s} {'img':>3s} {'ok':>2s} {'rom':>4s} {'best(e/r)':>11s} {'worst(e/r)':>11s}  note")
    for r in rows:
        bstr = f"{r['best_e']}/{r['best_r']}" if r["best_e"] < 999999 else "ERR"
        wstr = f"{r['worst_e']}/{r['worst_r']}" if r["worst_e"] < 999999 else "ERR"
        note = "cc2.0" if r["cc20"] else (f"best:{r['best_s']}" if r["shells"] > 1 else r["best_s"])
        print(f"{r['src']:34s} {r['func']:32s} {r['shells']:2d} {r['bioses']:3d} {r['ready']:2d} "
              f"{r['rom']:4d} {bstr:>11s} {wstr:>11s}  {note}")
    actionable = [r for r in rows if not r["cc20"]]
    total_imgs = sum(r["bioses"] for r in rows)
    ready_imgs = sum(sum(len(x["bioses"]) for x in r["items"] if x["edits"] == 0 and x["regs"] == 0) for r in rows)
    print(f"\n{len(rows)} unique shell functions ({len(actionable)} cc2.11-actionable, "
          f"{len(rows) - len(actionable)} cc2.0-locked), {total_imgs} BIOS instances "
          f"({ready_imgs} ready at 0/0)")


def resolve_target_group(groups, bios):
    if bios is None:
        return None
    for g in groups:
        if bios == g["id"] or bios == g["rep"] or bios in g["bioses"]:
            return g
    sys.exit(f"unknown BIOS or shell id: {bios}")


def cmd_diff(args):
    groups = shell_groups()
    target_g = resolve_target_group(groups, args.bios)
    sel_groups = [target_g] if target_g else groups
    res = scan_all(sel_groups, filter_funcs={args.func})
    if not res:
        sys.exit(f"{args.func}: not a spliced shell NON_MATCHING function"
                 + (f" in {args.bios}" if args.bios else ""))
    res.sort(key=lambda x: (x["edits"], x["regs"], x["shell"]))
    if args.all or (target_g is None and len(res) > 1):
        print(f"Per-shell status for {args.func} ({res[0]['src']}):")
        for x in res:
            st = "MATCH (0/0)" if x["edits"] == 0 and x["regs"] == 0 else (
                x["err"] if x["err"] else f"edits={x['edits']} regs={x['regs']} (rom={x['rom']} drft={x['draft']})"
            )
            print(f"  {x['shell']:10s} ({x['rep']:12s}, {len(x['bioses'])} img)  {st:34s}  [{x['words']}]")
        print()
    # Pick which shell to show full side-by-side diff for: requested bios, else first non-matching (or first)
    pick = target_g and res[0]
    if pick is None:
        non_ok = [x for x in res if x["edits"] > 0 or x["regs"] > 0]
        pick = non_ok[0] if non_ok else res[0]
    g = next(gg for gg in groups if gg["id"] == pick["shell"])
    extra = g["entries"][pick["src"]]
    compiled = compile_source(pick["src"], g["define"], extra)
    if compiled is None or args.func not in compiled:
        sys.exit(f"{args.func}: draft does not compile for {pick['rep']}")
    rom = rom_words(os.path.join(ROOT, pick["words"]))
    print(f"{args.func} ({pick['src']} @ {pick['rep']} / {pick['shell']}, {pick['words']}):", end=" ")
    nmstatus.print_aligned(rom, compiled[args.func])


def cmd_check(args):
    groups = shell_groups()
    srcs, funcs = set(), set()
    for item in args.targets:
        norm = item.lstrip("./")
        if norm.endswith(".c") or os.path.exists(os.path.join(ROOT, norm)):
            srcs.add(norm)
        else:
            funcs.add(item)
    res = scan_all(groups, filter_srcs=srcs or None, filter_funcs=funcs or None)
    if not res:
        sys.exit("no matching shell NON_MATCHING functions found for given targets")
    by_fn = collections.defaultdict(list)
    for r in res:
        by_fn[(r["src"], r["func"])].append(r)
    for (src, fn), items in sorted(by_fn.items()):
        items.sort(key=lambda x: x["shell"])
        ok = [x for x in items if x["err"] is None and x["edits"] == 0 and x["regs"] == 0]
        print(f"=== {fn} ({src}) — {len(ok)}/{len(items)} shells MATCH ===")
        for x in items:
            tag = "MATCH" if (x["err"] is None and x["edits"] == 0 and x["regs"] == 0) else "DIFF "
            detail = "0/0" if tag == "MATCH" else (
                x["err"] if x["err"] else f"edits={x['edits']:3d} regs={x['regs']:3d} (rom={x['rom']} drft={x['draft']})"
            )
            print(f"  [{tag}] {x['shell']:10s} ({x['rep']:12s})  {detail:38s}  {x['words']}")


def cmd_promote(args):
    groups = shell_groups()
    res = scan_all(groups, filter_funcs=set(args.funcs))
    if not res:
        sys.exit("none of the specified functions are currently spliced shell NON_MATCHING functions")
    by_fn = collections.defaultdict(list)
    for r in res:
        by_fn[(r["src"], r["func"])].append(r)

    to_delete = set()
    for (src, fn), items in sorted(by_fn.items()):
        by_words = collections.defaultdict(list)
        for x in items:
            by_words[x["words"]].append(x)
        all_match = all(x["err"] is None and x["edits"] == 0 and x["regs"] == 0 for x in items)
        print(f"=== {fn} ({src}) ===")
        default_words = None
        for wp, witems in sorted(by_words.items()):
            base = os.path.basename(wp)
            is_default = base.count(".") == 1
            if is_default:
                default_words = wp
            ok = all(x["err"] is None and x["edits"] == 0 and x["regs"] == 0 for x in witems)
            shells_str = ",".join(x["shell"] for x in witems)
            if ok:
                print(f"  [OK  ] {wp} ({shells_str})")
                to_delete.add((wp, is_default, fn, src))
            else:
                worst = max(witems, key=lambda x: (x["edits"], x["regs"]))
                print(f"  [KEEP] {wp} ({shells_str}) — worst {worst['edits']}/{worst['regs']}")
        if all_match:
            print(f"  -> ALL shells match! Remove /* NON_MATCHING ... */ from {src} and delete all {len(by_words)} .s files.")
        else:
            if default_words and any(wp == default_words for wp, *_ in to_delete):
                print(f"  -> Default {default_words} matches, some variants remain: scope /* NON_MATCHING */ under #ifdef for remaining shells.")
            elif default_words:
                print(f"  -> WARNING: default {default_words} still fails, so deleting non-default .s files would fall back to it; scope /* NON_MATCHING */ under #ifdef first.")
                to_delete = {t for t in to_delete if t[2] != fn or t[3] != src}

    if not to_delete:
        print("\nNothing eligible to delete.")
        return
    if not args.apply:
        print(f"\nDry-run: {len(to_delete)} .s file(s) would be deleted. Re-run with --apply to delete.")
        return
    for wp, *_ in sorted(to_delete):
        full = os.path.join(ROOT, wp)
        if os.path.exists(full):
            os.remove(full)
            print(f"  deleted {wp}")
    print(f"\nDeleted {len(to_delete)} file(s). Remember to remove/scope /* NON_MATCHING */ and run tools/verifyall.py --reconfigure.")


# --- Automated micro-variant sweeper ---

def find_func_body(text, func):
    m = re.search(
        rf"(?m)^[A-Za-z_][^;{{}}\n]*\b{re.escape(func)}\([^;{{]*\)[ \t]*\n(?:[ \t]+[^\n]*;\n)*\{{\n(.*?)^\}}\n",
        text, re.S,
    )
    return m


def gen_candidates(lines, ops):
    """Yield (desc, new_lines) micro-mutations of a function body's lines."""
    if "join" in ops:
        for i in range(len(lines) - 1):
            x, y = lines[i], lines[i + 1]
            xs, ys = x.strip(), y.strip()
            if not xs or not ys or xs.startswith(("/*", "*", "//", "#")) or ys.startswith(("#", "{", "}")):
                continue
            if "/*" in x or "//" in x:
                continue
            if re.match(r"^(int|long|unsigned|signed|char|short|struct|register|volatile|static|void)\b", xs) and xs.endswith(";"):
                continue
            yield f"join L{i+1}+L{i+2}: {xs[:35]} | {ys[:35]}", lines[:i] + [x.rstrip() + " " + ys] + lines[i + 2:]

    if "decl" in ops:
        decl_re = re.compile(r"^\s*(?:register\s+)?(?:unsigned\s+|signed\s+)?(?:int|long|short|char|struct\s+\w+|u_long|u_short|u_char|s_long|s_short|s_char)\b[^=]*;\s*$")
        for i in range(len(lines) - 1):
            if decl_re.match(lines[i]) and decl_re.match(lines[i + 1]):
                cand = list(lines)
                cand[i], cand[i + 1] = cand[i + 1], cand[i]
                yield f"declswap L{i+1}<->L{i+2}: {lines[i].strip()[:35]}", cand

    if "cmp" in ops:
        cmp_re = re.compile(r"\b([A-Za-z_]\w*(?:\[[^\]]+\]|->\w+|\.\w+)*|\*+\w+)\s*(==|!=)\s*([A-Za-z0-9_]+(?:\[[^\]]+\]|->\w+|\.\w+)*|\*+\w+)\b")
        for i, ln in enumerate(lines):
            if ln.strip().startswith(("/*", "*", "//", "#")):
                continue
            for m in cmp_re.finditer(ln):
                a, op, b = m.group(1), m.group(2), m.group(3)
                if a == b:
                    continue
                new_ln = ln[:m.start()] + f"{b} {op} {a}" + ln[m.end():]
                cand = list(lines)
                cand[i] = new_ln
                yield f"cmpflip L{i+1}: {a} {op} {b} -> {b} {op} {a}", cand


def score_variant(targets, src, func, text):
    """Score candidate C text across all target shells: (total_edits, total_regs, per_shell)."""
    tot_e = tot_r = 0
    per = []
    for g, extra, rom in targets:
        compiled = compile_source(src, g["define"], extra, override_text=text)
        if compiled is None or func not in compiled:
            return (999999, 999999, [])
        _dr, _ops, e, r = compare(rom, compiled[func])
        tot_e += e
        tot_r += r
        per.append((g["id"], e, r))
    return (tot_e, tot_r, per)


def cmd_sweep(args):
    groups = shell_groups()
    target_g = resolve_target_group(groups, args.bios)
    sel_groups = [target_g] if target_g else groups
    res = scan_all(sel_groups, filter_funcs={args.func})
    if not res:
        sys.exit(f"{args.func}: not found as a spliced shell NON_MATCHING function")
    src = res[0]["src"]
    # Build target list (either single --bios or all shells if --all, default: first/requested shell)
    if args.all:
        pick_res = res
    elif target_g:
        pick_res = [res[0]]
    else:
        non_ok = [x for x in res if x["edits"] > 0 or x["regs"] > 0]
        pick_res = [non_ok[0] if non_ok else res[0]]

    targets = []
    for x in pick_res:
        g = next(gg for gg in groups if gg["id"] == x["shell"])
        extra = g["entries"][src]
        rom = rom_words(os.path.join(ROOT, x["words"]))
        targets.append((g, extra, rom))

    abs_src = os.path.join(ROOT, src)
    orig_text = open(abs_src).read()
    m = find_func_body(orig_text, args.func)
    if not m:
        sys.exit(f"could not locate function body of {args.func} in {src}")
    pre, post = orig_text[:m.start(1)], orig_text[m.end(1):]
    lines = m.group(1).split("\n")[:-1]
    ops = set(args.ops.split(","))

    cur_text = orig_text
    best_e, best_r, best_per = score_variant(targets, src, args.func, cur_text)
    print(f"sweep {args.func} ({src}) across {[t[0]['id'] for t in targets]} ops={sorted(ops)}")
    print(f"  start: edits={best_e} regs={best_r}  {best_per}")

    rounds = 0
    while (best_e > 0 or best_r > 0) and rounds < args.max_rounds:
        rounds += 1
        cands = list(gen_candidates(lines, ops))
        if not cands:
            break
        best_cand = None
        with concurrent.futures.ThreadPoolExecutor(max_workers=MAX_WORKERS) as ex:
            fut_map = {}
            for desc, clines in cands:
                ctext = pre + "\n".join(clines) + "\n" + post
                fut_map[ex.submit(score_variant, targets, src, args.func, ctext)] = (desc, clines, ctext)
            for fut in concurrent.futures.as_completed(fut_map):
                e, r, per = fut.result()
                if (e, r) < (best_e, best_r):
                    if best_cand is None or (e, r) < (best_cand[0], best_cand[1]):
                        desc, clines, ctext = fut_map[fut]
                        best_cand = (e, r, per, desc, clines, ctext)
        if best_cand is None:
            break
        best_e, best_r, best_per, desc, lines, cur_text = best_cand
        print(f"  round {rounds}: -> edits={best_e} regs={best_r}  ({desc})")

    print(f"  final: edits={best_e} regs={best_r}  {best_per}")
    if args.write and cur_text != orig_text:
        open(abs_src, "w").write(cur_text)
        print(f"  wrote improvements to {src}")


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd")

    p_st = sub.add_parser("status", help="rank all shell NON_MATCHING functions across all shells")
    p_st.add_argument("--all", action="store_true", help="include cc 2.0-locked functions (default)")
    p_st.add_argument("--skip-cc20", action="store_true", help="hide cc 2.0-locked functions")
    p_st.add_argument("--ready", action="store_true", help="only show functions with >=1 shell at 0/0")

    p_df = sub.add_parser("diff", help="side-by-side diff of any shell function on any BIOS")
    p_df.add_argument("func")
    p_df.add_argument("--bios", help="BIOS target or shell id (e.g. scph7000, v40, jp10)")
    p_df.add_argument("--all", action="store_true", help="print per-shell summary table first")

    p_ck = sub.add_parser("check", help="fast parallel multi-BIOS check of file(s) or function(s)")
    p_ck.add_argument("targets", nargs="+", help="C file paths or function names")

    p_pr = sub.add_parser("promote", help="delete matched .s files for one or more functions")
    p_pr.add_argument("funcs", nargs="+", help="function names to promote")
    p_pr.add_argument("--apply", action="store_true", help="actually delete matched .s files (default: dry-run)")

    p_sw = sub.add_parser("sweep", help="parallel greedy micro-variant sweeper (join, decl, cmp)")
    p_sw.add_argument("func")
    p_sw.add_argument("--bios", help="BIOS target or shell id to optimize against")
    p_sw.add_argument("--all", action="store_true", help="score across ALL spliced shells of this function")
    p_sw.add_argument("--ops", default="join,decl,cmp", help="comma-separated ops: join,decl,cmp")
    p_sw.add_argument("--max-rounds", type=int, default=15)
    p_sw.add_argument("--write", action="store_true", help="write improved C back to source file")

    args = ap.parse_args()
    if args.cmd in (None, "status"):
        if args.cmd is None:
            args.skip_cc20 = False
            args.ready = False
        cmd_status(args)
    elif args.cmd == "diff":
        cmd_diff(args)
    elif args.cmd == "check":
        cmd_check(args)
    elif args.cmd == "promote":
        cmd_promote(args)
    elif args.cmd == "sweep":
        cmd_sweep(args)


if __name__ == "__main__":
    main()
