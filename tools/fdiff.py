#!/usr/bin/env python3
"""Side-by-side disassembly diff of two shell functions (addresses as the shell runs at 0x80030000).

    tools/fdiff.py ROM_A ADDR_A ROM_B ADDR_B LENGTH      (hex addresses and length)
"""
import sys, struct, difflib, rabbitizer
def dis(rom, a, n):
    b = open(rom, 'rb').read(); o = a - 0x80030000 + (0x80000 if '5903' in rom else 0x18000)
    out = []
    for i in range(0, n, 4):
        w = struct.unpack_from('<I', b, o + i)[0]
        t = rabbitizer.Instruction(w, vram=a + i).disassemble()
        out.append(' '.join(t.split()))
    return out
A = dis(sys.argv[1], int(sys.argv[2], 16), int(sys.argv[5], 16)); B = dis(sys.argv[3], int(sys.argv[4], 16), int(sys.argv[5], 16))
norm = lambda s: __import__('re').sub(r'0x[0-9A-Fa-f]+|func_\w+|\. \+ 4 \+ \(.*?\)', 'X', s)
sm = difflib.SequenceMatcher(None, [norm(x) for x in A], [norm(x) for x in B], autojunk=False)
for op, i1, i2, j1, j2 in sm.get_opcodes():
    if op == 'equal': continue
    print(f"--- {op} A[{i1}:{i2}] B[{j1}:{j2}]")
    for x in A[i1:i2]: print('  - ' + x)
    for x in B[j1:j2]: print('  + ' + x)
