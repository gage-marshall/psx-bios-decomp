#!/usr/bin/env python3
"""Try every ordering of a function's local declarations (one per line, split on commas).

usage: declperm.py <file.c> <asm.s> <function> [cflags]
Prints the best result; writes the winning body to build/wip/declperm_<fn>.c.
Only reorders declarations, so the source stays as readable as before.
"""
import itertools, re, subprocess, sys, os

src, asm, fn = sys.argv[1:4]
cflags = sys.argv[4] if len(sys.argv) > 4 else "-O2 -G 0 -Wo,-do_opt_saved_regs -signed"
s = open(src).read()
m = re.search(r'^[^\n;]*\b%s\([^\n;]*\)\n\{\n(.*?)^\}\n' % re.escape(fn), s, re.S | re.M)
if not m:
    sys.exit("function not found")
body = m.group(1)
lines = body.split('\n')
decl_end = 0
while decl_end < len(lines) and lines[decl_end].strip() and re.match(
        r'\s+(register |volatile |static |unsigned |signed |const |struct \w+ |union \w+ )*\w+[\s\*]+\w', lines[decl_end]) and lines[decl_end].rstrip().endswith(';') and '=' not in lines[decl_end] and '(' not in lines[decl_end]:
    decl_end += 1
decls = []
for l in lines[:decl_end]:
    mm = re.match(r'(\s+)((?:register |volatile |unsigned |signed |const )*(?:struct \w+|union \w+|\w+))\s+(.*);(.*)$', l)
    if not mm:
        sys.exit("can't parse: " + l)
    ind, typ, names, cmt = mm.groups()
    for n in names.split(','):
        decls.append('%s%s %s;' % (ind, typ, n.strip()))
if len(decls) > 6:
    # too many names: permute whole declaration lines instead
    decls = [l for l in lines[:decl_end]]
if len(decls) < 2 or len(decls) > 7:
    sys.exit("%d declarations; nothing to do" % len(decls))
rest = '\n'.join(lines[decl_end:])

def score(order):
    nb = '\n'.join(order) + '\n' + rest
    t = s[:m.start(1)] + nb + s[m.end(1):]
    open('build/exp/declperm.c', 'w').write(t)
    out = subprocess.run(['python3', 'tools/check.py', 'build/exp/declperm.c', asm, '--cflags', cflags],
                         capture_output=True, text=True).stdout
    for l in out.splitlines():
        p = l.split()
        if len(p) >= 2 and p[1].rstrip(':') == fn:
            if p[0] == 'MATCH':
                return 0, t
            mm = re.search(r'(\d+)/(\d+)', l)
            return int(mm.group(1)) + (1000 if 'size' in l else 0), t
    return 99999, t

best = None
for order in itertools.permutations(decls):
    sc, t = score(order)
    if best is None or sc < best[0]:
        best = (sc, t, order)
        if sc == 0:
            break
base = score(decls)[0]
print("%s: base %d best %d" % (fn, base, best[0]))
if best[0] < base:
    open('build/wip/declperm_%s.c' % fn, 'w').write(best[1])
