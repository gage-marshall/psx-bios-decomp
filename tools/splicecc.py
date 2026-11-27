#!/usr/bin/env python3
"""Compile a C file whose remaining non-matching functions are taken from the ROM.

    tools/splicecc.py --cc "CC..." --rom roms/3.0a_SCPH-5501.bin --base VRAM:ROMOFF --end VRAM \\
        -o out.o [cflags...] src.c

The asm-processor idea (GLOBAL_ASM/INCLUDE_ASM: build a file from C while its unfinished
functions stay the original code), done at the assembly level because the NEWS-OS toolchain
writes ECOFF objects, which asm-processor can't patch:

1. the C file is compiled with -S: cc2.11 writes the assembly that as0/as1 otherwise get
   straight from ugen, and assembling it gives the same object as -c (same section bytes,
   same relocations), so the matching functions' code is the compiler's, untouched;
2. every function whose comment block has a `/* NON_MATCHING` comment gets its .ent/.end
   block replaced by the ROM's words for that function, as `.word`s; and every
   `/* hand-written asm: NAME */` comment becomes NAME's ROM words at that place;
3. the result is assembled.

Each spliced function's C draft stays in the source and still supplies its string literals,
so the file's .rdata keeps its layout; a draft with a jump table can't be spliced this way
(the table's labels go away with the code, and the assembler reports an undefined label).

Function extents in the ROM: each function starts at its address (`func_<vram>` names, or
symbol_addrs.txt) and runs to the next function of the file, or to --end for the last one.
The words carry their absolute addresses (the file is linked at its original place).
"""
import argparse
import glob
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


SYMBOLS = "symbol_addrs.txt"  # the target's symbol file (--symbols)
LISTINGS = None  # globs of the target's splat listings (--listings); default: asm/ minus other targets'


def addresses():
    out = {}
    for line in open(os.path.join(ROOT, SYMBOLS)):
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


HAND = re.compile(r"/\*\s*hand-written asm:\s*(\w+)")


def hand_written(src_text):
    """Hand-written asm functions of a C file, in source order: each is named by a
    `/* hand-written asm: NAME ... */` comment at its place among the C definitions.
    Returns [(name, next C function defined after the comment, or None)]."""
    defs = [(m.start(), m.group(1)) for m in DEF.finditer(src_text)]
    out = []
    for m in HAND.finditer(src_text):
        nxt = next((n for p, n in defs if p > m.start()), None)
        out.append((m.group(1), nxt))
    return out


def function_addresses():
    """address -> name of every function: symbol_addrs.txt (type:func), plus the labels of the
    hand-written assembly (the splat listings under asm/: e.g. the shell's own libapi call
    stubs, whose names - printf, strcmp, ... - symbol_addrs.txt gives the ROM's addresses)."""
    out = {}
    for line in open(os.path.join(ROOT, SYMBOLS)):
        m = re.match(r"\s*([A-Za-z_]\w*)\s*=\s*(0x[0-9A-Fa-f]+)\s*;.*type:func", line)
        if m:
            out.setdefault(int(m.group(2), 16), m.group(1))
    lab = re.compile(r"^glabel (\w+)\n(?:[^\n]*\n)*?\s*/\*\s*[0-9A-Fa-f]+\s+([0-9A-Fa-f]{8})\s", re.M)
    if LISTINGS:
        files = [f for g in LISTINGS for f in glob.glob(os.path.join(ROOT, g), recursive=True)]
    else:  # the default target (SCPH-5501): asm/, except the other targets' asm/<target>/
        others = [os.path.join(ROOT, "asm", t) + os.sep for t in os.listdir(os.path.join(ROOT, "bios"))] \
            if os.path.isdir(os.path.join(ROOT, "bios")) else []
        files = [f for f in glob.glob(os.path.join(ROOT, "asm/**/*.s"), recursive=True)
                 if not any(f.startswith(o) for o in others)]
    for f in files:
        if "/data/" in f:
            continue
        for m in lab.finditer(open(f, errors="replace").read()):
            out[int(m.group(2), 16)] = m.group(1)
    return out


def rom_block(name, rom, base_vram, base_rom, lo, hi, glob, labels=(), fmap=None):
    """The ROM's words for one function, made relocatable where the ROM's code depends on its
    own position or on other functions' addresses, so it still works when the code around it
    moves (a draft of another size, a --non-matching build): `jal`/`j` to known functions by
    name, jumps to its own code and its jump-table targets (`labels`) through local labels
    L<addr>, and an adjacent lui/addiu pair that loads a function's address as `la`. Branches
    are PC-relative and data addresses are fixed, so the rest stays as .words. Assembled
    `.set noreorder`, so nothing moves."""
    fmap = fmap or {}
    data = rom[base_rom + lo - base_vram:base_rom + hi - base_vram]
    words = [int.from_bytes(data[k:k + 4], "little") for k in range(0, len(data), 4)]
    labels = {t for t in labels if lo <= t < hi}
    for k, w in enumerate(words):
        if w >> 26 == 2:
            t = ((lo + 4 * k) & 0xF0000000) | ((w & 0x3FFFFFF) << 2)
            if lo <= t < hi:
                labels.add(t)
    body, k = [], 0
    while k < len(words):
        a, w = lo + 4 * k, words[k]
        if a in labels:
            body.append(f"L{a:08X}:")
        op = w >> 26
        t = (a & 0xF0000000) | ((w & 0x3FFFFFF) << 2)
        if op == 3 and t in fmap:
            body.append(f"\tjal\t{fmap[t]}")
        elif op == 2 and lo <= t < hi:
            body.append(f"\tj\tL{t:08X}")
        elif op == 2 and t in fmap:
            body.append(f"\tj\t{fmap[t]}")
        elif (op == 0x0F and (w >> 21) & 31 == 0 and k + 1 < len(words) and lo + 4 * (k + 1) not in labels
              and words[k + 1] >> 26 == 9 and (words[k + 1] >> 21) & 31 == (w >> 16) & 31
              and (words[k + 1] >> 16) & 31 == (w >> 16) & 31):
            v = ((w & 0xFFFF) << 16) + ((words[k + 1] & 0xFFFF) ^ 0x8000) - 0x8000
            if v & 0xFFFFFFFF in fmap:
                body.append(f"\tla\t${(w >> 16) & 31}, {fmap[v & 0xFFFFFFFF]}")
                k += 2
                continue
            body.append(f"\t.word\t0x{w:08X}")
        else:
            body.append(f"\t.word\t0x{w:08X}")
        k += 1
    return ((f"\t.globl\t{name}\n" if glob else "") + f"\t.set\tnoreorder\n\t.ent\t{name} 2\n{name}:\n"
            f"\t.frame\t$sp, 0, $31\n" + "\n".join(body) + f"\n\t.end\t{name}\n\t.set\treorder\n")


def jump_tables(rom, rodata, lo, hi):
    """The ROM's jump tables for code in [lo, hi): maximal runs of words in the file's
    rodata ([vram, romoff, end]) that all point into that range."""
    if not rodata:
        return []
    rv, ro, re_ = rodata
    words = [int.from_bytes(rom[ro + k:ro + k + 4], "little") for k in range(0, re_ - rv, 4)]
    runs, cur = [], []
    for w in words:
        if lo <= w < hi and w % 4 == 0:
            cur.append(w)
        elif cur:
            runs.append(cur)
            cur = []
    if cur:
        runs.append(cur)
    return runs


def pad_rdata(s, rom, rodata):
    """Walk the file's .rdata chunks (jump tables, in order) against the ROM's rodata words:
    where the ROM has zero words before a table that the compiler output doesn't, put that
    much padding in front of it. (CD player: 8 zero bytes before func_80034DE8's table that
    no source construct found so far explains.) Each table must be followed in the ROM by
    the same number of non-zero words, or nothing is changed."""
    rv, ro, re_ = rodata
    words = [int.from_bytes(rom[ro + k:ro + k + 4], "little") for k in range(0, re_ - rv, 4)]
    chunks = list(re.finditer(r"(?m)^\t\.rdata\t?\n((?:\t\.align\t\d+\n)?)((?:[^\t\n][^\n]*:\n)?)((?:\t\.word\t[^\n]*\n)+)", s))
    p, inserts = 0, []
    for m in chunks:
        n = m.group(3).count(".word")
        z = 0
        while p < len(words) and words[p] == 0:
            p += 1
            z += 1
        if p + n > len(words) or 0 in words[p:p + n]:
            return s
        if z:
            inserts.append((m.start(2), f"\t.space\t{4 * z}\n"))
        p += n
    for k, txt in reversed(inserts):
        s = s[:k] + txt + s[k:]
    return s


def splice(s, rom, base_vram, base_rom, end_vram, funcs, hand=(), rodata=None):
    syms = addresses()
    fmap = function_addresses()
    names = re.findall(r"(?m)^\t\.ent\t(\w+) \d+$", s) + [h for h, _ in hand]
    order = sorted(names, key=lambda n: addr(n, syms))
    extent = {}
    for i, n in enumerate(order):
        lo = addr(n, syms)
        hi = addr(order[i + 1], syms) if i + 1 < len(order) else end_vram
        if not base_vram <= lo < hi <= end_vram:
            sys.exit(f"splicecc: {n}: bad extent {lo:#x}..{hi:#x}")
        extent[n] = (lo, hi)
    # (the last function's words run to --end, the object's 16-byte boundary: the linker
    # would pad to it anyway)
    for f in funcs:
        m = re.search(rf"(?m)^\t\.ent\t{re.escape(f)} \d+\n.*?^\t\.end\t{re.escape(f)}\n", s, re.S)
        if not m:
            sys.exit(f"splicecc: {f}: no .ent/.end block in the compiler output")
        tables = jump_tables(rom, rodata, *extent[f])
        block = rom_block(f, rom, base_vram, base_rom, *extent[f], False,
                          {w for t in tables for w in t}, fmap)
        # the draft's own jump tables went away with it (the compiler emits them inside the
        # function's block); put the ROM's tables for this function in their place
        for t in tables:
            block += "\t.rdata\n\t.align\t2\n" + "".join(f"\t.word\tL{w:08X}\n" for w in t) + "\t.text\n"
        s = s[:m.start()] + block + s[m.end():]
    if rodata:
        s = pad_rdata(s, rom, rodata)
    for h, nxt in hand:
        block = "\t.text\n\t.align\t2\n" + rom_block(h, rom, base_vram, base_rom, *extent[h], True, (), fmap)
        if nxt is None:
            s = s + block
            continue
        m = re.search(rf"(?m)^\t\.ent\t{re.escape(nxt)} \d+$", s)
        k = s.rfind("\t.text\t\n", 0, m.start())
        k = k if k >= 0 else m.start()
        s = s[:k] + block + s[k:]
    return s


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--cc", required=True, help="compiler command (split on spaces)")
    ap.add_argument("--rom", required=True)
    ap.add_argument("--base", required=True, help="VRAM:ROMOFFSET of the file's first byte")
    ap.add_argument("--end", required=True, help="VRAM just past the file's code")
    ap.add_argument("--rodata", help="VRAM:ROMOFFSET:ENDVRAM of the file's rodata (its jump tables)")
    ap.add_argument("--drafts", default="", help="NON_MATCHING functions to compile from their C draft "
                    "anyway (comma-separated; for testing a draft in an otherwise exact build)")
    ap.add_argument("--symbols", default="symbol_addrs.txt", help="the target's symbol file")
    ap.add_argument("--listings", help="comma-separated globs of the target's splat listings "
                    "(default: asm/, minus other targets' asm/<target>/)")
    ap.add_argument("-o", dest="out", required=True)
    a, rest = ap.parse_known_args()
    global SYMBOLS, LISTINGS
    SYMBOLS, LISTINGS = a.symbols, (a.listings.split(",") if a.listings else None)
    src = os.path.abspath(rest[-1])
    flags = [f"-I{os.path.abspath(x[2:])}" if x.startswith("-I") else x for x in rest[:-1]]
    cc = [os.path.abspath(x) if "/" in x and os.path.exists(x) else x for x in a.cc.split()]
    bv, br = (int(x, 0) for x in a.base.split(":"))
    # markers are read from the preprocessed source (comments kept), so a NON_MATCHING or
    # hand-written comment inside an #ifdef only counts for the BIOS that compiles that code
    cppflags = [x for x in flags if x.startswith(("-I", "-D", "-U"))]
    text = subprocess.run(cc + ["-E", "-C"] + cppflags + [src], check=True,
                          capture_output=True, text=True).stdout
    funcs, hand = marked(text), hand_written(text)
    funcs = [f for f in funcs if f not in a.drafts.split(",")]
    os.makedirs(os.path.join(ROOT, "build/tmp"), exist_ok=True)
    with tempfile.TemporaryDirectory(dir=os.path.join(ROOT, "build/tmp")) as tmp:
        base = os.path.splitext(os.path.basename(src))[0]
        subprocess.run(cc + ["-S"] + flags + [src], cwd=tmp, check=True)
        s = open(os.path.join(tmp, base + ".s")).read()
        rodata = tuple(int(x, 0) for x in a.rodata.split(":")) if a.rodata else None
        s = splice(s, open(a.rom, "rb").read(), bv, br, int(a.end, 0), funcs, hand, rodata)
        sp = os.path.join(tmp, base + "_spliced.s")
        open(sp, "w").write(s)
        asflags = [x for x in flags if not x.startswith(("-I", "-D", "-U"))]
        subprocess.run(cc + ["-c"] + asflags + ["-o", os.path.abspath(a.out), sp], cwd=tmp, check=True)


if __name__ == "__main__":
    main()
