#!/usr/bin/env python3
"""Convert a MIPS compilers 2.10 ECOFF object (.text only) to an ELF relocatable.

    tools/ecoff2elf.py in.o out.o

For tools that only read ELF (objdump-based diffing, decomp-permuter, decomp.me-style
scorers). It is *not* part of the matching build. The 2.10 objects have big-endian
headers and little-endian code ("MIPSEL-BE"), which binutils can't read directly.

Kept: .text, external symbols, static functions (local procs), and .text relocations.
Relocations against a section (references to statics) are resolved through the local
symbol table to the static's name, so they print as `R_MIPS_HI16 strtok_buf` rather
than `.bss+0x100`.
"""
import struct
import sys

# ECOFF reloc types -> ELF R_MIPS_*
R_MAP = {1: 1, 2: 2, 3: 4, 4: 5, 5: 6, 6: 7, 7: 8}   # REFHALF→16, REFWORD→32, JMPADDR→26, REFHI→HI16, REFLO→LO16, GPREL→GPREL16, LITERAL→LITERAL


def s16(x):
    return x - 0x10000 if x & 0x8000 else x


def cstr(d, off):
    return d[off:d.index(b"\0", off)].decode()


def read_ecoff(path):
    d = open(path, "rb").read()
    _, nscns, _, symptr, _, opthdr, _ = struct.unpack_from(">HHIIIHH", d, 0)
    secs = []
    for i in range(nscns):
        name, _, vaddr, size, scnptr, relptr, _, nreloc = struct.unpack_from(">8sIIIIIIH", d, 20 + opthdr + 40 * i)
        secs.append(dict(name=name.split(b"\0")[0].decode(), vaddr=vaddr, size=size, scnptr=scnptr,
                         relptr=relptr, nreloc=nreloc))
    text = next(s for s in secs if s["name"] == ".text")
    h = struct.unpack_from(">hh23I", d, symptr)
    isym, cb_sym, iss_max, cb_ss = h[9], h[10], h[15], h[16]
    iext, cb_ext, cb_ss_ext = h[23], h[24], h[18]
    ext = []  # (name, value, sc)
    for i in range(iext):
        iss, value, bits = struct.unpack_from(">III", d, cb_ext + 16 * i + 4)
        ext.append((cstr(d, cb_ss_ext + iss), value, (bits >> 21) & 0x1F, bits >> 26))
    local = []  # (name, value, st, sc)
    for i in range(isym):
        iss, value, bits = struct.unpack_from(">III", d, cb_sym + 12 * i)
        st, sc = bits >> 26, (bits >> 21) & 0x1F
        if st in (2, 6, 14) and iss < iss_max:  # stStatic, stProc, stStaticProc
            local.append((cstr(d, cb_ss + iss), value, st, sc))
    code = bytearray(d[text["scnptr"]:text["scnptr"] + text["size"]])
    relocs = [struct.unpack_from(">II", d, text["relptr"] + 8 * i) for i in range(text["nreloc"])]
    return code, text, secs, ext, local, relocs


def main():
    src, dst = sys.argv[1:3]
    code, text, secs, ext, local, relocs = read_ecoff(src)
    tbase = text["vaddr"]

    # symbols: name -> (value in .text or 0, defined, is_func, is_local)
    syms, order = {}, []

    def add(name, value=0, defined=False, func=False, loc=False):
        if name not in syms:
            order.append(name)
            syms[name] = [value, defined, func, loc]
        elif defined:
            syms[name] = [value, True, func, loc]

    text_locals = sorted((v, n) for n, v, st, sc in local if sc == 1 and st in (6, 14))
    for v, n in text_locals:
        add(n, v - tbase, True, True, True)
    for n, v, sc, st in ext:
        if sc == 1:
            add(n, v - tbase, True, True, False)
    data_locals = sorted((v, n) for n, v, st, sc in local if sc != 1)

    def static_at(addr):
        best = None
        for v, n in data_locals:
            if v <= addr:
                best = (v, n)
        return best

    out_rel = []
    pending_hi = []  # (offset, word index) waiting for their REFLO
    for vaddr, info in relocs:
        symndx, rtype, extern = info >> 8, (info >> 1) & 0xF, info & 1
        off = vaddr - tbase
        word, = struct.unpack_from("<I", code, off)
        if extern:
            name = ext[symndx][0]
            add(name)
            out_rel.append((off, name, R_MAP[rtype]))
            continue
        # local relocation: resolve the referenced address to a static's name
        if rtype == 4:  # REFHI: wait for the REFLO to know the full address
            pending_hi.append(off)
            continue
        if rtype == 3:  # JMPADDR to a local (static) function
            target = ((word & 0x3FFFFFF) << 2)
            name = next((n for v, n in text_locals if v - tbase == target), None)
            if name:
                struct.pack_into("<I", code, off, word & 0xFC000000)
                out_rel.append((off, name, 4))
            continue
        if rtype == 5:  # REFLO (with any pending REFHIs)
            lo = s16(word & 0xFFFF)
            for hoff in pending_hi or [None]:
                hi = (struct.unpack_from("<I", code, hoff)[0] & 0xFFFF) if hoff is not None else 0
                addr = (hi << 16) + lo
                st = static_at(addr)
                if not st:
                    continue
                name, addend = st[1], addr - st[0]
                add(name)
                if hoff is not None:
                    hw, = struct.unpack_from("<I", code, hoff)
                    struct.pack_into("<I", code, hoff, (hw & 0xFFFF0000) | ((addend + 0x8000) >> 16 & 0xFFFF))
                    out_rel.append((hoff, name, 5))
            if st:
                struct.pack_into("<I", code, off, (word & 0xFFFF0000) | (addend & 0xFFFF))
                out_rel.append((off, name, 6))
            pending_hi = []
            continue
        if rtype == 2:  # REFWORD to a local
            st = static_at(word)
            if st:
                add(st[1])
                struct.pack_into("<I", code, off, word - st[0])
                out_rel.append((off, st[1], 2))

    # ---- write ELF ----
    strtab = bytearray(b"\0")
    symtab = bytearray(16)  # null symbol
    index = {}
    shndx_text = 1
    # section symbol for .text, then locals, then globals
    symtab += struct.pack("<IIIBBH", 0, 0, 0, 3, 0, shndx_text)  # STT_SECTION
    nlocal = 2
    names_local = [n for n in order if syms[n][3]]
    names_global = [n for n in order if not syms[n][3]]
    sizes = {}
    funcs = sorted((syms[n][0], n) for n in order if syms[n][1] and syms[n][2])
    for i, (v, n) in enumerate(funcs):
        end = funcs[i + 1][0] if i + 1 < len(funcs) else len(code)
        sizes[n] = end - v
    for group in (names_local, names_global):
        for n in group:
            value, defined, func, loc = syms[n]
            index[n] = len(symtab) // 16
            name_off = len(strtab)
            strtab += n.encode() + b"\0"
            bind = 0 if loc else 1
            typ = 2 if (func and defined) else 0
            symtab += struct.pack("<IIIBBH", name_off, value if defined else 0, sizes.get(n, 0),
                                  (bind << 4) | typ, 0, shndx_text if defined else 0)
        if group is names_local:
            nlocal = len(symtab) // 16
    rel = bytearray()
    for off, name, t in out_rel:
        rel += struct.pack("<II", off, (index[name] << 8) | t)

    shstr = bytearray(b"\0")

    def sname(s):
        o = len(shstr)
        shstr.extend(s.encode() + b"\0")
        return o

    n_text, n_rel, n_sym, n_str, n_shstr = (sname(x) for x in (".text", ".rel.text", ".symtab", ".strtab", ".shstrtab"))
    body = bytearray()
    offs = {}
    for key, blob, align in (("text", code, 16), ("rel", rel, 4), ("sym", symtab, 4), ("str", strtab, 1), ("shstr", shstr, 1)):
        while (52 + len(body)) % align:
            body.append(0)
        offs[key] = 52 + len(body)
        body += blob
    while (52 + len(body)) % 4:
        body.append(0)
    shoff = 52 + len(body)
    sh = bytearray(40)
    sh += struct.pack("<10I", n_text, 1, 6, 0, offs["text"], len(code), 0, 0, 16, 0)
    sh += struct.pack("<10I", n_rel, 9, 0, 0, offs["rel"], len(rel), 3, 1, 4, 8)
    sh += struct.pack("<10I", n_sym, 2, 0, 0, offs["sym"], len(symtab), 4, nlocal, 4, 16)
    sh += struct.pack("<10I", n_str, 3, 0, 0, offs["str"], len(strtab), 0, 0, 1, 0)
    sh += struct.pack("<10I", n_shstr, 3, 0, 0, offs["shstr"], len(shstr), 0, 0, 1, 0)
    ehdr = b"\x7fELF\x01\x01\x01" + b"\0" * 9 + struct.pack("<HHIIIIIHHHHHH", 1, 8, 1, 0, 0, shoff,
                                                             0x1000, 52, 0, 0, 40, 6, 5)
    open(dst, "wb").write(ehdr + body + sh)


if __name__ == "__main__":
    main()
