#!/usr/bin/env python3
"""Greedy sweep: make file-local `extern` data declarations `static` where that improves matching.

    tools/staticsweep.py SRC.c ASM.s [--cflags "..."] [--write]

A global can only be static if no other file uses it, so candidates are `extern` data
declarations (no function declarations) whose symbol appears in no other asm/ or src/ file.
Each candidate is tried in turn; the change is kept if matching functions go up, or stay the
same while differing instructions go down. Why it matters: uopt keeps a static (address never
taken) in a register across stores and allocates its loads from $v0 (docs/codegen-patterns.md).
"""
import argparse
import glob
import os
import re
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def score(src, asm, cflags):
    tmp = os.path.join(ROOT, "build/exp", "staticsweep_" + os.path.basename(src))
    open(tmp, "w").write(src_text[0])
    r = subprocess.run([sys.executable, os.path.join(ROOT, "tools/check.py"), tmp, asm, "--cflags", cflags],
                       capture_output=True, text=True).stdout
    m = re.search(r"(\d+)/(\d+) functions match", r)
    if not m:
        return None
    diffs = sum(int(d) for d in re.findall(r"DIFF\s+\w+: (\d+)/", r))
    return int(m.group(1)), -diffs


def used_elsewhere(name, src, asm):
    own = {os.path.abspath(src), os.path.abspath(asm)}
    base = os.path.splitext(os.path.basename(asm))[0]
    for f in glob.glob(os.path.join(ROOT, "asm/**/*.s"), recursive=True) + \
             glob.glob(os.path.join(ROOT, "src/**/*.c"), recursive=True):
        fa = os.path.abspath(f)
        if fa in own or os.path.basename(f).startswith(base + "."):     # its own data pieces
            continue
        if re.search(rf"\b{name}\b", open(f, errors="replace").read()):
            return True
    return False


src_text = [""]


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("src")
    ap.add_argument("asm")
    ap.add_argument("--cflags", default="-O2 -G 0 -signed -Iinclude")
    ap.add_argument("--write", action="store_true")
    a = ap.parse_args()
    src_text[0] = open(a.src).read()
    best = score(a.src, a.asm, a.cflags)
    print(f"start: {best[0]} match, {-best[1]} insns differ")
    cands = [m for m in re.finditer(r"(?m)^extern ([^;(]*?)\b(D_[0-9A-F]+|[A-Za-z_]\w*)(\s*\[[^\]]*\])*;", src_text[0])]
    kept = []; tried = 0
    for m in cands:
        name = m.group(2)
        if used_elsewhere(name, a.src, a.asm):
            continue
        tried += 1
        old = src_text[0]
        line = m.group(0)
        if line not in old:
            continue
        src_text[0] = old.replace(line, "static" + line[len("extern"):], 1)
        s = score(a.src, a.asm, a.cflags)
        if s and s > best:
            best = s
            kept.append(name)
            print(f"  static {name}: {s[0]} match, {-s[1]} insns differ")
        else:
            src_text[0] = old
    print(f"tried {tried} of {len(cands)} externs; kept {len(kept)}: {' '.join(kept)}")
    if a.write and kept:
        open(a.src, "w").write(src_text[0])


if __name__ == "__main__":
    main()
