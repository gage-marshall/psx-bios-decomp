#!/usr/bin/env python3
"""Drop lines of a BIOS's generated symbol block (below `// ---- from tools/xmap.py`) that clash
with its hand-maintained part above it (same name or same address); splat rejects duplicates.

    tools/dedup_syms.py bios/<id>/symbol_addrs.txt
"""
import re
import sys

path = sys.argv[1]
lines = open(path).read().split("\n")
marker = next(i for i, l in enumerate(lines) if l.startswith("// ---- from tools/xmap.py"))
sym = re.compile(r"(\w+) = (0x[0-9a-fA-F]+);")
names, addrs = set(), set()
for l in lines[:marker]:
    m = sym.match(l)
    if m:
        names.add(m.group(1))
        addrs.add(int(m.group(2), 16))
out = []
for i, l in enumerate(lines):
    m = sym.match(l)
    if i > marker and m and (m.group(1) in names or int(m.group(2), 16) in addrs):
        print("dropped:", l)
        continue
    out.append(l)
open(path, "w").write("\n".join(out))
