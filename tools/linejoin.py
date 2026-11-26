#!/usr/bin/env python3
"""Search over source line layout inside one function.

    tools/linejoin.py FILE.c ASM.s FUNC [--cflags "..."] [--write]

The compiler marks each source line with a .loc directive and as1 doesn't schedule
instructions across them, so code that the original had on one line (usually a macro
expansion) only matches when it is on one line here too. This joins adjacent lines of FUNC
one pair at a time, keeping joins that lower the diff count, and prints the joins kept.
A useful join is evidence for a macro (or compact formatting) in the original.
"""
import argparse
import os
import re
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def score(src_path, asm, func, cflags, text):
    tmp = os.path.join(ROOT, "build/exp/linejoin_tmp.c")
    open(tmp, "w").write(text)
    out = subprocess.run([sys.executable, os.path.join(ROOT, "tools/check.py"), tmp, asm, "--cflags",
                          cflags + " -I" + os.path.dirname(os.path.abspath(src_path))],
                         capture_output=True, text=True).stdout
    for line in out.splitlines():
        m = re.search(rf"\b(MATCH|DIFF)\s+{re.escape(func)}\b(?::\s+(\d+)/\d+)?(.*)", line)
        if m:
            return 0 if m.group(1) == "MATCH" else int(m.group(2)) + (1000 if "size" in m.group(3) else 0)
    return 10 ** 6


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("src")
    ap.add_argument("asm")
    ap.add_argument("func")
    ap.add_argument("--cflags", default="-O2 -G 0 -signed")
    ap.add_argument("--write", action="store_true")
    a = ap.parse_args()
    text = open(a.src).read()
    m = re.search(rf"^[A-Za-z_][^;{{}}\n]*\b{re.escape(a.func)}\([^;{{]*\)\n\{{\n(.*?)^\}}\n", text, re.M | re.S)
    if not m:
        sys.exit("function not found")
    pre, post = text[:m.start(1)], text[m.end(1):]
    lines = m.group(1).split("\n")[:-1]
    best = score(a.src, a.asm, a.func, a.cflags, text)
    print(f"start: {best}")
    improved = True
    while improved and best:
        improved = False
        for i in range(len(lines) - 1):
            x, y = lines[i], lines[i + 1]
            if not x.strip() or not y.strip() or x.strip().startswith(("/*", "*", "//")) or "/*" in x:
                continue
            if re.match(r"\s*(int|long|unsigned|char|short|struct|register|volatile)\b", x) and x.rstrip().endswith(";"):
                continue
            cand = lines[:i] + [x.rstrip() + " " + y.strip()] + lines[i + 2:]
            sc = score(a.src, a.asm, a.func, a.cflags, pre + "\n".join(cand) + "\n" + post)
            if sc < best:
                print(f"  {best} -> {sc}: {x.strip()[:50]} | {y.strip()[:50]}")
                best, lines, improved = sc, cand, True
                break
    print(f"best: {best}")
    if a.write:
        open(a.src, "w").write(pre + "\n".join(lines) + "\n" + post)


if __name__ == "__main__":
    main()
