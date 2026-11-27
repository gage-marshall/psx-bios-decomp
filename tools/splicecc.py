#!/usr/bin/env python3
"""Compile a C file whose remaining non-matching functions are taken from the ROM.

    tools/splicecc.py --cc "CC..." --rom roms/SCPH-5501.BIN --base VRAM:ROMOFF --end VRAM \\
        -o out.o [cflags...] src.c

The asm-processor idea (GLOBAL_ASM/INCLUDE_ASM: build a file from C while its unfinished
functions stay the original code), done at the assembly level because the NEWS-OS toolchain
writes ECOFF objects, which asm-processor can't patch:

1. the C file is compiled with -S: cc2.11 writes the assembly that as0/as1 otherwise get
   straight from ugen, and assembling it gives the same object as -c (same section bytes,
   same relocations), so the matching functions' code is the compiler's, untouched;
2. every function whose definition is directly preceded by a `/* NON_MATCHING` comment gets
   its .ent/.end block replaced by the ROM's words for that function, as `.word`s;
3. the result is assembled.

Each spliced function's C draft stays in the source and still supplies its string literals,
so the file's .rdata keeps its layout; a draft with a jump table can't be spliced this way
(the table's labels go away with the code, and the assembler reports an undefined label).

Function extents in the ROM: each function starts at its address (`func_<vram>` names, or
symbol_addrs.txt) and runs to the next function of the file, or to --end for the last one.
The words carry their absolute addresses (the file is linked at its original place).
"""
import argparse
import os
import re
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DEF = re.compile(r"(?m)^(?!extern|static|typedef)[A-Za-z][^\n;=]*?\b(\w+)\([^;\n]*\)[ \t]*\n(?:[ \t]+[^\n]*;\n)*\{")


def marked(src_text):
    """Functions whose comment block (the comments directly above the definition) has a
    /* NON_MATCHING ... */ comment."""
    out = []
    for m in DEF.finditer(src_text):
        head = src_text[:m.start()].rstrip()
        while head.endswith("*/"):
            k = head.rfind("/*")
            if re.match(r"/\*[\s*]*NON_MATCHING", head[k:]):
                out.append(m.group(1))
                break
            head = head[:k].rstrip()
    return out


def addresses():
    out = {}
    for line in open(os.path.join(ROOT, "symbol_addrs.txt")):
        m = re.match(r"\s*([A-Za-z_]\w*)\s*=\s*(0x[0-9A-Fa-f]+)\s*;", line)
        if m:
            out[m.group(1)] = int(m.group(2), 16)
    return out


def addr(name, syms):
    m = re.fullmatch(r"func_([0-9A-Fa-f]{8})", name)
    if m:
        return int(m.group(1), 16)
    if name in syms:
        return syms[name]
    sys.exit(f"splicecc: no address for {name} (add it to symbol_addrs.txt)")


def splice(s, rom, base_vram, base_rom, end_vram, funcs):
    order = re.findall(r"(?m)^\t\.ent\t(\w+) \d+$", s)
    syms = addresses()
    for f in funcs:
        if f not in order:
            sys.exit(f"splicecc: {f}: no .ent/.end block in the compiler output")
        i = order.index(f)
        lo = addr(f, syms)
        hi = addr(order[i + 1], syms) if i + 1 < len(order) else end_vram
        if not base_vram <= lo < hi <= end_vram:
            sys.exit(f"splicecc: {f}: bad extent {lo:#x}..{hi:#x}")
        data = rom[base_rom + lo - base_vram:base_rom + hi - base_vram]
        words = [int.from_bytes(data[k:k + 4], "little") for k in range(0, len(data), 4)]
        # (the last function's words run to --end, the object's 16-byte boundary: the linker
        # would pad to it anyway)
        body = "".join(f"\t.word\t0x{w:08X}\n" for w in words)
        m = re.search(rf"(?m)^\t\.ent\t{re.escape(f)} \d+\n.*?^\t\.end\t{re.escape(f)}\n", s, re.S)
        s = s[:m.start()] + f"\t.ent\t{f} 2\n{f}:\n\t.frame\t$sp, 0, $31\n{body}\t.end\t{f}\n" + s[m.end():]
    return s


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--cc", required=True, help="compiler command (split on spaces)")
    ap.add_argument("--rom", required=True)
    ap.add_argument("--base", required=True, help="VRAM:ROMOFFSET of the file's first byte")
    ap.add_argument("--end", required=True, help="VRAM just past the file's code")
    ap.add_argument("-o", dest="out", required=True)
    a, rest = ap.parse_known_args()
    src = os.path.abspath(rest[-1])
    flags = [f"-I{os.path.abspath(x[2:])}" if x.startswith("-I") else x for x in rest[:-1]]
    cc = [os.path.abspath(x) if "/" in x and os.path.exists(x) else x for x in a.cc.split()]
    bv, br = (int(x, 0) for x in a.base.split(":"))
    funcs = marked(open(src).read())
    os.makedirs(os.path.join(ROOT, "build/tmp"), exist_ok=True)
    with tempfile.TemporaryDirectory(dir=os.path.join(ROOT, "build/tmp")) as tmp:
        base = os.path.splitext(os.path.basename(src))[0]
        subprocess.run(cc + ["-S"] + flags + [src], cwd=tmp, check=True)
        s = open(os.path.join(tmp, base + ".s")).read()
        s = splice(s, open(a.rom, "rb").read(), bv, br, int(a.end, 0), funcs)
        sp = os.path.join(tmp, base + "_spliced.s")
        open(sp, "w").write(s)
        asflags = [x for x in flags if not x.startswith(("-I", "-D", "-U"))]
        subprocess.run(cc + ["-c"] + asflags + ["-o", os.path.abspath(a.out), sp], cwd=tmp, check=True)


if __name__ == "__main__":
    main()
