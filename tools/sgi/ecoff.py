"""MIPS ECOFF executable reader (IRIX 4 / MIPS compilers 2.x), no dependencies.

Used by tools/irix4cc (emulator) and tools/recomp (static recompiler).
"""
import struct


class ECOFF:
    """A big-endian MIPS ECOFF executable: entry point, loadable sections and the
    static shared libraries it needs (from its `.lib` section)."""

    def __init__(self, path):
        d = open(path, "rb").read()
        # big-endian (IRIX, NEWS-OS, RISC/os) or little-endian (DEC ULTRIX/OSF/1) ECOFF
        self.E = E = "<" if d[:2] in (b"\x60\x01", b"\x62\x01") else ">"
        magic, nscns, _, _, _, opthdr, _ = struct.unpack_from(E + "HHIIIHH", d, 0)
        if magic not in (0x160, 0x162):
            raise ValueError(f"{path}: not a big-endian MIPS ECOFF (magic {magic:#x})")
        (_, _, self.tsize, self.dsize, self.bsize, self.entry, self.text_start,
         self.data_start, self.bss_start) = struct.unpack_from(E + "HHIIIIIII", d, 20)
        self.gp, = struct.unpack_from(E + "I", d, 20 + 52)
        self.sections, self.libs = [], []  # sections: (name, vaddr, size, data); data b"" for bss
        o = 20 + opthdr
        for i in range(nscns):
            name, _, vaddr, size, scnptr = struct.unpack_from(E + "8sIIII", d, o + 40 * i)
            name = name.split(b"\0")[0].decode()
            if name == ".lib":
                self.libs = self._parse_lib(d[scnptr:scnptr + size])
                continue
            bss = name in (".bss", ".sbss")
            data = b"" if bss else d[scnptr:scnptr + size]
            self.sections.append((name, vaddr, size, data))
        self.end = max(v + s for _, v, s, _ in self.sections)
        self._raw = d

    @staticmethod
    def _parse_lib(blob):
        libs, o = [], 0
        while o + 8 <= len(blob):
            words, off = struct.unpack_from(">II", blob, o)
            if words == 0:
                break
            name = blob[o + off * 4: o + words * 4].split(b"\0")[0].decode()
            libs.append(name)
            o += words * 4
        return libs

    def text_symbols(self):
        """{address: name} for external text symbols (scText); empty if stripped."""
        d = self._raw
        symptr, = struct.unpack_from(">I", d, 8)
        if not symptr:
            return {}
        h = struct.unpack_from(">hh23I", d, symptr)
        if h[0] != 0x7009:  # HDRR magic
            return {}
        iext, cb_ext, cb_ss_ext = h[23], h[24], h[18]
        out = {}
        for i in range(iext):
            iss, value, bits = struct.unpack_from(">III", d, cb_ext + 16 * i + 4)
            if ((bits >> 21) & 0x1F) == 1:
                out[value] = d[cb_ss_ext + iss:d.index(b"\0", cb_ss_ext + iss)].decode()
        return out
