#!/usr/bin/env python3
"""Write absolute-symbol equates for one segment's IRIX ld link.

    tools/mkexterns.py <segment> <out.s> <layout.json> [C objects of the segment...]

layout.json (written by configure.py) describes every segment: vram, rom start,
its asm .syms files and its C functions. Each segment is linked on its own, so any
symbol it references from another segment (or that splat only knows by address,
e.g. mid-function or hardware addresses) is given here as `name = 0xADDR`. Symbols
the segment defines itself are left out, so there are no duplicate definitions: those in
its asm (.syms), in its C code ranges, and anything its C objects define (their global
symbols, read with nm: data a C file defines also has a symbol_addrs.txt name).
"""
import json
import os
import re
import subprocess
import sys

NM = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "build/newscc/usr/bin/nm2.11")


def defined_globals(objs):
    out = set()
    for o in objs:
        r = subprocess.run([NM, "-B", o], capture_output=True, text=True)
        for line in r.stdout.splitlines():
            f = line.split()
            if len(f) == 3 and f[1] in "TDBRS":     # not C: a common takes the equate's address
                out.add(f[2])
    return out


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
    own = defined_globals(sys.argv[4:])
    layout = json.load(open(layout_path))
    program = {seg["name"]: seg.get("program", "bios") for seg in layout["segments"]}
    mine = program.get(segname, "bios")
    defs = {}                   # name -> [(segment, address)]: a name may exist in two programs
    for seg in layout["segments"]:
        for f in seg["syms"]:
            for name, addr in read_syms(f, seg).items():
                defs.setdefault(name, []).append((seg["name"], addr))
        for name, addr in seg["c_syms"].items():
            defs.setdefault(name, []).append((seg["name"], addr))
    fallback = {}
    for f in layout["extra_symbol_files"]:
        if not os.path.exists(f):           # splat's undefined_*_auto.txt: absent in a ROM-free build
            continue
        for name, addr in read_assignments(f).items():
            fallback.setdefault(name, []).append(addr)
    starts = sorted((seg["vram"] & 0xFFFFFFFF, seg["name"]) for seg in layout["segments"])

    def segment_at(a):                      # the segment an address falls in (nearest start below)
        a &= 0xFFFFFFFF
        below = [n for v, n in starts if v <= a]
        return below[-1] if below else None

    lines = []
    for name in sorted(set(defs) | set(fallback)):
        d = defs.get(name, [])
        if name in own or any(s == segname for s, _ in d):
            continue
        ours = [a for a in fallback.get(name, []) if program.get(segment_at(a), "bios") == mine]
        if ours and not any(program.get(s, "bios") == mine for s, _ in d):
            d = [(segment_at(ours[0]), ours[0])]    # this program's own name for it (link_symbols)
        if d:
            # a name defined in several programs (the shell's printf stub, the ROM's printf):
            # this segment's program first
            near = ([a for s, a in d if program.get(s, "bios") == mine]
                    or [a for s, a in d if program.get(s, "bios") == "bios"]   # else the system's
                    or [a for s, a in d])
            if len({a & 0xFFFFFFFF for a in near}) > 1:
                sys.exit(f"mkexterns: {segname}: {name} has several definitions in other segments: "
                         + ", ".join(f"{s} {a & 0xFFFFFFFF:#x}" for s, a in d))
            addr = near[0]
        else:
            addr = fallback[name][0]
        lines.append(f"\t.globl {name}\n\t{name} = 0x{addr & 0xFFFFFFFF:08X}")
    open(out_path, "w").write("\n".join(lines) + "\n")


if __name__ == "__main__":
    main()
