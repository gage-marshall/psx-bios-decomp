"""Patch one uopt function to return a constant, compile the pattern tests in irix4cc, classify."""
import os, sys, shutil, struct, subprocess, time
sys.path.insert(0, 'tools'); sys.path.insert(0, 'tools/sgi')
from match import load_function
import rabbitizer
ROOT = os.getcwd()
SRC = ROOT + '/ref/irix4-root'
def make_root(dst, patches):
    if os.path.exists(dst): shutil.rmtree(dst)
    os.makedirs(dst + '/usr/lib')
    for x in os.listdir(SRC):
        if x != 'usr': os.symlink(SRC + '/' + x, dst + '/' + x)
    for x in os.listdir(SRC + '/usr'):
        if x != 'lib': os.symlink(SRC + '/usr/' + x, dst + '/usr/' + x)
    for x in os.listdir(SRC + '/usr/lib'):
        if x != 'uopt': os.symlink(SRC + '/usr/lib/' + x, dst + '/usr/lib/' + x)
    d = bytearray(open(SRC + '/usr/lib/uopt', 'rb').read())
    # text section file offset: vaddr - text_start + scnptr
    from ecoff import ECOFF
    e = ECOFF(SRC + '/usr/lib/uopt')
    import struct as S
    hdr = bytes(d[:20]); nscns = S.unpack_from('>H', hdr, 2)[0]; opth = S.unpack_from('>H', hdr, 16)[0]
    for n in range(nscns):
        name, paddr, vaddr, size, scnptr = S.unpack_from('>8sIIII', d, 20 + opth + 40 * n)
        if name.startswith(b'.text'): toff = scnptr - vaddr
    for addr, words in patches:
        for j, w in enumerate(words):
            S.pack_into('>I', d, addr + toff + 4 * j, w)
    open(dst + '/usr/lib/uopt', 'wb').write(d); os.chmod(dst + '/usr/lib/uopt', 0o755)
def ret(v): return [0x03E00008, 0x24020000 | (v & 0xFFFF)]   # jr ra ; li v0,v
def compile_and_classify(root, src, out):
    env = dict(os.environ, IRIX4_ROOT=root, IRIX4_TIME='0')
    r = subprocess.run([ROOT + '/tools/irix4cc/irix4cc', 'cc', '-c', '-EL', '-O2', '-G', '0',
                        '-Wo,-do_opt_saved_regs', '-o', out, src], env=env, capture_output=True, text=True, timeout=120)
    return r.returncode, (r.stdout + r.stderr)[-200:]
if __name__ == '__main__':
    t = time.time()
    make_root('build/exp/root-kill', [])
    print(compile_and_classify(ROOT + '/build/exp/root-kill', 'tools/patterns/t.c', 'build/exp/k.o'), time.time() - t)
