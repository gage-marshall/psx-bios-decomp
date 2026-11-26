#!/usr/bin/env python3
"""Minimal read-only 4.3BSD FFS reader (big-endian MIPS RISC/os disks, e.g. bitsavers RISCos_5.01.iso).

    ffs.py <image> <partition byte offset> ls <path>
    ffs.py <image> <partition byte offset> get <path> <out>
    ffs.py <image> <partition byte offset> find <name-substring>
"""
import struct
import sys


class FFS:
    def __init__(self, path, base):
        self.f = open(path, "rb")
        self.base = base
        sb = self.rd(8192, 1376)
        (self.sblkno, self.cblkno, self.iblkno, self.dblkno, self.cgoffset, self.cgmask) = struct.unpack_from(">6i", sb, 8)
        self.size, self.dsize, self.ncg, self.bsize, self.fsize, self.frag = struct.unpack_from(">6i", sb, 36)
        self.ipg, self.fpg = struct.unpack_from(">ii", sb, 184)
        (magic,) = struct.unpack_from(">i", sb, 1372)
        assert magic == 0x011954, hex(magic)
        self.inopb = self.bsize // 128

    def rd(self, off, n):
        self.f.seek(self.base + off)
        return self.f.read(n)

    def cgbase(self, c):
        return self.fpg * c

    def cgstart(self, c):
        return self.cgbase(c) + self.cgoffset * (c & ~self.cgmask)

    def inode(self, ino):
        c = ino // self.ipg
        frag = self.cgstart(c) + self.iblkno + ((ino % self.ipg) // self.inopb) * self.frag
        off = frag * self.fsize + (ino % self.inopb) * 128
        d = self.rd(off, 128)
        mode, nlink = struct.unpack_from(">Hh", d, 0)
        (size,) = struct.unpack_from(">q", d, 8)
        db = struct.unpack_from(">12i", d, 40)
        ib = struct.unpack_from(">3i", d, 88)
        return mode, size, db, ib

    def blocks(self, db, ib, size):
        nblk = (size + self.bsize - 1) // self.bsize
        out = list(db[:min(nblk, 12)])
        nptr = self.bsize // 4
        def indir(b, level):
            if not b:
                return []
            ptrs = struct.unpack(f">{nptr}i", self.rd(b * self.fsize, self.bsize))
            if level == 0:
                return list(ptrs)
            r = []
            for p in ptrs:
                r += indir(p, level - 1)
            return r
        for lvl in range(3):
            if len(out) >= nblk:
                break
            out += indir(ib[lvl], lvl)
        return out[:nblk]

    def data(self, ino):
        mode, size, db, ib = self.inode(ino)
        if (mode & 0o170000) == 0o120000 and size < 60 and db[0] == 0:
            return b""
        buf = b"".join(self.rd(b * self.fsize, self.bsize) if b else b"\0" * self.bsize
                       for b in self.blocks(db, ib, size))
        return buf[:size]

    def listdir(self, ino):
        d = self.data(ino)
        o, out = 0, []
        while o + 8 <= len(d):
            i, reclen, namlen = struct.unpack_from(">IHH", d, o)
            if reclen == 0:
                break
            if i:
                out.append((d[o + 8:o + 8 + namlen].decode("latin1"), i))
            o += reclen
        return out

    def lookup(self, path):
        ino = 2
        for part in [p for p in path.split("/") if p]:
            ino = dict(self.listdir(ino))[part]
        return ino

    def walk(self, ino=2, prefix=""):
        for name, i in self.listdir(ino):
            if name in (".", ".."):
                continue
            mode = self.inode(i)[0]
            yield prefix + "/" + name, i, mode
            if (mode & 0o170000) == 0o040000:
                yield from self.walk(i, prefix + "/" + name)


def main():
    img, base, cmd = sys.argv[1], int(sys.argv[2], 0), sys.argv[3]
    fs = FFS(img, base)
    if cmd == "ls":
        for n, i in fs.listdir(fs.lookup(sys.argv[4])):
            print(n)
    elif cmd == "get":
        open(sys.argv[5], "wb").write(fs.data(fs.lookup(sys.argv[4])))
    elif cmd == "find":
        for p, i, m in fs.walk():
            if sys.argv[4] in p:
                print(oct(m), p)


if __name__ == "__main__":
    main()
