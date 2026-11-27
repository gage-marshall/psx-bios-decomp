#!/usr/bin/env python3
"""Rename build pieces (source files) from a mapping: `old/path new/path` per line.

    tools/mvpiece.py MAPFILE

For each pair (names as in scph5501.yaml, without extension):
  * scph5501.yaml, cflags.yaml, bss.yaml, nonmatching.yaml: the piece name;
  * src/<old>.c -> src/<new>.c (git mv), generated asm/<old>.s and asm/data/<old>.*.s moved;
  * path mentions of the old name in src/, include/, docs/ and the build/exp scripts:
    `dir/old`, `old.c`, `old.s` (bare `text_xxxxx` words are left alone: they can be
    symbol-like). Re-run ./configure.py afterwards.
"""
import glob
import os
import re
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def main():
    pairs = [l.split() for l in open(sys.argv[1]) if l.strip() and not l.startswith("#")]
    for o, n in pairs:
        if os.path.exists(os.path.join(ROOT, f"src/{n}.c")):
            sys.exit(f"mvpiece: src/{n}.c exists")
    # config files: exact piece names
    for cfg in ("scph5501.yaml", "cflags.yaml", "bss.yaml", "nonmatching.yaml"):
        p = os.path.join(ROOT, cfg)
        s = open(p).read()
        for o, n in pairs:
            s = re.sub(rf"(?<![\w/]){re.escape(o)}(?![\w/])", n, s)
        open(p, "w").write(s)
    # files
    for o, n in pairs:
        src = os.path.join(ROOT, f"src/{o}.c")
        if os.path.exists(src):
            os.makedirs(os.path.dirname(os.path.join(ROOT, f"src/{n}.c")), exist_ok=True)
            subprocess.run(["git", "mv", f"src/{o}.c", f"src/{n}.c"], cwd=ROOT, check=True)
        for pat, rep in ((f"asm/{o}.s", f"asm/{n}.s"),):
            if os.path.exists(os.path.join(ROOT, pat)):
                os.makedirs(os.path.dirname(os.path.join(ROOT, rep)), exist_ok=True)
                os.rename(os.path.join(ROOT, pat), os.path.join(ROOT, rep))
        for f in glob.glob(os.path.join(ROOT, f"asm/data/{o}.*.s")):
            t = f.replace(f"asm/data/{o}.", f"asm/data/{n}.")
            os.makedirs(os.path.dirname(t), exist_ok=True)
            os.rename(f, t)
    # path mentions
    files = []
    for pat in ("src/**/*.c", "src/**/*.h", "include/**/*.h", "docs/*.md", "build/exp/*.py"):
        files += glob.glob(os.path.join(ROOT, pat), recursive=True)
    for f in files:
        s = open(f, errors="replace").read()
        u = s
        for o, n in pairs:
            u = re.sub(rf"(?<![\w/]){re.escape(o)}(?=[.\s'\"),:;\]]|$)", n, u)
            ob, nb = os.path.basename(o), os.path.basename(n)
            u = re.sub(rf"(?<![\w/]){re.escape(ob)}\.([cs])\b", rf"{nb}.\1", u)
        if u != s:
            open(f, "w").write(u)
    print(f"mvpiece: {len(pairs)} pieces renamed; re-run ./configure.py")


if __name__ == "__main__":
    main()
