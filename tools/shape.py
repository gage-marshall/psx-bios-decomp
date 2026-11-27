#!/usr/bin/env python3
"""For each non-matching function in the WIP files: ROM instructions left unaligned when registers
and immediates are ignored (opcode-shape residue). Small residue = register/frame/offset-only diff."""
import sys, re, os, glob, subprocess, difflib
sys.path.insert(0, 'tools')
import check
from fdiff import disasm
from match import load_function
rom = open('roms/3.0a_SCPH-5501.bin', 'rb').read()
def norm(x):
    x = re.sub(r'\$\d+', 'R', x); x = re.sub(r'[-+]?0x[0-9a-f]+|[-+]?\b\d+\b', 'N', x); return x
files = sys.argv[1:] or glob.glob('wip/*/*.c')
for f in sorted(files):
    asm = re.search(r'asm/[a-z]+/text_[0-9a-f]+\.s', open(f).read()).group(0)
    flags = os.environ.get("SHAPE_FLAGS") or ("-O2 -G 0 -Wo,-do_opt_saved_regs" + ("" if f.endswith("cdrom.c") else " -signed"))
    obj = 'build/check/shape_' + os.path.basename(f)[:-2] + '.o'
    if os.path.exists(obj): os.unlink(obj)
    if not check.compile_c(f, obj, flags): print(f, 'compile failed'); continue
    for name, off, size in check.asm_functions(asm):
        try: code, mask = load_function(obj, name)
        except SystemExit: continue
        if check.compare(code, mask, off) == 0 and len(code) <= size: continue
        R = [norm(x) for x in disasm(rom[off:off+size], 0)]
        O = [norm(x) for x in disasm(code, 0)]
        while R and R[-1].startswith('nop'): R.pop()
        while O and O[-1].startswith('nop'): O.pop()
        sm = difflib.SequenceMatcher(None, R, O, autojunk=False)
        m = sum(b.size for b in sm.get_matching_blocks())
        print(f"{os.path.basename(f):10} {name:24} rom {len(R):4} ours {len(O):4} shape-residue {len(R)-m:4} extra {len(O)-m:3}")
