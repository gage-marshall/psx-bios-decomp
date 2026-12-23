#!/usr/bin/env python3
"""How close each NON_MATCHING function's C draft is to the ROM.

    tools/nmstatus.py                 # every NON_MATCHING function of SCPH-5501, closest first
    tools/nmstatus.py -d heap_resize  # one function: draft and ROM side by side, aligned
    tools/nmstatus.py --json out.json

Each C file with NON_MATCHING functions is compiled as the default build compiles it (plain
cc2.11 -c, no splicing: build.ninja's flags), and each marked function's code is compared with
its committed words (src/<dir>/nonmatching/<file>/<func>.s, SCPH-5501's).

Columns: rom/draft = instructions; edits = instructions inserted, deleted or replaced after
aligning the two by opcode (registers ignored); regs = aligned instructions whose registers or
immediates differ. Relocated fields (j/jal targets, the immediates of lui/addiu/ori and loads/
stores, which may be %hi/%lo, except $sp-relative ones) are masked, so the counts are a ranking, not a guarantee: only
ninja's .bin: OK says a function matches. Run ./configure.py (the default target) first.
"""
import argparse
import collections
import difflib
import json
import os
import re
import struct
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
# the toolchain cannot write under the system temp directory on every host (as splicecc.py)
TMP = os.path.join(ROOT, "build/tmp")
sys.path.insert(0, os.path.join(ROOT, "tools"))
import splicecc   # noqa: E402
import ecoff2bin  # noqa: E402

CC = ["env", "NEWSCC_TIME=0", "build/newscc/usr/bin/cc2.11"]
NM = ["env", "NEWSCC_TIME=0", "build/newscc/usr/bin/nm2.11", "-B"]
BASE_FLAGS = ["-EL", "-O2", "-G", "0", "-DBIOS_SCPH5501", "-Iinclude"]
RELOC_I = (9, 13, 15, 0x20, 0x21, 0x22, 0x23, 0x24, 0x25, 0x26, 0x28, 0x29, 0x2B, 0x32, 0x3A)


def norm(w):
    op = w >> 26
    if op in (2, 3):
        return w & 0xFC000000
    if op in RELOC_I and (w >> 21) & 31 != 29:      # ($sp-relative: frame offsets, never relocated)
        return w & 0xFFFF0000
    return w


def shape(w):
    op = w >> 26
    if op == 0:
        return ("R", w & 0x3F)
    if op == 1:
        return ("B", (w >> 16) & 31)
    return ("I", op)


def words_file(src, func):
    d = os.path.join(os.path.dirname(src), "nonmatching", os.path.basename(src)[:-2])
    for name in (func, re.sub(r"([A-Z])", r"^\1", func)):
        p = os.path.join(d, name + ".s")
        if os.path.exists(p):
            return p
    return None


def rom_words(path):
    """The function's words from its words file: .word lines, and calls/jumps written by name."""
    out = []
    for line in open(path):
        m = re.match(r"\s*\.word\s+0x([0-9A-Fa-f]+)", line)
        if m:
            out.append(int(m.group(1), 16))
            continue
        m = re.match(r"\s*(jal|j)\s+\w+", line)
        if m:
            out.append(0x0C000000 if m.group(1) == "jal" else 0x08000000)
    return out


def compile_funcs(src, extra):
    """{name: [words]} of every function in the compiled C file."""
    os.makedirs(TMP, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=TMP) as td:
        o = os.path.join(td, "x.o")
        r = subprocess.run(CC + ["-c"] + BASE_FLAGS + extra + ["-o", o, src],
                           capture_output=True, text=True, cwd=ROOT)
        if r.returncode:
            return None
        tx = next(d for name, v, d in ecoff2bin.sections(o) if name == ".text")
        syms = {}
        for line in subprocess.run(NM + [o], capture_output=True, text=True, cwd=ROOT).stdout.splitlines():
            p = line.split()
            if len(p) == 3 and p[1] in "Tt":
                syms[p[2]] = int(p[0], 16)
    starts = sorted(set(syms.values()) | {len(tx)})
    out = {}
    for n, a in syms.items():
        b = next(s for s in starts if s > a)
        out[n] = list(struct.unpack_from(f"<{(b - a) // 4}I", tx, a))
    return out


def compare(rom, dr):
    while dr and dr[-1] == 0 and len(dr) > len(rom):    # object padding
        dr = dr[:-1]
    sm = difflib.SequenceMatcher(None, [shape(x) for x in rom], [shape(x) for x in dr], autojunk=False)
    ops = sm.get_opcodes()
    edits = sum(max(i2 - i1, j2 - j1) for t, i1, i2, j1, j2 in ops if t != "equal")
    regs = sum(1 for t, i1, i2, j1, j2 in ops if t == "equal" for k in range(i2 - i1)
               if norm(rom[i1 + k]) != norm(dr[j1 + k]))
    return dr, ops, edits, regs


def entries():
    ninja = open(os.path.join(ROOT, "build.ninja")).read()
    for obj, src, vars_ in re.findall(r"build (build/obj/\S+\.o): scc (\S+\.c) \|[^\n]*\n((?:  [^\n]*\n)*)", ninja):
        m = re.search(r"  extra = ([^\n]*)", vars_)
        yield src, (m.group(1).split() if m else [])


def dis(w):
    import rabbitizer
    return rabbitizer.Instruction(w).disassemble()


def print_aligned(rom, draft):
    """ROM and draft side by side, aligned by opcode (* = registers/immediates differ)."""
    dr, ops, edits, regs = compare(rom, draft)
    print(f"ROM {len(rom)}, draft {len(dr)}, edits {edits}, regs {regs}")
    print(f"{'ROM':48s} | draft")
    for t, i1, i2, j1, j2 in ops:
        for k in range(max(i2 - i1, j2 - j1)):
            a = rom[i1 + k] if i1 + k < i2 else None
            b = dr[j1 + k] if j1 + k < j2 else None
            mark = " " if t == "equal" and norm(a) == norm(b) else "*" if t == "equal" else {"replace": "r", "delete": "-", "insert": "+"}[t]
            print(f"{mark} {dis(a) if a is not None else '':46s} | {dis(b) if b is not None else ''}")
    return edits, regs


def show(func):
    for src, extra in entries():
        if func not in splicecc.marked(open(os.path.join(ROOT, src)).read()):
            continue
        path = words_file(src, func)
        rom = rom_words(path)
        print(f"{func} ({src}):", end=" ")
        print_aligned(rom, compile_funcs(src, extra)[func])
        return
    sys.exit(f"{func}: not a NON_MATCHING function of the default build")


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("-d", "--diff", metavar="FUNC", help="draft and ROM side by side")
    ap.add_argument("--json", help="also write the table as JSON")
    a = ap.parse_args()
    if a.diff:
        return show(a.diff)
    rows, seen = [], set()
    for src, extra in entries():
        names = [n for n in splicecc.marked(open(os.path.join(ROOT, src)).read()) if (src, n) not in seen]
        if not names:
            continue
        funcs = compile_funcs(src, extra)
        for n in names:
            seen.add((src, n))
            path = words_file(src, n)
            if path is None:
                rows.append(dict(src=src, func=n, note="another build's (no SCPH-5501 words)"))
                continue
            if funcs is None or n not in funcs:
                rows.append(dict(src=src, func=n, note="draft does not compile"))
                continue
            rom = rom_words(path)
            dr, ops, edits, regs = compare(rom, funcs[n])
            rows.append(dict(src=src, func=n, rom=len(rom), draft=len(dr), edits=edits, regs=regs))
    rows.sort(key=lambda r: ("note" in r, r.get("edits", 0), r.get("regs", 0)))
    if a.json:
        json.dump(rows, open(a.json, "w"), indent=1)
    print(f"{'file':32s} {'function':34s} {'rom':>4s} {'drft':>4s} {'edits':>5s} {'regs':>4s}")
    for r in rows:
        if "note" in r:
            print(f"{r['src']:32s} {r['func']:34s} {r['note']}")
        else:
            print(f"{r['src']:32s} {r['func']:34s} {r['rom']:4d} {r['draft']:4d} {r['edits']:5d} {r['regs']:4d}")
    n = [r for r in rows if "note" not in r]
    print(f"\n{len(n)} functions, {sum(r['rom'] for r in n)} instructions; "
          f"{sum(1 for r in n if r['edits'] == 0)} registers only, {sum(1 for r in n if 0 < r['edits'] <= 5)} within 5 edits")


if __name__ == "__main__":
    main()
