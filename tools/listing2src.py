#!/usr/bin/env python3
"""Write a piece that stays a listing (code we don't decompile: the PsyQ-built sound scope
graphics, SCPH-5903's Video CD module) as committed source: the ROM's words, data as code.

    tools/listing2src.py <bios> <piece name> <kind> <out.s> [--describe TEXT] [--variant BIOS ...]

<kind> is asm (-> .text), rodata (-> .rdata) or data (-> .data). The bytes come from the image the
piece is split from (the ROM, or build/<bios>/unpacked.bin for a packed shell), the labels from
splat's listing of it (asm/<bios>/...: every label becomes a global symbol, so the other objects
link against it by name). Code words carry their disassembly as a comment. With --variant, the
listed BIOSes that share the layout but have other bytes there get an #if defined(BIOS_X) branch.
Run ./configure.py --bios <bios> --split first (the listings are splat's output, not committed).
"""
import argparse
import os
import re
import struct
import sys

import yaml

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, ROOT)
import configure  # noqa: E402


def piece_range(bios, name, kind):
    """(image path, start offset, end offset) of the piece in the image splat split."""
    cfg_path = configure.TARGETS[bios][0] if bios in ("scph5501", "dtlh2000", "scph1000") \
        else f"build/{bios}/splat.yaml"
    cfg = yaml.safe_load(open(os.path.join(ROOT, cfg_path)))
    image = os.path.join(ROOT, cfg["options"]["target_path"])
    flat = []
    for seg in cfg["segments"]:
        if isinstance(seg, dict):
            if "start" in seg:
                flat.append((seg["start"], seg.get("type"), seg.get("name")))
            for s in seg.get("subsegments", []):
                flat.append((s[0], s[1], s[2]) if isinstance(s, list) else (s["start"], s["type"], s["name"]))
            flat.append((seg.get("end_marker", None), None, None))
        elif isinstance(seg, list):
            flat.append((seg[0], seg[1] if len(seg) > 1 else None, seg[2] if len(seg) > 2 else None))
    starts = sorted({f[0] for f in flat if f[0] is not None})
    for start, k, n in flat:
        if n == name and k == kind:
            end = next(s for s in starts if s > start)
            return image, start, end
    sys.exit(f"{bios}: no {kind} piece {name}")


def labels(bios, name, kind):
    """{image offset: [names]} from splat's listing of the piece."""
    asm = f"asm/{bios}/{name}.s" if kind == "asm" else f"asm/{bios}/data/{name}.{kind}.s"
    path = os.path.join(ROOT, asm)
    if not os.path.exists(path):
        sys.exit(f"{asm}: no listing (./configure.py --bios {bios} --split)")
    out, pending = {}, []
    for line in open(path):
        m = re.match(r"\s*(?:glabel|alabel|dlabel)\s+(\w+)", line)
        if m:
            pending.append(m.group(1))
            continue
        m = re.match(r"\s*/\*\s*([0-9A-Fa-f]+)\s", line)
        if m and pending:
            out.setdefault(int(m.group(1), 16), []).extend(pending)
            pending = []
    return out


def body(bios, name, kind):
    import rabbitizer
    image, lo, hi = piece_range(bios, name, kind)
    data = open(image, "rb").read()
    labs = labels(bios, name, kind)
    out, a = [], lo
    while a < hi:
        for n in labs.get(a, []):
            out.append(f"\t.globl\t{n}\n{n}:")
        nxt = min([x for x in labs if a < x < hi] + [hi])
        while a < nxt:
            if a % 4 or nxt - a < 4:
                out.append(f"\t.byte\t0x{data[a]:02X}")
                a += 1
                continue
            w, = struct.unpack_from("<I", data, a)
            if kind == "asm":
                out.append(f"\t.word\t0x{w:08X}\t/* {rabbitizer.Instruction(w).disassemble()} */")
            else:
                out.append(f"\t.word\t0x{w:08X}")
            a += 4
    return "\n".join(out) + "\n"


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("bios")
    ap.add_argument("name")
    ap.add_argument("kind", choices=("asm", "rodata", "data"))
    ap.add_argument("out")
    ap.add_argument("--describe", default="", help="what the piece is (the header comment)")
    ap.add_argument("--variant", action="append", default=[], help="another BIOS of the layout")
    a = ap.parse_args()
    section = {"asm": ".text", "rodata": ".rdata", "data": ".data"}[a.kind]
    main_body = body(a.bios, a.name, a.kind)
    variants = [(v, body(v, a.name, a.kind)) for v in a.variant]
    variants = [(v, b) for v, b in variants if b != main_body]
    head = (f"/*\n * {os.path.relpath(a.out, os.path.join(ROOT, 'src'))[:-2]}: {a.describe}\n"
            f" * Data as code: the ROM's words ({a.bios}), not decompiled (docs/shell.md \"PsyQ-built code stays\n"
            f" * a listing\"); every label is a global symbol. Made by tools/listing2src.py.\n */\n")
    text = head + "\t.set\tnoreorder\n\t.set\tnoat\n" + f"\t{section}\n"
    if variants:
        for i, (v, b) in enumerate(variants):
            text += f"{'#if' if i == 0 else '#elif'} defined(BIOS_{v.upper()})\n" + b
        text += "#else\n" + main_body + "#endif\n"
    else:
        text += main_body
    os.makedirs(os.path.dirname(a.out), exist_ok=True)
    open(a.out, "w").write(text)


if __name__ == "__main__":
    main()
