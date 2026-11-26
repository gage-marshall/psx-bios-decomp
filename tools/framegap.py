#!/usr/bin/env python3
"""For a function, try a dead `int unused[2];` after each local declaration line; report the best.

usage: framegap.py <file.c> <asm.s> <function> [cflags] [--write]
"""
import re, subprocess, sys

args = [a for a in sys.argv[1:] if a != '--write']
write = '--write' in sys.argv
src, asm, fn = args[:3]
cflags = args[3] if len(args) > 3 else "-O2 -G 0 -Wo,-do_opt_saved_regs -signed"
s = open(src).read()
m = re.search(r'^[^\n;]*\b%s\([^\n;]*\)\n\{\n(.*?)^\}\n' % re.escape(fn), s, re.S | re.M)
if not m:
    sys.exit("%s: not found" % fn)
lines = m.group(1).split('\n')
n = 0
while n < len(lines) and lines[n].strip() and lines[n].rstrip().endswith(';') and '(' not in lines[n].split('=')[0] \
        and re.match(r'\s+(register |volatile |static |unsigned |signed |const |struct \w+ |union \w+ )*\w+[\s\*]+\w', lines[n]):
    n += 1

def score(text):
    open('build/exp/framegap.c', 'w').write(text)
    out = subprocess.run(['python3', 'tools/check.py', 'build/exp/framegap.c', asm, '--cflags', cflags],
                         capture_output=True, text=True).stdout
    for l in out.splitlines():
        p = l.split()
        if len(p) >= 2 and p[1].rstrip(':') == fn:
            if p[0] == 'MATCH':
                return 0
            mm = re.search(r'(\d+)/', l)
            return int(mm.group(1)) + (1000 if 'size' in l else 0)
    return 99999

base = score(s)
best = (base, None)
for i in range(1, n + 1):
    nl = lines[:i] + ['    int unused[2];'] + lines[i:]
    t = s[:m.start(1)] + '\n'.join(nl) + s[m.end(1):]
    sc = score(t)
    if sc < best[0]:
        best = (sc, t)
print("%s: base %d best %d" % (fn, base, best[0]))
if write and best[1] is not None:
    open(src, 'w').write(best[1])
