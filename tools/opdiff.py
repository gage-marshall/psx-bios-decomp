#!/usr/bin/env python3
"""Opcode-only diff of one function (ignores registers and immediates), to find
structural differences hidden by register-allocation noise.

    tools/opdiff.py file.c asm.s func [--cflags ...]
"""
import difflib
import subprocess
import sys

args = sys.argv[1:]
out = subprocess.run([sys.executable, "tools/check.py", *args[:2], "-d", args[2], *args[3:]],
                     capture_output=True, text=True).stdout.splitlines()
left, right = [], []
for line in out:
    body = line[2:]
    if "|" in body:
        l, r = body.split("|", 1)
    else:
        l = r = body
    l = l.split()
    r = r.split()
    # left: [offset] op args ; right: op args
    if l and l[0] not in ("~", "+", "-"):
        pass
    lo = [t for t in l if not t[0].isdigit() and not t.startswith(("+0x", "-", "$"))] if l else []
    for seq, toks in ((left, l), (right, r)):
        ops = [t for t in toks if t.isalpha() or (t.replace(".", "").isalpha())]
        if ops:
            seq.append(ops[0])
sm = difflib.SequenceMatcher(None, left, right, autojunk=False)
for tag, i1, i2, j1, j2 in sm.get_opcodes():
    if tag != "equal":
        print(f"{tag:8} rom[{i1}:{i2}] {' '.join(left[i1:i2])}  |  ours[{j1}:{j2}] {' '.join(right[j1:j2])}")
