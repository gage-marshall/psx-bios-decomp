#!/usr/bin/env python3
"""Recompress a PS1 BIOS v4.x shell exactly as Sony's tool did (reconstructed from the ROMs).

Rules (recovered by comparing against every v4.x BIOS):
  - Data is coded in groups of 30 items with one 32-bit big-endian control word per group:
    the top 30 bits flag copy (1) or literal (0), MSB first; the low 2 bits pick the mode m:
    offsets 1..(0x3FFF >> m) + 1, lengths 3..(0xFFFF >> (14 - m)) + 3.
  - Within a group every item is greedy: the longest match available under the group's mode,
    the nearest one on ties; a literal only when no match of 3 or more exists.
  - Each group's mode is the one whose greedy 30-item parse covers the most input; ties go to
    mode 0, otherwise to the highest mode (i.e. try 0, 3, 2, 1 and keep the first best).
  - Matching sees the input followed by zeros (the tool's buffer was zero-filled past the end),
    so near the end a longer mode can "cover" more; the final copy is cut at the real end.
    Any padding of 4 or more zero bytes reproduces every retail ROM.
usage: pack.py <shell.bin> <out.bin>
"""
import collections, struct, sys

class Finder:
    def __init__(self, data):
        self.d, self.chains, self.added = data, collections.defaultdict(list), 0
    def longest(self, pos, window, maxlen):
        d = self.d
        while self.added < pos and self.added + 3 <= len(d):
            self.chains[d[self.added:self.added + 3]].append(self.added); self.added += 1
        if pos + 3 > len(d): return 0, 0
        best = (0, 0)
        for cand in reversed(self.chains.get(d[pos:pos + 3], [])):
            if cand >= pos: continue
            off = pos - cand
            if off > window: break
            n = 0
            while n < maxlen and pos + n < len(d) and d[cand + n] == d[pos + n]: n += 1
            if n > best[1]: best = (off, n)
        return best

def limits(m): return (0x3FFF >> m) + 1, (0xFFFF >> (14 - m)) + 3

PAD = 16

def parse(f, pos, m, size):
    window, maxlen = limits(m)
    items = []
    for _ in range(30):
        off, n = f.longest(pos, window, maxlen)
        if n >= 3: items.append((off, n)); pos += n
        else: items.append((0, 1)); pos += 1
        if pos >= size: break
    return items, pos

def pack(data):
    size = len(data)
    f = Finder(data + bytes(PAD))
    out = bytearray([size & 0xFF, size >> 8 & 0xFF, size >> 16 & 0xFF, 0])
    pos = 0
    while pos < size:
        best = None
        for m in (0, 3, 2, 1):
            items, end = parse(f, pos, m, size)
            if best is None or end > best[2]:
                best = (m, items, end)
        m, items, end = best
        shift = 14 - m
        ctrl, body = 0, bytearray()
        for k, (off, n) in enumerate(items):
            if n >= 3:
                n = min(n, size - pos)
                ctrl |= 0x80000000 >> k
                v = (n - 3) << shift | (off - 1)
                body += bytes([v >> 8, v & 0xFF])
            else:
                body.append(data[pos])
            pos += n
        out += struct.pack('>I', ctrl | m) + body
    return bytes(out)

if __name__ == '__main__':
    open(sys.argv[2], 'wb').write(pack(open(sys.argv[1], 'rb').read()))
