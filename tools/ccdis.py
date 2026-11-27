#!/usr/bin/env python3
"""Compile a C file with the BIOS compiler (Sony NEWS-OS MIPS 2.11) and disassemble functions.

    tools/ccdis.py FILE.c [FUNC ...] [--cflags "-O2 -G 0 -signed"]

Prints each function's instructions (all functions if none are named). Relocated operands show
as 0 (e.g. `lui $t6, 0x0`): the linker fills those in.
"""
import argparse
import os
import struct
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "tools"))
import match  # noqa: E402
import rabbitizer  # noqa: E402


def symbols(obj):
    out = subprocess.run([os.path.join(ROOT, "build/newscc/usr/bin/nm2.11"), "-B", obj],
                         capture_output=True, text=True, env=dict(os.environ, NEWSCC_TIME="0")).stdout
    return [l.split()[2] for l in out.splitlines() if len(l.split()) == 3 and l.split()[1] in "Tt"]


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("src")
    ap.add_argument("funcs", nargs="*")
    ap.add_argument("--cflags", default="-O2 -G 0 -signed")
    a = ap.parse_args()
    obj = tempfile.mktemp(suffix=".o")
    r = subprocess.run([os.path.join(ROOT, "tools/news/cc211"), "-c", "-EL", *a.cflags.split(),
                        f"-I{ROOT}/include", "-o", obj, a.src], capture_output=True, text=True)
    if r.returncode:
        sys.exit(r.stdout + r.stderr)
    for fn in a.funcs or symbols(obj):
        code, _ = match.load_function(obj, fn)
        ws = struct.unpack(f"<{len(code) // 4}I", code)
        print(f"{fn}:")
        for i, w in enumerate(ws):
            print(f"  {i * 4:4x}  {rabbitizer.Instruction(w, vram=i * 4).disassemble()}")
    os.unlink(obj)


if __name__ == "__main__":
    main()
