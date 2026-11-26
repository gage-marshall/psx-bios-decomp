#!/usr/bin/env python3
"""Classify the functions still in asm/ as compiled (to decompile) or hand-written.

Hand-written: any splat 'handwritten instruction' marker (cop0, rfe, syscall, addi, ...),
the 16-byte A0/B0/C0 call stubs, or code using $k0/$k1.
"""
import glob
import re
import sys

def funcs(path):
    cur, out = None, []
    for line in open(path):
        m = re.match(r"^glabel (\S+)", line)
        if m:
            cur = [m.group(1), []]
            out.append(cur)
        elif cur is not None and re.match(r"^\s+/\*", line):
            cur[1].append(line)
    return out

tot = {"compiled": 0, "hand": 0}
ninstr = {"compiled": 0, "hand": 0}
for seg in sys.argv[1:] or ["rom", "kernel"]:
    for f in sorted(glob.glob(f"asm/{seg}/*.s")):
        for name, body in funcs(f):
            text = "".join(body)
            stub = len(body) <= 4 and re.search(r"addiu\s+\$t2, \$zero, 0x[ABC]0", text)
            hand = "handwritten" in text or stub or re.search(r"\$k[01]", text)
            k = "hand" if hand else "compiled"
            tot[k] += 1
            ninstr[k] += len(body)
            if k == "compiled":
                print(f"{f.split('/')[-1]:16} {name:28} {len(body)}")
print(tot, ninstr, file=sys.stderr)
