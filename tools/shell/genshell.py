#!/usr/bin/env python3
"""Lay out another shell from SCPH-5501's: each piece shifted by its file's offset.

    tools/xmap.py <bios> --segments shell --detail > detail.txt
    tools/xmap.py <bios> --segments shell --data > data.txt
    tools/shell/genshell.py detail.txt data.txt pieces.txt <shell id> [<ROM start of the shell>]

Code pieces shift by their first matched function's offset (or the whole-file match), data pieces by
xmap --data's unique match; a piece with neither takes the previous shift. Check the output: the
first piece must start at the shell's ROM start (0x18000; SCPH-5903: 0x80000), call stubs may need sorting (link order = address order), and a
piece whose file has no such section in this shell must be dropped (see docs/shell-porting.md)."""
import re, sys, yaml
detail, data, out, sid = sys.argv[1:5]
rom_start = int(sys.argv[5], 16) if len(sys.argv) > 5 else 0x18000
cfg = yaml.safe_load(open('scph5501.yaml'))
sh = [s for s in cfg['segments'] if isinstance(s, dict) and s['name'] == 'shell'][0]
subs = [(x[0], x[1], x[2]) if isinstance(x, list) else (x['start'], x['type'], x['name']) for x in sh['subsegments']]
V = lambda a: a - 0x80030000 + rom_start
# code shifts: per file, from the first found function (5501 address -> target address)
shift = {}; cur = None
for l in open(detail):
    m = re.match(r'^(shell/\S+)\s+\d+/\d+\s+(yes|all, moved)?\s*(0x[0-9a-f]+)?', l)
    if m:
        cur = m.group(1)
        if m.group(3) and cur not in shift:
            pass
        continue
    m = re.match(r'^\s+(\w+)\s+0x([0-9a-f]+) -> 0x([0-9a-f]+)', l)
    if m and cur and cur not in shift:
        shift[cur] = int(m.group(3), 16) - int(m.group(2), 16) + rom_start - 0x18000
# whole-file matches: the "at" column vs the 5501 file start
starts = {n: st for st, k, n in subs if k in ('c', 'asm')}
for l in open(detail):
    m = re.match(r'^(shell/\S+)\s+\d+/\d+\s+yes\s+(0x[0-9a-f]+)', l)
    if m and m.group(1) in starts:
        shift.setdefault(m.group(1), V(int(m.group(2), 16)) - starts[m.group(1)])
# data shifts
dshift = {}
for l in open(data):
    m = re.match(r'^shell\s+(\S+)\s+(\S+)\s+5501 (0x[0-9a-f]+) \+\s*0x[0-9a-f]+\s+target (0x[0-9a-f]+)$', l)
    if m:
        dshift[(m.group(1), m.group(2))] = int(m.group(4), 16) - int(m.group(3), 16)
rows = []; last = 0
for st, k, n in subs:
    if k in ('c', 'asm'):
        d = shift.get(n, last)
    else:
        d = dshift.get((k, n), last)
    last = d
    rows.append([st + d, k, n, st, d])
lines = []
for t, k, n, st, d in rows:
    lines.append(f"    - [0x{t:X}, {k}, {n}]" + (f"   # 5501 0x{st:X} {'+' if d >= 0 else '-'}0x{abs(d):X}" if d else ""))
open(out, 'w').write('\n'.join(lines) + '\n')
print(len(rows), 'pieces;', sum(1 for r in rows if r[4] == 0), 'unshifted')
