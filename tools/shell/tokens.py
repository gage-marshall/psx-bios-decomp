#!/usr/bin/env python3
"""Decode a v4.x shell stream into groups of tokens, for reverse-engineering the compressor."""
import struct, sys
sys.path.insert(0, __import__('os').path.dirname(__file__))
from unpack import find_payload

def tokens(data, pos):
    """Yield (group_index, mode, items) where items are ('L', byte) or ('C', offset, length, raw16)."""
    size = data[pos] | data[pos + 1] << 8 | data[pos + 2] << 16
    pos += 4
    outlen, g = 0, 0
    groups = []
    while outlen < size:
        ctrl, = struct.unpack_from('>I', data, pos); pos += 4
        mode = ctrl & 3
        shift, mask = 14 - mode, 0x3FFF >> mode
        items = []
        for _ in range(30):
            if ctrl & 0x80000000:
                p = data[pos] << 8 | data[pos + 1]; pos += 2
                items.append(('C', (p & mask) + 1, (p >> shift) + 3, p))
                outlen += (p >> shift) + 3
            else:
                items.append(('L', data[pos])); pos += 1
                outlen += 1
            if outlen >= size:
                break
            ctrl = (ctrl << 1) & 0xFFFFFFFF
        groups.append((g, mode, items, ctrl))
        g += 1
    return groups, size

if __name__ == '__main__':
    rom = open(sys.argv[1], 'rb').read()
    groups, size = tokens(rom, find_payload(rom))
    import collections
    modes = collections.Counter(m for _, m, _, _ in groups)
    nl = sum(1 for _, _, it, _ in groups for x in it if x[0] == 'L')
    nc = sum(1 for _, _, it, _ in groups for x in it if x[0] == 'C')
    print('groups %d  modes %s  literals %d  copies %d' % (len(groups), dict(sorted(modes.items())), nl, nc))
    for m in range(4):
        sh, mk = 14 - m, 0x3FFF >> m
        print('  mode %d: offsets 1..%d, lengths 3..%d' % (m, mk + 1, (0xFFFF >> sh) + 3))
