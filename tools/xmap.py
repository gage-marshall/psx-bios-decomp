#!/usr/bin/env python3
"""Map SCPH-5501's decompiled files onto another BIOS.

    tools/xmap.py dtlh2000                  # report: which src/ files reappear, and how
    tools/xmap.py dtlh2000 --symbols        # also print symbol_addrs.txt lines for the target

For every function of SCPH-5501's ROM and kernel (names and sizes from the built build/*.out, file
boundaries from scph5501.yaml), look for the same code in the target's matching segment, with
addresses masked (jal/j targets, lui/addiu/load/store immediates). A file whose functions all
reappear, in the same order and back to back, can be reused as is (if its data lines up too);
otherwise the report says which functions differ.

Matched functions also give the target's addresses: a jal in both copies maps the callee, and a
lui + addiu/load/store pair maps the data symbol it builds. Names come from SCPH-5501's symbols.
Needs a built SCPH-5501 (ninja) and the target split (./configure.py --bios <id>).
"""
import argparse
import collections
import os
import struct
import subprocess
import sys

import yaml

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
NM = os.path.join(ROOT, "build/newscc/usr/bin/nm2.11")
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, ROOT)


def words(b):
    return struct.unpack(f"<{len(b) // 4}I", b[:len(b) // 4 * 4])


def norm(ws):
    """Mask what relocation changes: jal/j targets, lui immediates, and the low half of an address
    (addiu/ori/load/store immediates whose base register holds a lui value, i.e. %lo of a pair).
    Struct offsets and constants stay exact (a field offset can be the only difference)."""
    out = []
    hi = set()          # registers holding a lui value
    for w in ws:
        op = w >> 26
        rs, rt = (w >> 21) & 31, (w >> 16) & 31
        if op in (2, 3):                                   # j, jal
            out.append(op << 26)
        elif op == 0x0F:                                   # lui
            out.append(w & 0xFFFF0000)
            hi.add(rt)
            continue
        elif (op in (8, 9, 0x0D, 0x31, 0x39) or 0x20 <= op <= 0x2E) and rs in hi:   # %lo of a pair (lwc1/swc1 too)
            out.append(w & 0xFFFF0000)
        else:
            out.append(w)
        # a register written by this instruction no longer holds the lui value
        if op == 0 and (w & 0x3F) in (0x20, 0x21) and (rs in hi or rt in hi):
            hi.add((w >> 11) & 31)                         # addu at, at, index: still an address
        elif op == 0 and (w & 0x3F) not in (8, 9):         # R-type: rd
            hi.discard((w >> 11) & 31)
        elif op not in (2, 3, 4, 5, 6, 7, 1) and not (0x28 <= op <= 0x2E):   # I-type writing rt
            hi.discard(rt)
    return tuple(out)


def segments(cfg_path):
    """name -> (rom start, rom end, vram, [(start, kind, piece name)]) for the code segments."""
    cfg = yaml.safe_load(open(os.path.join(ROOT, cfg_path)))
    raw = cfg["segments"]
    starts = [s["start"] if isinstance(s, dict) else s[0] for s in raw]
    out = {}
    for i, s in enumerate(raw):
        if isinstance(s, dict) and s.get("type") == "code":
            subs = []
            for sub in s.get("subsegments", []):
                if isinstance(sub, dict):
                    subs.append((sub["start"], sub["type"], sub["name"]))
                else:
                    subs.append((sub[0], sub[1], sub[2] if len(sub) > 2 else None))
            out[s["name"]] = (s["start"], starts[i + 1], s["vram"], subs)
    return cfg, out


def symbols(out_file):
    """address -> (name, kind letter) of every symbol in a linked ECOFF image."""
    nm = subprocess.run([NM, "-B", out_file], capture_output=True, text=True,
                        env=dict(os.environ, NEWSCC_TIME="0")).stdout
    out = {}
    for line in nm.splitlines():
        p = line.split()
        if len(p) == 3 and not p[2].startswith(("__bss_", "$$")):  # build placeholders, temporaries
            out.setdefault(int(p[0], 16), (p[2], p[1]))
    return out


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("bios")
    ap.add_argument("--symbols", action="store_true", help="print symbol_addrs lines for the target")
    ap.add_argument("--segments", default="rom,kernel")
    ap.add_argument("--yaml", action="store_true",
                    help="propose the target's code subsegments (whole files shared, the rest as asm)")
    ap.add_argument("--data", action="store_true",
                    help="find each SCPH-5501 data piece in the target (pointers masked)")
    ap.add_argument("--bss", action="store_true",
                    help="propose the target's bss.yaml owners: SCPH-5501's, moved by the address pairs")
    ap.add_argument("--from", dest="src", default="scph5501",
                    help="the BIOS whose built functions to look for (default SCPH-5501)")
    ap.add_argument("--detail", action="store_true",
                    help="for files that don't reappear whole: each function's target address (or -)")
    ap.add_argument("--ranges", action="store_true",
                    help="print the target ROM range of each file that reappears whole and in order")
    a = ap.parse_args()
    import configure
    tcfg_path, tsyms_path = configure.TARGETS[a.bios][:2]
    _, src = segments(configure.TARGETS[a.src][0])
    tcfg, dst = segments(tcfg_path)
    bdir = "build" if a.src == "scph5501" else f"build/{a.src}"
    rom = open(os.path.join(ROOT, f"{bdir}/{a.src}.bin"), "rb").read()
    if os.path.exists(os.path.join(ROOT, bdir, "shell.lz")):   # a packed shell: its image as built, unpacked
        rom = rom[:0x18000] + open(os.path.join(ROOT, bdir, "shell.bin"), "rb").read()
    trom = open(os.path.join(ROOT, tcfg["options"]["target_path"]), "rb").read()
    direct = {}           # target address -> name of the SCPH-5501 function found there
    derived = collections.defaultdict(set)  # name -> {(target address, kind)} seen in calls/lui pairs
    files_report = []
    ranges = []           # (segment, file, target rom start, rom end of its last function, data kinds)
    pairs = collections.defaultdict(lambda: collections.defaultdict(set))  # seg -> 5501 address -> target's
    for seg in a.segments.split(","):
        s0, s1, sv, subs = src[seg]
        t0, t1, tv, _ = dst[seg]
        syms = symbols(os.path.join(ROOT, f"{bdir}/{seg}.out"))
        allsyms = {}
        for o in ("rom", "kernel", "shell"):
            if os.path.exists(os.path.join(ROOT, f"{bdir}/{o}.out")):
                for k, v in symbols(os.path.join(ROOT, f"{bdir}/{o}.out")).items():
                    allsyms.setdefault(k, v)
        # functions: code symbols outside data pieces (tables among the code, like the A table, are data)
        all_starts = [st for st, _, _ in subs] + [s1]
        in_data = [(st, nx) for (st, kind, _), nx in zip(subs, all_starts[1:]) if kind.lstrip(".") in
                   ("data", "rodata", "rdata", "bss") or kind == "textbin"]
        funcs = sorted((addr, n) for addr, (n, k) in syms.items() if k in "Tt" and sv <= addr < sv + s1 - s0
                       and not any(lo <= addr - sv + s0 < hi for lo, hi in in_data))
        # function extents: to the next function or the segment's first data piece
        # the data area: the first data piece after the last function (tables placed among the code,
        # like SCPH-5501's A table at 0x4300, don't end the code)
        last_fn = max((addr for addr, (n, k) in syms.items() if k in "Tt" and sv <= addr < sv + s1 - s0), default=sv)
        data0 = min((st for st, kind, _ in subs if kind.lstrip(".") in ("data", "rodata", "rdata", "bss")
                     and sv + st - s0 > last_fn and kind != "textbin"), default=s1)
        bounds = [f[0] for f in funcs] + [sv + data0 - s0]
        tws = words(trom[t0:t1])
        tn = norm(tws)
        index = collections.defaultdict(list)
        for i in range(len(tn) - 2):
            index[tn[i:i + 3]].append(i)
        found = {}        # 5501 function address -> target address
        prev_end = None   # where the previous function's match ended (identical functions: take the next one)
        piece_vrams = sorted(sv + st - s0 for st in all_starts)
        for (addr, n), end in zip(funcs, bounds[1:]):
            end = min([end] + [p for p in piece_vrams if p > addr])   # a function ends at the next piece too
            ws = words(rom[addr - sv + s0:end - sv + s0])
            while ws and ws[-1] == 0:     # alignment padding
                ws = ws[:-1]
            if len(ws) < 3:
                continue
            nw = norm(ws)
            hits = [i for i in index.get(nw[:3], ()) if tn[i:i + len(nw)] == nw]
            if not any(w >> 26 in (2, 3, 0x0F) for w in ws):
                # nothing address-bearing (no lui/jal/j), so nothing to mask: call stubs (li t2, 0xB0;
                # jr t2; li t1, N) and syscall wrappers differ only in their numbers - match exactly
                hits = [i for i in hits if tws[i:i + len(ws)] == ws]
            if not hits:
                continue
            if len(hits) > 1 and prev_end is not None:
                near = [h for h in hits if 0 <= tv + 4 * h - prev_end <= 12]
                later = [h for h in hits if tv + 4 * h >= prev_end]
                hits = near or later or hits
            i = hits[0]
            ta = tv + i * 4
            prev_end = ta + 4 * len(ws)
            found[addr] = (ta, len(ws))
            direct[ta] = n
            # address correspondences from calls and lui pairs
            tw = tws[i:i + len(ws)]
            for k, (x, y) in enumerate(zip(ws, tw)):
                if x >> 26 == 3 and y >> 26 == 3:
                    xs = ((addr + 4 * k) & 0xF0000000) | ((x & 0x3FFFFFF) << 2)
                    ys = ((ta + 4 * k) & 0xF0000000) | ((y & 0x3FFFFFF) << 2)
                    if xs in allsyms:  # any kind: a jal target is a function (stubs are equates)
                        derived[allsyms[xs][0]].add((ys, "func"))
                if x >> 26 == 0x0F and y >> 26 == 0x0F:
                    r = (x >> 16) & 31
                    for m in range(k + 1, min(k + 8, len(ws))):
                        x2, y2 = ws[m], tw[m]
                        if (x2 >> 21) & 31 == r and (8 <= x2 >> 26 <= 0x0E or 0x20 <= x2 >> 26 <= 0x2E) \
                                and x2 >> 26 not in (0x0C, 0x0D, 0x0E):
                            sx = lambda w: (w & 0xFFFF) - ((w & 0x8000) << 1)
                            xa = ((x & 0xFFFF) << 16) + sx(x2)
                            ya = ((y & 0xFFFF) << 16) + sx(y2)
                            pairs[seg][xa & 0xFFFFFFFF].add(ya & 0xFFFFFFFF)
                            if xa & 0xFFFFFFFF in allsyms:
                                n2, kind = allsyms[xa & 0xFFFFFFFF]
                                derived[n2].add((ya & 0xFFFFFFFF, "func" if kind in "Tt" else "data"))
                            break
                        if (x2 >> 16) & 31 == r and x2 >> 26 == 0x0F:
                            break
        # pointers in data: a data piece found in the target (pointers masked, anchored by at least two
        # other non-zero words) maps the symbols its pointers name - e.g. device tables' functions
        isptr = lambda w: (w >> 24) in (0xBF, 0xA0, 0x80) or (0x400 < w < 0x10000 and seg == "kernel")
        tmask = tuple(0 if isptr(w) else w for w in tws)
        pieces_d = [(st, kind) for st, kind, _ in subs]
        ends_d = [st for st, _ in pieces_d[1:]] + [s1]
        for (st, kind), en in zip(pieces_d, ends_d):
            if kind.lstrip(".") not in ("data", "rodata", "rdata") or kind == "textbin":
                continue
            ws = words(rom[st:en])
            m = tuple(0 if isptr(w) else w for w in ws)
            if sum(1 for w in m if w) < 2 or not any(isptr(w) for w in ws):
                continue
            hits = [i for i in range(len(tmask) - len(m) + 1) if tmask[i:i + len(m)] == m]
            if len(hits) != 1:
                continue
            for x, y in zip(ws, tws[hits[0]:hits[0] + len(ws)]):
                if isptr(x) and isptr(y) and x in allsyms:
                    n2, kind2 = allsyms[x]
                    derived[n2].add((y, "func" if kind2 in "Tt" else "data"))
        # per file report
        # every code piece bounds a file (hand-written asm pieces too); report C and hand-written asm
        pieces = [(st, n, kind) for st, kind, n in subs if st < data0]   # every piece bounds a file
        pieces.append((data0, None, None))
        for (st, n, kind), (nx, _, _) in zip(pieces, pieces[1:]):
            if kind not in ("c", "asm") or (kind == "asm" and not os.path.exists(os.path.join(ROOT, f"src/{n}.s"))):
                continue
            fs = [(addr, fn) for addr, fn in funcs if st <= addr - sv + s0 < nx]
            if not fs:
                continue
            got = [found.get(addr) for addr, _ in fs]
            ok = all(got)
            contiguous = ok and all(got[j + 1][0] >= got[j][0] + 4 * got[j][1] and
                                    got[j + 1][0] - (got[j][0] + 4 * got[j][1]) <= 12 for j in range(len(got) - 1))
            data = sorted({kind for s2, kind, n2 in subs if n2 == n and kind != "c"})
            if contiguous:
                # the target slot: SCPH-5501's (alignment padding included) if the target has zeros there too
                lo, hi = got[0][0], got[-1][0] + 4 * got[-1][1]
                full = lo + (nx - st)
                if full >= hi and not any(trom[hi - tv + t0:full - tv + t0]):
                    hi = full
                ranges.append((seg, n, lo - tv + t0, hi - tv + t0, data))
            files_report.append((seg, n, len(fs), sum(1 for g in got if g), contiguous,
                                 got[0][0] if got[0] else None, data,
                                 [fn for (addr, fn), g in zip(fs, got) if not g],
                                 [(fn, addr, g) for (addr, fn), g in zip(fs, got)]))
    print(f"{'file':28s} {'funcs':>9s}  {'in order':8s} {'at':10s} data")
    for seg, n, total, hit, cont, at, data, missing, each in files_report:
        state = "yes" if cont else ("all, moved" if hit == total else "")
        print(f"{n:28s} {hit:3d}/{total:<5d}  {state:10s} {('%#x' % at) if at else '':10s} {','.join(data)}"
              + (f"   differ: {', '.join(missing[:6])}{' ...' if len(missing) > 6 else ''}" if missing else ""))
        if a.detail and not cont:
            for fn, addr, g in each:
                print(f"    {fn:30s} {addr:#010x} -> " + (f"{g[0]:#010x} ({4 * g[1]:#x})" if g else "-"))
    full = [r for r in files_report if r[4]]
    print(f"\n{len(full)}/{len(files_report)} files reappear whole and in order; "
          f"{sum(r[3] for r in files_report)}/{sum(r[2] for r in files_report)} functions found")
    if a.data:
        # each data piece of SCPH-5501's segments, found in the target's segment with pointers masked
        print()
        for seg in a.segments.split(","):
            s0, s1, sv, subs = src[seg]
            t0, t1, tv, _ = dst[seg]
            region = [(st, kind, n) for st, kind, n in subs]
            ends = [st for st, _, _ in region[1:]] + [s1]
            tws = words(trom[t0:t1])
            lo_ptr = lambda w: (w >> 24) in (0xBF, 0xA0, 0x80, 0x00) and w > 0x400
            mask = lambda ws: tuple(0 if lo_ptr(w) else w for w in ws)
            tm = mask(tws)
            for (st, kind, n), en in zip(region, ends):
                if kind.lstrip(".") not in ("data", "rodata", "rdata") or kind == "textbin":
                    continue
                ws = words(rom[st:en])
                while ws and ws[-1] == 0:
                    ws = ws[:-1]
                if not ws:
                    print(f"{seg:7s} {kind:8s} {n:28s} (all zero)")
                    continue
                m = mask(ws)
                hits = [i for i in range(len(tm) - len(m) + 1) if tm[i:i + len(m)] == m] if len(m) >= 2 else []
                where = ", ".join(f"{t0 + 4 * h:#07x}" for h in hits[:3]) or "-"
                print(f"{seg:7s} {kind:8s} {n:28s} 5501 {st:#07x} +{4 * len(ws):#5x}  target {where}")
    if a.bss:
        bss = yaml.safe_load(open(os.path.join(ROOT, "bss.yaml"))) or {}
        print()
        for seg, cfg in bss.items():
            print(f"{seg}:")
            for v, size, owner in cfg.get("owners", []):
                deltas = sorted({y - x for x, ys in pairs[seg].items() if v <= x < v + max(size, 1) for y in ys})
                if len(deltas) == 1:
                    print(f"    - [{v + deltas[0]:#010x}, {size:#x}, {owner}]")
                else:
                    print(f"    # {owner}: {'no address seen' if not deltas else 'moved apart: ' + ', '.join(hex(d) for d in deltas)}")
    if a.yaml:
        # proposed code subsegments per segment: whole files as shared pieces, gaps as <bios>/<seg>/text_X
        # (data pieces are not included: place them with --data)
        for seg in a.segments.split(","):
            t0, t1, tv, tsubs = dst[seg]
            code_end = min((st for st, kind, _ in tsubs if kind.lstrip(".") in ("data", "rodata", "rdata")),
                           default=t1)
            rs = sorted((lo, hi, n, data) for sg, n, lo, hi, data in ranges if sg == seg and hi <= code_end)
            print(f"\n# {seg}: code subsegments (0x{t0:X}-0x{code_end:X})")
            cur = t0
            for lo, hi, n, data in rs:
                if lo < cur:
                    continue
                if lo > cur:
                    print(f"      - [0x{cur:X}, asm, {a.bios}/{seg}/text_{cur:x}]")
                kind = "asm" if "asm" in data else "c"
                print(f"      - [0x{lo:X}, {kind}, {n}]")
                cur = hi
            if cur < code_end:
                print(f"      - [0x{cur:X}, asm, {a.bios}/{seg}/text_{cur:x}]")
    if a.ranges:
        print()
        for seg, n, lo, hi, data in sorted(ranges, key=lambda r: r[2]):
            print(f"{seg:7s} {n:24s} rom {lo:#07x}-{hi:#07x}  {','.join(data)}")
    if a.symbols:
        # names: the functions found, then the symbols they use - unless ambiguous (one name, several
        # target addresses: data that moved apart) or named after a SCPH-5501 address (D_, func_, $$)
        names = {ta: (n, "func") for ta, n in direct.items()}
        dropped = []
        for n, hits in sorted(derived.items()):
            if n.startswith(("D_", "func_", "jtbl_", "$$", "L")) or n in direct.values():
                continue
            if len({h[0] for h in hits}) > 1:
                dropped.append(n)
                continue
            (ta, kind), = hits
            names.setdefault(ta, (n, kind))
        print(f"// ambiguous, left out: {', '.join(dropped)}" if dropped else "")
        for ta, (n, kind) in sorted(names.items()):
            print(f"{n} = {ta:#010x}; // type:{kind}" if kind == "func" else f"{n} = {ta:#010x};")


if __name__ == "__main__":
    main()
