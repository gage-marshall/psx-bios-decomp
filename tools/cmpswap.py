#!/usr/bin/env python3
"""Greedy search: swap the operands of each simple `a == b` / `a != b` in a function.

usage: cmpswap.py <file.c> <asm.s> <function> [cflags] [--write]
Only swaps operands that are simple terms (identifiers, member/array accesses, constants),
so the source stays as readable as before.
"""
import re, subprocess, sys

args = [a for a in sys.argv[1:] if a != '--write']
write = '--write' in sys.argv
src, asm, fn = args[:3]
cflags = args[3] if len(args) > 3 else "-O2 -G 0 -Wo,-do_opt_saved_regs -signed"
s = open(src).read()
m = re.search(r'^[^\n;]*\b%s\([^\n;]*\)\n\{\n.*?^\}\n' % re.escape(fn), s, re.S | re.M)
if not m:
    sys.exit("%s: not found" % fn)
TERM = r"(?:[A-Za-z_][\w]*(?:(?:->|\.)\w+|\[[^\[\]]+\])*|'(?:\\.|[^'])'|0x[0-9A-Fa-f]+|\d+)"
CMP = re.compile(r'(?<![\w\]\)>.])(' + TERM + r')\s*(==|!=)\s*(' + TERM + r')(?![\w\[(])')

def score(text):
    open('build/exp/cmpswap.c', 'w').write(text)
    out = subprocess.run(['python3', 'tools/check.py', 'build/exp/cmpswap.c', asm, '--cflags', cflags],
                         capture_output=True, text=True).stdout
    for l in out.splitlines():
        p = l.split()
        if len(p) >= 2 and p[1].rstrip(':') == fn:
            if p[0] == 'MATCH':
                return 0
            mm = re.search(r'(\d+)/', l)
            return int(mm.group(1)) + (1000 if 'size' in l else 0)
    return 99999

body = m.group(0)
base = best = score(s)
i = 0
while True:
    sites = list(CMP.finditer(body))
    if i >= len(sites) or best == 0:
        break
    x = sites[i]
    nb = body[:x.start()] + x.group(3) + ' ' + x.group(2) + ' ' + x.group(1) + body[x.end():]
    t = s.replace(body, nb)
    sc = score(t)
    if sc < best:
        best, body, s = sc, nb, t
    i += 1
print("%s: base %d best %d" % (fn, base, best))
if write and best < base:
    open(src, 'w').write(s)
