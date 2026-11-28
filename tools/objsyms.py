#!/usr/bin/env python3
"""List a hand-written assembly object's code labels as mkexterns.py's .syms ("name romoffset").

    tools/objsyms.py <object> <rom offset of the piece> <out.syms>

The labels that other segments may need (their equates, tools/mkexterns.py). Made from the
assembled source itself, so the build needs no splat listing (and no ROM) for it.
"""
import os
import subprocess
import sys

NM = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "build/newscc/usr/bin/nm2.11")

obj, base, out = sys.argv[1], int(sys.argv[2], 0), sys.argv[3]
r = subprocess.run([NM, "-B", obj], capture_output=True, text=True, check=True,
                   env=dict(os.environ, NEWSCC_TIME="0"))
lines = []
for line in r.stdout.splitlines():
    f = line.split()
    if len(f) == 3 and f[1] in "TtDdRrSs" and not f[2].startswith("$"):    # (data pieces' labels too)
        lines.append(f"{f[2]} {base + int(f[0], 16)}")
open(out, "w").write("\n".join(lines) + ("\n" if lines else ""))
