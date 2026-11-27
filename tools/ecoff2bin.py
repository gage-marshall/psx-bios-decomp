#!/usr/bin/env python3
"""Lay out a linked MIPS ECOFF image as a raw binary (like `objcopy -O binary`).

    tools/ecoff2bin.py <image.out> <out.bin> --base 0xBFC00000 --size 0x10000

Every loaded section (.text, .rdata, .data, .sdata, .lit*, ...) is copied to
(vaddr - base). Gaps are zero-filled up to --size. It's an error for a section to
fall outside [base, base+size) or for sections to overlap.
"""
import argparse
import struct
import sys

NOLOAD = (".bss", ".sbss")


def sections(path):
    d = open(path, "rb").read()
    e = ">" if struct.unpack_from(">H", d)[0] in (0x160, 0x162) else "<"
    _, nscns, _, _, _, opthdr, _ = struct.unpack_from(e + "HHIIIHH", d, 0)
    for i in range(nscns):
        name, _, vaddr, size, scnptr = struct.unpack_from(e + "8sIIII", d, 20 + opthdr + 40 * i)
        name = name.split(b"\0")[0].decode()
        if size and scnptr and name not in NOLOAD:
            yield name, vaddr, d[scnptr:scnptr + size]


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("image")
    ap.add_argument("out")
    ap.add_argument("--base", type=lambda x: int(x, 0), required=True)
    ap.add_argument("--size", type=lambda x: int(x, 0), required=True)
    a = ap.parse_args()
    img = bytearray(a.size)
    used = []
    for name, vaddr, data in sections(a.image):
        off = vaddr - a.base
        if 0 <= off < a.size < off + len(data) and not any(data[a.size - off:]):
            data = data[:a.size - off]  # only alignment padding past the end: the ROM image was trimmed
        if off < 0 or off + len(data) > a.size:
            sys.exit(f"{a.image}: {name} [{vaddr:#x}, +{len(data):#x}) is outside the segment")
        for lo, hi, other in used:
            if off < hi and lo < off + len(data):
                sys.exit(f"{a.image}: {name} overlaps {other}")
        used.append((off, off + len(data), name))
        img[off:off + len(data)] = data
    open(a.out, "wb").write(img)


if __name__ == "__main__":
    main()
