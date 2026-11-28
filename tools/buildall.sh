#!/bin/sh
# Configure and build every BIOS target; print ninja's own verdict for each (".bin: OK").
# Usage: tools/buildall.sh [target ...]   (default: all of configure.py's TARGETS)
cd "$(dirname "$0")/.." || exit 1
targets="$*"
[ -n "$targets" ] || targets=$(.venv/bin/python -c 'import configure; print(" ".join(configure.TARGETS))')
fail=0
for b in $targets; do
    if [ "$b" = scph5501 ]; then ./configure.py >/dev/null 2>&1; nf=build.ninja
    else ./configure.py --bios "$b" >/dev/null 2>&1; nf=build/$b/build.ninja; fi
    r=$(ninja -f "$nf" 2>&1 | grep -E '\.bin: (OK|FAILED)|rror' | tail -1)
    case "$r" in *": OK") ;; *) fail=1 ;; esac
    echo "$b: ${r:-no verdict (up to date? see ninja -f $nf)}"
done
exit $fail
