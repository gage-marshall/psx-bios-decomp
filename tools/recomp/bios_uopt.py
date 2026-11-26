#!/usr/bin/env python3
"""Make the PSX BIOS toolchain's uopt: MIPS 2.10's uopt with later optimisations removed.

The original BIOS compiler doesn't survive. Its optimiser behaves like 2.10's uopt minus
transformations that were added later; each patch below removes one such transformation by
making the procedure that performs it return immediately. Every patch must keep the whole ROM
matching and must not lose any matched function (see docs/matching.md, "Optimiser investigation").

usage: bios_uopt.py <irix4 sysroot> <out sysroot>
Writes a sysroot whose usr/lib/uopt is patched (everything else symlinked to the original), for
tools/recomp/build.py to recompile.
"""
import hashlib, os, shutil, struct, sys

UOPT_SHA1 = "2f6c7240ac3e95431a06b90ed684c9b771cf2f88"   # IDO 4.0 (MIPS 2.10) /usr/lib/uopt

RETURN = "return"     # make the procedure return immediately
NEVER = "never"       # make a conditional branch never taken

PATCHES = [
    # (address, kind, description)
    (0x41EA68, RETURN,
     "index-stride factoring (uoptloc.p): moves an ixa's element-size multiply into a separate "
     "node so local CSE shares i*4 across statements; the BIOS uopt recomputes it per statement "
     "(func_BFC0BFF0, dev_cd_nextfile)"),
    (0x45D750, NEVER,
     "complete unrolling of short constant loops (uoptroll.p): when the trip count is a constant "
     "below twice the unroll factor, 2.10 unrolls the loop away; the BIOS uopt always uses the "
     "general unroller, which keeps the loop (func_BFC0884C, func_BFC05D04, func_BFC06038)"),
]

def patch(data):
    d = bytearray(data)
    nscns, = struct.unpack_from('>H', d, 2)
    opthdr, = struct.unpack_from('>H', d, 16)
    for n in range(nscns):
        name, _, vaddr, size, scnptr = struct.unpack_from('>8sIIII', d, 20 + opthdr + 40 * n)
        if name.rstrip(b'\0') == b'.text':
            for addr, kind, _ in PATCHES:
                assert vaddr <= addr < vaddr + size
                at = addr - vaddr + scnptr
                if kind == RETURN:
                    words = [0x03E00008, 0x00000000]             # jr $ra ; nop
                else:
                    old, = struct.unpack_from('>I', d, at)
                    assert old >> 26 in (4, 5, 6, 7, 1), 'not a conditional branch'
                    words = [0x14000000 | (old & 0xFFFF)]     # bne $0, $0, same target
                for j, w in enumerate(words):
                    struct.pack_into('>I', d, at + 4 * j, w)
            return bytes(d)
    raise ValueError('no .text section')

def main():
    src, dst = sys.argv[1:3]
    data = open(os.path.join(src, 'usr/lib/uopt'), 'rb').read()
    if hashlib.sha1(data).hexdigest() != UOPT_SHA1:
        sys.exit('unexpected usr/lib/uopt (want IDO 4.0 / MIPS 2.10)')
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
        if f != 'uopt':
            os.symlink(os.path.join(src, 'usr/lib', f), os.path.join(dst, 'usr/lib', f))
    out = os.path.join(dst, 'usr/lib/uopt')
    open(out, 'wb').write(patch(data))
    os.chmod(out, 0o755)
    for addr, kind, desc in PATCHES:
        print('patched %#x (%s): %s' % (addr, kind, desc.split(':')[0]))

if __name__ == '__main__':
    main()
