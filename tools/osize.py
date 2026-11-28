#!/usr/bin/env python3
"""Each object's .text size against its slot in the layout: tools/osize.py <bios> <segment>"""
import struct, sys, yaml, os
bios, seg = sys.argv[1], sys.argv[2]
import os.path
cfg = yaml.safe_load(open(f'bios/{bios}/splat.yaml' if os.path.exists(f'bios/{bios}/splat.yaml') else f'build/{bios}/splat.yaml'))
segs = cfg['segments']
for i, s in enumerate(segs):
    if isinstance(s, dict) and s['name'] == seg:
        subs = s['subsegments']; end = segs[i+1]['start'] if isinstance(segs[i+1], dict) else segs[i+1][0]
import subprocess
def secs(path):
    out = {}
    r = subprocess.run(['build/newscc/usr/bin/size2.11', '-A', path], capture_output=True, text=True, env=dict(os.environ, NEWSCC_TIME='0')).stdout
    for l in r.splitlines():
        p = l.split()
        if len(p) >= 2 and p[0].startswith('.'): out[p[0]] = int(p[1])
    return out
starts = [x[0] if isinstance(x, list) else x['start'] for x in subs] + [end]
for x, nx in zip(subs, starts[1:]):
    st, kind, name = (x[0], x[1], x[2]) if isinstance(x, list) else (x['start'], x['type'], x['name'])
    if kind not in ('c', 'asm'): continue
    o = f'build/{bios}/obj/{name}.o'
    if not os.path.exists(o): print(f'{st:#07x} {name:40s} (no object)'); continue
    t = secs(o).get('.text', 0)
    flag = '' if t == nx - st else f'   <-- expected {nx-st:#x}'
    print(f'{st:#07x} {name:40s} text {t:#6x}{flag}')
