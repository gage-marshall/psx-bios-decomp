"""Flip each conditional branch in an address range; report patches giving the ROM loop shape."""
import os, subprocess, sys, struct
sys.path.insert(0, 'build/exp'); sys.path.insert(0, 'tools'); sys.path.insert(0, 'tools/sgi')
from killexp import make_root, compile_and_classify, ROOT
from match import load_function
from ecoff import ECOFF
import rabbitizer
e = ECOFF('ref/irix4-root/usr/lib/uopt')
tv, ts, td = [(v, s, d) for n, v, s, d in e.sections if n.startswith('.text')][0]
W = lambda a: struct.unpack_from('>I', td, a - tv)[0]
LO, HI = int(sys.argv[1], 16), int(sys.argv[2], 16)
SRC, FN = sys.argv[3], sys.argv[4]
def shape():
    c = load_function('build/exp/k.o', FN); c = c[0] if isinstance(c, tuple) else c
    ins = [rabbitizer.Instruction(struct.unpack_from('<I', c, o)[0]) for o in range(0, len(c), 4)]
    br = any(i.isBranch() for i in ins)
    step4 = any(i.getOpcodeName() == 'addiu' and i.getProcessedImmediate() == 4 and i.rs.value == i.rt.value for i in ins)
    mem = any(i.getOpcodeName() in ('lw', 'sw') and i.rs.value == 29 for i in ins)
    return br and step4 and not mem, ' | '.join(i.disassemble().replace('  ', ' ') for i in ins)
for a in range(LO, HI, 4):
    i = rabbitizer.Instruction(W(a), a)
    if not i.isBranch() or i.getOpcodeName() in ('b', 'bal', 'j', 'jal'):
        continue
    if i.getOpcodeName() == 'beq' and (W(a) >> 16) & 0x3FF == 0:
        continue
    off = W(a) & 0xFFFF
    for label, word in (('always', 0x10000000 | off), ('never', 0x14000000 | off)):   # beq $0,$0 / bne $0,$0
        make_root('build/exp/root-kill', [(a, [word])])
        try:
            rc, _ = compile_and_classify(ROOT + '/build/exp/root-kill', SRC, 'build/exp/k.o')
        except subprocess.TimeoutExpired:
            continue
        if rc: continue
        ok, txt = shape()
        if ok: print('%08x %-6s %s\n    %s' % (a, label, i.disassemble(), txt))
