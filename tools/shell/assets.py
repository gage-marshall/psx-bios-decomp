#!/usr/bin/env python3
"""Extract the shell's embedded assets (TIM images, VAB sound bank) from a BIOS ROM.

    tools/shell/assets.py [ROM] [--out assets/shell]

Writes <name>.tim (+ .png preview) for every TIM image and <name>.vab for the sound bank.
The images were C arrays compiled into the shell's objects (they share objects with ordinary
data and aren't 16-byte aligned), so these files are what the original headers were made from.

Quirk: some TIM headers state twice the height that is stored; the next image starts where the
stored rows end. The files keep the header as is; the previews show the stored rows.
"""
import argparse
import os
import re
import struct
import zlib

SHELL = (0x18000, 0x64000)          # uncompressed shell (v1.0-v3.0 layout)
VRAM = lambda off: 0x80030000 + off - 0x18000


def find(rom):
    lo, hi = SHELL
    tims = []
    for m in re.finditer(rb"\x10\x00\x00\x00[\x08\x09\x00\x01\x02]\x00\x00\x00", rom[lo:hi]):
        o = lo + m.start()
        flags, p = rom[o + 4], o + 8
        clut = None
        if flags & 8:
            clen, cx, cy, cw, ch = struct.unpack_from("<IHHHH", rom, p)
            if clen != 12 + cw * ch * 2:
                continue
            clut = struct.unpack_from(f"<{cw}H", rom, p + 12)
            p += clen
        ilen, ix, iy, iw, ih = struct.unpack_from("<IHHHH", rom, p)
        if ilen != 12 + iw * ih * 2 or not iw or not ih:
            continue
        tims.append(dict(off=o, end=p + ilen, pix=p + 12, bpp=flags & 3, clut=clut, iw=iw, ih=ih, xy=(ix, iy)))
    for a, b in zip(tims, tims[1:]):           # half-height headers: stored rows end at the next image
        a["end"] = min(a["end"], b["off"])
    vab = []
    for m in re.finditer(rb"pBAV", rom[lo:hi]):
        o = lo + m.start()
        vab.append(dict(off=o, end=o + struct.unpack_from("<I", rom, o + 12)[0]))
    return tims, vab


def png(path, w, h, rgb):
    raw = b"".join(b"\0" + bytes(rgb[y * w * 3:(y + 1) * w * 3]) for y in range(h))
    chunk = lambda t, d: struct.pack(">I", len(d)) + t + d + struct.pack(">I", zlib.crc32(t + d) & 0xFFFFFFFF)
    with open(path, "wb") as f:
        f.write(b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", w, h, 8, 2, 0, 0, 0))
                + chunk(b"IDAT", zlib.compress(raw, 9)) + chunk(b"IEND", b""))


def preview(rom, t, path):
    if t["bpp"] != 0 or not t["clut"]:
        return False
    rows = min(t["ih"], (t["end"] - t["pix"]) // (t["iw"] * 2))
    w = t["iw"] * 4
    pal = [((v & 31) << 3, ((v >> 5) & 31) << 3, ((v >> 10) & 31) << 3) for v in t["clut"]]
    rgb = bytearray()
    for y in range(rows):
        for x in range(w):
            b = rom[t["pix"] + y * t["iw"] * 2 + x // 2]
            rgb += bytes(pal[(b >> 4) if x & 1 else (b & 15)])
    png(path, w, rows, rgb)
    return True


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("rom", nargs="?", default="roms/3.0a_SCPH-5501.bin")
    ap.add_argument("--out", default="assets/shell")
    a = ap.parse_args()
    rom = open(a.rom, "rb").read()
    os.makedirs(a.out, exist_ok=True)
    tims, vabs = find(rom)
    for t in tims:
        name = f"tim_{VRAM(t['off']):08x}"
        open(os.path.join(a.out, name + ".tim"), "wb").write(rom[t["off"]:t["end"]])
        ok = preview(rom, t, os.path.join(a.out, name + ".png"))
        rows = (t["end"] - t["pix"]) // (t["iw"] * 2)
        print(f"{name}  {t['iw'] * (4 if t['bpp'] == 0 else 2)}x{rows}"
              + (f" (header says {t['ih']})" if rows != t["ih"] else "") + ("" if ok else "  [no preview]"))
    for v in vabs:
        name = f"vab_{VRAM(v['off']):08x}"
        open(os.path.join(a.out, name + ".vab"), "wb").write(rom[v["off"]:v["end"]])
        print(f"{name}  {v['end'] - v['off']:#x} bytes")


if __name__ == "__main__":
    main()
