#!/usr/bin/env python3
"""Minimal read-only extractor for SGI EFS filesystems (IRIX 3-5 era CDs).

    tools/sgi/efs.py <image.iso> ls [path]        # list a directory
    tools/sgi/efs.py <image.iso> extract <outdir> # extract everything

The image may be a whole disk with an SGI volume header (the EFS partition is
found automatically) or a bare EFS partition.
"""
import os
import struct
import sys

BLK = 512
EFS_MAGICS = (0x072959, 0x07295A)
S_IFMT, S_IFDIR, S_IFREG, S_IFLNK = 0o170000, 0o040000, 0o100000, 0o120000


class EFS:
    def __init__(self, path):
        self.f = open(path, "rb")
        self.base = self._find_partition()
        sb = self._read(self.base + BLK, 92)
        (self.size, self.firstcg, self.cgfsize, self.cgisize, _sectors, _heads,
         self.ncg, _dirty, _pad, _time, magic) = struct.unpack_from(">iiihhhhhhii", sb)
        if magic not in EFS_MAGICS:
            sys.exit(f"no EFS superblock (magic {magic:#x})")
        self.inodes_per_cg = self.cgisize * (BLK // 128)

    def _read(self, off, n):
        self.f.seek(off)
        return self.f.read(n)

    def _find_partition(self):
        vh = self._read(0, 512)
        if struct.unpack_from(">I", vh)[0] != 0x0BE5A941:
            return 0
        for i in range(16):
            nblks, first, typ = struct.unpack_from(">III", vh, 312 + 12 * i)
            if nblks and typ == 5:  # EFS
                return first * BLK
        sys.exit("volume header has no EFS partition")

    def inode(self, ino):
        cg, idx = divmod(ino, self.inodes_per_cg)
        blk = self.firstcg + cg * self.cgfsize + idx // 4
        raw = self._read(self.base + blk * BLK + (idx % 4) * 128, 128)
        mode, nlink, uid, gid, size = struct.unpack_from(">HhHHi", raw)
        nex, = struct.unpack_from(">h", raw, 0x1C)
        ext = [struct.unpack_from(">II", raw, 0x20 + 8 * i) for i in range(12)]
        ext = [(a & 0xFFFFFF, b >> 24, b & 0xFFFFFF) for a, b in ext]  # (bn, len, offset)
        if nex > 12:  # indirect: direct extents point at blocks of real extents
            nind = ext[0][2]
            real = []
            for bn, ln, _ in ext[:nind]:
                data = self._read(self.base + bn * BLK, ln * BLK)
                for j in range(0, len(data), 8):
                    if len(real) == nex:
                        break
                    a, b = struct.unpack_from(">II", data, j)
                    real.append((a & 0xFFFFFF, b >> 24, b & 0xFFFFFF))
            ext = real
        else:
            ext = ext[:nex]
        return mode, size, ext

    def data(self, ino):
        mode, size, ext = self.inode(ino)
        out = bytearray()
        for bn, ln, off in sorted(ext, key=lambda e: e[2]):
            chunk = self._read(self.base + bn * BLK, ln * BLK)
            if len(out) < off * BLK:
                out.extend(b"\0" * (off * BLK - len(out)))
            out[off * BLK: off * BLK + len(chunk)] = chunk
        return mode, bytes(out[:size])

    def listdir(self, ino):
        _, d = self.data(ino)
        for b in range(0, len(d), BLK):
            blk = d[b:b + BLK]
            if struct.unpack_from(">H", blk)[0] != 0xBEEF:
                continue
            slots = blk[3]
            for s in range(slots):
                o = blk[4 + s]
                if o == 0:
                    continue
                o <<= 1
                ino_, = struct.unpack_from(">I", blk, o)
                n = blk[o + 4]
                name = blk[o + 5:o + 5 + n].decode("latin1")
                if name not in (".", ".."):
                    yield name, ino_

    def lookup(self, path):
        ino = 2
        for part in [p for p in path.split("/") if p]:
            ino = dict(self.listdir(ino))[part]
        return ino

    def walk(self, ino=2, prefix=""):
        for name, child in self.listdir(ino):
            mode = self.inode(child)[0]
            p = f"{prefix}{name}"
            yield p, child, mode
            if mode & S_IFMT == S_IFDIR:
                yield from self.walk(child, p + "/")


def main():
    if len(sys.argv) < 3:
        sys.exit(__doc__)
    fs = EFS(sys.argv[1])
    cmd = sys.argv[2]
    if cmd == "ls":
        ino = fs.lookup(sys.argv[3] if len(sys.argv) > 3 else "/")
        for name, child in sorted(fs.listdir(ino)):
            mode, size, _ = fs.inode(child)
            print(f"{mode:06o} {size:10d} {name}")
    elif cmd == "extract":
        out = sys.argv[3]
        for p, ino, mode in fs.walk():
            dst = os.path.join(out, p)
            kind = mode & S_IFMT
            if kind == S_IFDIR:
                os.makedirs(dst, exist_ok=True)
            elif kind == S_IFREG:
                os.makedirs(os.path.dirname(dst), exist_ok=True)
                with open(dst, "wb") as f:
                    f.write(fs.data(ino)[1])
            elif kind == S_IFLNK:
                os.makedirs(os.path.dirname(dst), exist_ok=True)
                if os.path.lexists(dst):
                    os.unlink(dst)
                os.symlink(fs.data(ino)[1].decode("latin1"), dst)
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main()
