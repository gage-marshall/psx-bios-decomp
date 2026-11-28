#!/usr/bin/env python3
"""Extract the shell's embedded assets (TIM images, VAB sound bank, TMD model) from BIOS ROMs.

    tools/shell/assets.py [ROM] [--out assets/shell]      # one BIOS
    tools/shell/assets.py --all [--out assets/shell]      # every BIOS in roms/, deduplicated
    tools/shell/assets.py ROM --headers src/shell/assets --symbols SYMS   # C initializers (source)
    tools/shell/assets.py ROM --font src/font            # the ROM font as assembler includes
    tools/shell/assets.py --all --headers src/shell/assets --names tools/shell/asset_names.txt
                                                         # every BIOS's assets as headers (source)

Writes <name>.tim (+ .png preview) for every TIM image, <name>.vab for the sound bank and
<name>.tmd for the 3D model. The images were C arrays compiled into the shell's objects (they
share objects with ordinary data and aren't 16-byte aligned), so these files are what the
original headers were made from.

Any BIOS works: v1.0-v3.0 keep the shell uncompressed at ROM 0x18000 (SCPH-5903 at 0x80000, the
second half of its 1 MB ROM); v4.x shells are compressed and go through unpack.py first. Names
are <kind>_<shell address>, as the shell (run at 0x80030000) sees them.

--all writes each distinct asset once, named after the first BIOS that has it (SCPH-5501 first,
so its names don't depend on the other ROMs: tim_80042f20; others tim_<model>_<address>), and
manifest.txt: for every BIOS, each asset's shell address and file. Identical shells (e.g. v2.1A
and v2.2A) are listed once with all their BIOSes.

--headers writes, for every asset that SYMS (a symbol_addrs.txt) names, DIR/<name>.h: the asset's
stored bytes as an initializer of unsigned long words. The shell's C files define the arrays and
include these (`unsigned long ptr_cursor_tim[] = {` / `#include "assets/ptr_cursor_tim.h"` / `};`),
as the originals evidently did (the assets sit mid-object, 4-aligned, in every version). The
headers are source: they live in src/shell/assets/ (data as code, so the tree builds without a
ROM); this mode makes or refreshes them.

Packed images: many TIMs store less pixel data than their header states. They are decoded by the
shell's obj_init_from_packed_image (shell/cdplayer.c), in one of two forms: 2 bits per pixel
(exactly half the stated size: each byte holds four pixels, values 0-3) or run-length coded (each
byte: pixel value in the high nibble, run length in the low nibble, 0 = 16). The stored data ends
where the next image starts. The files keep the bytes as stored; the previews are decoded (the
form is the one whose decode fits the stored bytes; which one the shell uses is a property of
the call site: its mode argument, 1 for 2bpp). Like the decoder, 2bpp reads (block length &
0xFFF3) / 2 bytes, which for some images runs a few bytes into the next one.
"""
import argparse
import hashlib
import os
import re
import struct
import sys
import zlib

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import unpack

SHELL_VRAM = 0x80030000


def shell_bytes(rom):
    """The shell as it runs at 0x80030000 (v4.x: unpacked), and where it came from."""
    if struct.unpack_from("<I", rom, 0x18000)[0] >> 16 == 0x3C04:        # v4.x: the unpacking stub
        p = unpack.find_payload(rom)
        return unpack.unpack(rom, p)[0], f"ROM {p:#x}, compressed"
    if len(rom) > 0x80000 and rom[0x80000:0x80004] != b"\xff" * 4:         # SCPH-5903 (1 MB)
        return rom[0x80000:0xCE000], "ROM 0x80000"
    return rom[0x18000:0x66000], "ROM 0x18000"


def find(sh):
    """TIMs, VABs and TMDs in a shell image: dicts with off/end (shell offsets) and details."""
    tims = []
    for m in re.finditer(rb"\x10\x00\x00\x00[\x08\x09\x00\x01\x02]\x00\x00\x00", sh):
        o = m.start()
        flags, p = sh[o + 4], o + 8
        clut = None
        if flags & 8:
            clen, cx, cy, cw, ch = struct.unpack_from("<IHHHH", sh, p)
            if clen != 12 + cw * ch * 2:
                continue
            clut = struct.unpack_from(f"<{cw}H", sh, p + 12)
            p += clen
        ilen, ix, iy, iw, ih = struct.unpack_from("<IHHHH", sh, p)
        if ilen != 12 + iw * ih * 2 or not iw or not ih:
            continue
        tims.append(dict(kind="tim", off=o, end=p + ilen, pix=p + 12, bpp=flags & 3, clut=clut, iw=iw, ih=ih,
                         xy=(ix, iy)))
    for a, b in zip(tims, tims[1:]):           # half-height headers: stored rows end at the next image
        a["end"] = min(a["end"], b["off"])
    for t in tims:
        # a raw fit that isn't followed by another image may be a 2bpp image followed by other data
        # (SCPH-5501's menu_nodisc_image: its call site passes mode 1, the menu tables follow):
        # then the would-be second half holds shell pointers (the tables' handlers and images)
        want = t["iw"] * 2 * t["ih"]
        if t["end"] - t["pix"] == want and t["bpp"] == 0:
            half = sh[t["pix"] + want // 2:t["pix"] + want]
            ptrs = sum(1 for k in range(0, len(half) - 3, 4)
                       if 0x80030000 <= struct.unpack_from("<I", half, k)[0] < 0x80200000)
            t["tables_follow"] = ptrs >= 8
    vabs = []
    for m in re.finditer(rb"pBAV", sh):
        o = m.start()
        vabs.append(dict(kind="vab", off=o, end=o + struct.unpack_from("<I", sh, o + 12)[0]))
    tmds = []
    for m in re.finditer(rb"\x41\x00\x00\x00\x00\x00\x00\x00\x01\x00\x00\x00", sh):   # id 0x41, no flags, 1 object
        o = m.start()
        # object table (offsets from the table at o + 12): vertices, n, normals, n, primitives, n, scale
        vtop, nv, ntop, nn, ptop, npr, scale = struct.unpack_from("<7I", sh, o + 12)
        end = o + 12 + max(vtop + nv * 8, ntop + nn * 8, ptop)
        if 0 < nv < 0x10000 and 0 < npr < 0x10000 and end <= len(sh):
            tmds.append(dict(kind="tmd", off=o, end=end, nv=nv, nn=nn, npr=npr))
    res = sorted(tims + vabs + tmds, key=lambda r: r["off"])
    for r in res:                               # the bytes the asset occupies (4-aligned, as a word array)
        r["stored"] = r["end"]
        if r["kind"] == "tim":
            form, used = pixels(sh, r, used=True)
            if used is not None:
                r["stored"] = min(r["end"], r["pix"] + (used + 3) // 4 * 4)
    return res


def png(path, w, h, rgb):
    raw = b"".join(b"\0" + bytes(rgb[y * w * 3:(y + 1) * w * 3]) for y in range(h))
    chunk = lambda t, d: struct.pack(">I", len(d)) + t + d + struct.pack(">I", zlib.crc32(t + d) & 0xFFFFFFFF)
    with open(path, "wb") as f:
        f.write(b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", w, h, 8, 2, 0, 0, 0))
                + chunk(b"IDAT", zlib.compress(raw, 9)) + chunk(b"IEND", b""))


def pixels(sh, t, used=False):
    """(form, 4bpp pixel bytes) of a TIM: stored as is, 2bpp-packed or run-length coded (see the
    module notes); form None if no decode fits the stored bytes. used=True: (form, number of
    stored pixel bytes) instead."""
    want, src = t["iw"] * 2 * t["ih"], sh[t["pix"]:t["end"]]
    def unpack2():                              # 2 bits per pixel: four pixels per byte. Like the decoder,
        n = struct.unpack_from("<I", sh, t["pix"] - 12)[0] & 0xFFF3    # read (block length & 0xFFF3) / 2
        out = bytearray()                       # bytes, even past the stored data (into the next image)
        for b in sh[t["pix"]:t["pix"] + n // 2]:
            out += bytes((((b & 0xC0) >> 2) | ((b & 0x30) >> 4), ((b & 0xC) << 2) | (b & 3)))
        return ("2bpp", want // 2) if used else ("2bpp", bytes(out[:want]))
    if want - 16 <= len(src) <= want and not t.get("tables_follow"):
        # raw (the next image may start a few bytes before this one's last row ends: the loader
        # reads on into it, as the 2bpp decoder does)
        return ("raw", len(src)) if used else ("raw", sh[t["pix"]:t["pix"] + want])
    if len(src) * 2 == want or t.get("tables_follow"):
        return unpack2()
    out, p = bytearray(), 0                     # run-length: value << 4 | run (0 = 16), one nibble per pixel
    nib = []
    while len(nib) < want * 2 and p < len(src):
        run = src[p] & 0xF or 16
        nib += [src[p] >> 4] * run
        p += 1
    if len(nib) != want * 2:                    # the runs must end exactly at the image's last pixel
        # (other data may follow: the stored size is to the next image). Not run-length: 2bpp if the
        # stored data holds half the pixels, give or take the decoder's over-read
        return unpack2() if len(src) * 2 >= want - 16 else (None, None)
    if used:
        return "rle", p
    for i in range(want):
        out.append(nib[2 * i] << 4 | nib[2 * i + 1])
    return "rle", bytes(out)


def preview(sh, t, path):
    if t["bpp"] != 0 or not t["clut"]:
        return False
    form, pix = pixels(sh, t)
    if form is None:
        return False
    w, rows = t["iw"] * 4, t["ih"]
    pal = [((v & 31) << 3, ((v >> 5) & 31) << 3, ((v >> 10) & 31) << 3) for v in t["clut"]]
    rgb = bytearray()
    for y in range(rows):
        for x in range(w):
            b = pix[y * t["iw"] * 2 + x // 2]
            rgb += bytes(pal[(b >> 4) if x & 1 else (b & 15)])
    png(path, w, rows, rgb)
    return True


def describe(sh, r):
    if r["kind"] == "tim":
        form = pixels(sh, r)[0]
        return (f"{r['iw'] * (4 if r['bpp'] == 0 else 2)}x{r['ih']} at vram {r['xy']}"
                + {"raw": "", "2bpp": ", 2bpp-packed", "rle": ", run-length coded"}.get(
                    form, f", {r['end'] - r['pix']:#x} bytes stored: no decode fits"))
    if r["kind"] == "vab":
        return f"{r['end'] - r['off']:#x} bytes"
    return f"{r['nv']} vertices, {r['nn']} normals, {r['npr']} primitives"


def write(sh, r, out, name):
    ext = r["kind"]
    open(os.path.join(out, f"{name}.{ext}"), "wb").write(sh[r["off"]:r["end"]])
    if ext == "tim":
        preview(sh, r, os.path.join(out, name + ".png"))


def write_headers(rom_path, out, syms_path):
    names, sizes = {}, {}
    for line in open(syms_path):
        m = re.match(r"\s*([A-Za-z_]\w*)\s*=\s*(0x[0-9A-Fa-f]+)\s*;(.*)", line)
        if m:
            names.setdefault(int(m.group(2), 16), m.group(1))
            z = re.search(r"size:(0x[0-9A-Fa-f]+)", m.group(3))
            if z:       # the stored size where the bytes can't tell (e.g. a 2bpp image whose call site
                sizes[m.group(1)] = int(z.group(1), 16)    # says so, followed by other data)
    sh, where = shell_bytes(open(rom_path, "rb").read())
    os.makedirs(out, exist_ok=True)
    for r in find(sh):
        name = names.get(SHELL_VRAM + r["off"])
        if not name:
            continue
        if name in sizes:
            r = dict(r, stored=r["off"] + sizes[name])
        text = header_text(sh, r, name, os.path.basename(rom_path))
        path = os.path.join(out, name + ".h")
        if not os.path.exists(path) or open(path).read() != text:
            open(path, "w").write(text)


FONT = (0x64000, 0x80000)           # the ROM font (read in place: Krom2RawAdd, the shell's fonts)
FONT_PIECES = (                     # src/font/font.s: which piece a BIOS uses depends on its layout
    ("font_a", 0x64000, 0x66000),   # (Japanese shells' data run past 0x64000: their font starts at 0x66000)
    ("font_b", 0x66000, 0x7FF32),
    ("font_c", 0x7FF32, 0x7FF92),   # the glyphs under the version text (only v1.0J has no text)
    ("font_d", 0x7FF92, 0x7FFA2),   # under v3.0J's longer text block
    ("font_e", 0x7FFA2, 0x80000),
)
GLYPH_ROM = "1.0j_SCPH-1000.bin"    # font_c, font_d from the one image without version text


def write_font(rom_path, out):
    """out/font_[a-e].inc: the ROM font's glyphs as assembler data, in the pieces src/font/font.s
    puts together with each BIOS's version text."""
    rom = open(rom_path, "rb").read()
    glyph_path = os.path.join(os.path.dirname(rom_path), GLYPH_ROM)
    glyphs = open(glyph_path, "rb").read()
    os.makedirs(out, exist_ok=True)
    for name, lo, hi in FONT_PIECES:
        src, path = (glyphs, glyph_path) if name in ("font_c", "font_d") else (rom, rom_path)
        lines = [f"/* ROM {lo:#x}-{hi:#x} ({os.path.basename(path)}); generated by tools/shell/assets.py --font */"]
        a = lo
        while a < hi and a % 4:                 # bytes up to word alignment, words, then bytes
            lines.append(f"\t.byte\t0x{src[a]:02X}"); a += 1
        ws = (hi - a) // 4
        for i in range(0, ws, 8):
            n = min(8, ws - i)
            lines.append("\t.word\t" + ", ".join(f"0x{struct.unpack_from('<I', src, a + 4 * (i + k))[0]:08X}" for k in range(n)))
        a += 4 * ws
        while a < hi:
            lines.append(f"\t.byte\t0x{src[a]:02X}"); a += 1
        open(os.path.join(out, name + ".inc"), "w").write("\n".join(lines) + "\n")


def header_text(sh, r, name, where):
    data = sh[r["off"]:r["stored"] + (-(r["stored"] - r["off"]) % 4)]   # to a word: as the ROM has it
    ws = struct.unpack(f"<{len(data) // 4}I", data)
    lines = [f"/* {name}: {r['kind'].upper()} {describe(sh, r)}, {len(data):#x} bytes at shell "
             f"{SHELL_VRAM + r['off']:08x} ({where}); generated by tools/shell/assets.py */"]
    lines += ["    " + " ".join(f"0x{w:08X}," for w in ws[i:i + 8]) for i in range(0, len(ws), 8)]
    return "\n".join(lines) + "\n"


def write_all_headers(out, names_path):
    """Every distinct asset of every BIOS as out/<c name>.h (the name from names_path, keyed by the
    --all stem), and out/MANIFEST.txt: each shell's assets by address."""
    names = {}
    for line in open(names_path):
        line = line.split("#")[0].split()
        if len(line) >= 2:
            names[line[0]] = line[1]
    os.makedirs(out, exist_ok=True)
    seen, shells = {}, {}
    for f in bios_list():
        sh, where = shell_bytes(open(os.path.join("roms", f), "rb").read())
        key = hashlib.md5(sh).hexdigest()
        bios = f[:-4]
        if key in shells:
            shells[key][0].append(bios)
            continue
        model = bios.split("_", 1)[1].lower().replace("-", "")
        rows = []
        for r in find(sh):
            h = hashlib.md5(sh[r["off"]:r["stored"]]).hexdigest()
            if h not in seen:
                addr = SHELL_VRAM + r["off"]
                stem = f"{r['kind']}_{addr:08x}" if f == "3.0a_SCPH-5501.bin" else f"{r['kind']}_{model}_{addr:08x}"
                if stem not in names:
                    sys.exit(f"{names_path}: no name for {stem}")
                seen[h] = names[stem]
                text = header_text(sh, r, seen[h], f)
                path = os.path.join(out, seen[h] + ".h")
                if not os.path.exists(path) or open(path).read() != text:
                    open(path, "w").write(text)
            rows.append(f"  {SHELL_VRAM + r['off']:08x}  {seen[h]:32s} {describe(sh, r)}")
        shells[key] = [[bios], rows]
    with open(os.path.join(out, "MANIFEST.txt"), "w") as m:
        m.write("# The shell assets of every BIOS: shell address, header (src/shell/assets/<name>.h), details.\n"
                "# Made by tools/shell/assets.py --all --headers src/shell/assets --names tools/shell/asset_names.txt\n")
        for bioses, rows in shells.values():
            m.write(f"\n{', '.join(bioses)}\n" + "\n".join(rows) + "\n")
    print(f"{len(seen)} headers, {len(shells)} shells -> {out}/")


def bios_list():
    """roms/*.bin with a shell, SCPH-5501 first (stable names), then by version."""
    fs = sorted(f for f in os.listdir("roms") if f.endswith(".bin") and "DTL-H2000" not in f)
    return sorted(fs, key=lambda f: (f != "3.0a_SCPH-5501.bin", f))


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("rom", nargs="?", default="roms/3.0a_SCPH-5501.bin")
    ap.add_argument("--all", action="store_true", help="every BIOS in roms/, each distinct asset once")
    ap.add_argument("--out", default="assets/shell")
    ap.add_argument("--headers", metavar="DIR", help="write DIR/<symbol>.h initializers (needs --symbols)")
    ap.add_argument("--symbols", help="symbol_addrs.txt naming the assets (shell addresses)")
    ap.add_argument("--names", help="with --all --headers: <stem> <c name> per line (tools/shell/asset_names.txt)")
    ap.add_argument("--font", metavar="DIR", help="write the ROM font as DIR/font_[a-e].inc")
    a = ap.parse_args()
    if a.headers and a.all:
        write_all_headers(a.headers, a.names)
        return
    if a.headers:
        write_headers(a.rom, a.headers, a.symbols)
        return
    if a.font:
        write_font(a.rom, a.font)
        return
    os.makedirs(a.out, exist_ok=True)
    if not a.all:
        sh, where = shell_bytes(open(a.rom, "rb").read())
        for r in find(sh):
            name = f"{r['kind']}_{SHELL_VRAM + r['off']:08x}"
            write(sh, r, a.out, name)
            print(f"{name}  {describe(sh, r)}")
        return
    names = {}                      # asset md5 -> file name
    shells = {}                     # shell md5 -> [BIOS names, lines]
    for f in bios_list():
        sh, where = shell_bytes(open(os.path.join("roms", f), "rb").read())
        key = hashlib.md5(sh).hexdigest()
        bios = f[:-4]
        if key in shells:
            shells[key][0].append(bios)
            continue
        model = bios.split("_", 1)[1].lower().replace("-", "")
        lines = []
        for r in find(sh):
            h = hashlib.md5(sh[r["off"]:r["end"]]).hexdigest()
            if h not in names:
                addr = SHELL_VRAM + r["off"]
                names[h] = f"{r['kind']}_{addr:08x}" if f == "3.0a_SCPH-5501.bin" else f"{r['kind']}_{model}_{addr:08x}"
                write(sh, r, a.out, names[h])
            lines.append(f"  {SHELL_VRAM + r['off']:08x}  {names[h]}.{r['kind']}  {describe(sh, r)}")
        shells[key] = [[bios], lines, where, len(sh)]
    with open(os.path.join(a.out, "manifest.txt"), "w") as m:
        m.write("# Shell assets of every BIOS (tools/shell/assets.py --all): shell address, file, details\n")
        for bioses, lines, where, size in shells.values():
            m.write(f"\n{', '.join(bioses)}  (shell {size:#x} bytes from {where})\n" + "\n".join(lines) + "\n")
    kinds = {}
    for n in names.values():
        k = n.split("_")[0]
        kinds[k] = kinds.get(k, 0) + 1
    print(f"{len(shells)} distinct shells, {len(names)} distinct assets ({kinds}) -> {a.out}/, manifest.txt")


if __name__ == "__main__":
    main()
