#!/usr/bin/env python3
"""Compile t.c with a toolchain/flags and classify each pattern as ROM-like or 2.10-like.

usage (from tools/patterns): NATIVE=build/bios-native ../../.venv/bin/python classify.py [cc flags]
"""
import os, subprocess, sys, struct
sys.path.insert(0, '/Users/gagemarshall/scph5501/tools')
from match import load_function
import rabbitizer
ROOT = '/Users/gagemarshall/scph5501'
native = os.path.join(ROOT, os.environ.get('NATIVE', 'build/bios-native'))
flags = sys.argv[1:] or []
env = dict(os.environ, IRIX4_ROOT=ROOT + '/ref/irix4-root', IRIX4_TIME='0', IRIX4_NATIVE=native)
OBJ = os.environ.get('OBJ')   # classify an existing object instead of compiling t.c
if OBJ:
    r = subprocess.CompletedProcess([], 0, '', '')
else:
    r = subprocess.run([native + '/usr/lib/driver', '-c', '-EL', '-O2', '-G', '0', '-Wo,-do_opt_saved_regs', *flags,
                        '-o', 't.o', 't.c'], env=env, capture_output=True, text=True)
if r.returncode:
    print('COMPILE FAIL', ' '.join(flags), r.stderr.strip()[:200]); sys.exit(1)
def dis(fn):
    code = load_function(OBJ or 't.o', fn)[0] if isinstance(load_function(OBJ or 't.o', fn), tuple) else load_function(OBJ or 't.o', fn)
    return [rabbitizer.Instruction(struct.unpack_from('<I', code, o)[0]) for o in range(0, len(code), 4)]
def names(fn): return [i.getOpcodeName() for i in dis(fn)]
res = {}
def imm(i):
    try: return i.getProcessedImmediate()
    except Exception: return None
n = names('t_cross'); res['cross'] = 'ROM' if n.count('sll') >= 3 else '210'
n = names('t_within'); res['within'] = 'ROM' if n.count('sll') + n.count('mult') + n.count('multu') <= 2 else 'x'
n = names('t_expr'); res['expr'] = 'ROM' if n.count('sll') >= 4 else '210'
n = names('t_param'); res['param'] = 'ROM' if n.count('sll') >= 2 else '210'
ins = dis('t_unroll'); res['unroll'] = 'ROM' if any(i.isBranch() for i in ins) else '210'
ins = dis('t_dead'); res['dead'] = 'ROM' if any(i.getOpcodeName() in ('addu','or') and i.rd.value == 2 for i in ins) else '210'
ins = dis('t_const'); res['const'] = 'ROM' if any(i.getOpcodeName() == 'lui' and imm(i) == 0x10 for i in ins) else '210'
ins = dis('t_p1'); res['p1'] = '210' if any(i.getOpcodeName() == 'addiu' and imm(i) == 0xFF for i in ins) else 'ROM'
print('%-40s %s' % (' '.join(flags) or '(base)', '  '.join('%s=%s' % kv for kv in res.items())))
