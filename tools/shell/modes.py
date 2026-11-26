#!/usr/bin/env python3
"""Recover the per-group mode choice: simulate the greedy parse of each group under all 4 modes."""
import sys, collections
sys.path.insert(0, __import__('os').path.dirname(__file__))
from unpack import find_payload, unpack
from tokens import tokens

class Finder:
    def __init__(self, out):
        self.out, self.chains, self.added = out, collections.defaultdict(list), 0
    def longest(self, pos, window, maxlen):
        out = self.out
        while self.added < pos and self.added + 3 <= len(out):
            self.chains[out[self.added:self.added + 3]].append(self.added); self.added += 1
        if pos + 3 > len(out): return 0, 0
        best = (0, 0)
        for cand in reversed(self.chains.get(out[pos:pos + 3], [])):
            if cand >= pos: continue
            off = pos - cand
            if off > window: break
            n = 0
            while n < maxlen and pos + n < len(out) and out[cand + n] == out[pos + n]: n += 1
            if n > best[1]: best = (off, n)
        return best

def simulate(f, pos, mode, size):
    window, maxlen = (0x3FFF >> mode) + 1, (0xFFFF >> (14 - mode)) + 3
    start, nbytes_packed = pos, 0
    for _ in range(30):
        off, n = f.longest(pos, window, maxlen)
        if n >= 3: pos += n; nbytes_packed += 2
        else: pos += 1; nbytes_packed += 1
        if pos >= size: break
    return pos - start, nbytes_packed

def main(path):
    rom = open(path, 'rb').read()
    p = find_payload(rom)
    out, _ = unpack(rom, p)
    groups, size = tokens(rom, p)
    f = Finder(out)
    pos = 0
    st = collections.Counter(); bad = []
    for g, mode, items, _ in groups:
        cover = [simulate(f, pos, m, size) for m in range(4)]
        best = max(c[0] for c in cover)
        winners = [m for m in range(4) if cover[m][0] == best]
        if mode in winners:
            st['actual mode covers most'] += 1
            if len(winners) > 1:
                st['  tie: chose ' + ('lowest' if mode == winners[0] else 'highest' if mode == winners[-1] else 'middle')] += 1
        else:
            st['actual mode NOT the max cover'] += 1
            if len(bad) < 8: bad.append((g, mode, cover))
        pos += sum(1 if it[0] == 'L' else it[2] for it in items)
    for k, v in sorted(st.items()): print('%-32s %d' % (k, v))
    for b in bad: print('  group %d mode %d covers %s' % b)

if __name__ == '__main__':
    main(sys.argv[1])
