#!/usr/bin/env python3
"""Make the PSX BIOS toolchain's as1: MIPS 2.10's as1 with the BIOS assembler's div/rem expansion.

Every unsigned divide in the ROM and kernel (all 7 `break 7` sites) reads

    divu  $0, rs, rt ; mflo/mfhi rd ; bnez rt, 1f ; nop ; break 7 ; 1:

2.10's as1 (and 4.0.1's and 3.10's) expands the `divu rd, rs, rt` macro with the move last:

    divu  $0, rs, rt ; bnez rt, 1f ; nop ; break 7 ; 1: mflo/mfhi rd

The expansion routine (as1, 0x412E58) emits the divide (0x413144), then the zero check (S1,
0x413180), then the move (S2, the mflo/mfhi emitter). The patch reorders it to divide, move,
check: S2 is rewritten compactly at 0x413348 and entered straight after the divide, then
continues to the check; after the check, control skips to the routine's tail (S3, 0x4133B4).
Stack slot 0x84 (a scratch word of this routine) tells S2's two callers apart: zero when the
check is still to come, the old pointer when a redundant divide left only the move to emit.
Dropped on the way: the hi/lo hazard nops emitted before the move under a flag the BIOS build
never sets. Like bios_uopt.py, it must keep the whole ROM matching and lose no matched function.

usage: bios_as1.py <irix4 sysroot> <out sysroot>
"""
import hashlib, os, shutil, struct, sys

AS1_SHA1 = "ef8df19d6d01257e9654fd732a0c5fb4bf87379c"   # IDO 4.0 (MIPS 2.10) /usr/lib/as1

S1, S2, S3 = 0x413180, 0x413348, 0x4133B4


def b(at, target, base=0x10000000):
    return base | (((target - at - 4) >> 2) & 0xFFFF)


def edits(get):
    """[(address, word)] for the patch; `get` reads an original word."""
    keep_br = lambda at, target: (get(at) & 0xFFFF0000) | (((target - at - 4) >> 2) & 0xFFFF)
    e = [
        (0x413130, keep_br(0x413130, S2)),   # redundant divide, only the move to emit: -> S2
        (0x413154, keep_br(0x413154, S2)),   # divide emitted, rd != $0: -> S2 first
        (0x413158, 0xAFA00084),              #   delay slot: sw $0, 0x84($sp) (check still to come)
        (0x413270, keep_br(0x413270, S3)),   # after the unsigned check: move already emitted
        (0x413340, b(0x413340, S3)),         # after the signed overflow check: likewise
        (0x413344, 0),
    ]
    body = [
        0x97B900A2,   # lhu   t9, 0xA2(sp)       the macro's opcode
        0x3C01C000,   # lui   at, 0xC000
        0x2728FFE0,   # addiu t0, t9, -0x20
        0x2D090020,   # sltiu t1, t0, 0x20
        0x00095023,   # negu  t2, t1
        0x01415824,   # and   t3, t2, at
        0x010B6004,   # sllv  t4, t3, t0         < 0 for div/divu (quotient), >= 0 for rem/remu
        0x0180682A,   # slt   t5, t4, zero
        0x000D6840,   # sll   t5, t5, 1
        0x25A4000C,   # addiu a0, t5, 0xC        0xE mflo, 0xC mfhi
        0x93A500A7,   # lbu   a1, 0xA7(sp)       rd
        0x0C000000 | (0x40A9DC >> 2),   # jal emit
        0x24060040,   # addiu a2, zero, 0x40
        0x8FA90084,   # lw    t1, 0x84(sp)
        0x00000000,   # nop
        b(S2 + 60, S3, 0x15200000),     # bnez t1, S3   (redundant divide: done)
        0x00000000,   # nop
        b(S2 + 68, S1),                 # b S1          (emit the zero check)
        0x93A8008F,   # lbu   t0, 0x8F(sp)       what S1 expects in t0
    ]
    e += [(S2 + 4 * i, w) for i, w in enumerate(body)]
    e += [(a, 0) for a in range(S2 + 4 * len(body), S3, 4)]
    return e


def patch(data):
    d = bytearray(data)
    nscns, = struct.unpack_from('>H', d, 2)
    opthdr, = struct.unpack_from('>H', d, 16)
    for n in range(nscns):
        name, _, vaddr, size, scnptr = struct.unpack_from('>8sIIII', d, 20 + opthdr + 40 * n)
        if name.rstrip(b'\0') == b'.text':
            get = lambda a: struct.unpack_from('>I', data, a - vaddr + scnptr)[0]
            for a, w in edits(get):
                struct.pack_into('>I', d, a - vaddr + scnptr, w)
            return bytes(d)
    raise ValueError('no .text section')


def main():
    src, dst = sys.argv[1:3]
    data = open(os.path.join(src, 'usr/lib/as1'), 'rb').read()
    if hashlib.sha1(data).hexdigest() != AS1_SHA1:
        sys.exit('unexpected usr/lib/as1 (want IDO 4.0 / MIPS 2.10)')
    if os.path.exists(dst):
        shutil.rmtree(dst)
    os.makedirs(os.path.join(dst, 'usr/lib'))
    src = os.path.abspath(src)
    for top in os.listdir(src):
        if top != 'usr':
            os.symlink(os.path.join(src, top), os.path.join(dst, top))
    for sub in os.listdir(os.path.join(src, 'usr')):
        if sub != 'lib':
            os.symlink(os.path.join(src, 'usr', sub), os.path.join(dst, 'usr', sub))
    for f in os.listdir(os.path.join(src, 'usr/lib')):
        if f != 'as1':
            os.symlink(os.path.join(src, 'usr/lib', f), os.path.join(dst, 'usr/lib', f))
    out = os.path.join(dst, 'usr/lib/as1')
    open(out, 'wb').write(patch(data))
    os.chmod(out, 0o755)
    print('patched as1: div/rem result move before the divide-by-zero check')


if __name__ == '__main__':
    main()
