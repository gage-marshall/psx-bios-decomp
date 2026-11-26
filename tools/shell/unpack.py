#!/usr/bin/env python3
"""Unpack the compressed shell of PS1 BIOS v4.x ROMs.

The ROM boot code copies 0x67FF0 bytes from 0xBFC18000 to 0x80030000 and jumps there. In the
v4.x BIOSes that region starts with a small hand-written stub: it copies the payload (which
follows the stub) up to 0x80190000 and jumps to a decompressor at the payload's end. This is a
reimplementation of that decompressor (SCPH-9001: stub 0x18000, decompressor 0x48CF0):

  header : 24-bit little-endian decompressed size, then 1 pad byte
  stream : 32-bit big-endian control words; the top 30 bits are item flags (MSB first),
           the low 2 bits select the copy format (offset mask 0x3FFF >> m, length shift 14 - m)
  item   : flag 0 -> one literal byte
           flag 1 -> 16-bit big-endian pair p: offset = (p & mask) + 1, length = (p >> shift) + 3

usage: unpack.py <rom.bin> [out.bin]
"""
import struct, sys

def find_payload(rom):
    """Parse the stub at 0x18000: lui/addiu give the payload address (0x8003xxxx)."""
    w = struct.unpack_from('<6I', rom, 0x18000)
    if w[0] >> 16 != 0x3C04:          # lui $a0, ...
        raise ValueError('no shell stub at 0x18000 (uncompressed shell?)')
    src = ((w[0] & 0xFFFF) << 16) + (w[1] & 0xFFFF if (w[1] & 0x8000) == 0 else (w[1] & 0xFFFF) - 0x10000)
    return 0x18000 + (src - 0x80030000)

def unpack(data, pos=0):
    size = data[pos] | data[pos + 1] << 8 | data[pos + 2] << 16
    pos += 4
    out = bytearray()
    while True:
        ctrl, = struct.unpack_from('>I', data, pos); pos += 4
        mode = ctrl & 3
        shift, mask = 14 - mode, 0x3FFF >> mode
        for _ in range(30):
            if ctrl & 0x80000000:
                p = data[pos] << 8 | data[pos + 1]; pos += 2
                src = len(out) - ((p & mask) + 1)
                for _ in range((p >> shift) + 3):
                    out.append(out[src]); src += 1
            else:
                out.append(data[pos]); pos += 1
            if len(out) >= size:
                return bytes(out[:size]), pos
            ctrl = (ctrl << 1) & 0xFFFFFFFF

if __name__ == '__main__':
    rom = open(sys.argv[1], 'rb').read()
    p = find_payload(rom)
    shell, end = unpack(rom, p)
    print('payload at ROM %05X, %d bytes packed -> %d unpacked' % (p, end - p, len(shell)))
    if len(sys.argv) > 2:
        open(sys.argv[2], 'wb').write(shell)
