#!/usr/bin/env python3
"""Compare a function in a compiled ELF object against the BIOS image.

    tools/match.py <obj.o> <symbol> <rom_addr> [--rom roms/3.0a_SCPH-5501.bin]

rom_addr is either a file offset (e.g. 0x1a30) or a KSEG address
(0xBFC01A30 / 0x9FC01A30 / 0x1FC01A30). Bytes covered by relocations in the
object are masked out (they are only resolved at link time), so a match here
means "identical modulo symbol addresses". Exit status 0 on match.
"""
import argparse
import struct
import sys

R_MIPS_32, R_MIPS_26, R_MIPS_HI16, R_MIPS_LO16, R_MIPS_GPREL16 = 2, 4, 5, 6, 7
RELOC_MASK = {
    R_MIPS_32: 0xFFFFFFFF,
    R_MIPS_26: 0x03FFFFFF,
    R_MIPS_HI16: 0x0000FFFF,
    R_MIPS_LO16: 0x0000FFFF,
    R_MIPS_GPREL16: 0x0000FFFF,
}


def parse_elf(path):
    data = open(path, "rb").read()
    if data[:4] != b"\x7fELF" or data[4] != 1 or data[5] != 1:
        sys.exit(f"{path}: not a 32-bit little-endian ELF")
    shoff, = struct.unpack_from("<I", data, 0x20)
    shentsize, shnum, shstrndx = struct.unpack_from("<HHH", data, 0x2E)
    secs = []
    for i in range(shnum):
        f = struct.unpack_from("<IIIIIIIIII", data, shoff + i * shentsize)
        secs.append(dict(name=f[0], type=f[1], offset=f[4], size=f[5],
                         link=f[6], info=f[7], entsize=f[9]))
    shstr = secs[shstrndx]

    def cstr(off):
        return data[off:data.index(b"\0", off)].decode()

    for s in secs:
        s["name"] = cstr(shstr["offset"] + s["name"])
    return data, secs, cstr


# MIPS ECOFF relocation types: R_REFHALF=1, R_REFWORD=2, R_JMPADDR=3, R_REFHI=4,
# R_REFLO=5, R_GPREL=6, R_LITERAL=7
ECOFF_RELOC_MASK = {1: 0x0000FFFF, 2: 0xFFFFFFFF, 3: 0x03FFFFFF, 4: 0x0000FFFF, 5: 0x0000FFFF,
                    6: 0x0000FFFF, 7: 0x0000FFFF}


def load_function_ecoff(data, symbol):
    """MIPS ECOFF object as written by MIPS compilers 2.10 with -EL on a big-endian
    host: headers/symbols/relocs in host (big-endian) order, section contents LE. Objects
    from little-endian hosts (DEC ULTRIX/OSF/1) have little-endian headers and reversed
    bitfield layouts; both are handled."""
    E = "<" if data[:2] in (b"\x60\x01", b"\x62\x01") else ">"
    _, nscns, _, symptr, _, opthdr, _ = struct.unpack_from(E + "HHIIIHH", data, 0)
    secs = []
    for i in range(nscns):
        o = 20 + opthdr + 40 * i
        name, _, vaddr, size, scnptr, relptr, _, nreloc = struct.unpack_from(E + "8sIIIIIIH", data, o)
        secs.append(dict(name=name.split(b"\0")[0].decode(), vaddr=vaddr, size=size,
                         scnptr=scnptr, relptr=relptr, nreloc=nreloc))
    text = next(s for s in secs if s["name"] == ".text")
    hdr = struct.unpack_from(E + "hh23I", data, symptr)
    iext_max, cb_ext, cb_ss_ext = hdr[23], hdr[24], hdr[18]
    isym_max, cb_sym, cb_ss = hdr[9], hdr[10], hdr[16]
    syms = {}
    # local symbols: static functions (stStaticProc=14, stProc=6) in scText
    for i in range(isym_max):
        iss, value, bits = struct.unpack_from(E + "III", data, cb_sym + 12 * i)
        st, sc = (bits >> 26, (bits >> 21) & 0x1F) if E == ">" else (bits & 0x3F, (bits >> 6) & 0x1F)
        if sc == 1 and st in (6, 14):
            name = data[cb_ss + iss:data.index(b"\0", cb_ss + iss)].decode()
            syms[name] = value
    for i in range(iext_max):
        iss, value, bits = struct.unpack_from(E + "III", data, cb_ext + 16 * i + 4)
        sc = (bits >> 21) & 0x1F if E == ">" else (bits >> 6) & 0x1F
        if sc == 1:  # scText
            name = data[cb_ss_ext + iss:data.index(b"\0", cb_ss_ext + iss)].decode()
            syms[name] = value
    if symbol not in syms:
        sys.exit(f"symbol {symbol!r} not found; text symbols: {', '.join(sorted(syms))}")
    start = syms[symbol] - text["vaddr"]
    later = sorted(v - text["vaddr"] for v in syms.values() if v - text["vaddr"] > start)
    end = later[0] if later else text["size"]
    code = data[text["scnptr"] + start: text["scnptr"] + end]
    mask = bytearray(b"\xff" * len(code))
    for i in range(text["nreloc"]):
        vaddr, info = struct.unpack_from(E + "II", data, text["relptr"] + 8 * i)
        rtype = (info >> 1) & 0xF if E == ">" else (info >> 27) & 0xF
        off = vaddr - text["vaddr"] - start
        if 0 <= off < len(code):
            m = ECOFF_RELOC_MASK.get(rtype, 0xFFFFFFFF)
            cur, = struct.unpack_from("<I", mask, off)
            struct.pack_into("<I", mask, off, cur & ~m & 0xFFFFFFFF)
    return bytes(code), bytes(mask)


def function_relocs(path, symbol):
    """[(byte offset in the function, reloc type, external symbol name or None)] for an ECOFF
    object's function: lets callers check WHICH symbol each relocated field refers to."""
    data = open(path, "rb").read()
    E = "<" if data[:2] in (b"\x60\x01", b"\x62\x01") else ">"
    _, nscns, _, symptr, _, opthdr, _ = struct.unpack_from(E + "HHIIIHH", data, 0)
    text = None
    for i in range(nscns):
        name, _, vaddr, size, scnptr, relptr, _, nreloc = struct.unpack_from(E + "8sIIIIIIH", data, 20 + opthdr + 40 * i)
        if name.split(b"\0")[0] == b".text":
            text = dict(vaddr=vaddr, size=size, relptr=relptr, nreloc=nreloc)
    hdr = struct.unpack_from(E + "hh23I", data, symptr)
    iext_max, cb_ext, cb_ss_ext = hdr[23], hdr[24], hdr[18]
    ext, starts = [], {}
    for i in range(iext_max):
        iss, value, bits = struct.unpack_from(E + "III", data, cb_ext + 16 * i + 4)
        nm = data[cb_ss_ext + iss:data.index(b"\0", cb_ss_ext + iss)].decode()
        ext.append(nm)
        sc = (bits >> 21) & 0x1F if E == ">" else (bits >> 6) & 0x1F
        if sc == 1:
            starts[nm] = value
    code, _ = load_function(path, symbol)
    start = starts.get(symbol)
    if start is None:
        return []
    start -= text["vaddr"]
    out = []
    for i in range(text["nreloc"]):
        vaddr, info = struct.unpack_from(E + "II", data, text["relptr"] + 8 * i)
        if E == ">":
            rtype, extern, symndx = (info >> 1) & 0xF, info & 1, info >> 8
        else:
            rtype, extern, symndx = (info >> 27) & 0xF, (info >> 31) & 1, info & 0xFFFFFF
        off = vaddr - text["vaddr"] - start
        if 0 <= off < len(code):
            out.append((off, rtype, ext[symndx] if extern and symndx < len(ext) else None))
    return out


def load_function(path, symbol):
    raw = open(path, "rb").read(2)
    if raw in (b"\x01\x62", b"\x01\x60", b"\x62\x01", b"\x60\x01"):  # MIPS ECOFF, either header order
        return load_function_ecoff(open(path, "rb").read(), symbol)
    data, secs, cstr = parse_elf(path)
    symtab = next(s for s in secs if s["type"] == 2)
    strtab = secs[symtab["link"]]
    syms = []
    for off in range(symtab["offset"], symtab["offset"] + symtab["size"], 16):
        name, value, size, info, other, shndx = struct.unpack_from("<IIIBBH", data, off)
        syms.append((cstr(strtab["offset"] + name), value, size, info & 0xF, shndx))
    match = [s for s in syms if s[0] == symbol]
    if not match:
        funcs = sorted(s[0] for s in syms if s[3] == 2)
        sys.exit(f"symbol {symbol!r} not found; functions: {', '.join(funcs)}")
    _, value, size, _, shndx = match[0]
    sec = secs[shndx]
    if size == 0:  # old gcc doesn't always emit .size; run to next symbol
        later = sorted(s[1] for s in syms if s[4] == shndx and s[1] > value)
        size = (later[0] if later else sec["size"]) - value
    code = bytearray(data[sec["offset"] + value: sec["offset"] + value + size])
    mask = bytearray(b"\xff" * size)
    for rs in secs:
        if rs["type"] == 9 and rs["info"] == shndx:  # SHT_REL for this section
            for off in range(rs["offset"], rs["offset"] + rs["size"], 8):
                r_off, r_info = struct.unpack_from("<II", data, off)
                if value <= r_off < value + size:
                    m = RELOC_MASK.get(r_info & 0xFF, 0xFFFFFFFF)
                    cur, = struct.unpack_from("<I", mask, r_off - value)
                    struct.pack_into("<I", mask, r_off - value, cur & ~m & 0xFFFFFFFF)
    return bytes(code), bytes(mask)


def main():
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("obj")
    ap.add_argument("symbol")
    ap.add_argument("rom_addr", type=lambda x: int(x, 0))
    ap.add_argument("--rom", default="roms/3.0a_SCPH-5501.bin")
    a = ap.parse_args()

    off = a.rom_addr & 0x1FFFFFFF
    if off >= 0x1FC00000:
        off -= 0x1FC00000
    rom = open(a.rom, "rb").read()
    code, mask = load_function(a.obj, a.symbol)
    want = rom[off:off + len(code)]

    bad = []
    for i in range(0, len(code), 4):
        c, = struct.unpack_from("<I", code, i)
        w, = struct.unpack_from("<I", want, i) if i + 4 <= len(want) else (None,)
        m, = struct.unpack_from("<I", mask, i)
        if w is None or (c & m) != (w & m):
            bad.append((i, c, w, m))

    n = len(code) // 4
    if not bad:
        print(f"MATCH  {a.symbol}: {n} instructions at ROM+0x{off:05x}")
        return 0
    print(f"DIFF   {a.symbol}: {len(bad)}/{n} instructions differ at ROM+0x{off:05x}")
    for i, c, w, m in bad[:20]:
        ws = f"{w:08x}" if w is not None else "--------"
        print(f"  +0x{i:03x}  obj {c:08x}  rom {ws}  mask {m:08x}")
    return 1


if __name__ == "__main__":
    sys.exit(main())
