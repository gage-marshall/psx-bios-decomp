#!/bin/zsh
# usage: buildpatched.sh NAME ADDR[:VALUE] ...   -> build/mix-NAME (bios-native with patched uopt)
cd /Users/gagemarshall/scph5501
name=$1; shift
.venv/bin/python - "$name" "$@" <<'PY'
import sys; sys.path.insert(0,'build/exp')
from killexp import make_root, ret
name=sys.argv[1]; pats=[]
for a in sys.argv[2:]:
    addr,_,v=a.partition(':'); pats.append((int(addr,16), ret(int(v or '0'))))
make_root('build/exp/root-'+name, pats)
PY
.venv/bin/python tools/recomp/build.py --root build/exp/root-$name --out build/uopt-$name --gen build/recomp-$name /usr/lib/uopt >/dev/null 2>&1 || { echo build failed; exit 1; }
d=build/mix-$name; rm -rf $d; mkdir -p $d; cp -RP build/bios-native/* $d/; ln -sf $PWD/build/uopt-$name/usr/lib/uopt $d/usr/lib/uopt
echo $d
