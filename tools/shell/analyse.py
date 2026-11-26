#!/usr/bin/env python3
"""Compare the original token choices with longest-match search, to recover the compressor's rules."""
import sys, collections
sys.path.insert(0, __import__('os').path.dirname(__file__))
from unpack import find_payload, unpack
from tokens import tokens

def build_index(out):
    idx = collections.defaultdict(list)
    return idx

def matches(out, pos, window, maxlen, chains):
    """All (offset, length) with length>=3 at pos, searching back up to window bytes."""
    if pos + 3 > len(out): return []
    key = out[pos:pos + 3]
    res = []
    for cand in reversed(chains.get(key, [])):
        off = pos - cand
        if off > window: break
        n = 0
        while n < maxlen and pos + n < len(out) and out[cand + n] == out[pos + n]:
            n += 1
        res.append((off, n))
    return res

def main(path):
    rom = open(path, 'rb').read()
    p = find_payload(rom)
    out, _ = unpack(rom, p)
    groups, size = tokens(rom, p)
    chains = collections.defaultdict(list)
    added = 0
    def add_until(n):
        nonlocal added
        while added < n and added + 3 <= len(out):
            chains[out[added:added + 3]].append(added); added += 1
    pos = 0
    st = collections.Counter()
    for g, mode, items, _ in groups:
        window, maxlen = (0x3FFF >> mode) + 1, (0xFFFF >> (14 - mode)) + 3
        for it in items:
            add_until(pos)
            ms = matches(out, pos, window, maxlen, chains)
            best = max((n for _, n in ms), default=0)
            if it[0] == 'L':
                st['lit, no match' if best < 3 else 'lit, match %d available' % min(best, 9)] += 1
                pos += 1
            else:
                _, off, ln, _ = it
                if ln == best: st['copy = longest'] += 1
                elif ln < best: st['copy shorter than longest'] += 1
                else: st['copy LONGER than found?'] += 1
                same = sorted(o for o, n in ms if n >= ln)
                if same:
                    if off == same[0]: st['  offset = nearest'] += 1
                    elif off == same[-1]: st['  offset = farthest'] += 1
                    else: st['  offset = other'] += 1
                pos += ln
    for k, v in sorted(st.items()): print('%-32s %d' % (k, v))

if __name__ == '__main__':
    main(sys.argv[1])
