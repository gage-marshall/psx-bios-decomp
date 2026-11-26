#!/usr/bin/env python3
"""Write absolute-symbol equates for one segment's IRIX ld link.

    tools/mkexterns.py <segment> <out.s> <layout.json>

layout.json (written by configure.py) describes every segment: vram, rom start,
its asm .syms files and its C functions. Each segment is linked on its own, so any
symbol it references from another segment (or that splat only knows by address,
e.g. mid-function or hardware addresses) is given here as `name = 0xADDR`. Symbols
the segment defines itself are left out, so there are no duplicate definitions.
"""
import json
import re
import sys


def read_syms(path, seg):
    out = {}
    for line in open(path):
        name, off = line.split()
        off = int(off)
        if off >= 0:
            out[name] = seg["vram"] + off - seg["rom"]
    return out


def read_assignments(path):
    out = {}
    try:
        for line in open(path):
            m = re.match(r"\s*([A-Za-z_.$][\w.$]*)\s*=\s*(0x[0-9A-Fa-f]+|\d+)\s*;", line)
            if m:
                out[m.group(1)] = int(m.group(2), 0)
    except FileNotFoundError:
        pass
    return out


def main():
    segname, out_path, layout_path = sys.argv[1:4]
    layout = json.load(open(layout_path))
    known, defined_by = {}, {}
    for seg in layout["segments"]:
        for f in seg["syms"]:
            for name, addr in read_syms(f, seg).items():
                known[name] = addr
                defined_by[name] = seg["name"]
        for name, addr in seg["c_syms"].items():
            known[name] = addr
            defined_by[name] = seg["name"]
    for f in layout["extra_symbol_files"]:
        for name, addr in read_assignments(f).items():
            known.setdefault(name, addr)
    lines = []
    for name in sorted(known):
        if defined_by.get(name) == segname:
            continue
        lines.append(f"\t.globl {name}\n\t{name} = 0x{known[name] & 0xFFFFFFFF:08X}")
    open(out_path, "w").write("\n".join(lines) + "\n")


if __name__ == "__main__":
    main()
