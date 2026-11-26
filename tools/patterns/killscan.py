import os, subprocess, sys
sys.path.insert(0, 'build/exp')
from killexp import make_root, ret, compile_and_classify, ROOT
funcs = [int(x, 16) for x in sys.argv[1:]]
for f in funcs:
    for v in (0, 1):
        make_root('build/exp/root-kill', [(f, ret(v))])
        try:
            rc, msg = compile_and_classify(ROOT + '/build/exp/root-kill', 'tools/patterns/t.c', 'build/exp/k.o')
        except subprocess.TimeoutExpired:
            print('%08x ret%d  TIMEOUT' % (f, v)); continue
        if rc:
            print('%08x ret%d  FAIL %s' % (f, v, msg.strip().splitlines()[-1][:80] if msg.strip() else '')); continue
        out = subprocess.run([ROOT + '/.venv/bin/python', 'classify.py'], cwd='tools/patterns',
                             env=dict(os.environ, OBJ=ROOT + '/build/exp/k.o'), capture_output=True, text=True).stdout
        print('%08x ret%d  %s' % (f, v, out.split(None, 1)[1].strip() if out else '?'))
