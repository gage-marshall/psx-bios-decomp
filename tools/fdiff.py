#!/usr/bin/env python3
"""Instruction-level diff of an object's function vs the ROM (sequence-aligned).

    tools/fdiff.py <obj.o> <symbol> <rom_addr> [--rom roms/3.0a_SCPH-5501.bin]

Branch targets are shown relative to the function start so that shifts don't
cascade. Lines: '  ' same, '- ' ROM only, '+ ' object only, '~ ' changed.
"""
import argparse
import difflib
import re
import subprocess
import sys
import os

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from match import load_function  # noqa: E402

OBJDUMP = "mipsel-linux-gnu-objdump"


def disasm(code, base):
    import tempfile
    with tempfile.NamedTemporaryFile(suffix=".bin", delete=False) as f:
        f.write(code)
        path = f.name
    try:
        out = subprocess.run(
            [OBJDUMP, "-D", "-b", "binary", "-m", "mips:3000", "-EL", "-M", "reg-names=numeric",
             f"--adjust-vma={base:#x}", path],
            capture_output=True, text=True, check=True).stdout
    finally:
        os.unlink(path)
    lines = []
    for line in out.splitlines():
        m = re.match(r"\s*([0-9a-f]+):\s+[0-9a-f]{8}\s+(.*)", line)
        if not m:
            continue
        addr = int(m.group(1), 16)
        ins = re.sub(r"\s+", " ", m.group(2).strip())
        ins = re.sub(r"0x([0-9a-f]+)$",
                     lambda t: f"+{int(t.group(1), 16) - base:#x}" if int(t.group(1), 16) >= base else t.group(0),
                     ins)
        lines.append(ins)
    return lines


def main():
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("obj")
    ap.add_argument("symbol")
    ap.add_argument("rom_addr", type=lambda x: int(x, 0))
    ap.add_argument("--rom", default="roms/3.0a_SCPH-5501.bin")
    ap.add_argument("--extra", type=int, default=0, help="extra ROM words to show")
    a = ap.parse_args()
    off = a.rom_addr & 0x1FFFFFFF
    if off >= 0x1FC00000:
        off -= 0x1FC00000
    code, _ = load_function(a.obj, a.symbol)
    rom = open(a.rom, "rb").read()[off:off + len(code) + 4 * a.extra]
    A = disasm(rom, 0)
    B = disasm(code, 0)
    same = True
    for tag, i1, i2, j1, j2 in difflib.SequenceMatcher(None, A, B, autojunk=False).get_opcodes():
        if tag == "equal":
            for k in range(i1, i2):
                print(f"   {k*4:4x}  {A[k]}")
            continue
        same = False
        if tag == "replace":
            for k in range(max(i2 - i1, j2 - j1)):
                l = A[i1 + k] if i1 + k < i2 else ""
                r = B[j1 + k] if j1 + k < j2 else ""
                print(f" ~ {(i1+k)*4:4x}  {l:<34} | {r}")
        elif tag == "delete":
            for k in range(i1, i2):
                print(f" - {k*4:4x}  {A[k]}")
        elif tag == "insert":
            for k in range(j1, j2):
                print(f" +       {'':<34} | {B[k]}")
    return 0 if same else 1


if __name__ == "__main__":
    sys.exit(main())
