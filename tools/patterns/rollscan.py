import os, subprocess, sys, struct
sys.path.insert(0, 'build/exp'); sys.path.insert(0, 'tools')
from killexp import make_root, ret, compile_and_classify, ROOT
from match import load_function
import rabbitizer
def shape():
    c = load_function('build/exp/k.o', 't_unroll2'); c = c[0] if isinstance(c, tuple) else c
    ins = [rabbitizer.Instruction(struct.unpack_from('<I', c, o)[0]) for o in range(0, len(c), 4)]
    br = sum(1 for i in ins if i.isBranch())
    step4 = any(i.getOpcodeName() == 'addiu' and i.getProcessedImmediate() == 4 and i.rs.value == i.rt.value for i in ins)
    mem = any(i.getOpcodeName() in ('lw', 'sw') and i.rs.value == 29 for i in ins)
    kind = 'ROM (step 4, loop kept)' if br and step4 and not mem else '2.10 (full unroll)' if not br else 'other'
    return kind, br, len(ins)
for a in sys.argv[1:]:
    f = int(a, 16)
    for v in (0, 1):
        make_root('build/exp/root-kill', [(f, ret(v))])
        try:
            rc, msg = compile_and_classify(ROOT + '/build/exp/root-kill', 'build/exp/unroll2.c', 'build/exp/k.o')
        except subprocess.TimeoutExpired:
            continue
        if rc: continue
        s = shape()
        if not s[0].startswith('2.10'): print('%08x ret%d  %s  (branches %d, %d instructions)' % (f, v, *s))
