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

The NON_MATCHING functions' words are source too (data as code, so the tree builds without a
ROM and anyone can pick up one function to match): src/<dir>/nonmatching/<file>/<func>.s holds
the function as SCPH-5501's ROM has it (the v2.1-v4.5 ROMs share it), <func>.<build>.s the
version of a build whose words differ (scph1000, dtlh2000, or one ROM such as scph5903).
--build-keys gives the lookup order (most specific first; the plain file comes last).
--update-nonmatching (re)writes them from --rom: into the plain file for SCPH-5501, otherwise
<func>.<key>.s unless the file it would fall back on already holds the same words.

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
    pp = re.compile(r"\n[ \t]*#[^\n]*$")   # preprocessor lines and cpp line markers
    for m in DEF.finditer(src_text):
        head = src_text[:m.start()].rstrip()
        while True:
            while pp.search(head):      # (a marker or definition for one BIOS sits in an #ifdef)
                head = head[:pp.search(head).start()].rstrip()
            if not head.endswith("*/"):
                break
            k = head.rfind("/*")
            if re.match(r"/\*[\s*]*NON_MATCHING", head[k:]):
                out.append(m.group(1))
                break
            head = head[:k].rstrip()
    return out


SYMBOLS = "symbol_addrs.txt"  # the target's symbol file (--symbols)
LISTINGS = None  # globs of the target's splat listings (--listings); default: asm/ minus other targets'


def addresses(lo=None, hi=None):
    """name -> address. A name can have two (the shell's libapi stub printf and the ROM's printf:
    tools/mkexterns.py keeps the programs apart); then the one in [lo, hi), the file being built."""
    every = {}
    for line in open(os.path.join(ROOT, SYMBOLS)):
        m = re.match(r"\s*([A-Za-z_]\w*)\s*=\s*(0x[0-9A-Fa-f]+)\s*;", line)
        if m:
            every.setdefault(m.group(1), []).append(int(m.group(2), 16))
    out = {}
    for name, a in every.items():
        inside = [x for x in a if lo is not None and lo <= x < hi]
        out[name] = inside[-1] if inside else a[-1]
    return out


def addr(name, syms):
    m = re.fullmatch(r"func_([0-9A-Fa-f]{8})", name)
    if m:
        return int(m.group(1), 16)
    if name in syms:
        return syms[name]
    sys.exit(f"splicecc: no address for {name} (add it to symbol_addrs.txt)")


HAND = re.compile(r"/\*\s*hand-written asm:\s*(\w+)")
PAD = re.compile(r"/\*\s*RDATA_PAD\s+(\d+)")


def rdata_pads(src_text):
    """{function: bytes}: a `/* RDATA_PAD n ...` comment above a definition puts n zero bytes in
    .rdata before that function's jump tables (padding the ROM has that no construct explains)."""
    out = {}
    for m in DEF.finditer(src_text):
        head = src_text[:m.start()].rstrip()
        while head.endswith("*/"):
            k = head.rfind("/*")
            p = PAD.match(head[k:])
            if p:
                out[m.group(1)] = int(p.group(1))
                break
            head = head[:k].rstrip()
    return out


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
            out.setdefault(int(m.group(2), 16), m.group(1))   # (symbol_addrs.txt names first)
    return out


try:                                    # disassembly comments, for people matching a function
    import rabbitizer
    def dis(w, a):
        return "\t# " + rabbitizer.Instruction(w, vram=a).disassemble().replace("\t", " ")
except ImportError:
    def dis(w, a):
        return ""


def nonmatching_dir(src):
    """src/<dir>/<file>.c -> src/<dir>/nonmatching/<file>"""
    d, f = os.path.split(src)
    return os.path.join(d, "nonmatching", os.path.splitext(f)[0])


ALL_FUNCS = []  # the file's NON_MATCHING functions (for case-safe file names)


def stem(name):
    """A function's file name stem: its name, except where another NON_MATCHING function of the
    same C file differs only in case (DTL-H2000 bp.c: step_cmd, Step_cmd): then a ^ marks each
    capital of the one with capitals, as case-insensitive file systems can't tell them apart."""
    if any(f != name and f.lower() == name.lower() for f in ALL_FUNCS) and name != name.lower():
        return re.sub(r"([A-Z])", r"^\1", name)
    return name


def committed_block(src, name, keys):
    """The committed block of a NON_MATCHING function: the first of <func>.<key>.s for keys in
    order, then <func>.s; (path, text) or (None, None)."""
    d = nonmatching_dir(src)
    for k in list(keys) + [None]:
        p = os.path.join(d, f"{stem(name)}.s" if k is None else f"{stem(name)}.{k}.s")
        if os.path.exists(p):
            return p, open(p).read()
    return None, None


def body_of(text):
    """A committed file without its header comment."""
    return text[text.index("\t"):] if "\t" in text else text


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
            body.append(f"\t.word\t0x{w:08X}" + dis(w, a))
        else:
            body.append(f"\t.word\t0x{w:08X}" + dis(w, a))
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


def splice(s, rom, base_vram, base_rom, end_vram, funcs, hand=(), rodata=None, src=None, keys=(), update=False,
           pads=None):
    syms = addresses(base_vram, end_vram)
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
        path, text = committed_block(src, f, keys)
        if update or text is None:
            if rom is None:
                sys.exit(f"splicecc: {f}: no {os.path.relpath(nonmatching_dir(src), ROOT)}/{stem(f)}.s "
                         f"(or a .<build>.s for {', '.join(keys)}); make it with --rom ... --update-nonmatching")
            tables = jump_tables(rom, rodata, *extent[f])
            block = rom_block(f, rom, base_vram, base_rom, *extent[f], False,
                              {w for t in tables for w in t}, fmap)
            # the draft's own jump tables went away with it (the compiler emits them inside the
            # function's block); put the ROM's tables for this function in their place
            for t in tables:
                block += "\t.rdata\n\t.align\t2\n" + "".join(f"\t.word\tL{w:08X}\n" for w in t) + "\t.text\n"
            if update:
                write_committed(src, f, keys, block, path, text)
        else:
            block = body_of(text)
        s = s[:m.start()] + block + s[m.end():]
    for f, n in (pads or {}).items():
        m = re.search(rf"(?m)^\t\.ent\t{re.escape(f)} \d+$", s)
        if not m:
            sys.exit(f"splicecc: RDATA_PAD: no function {f}")
        s = s[:m.start()] + f"\t.rdata\n\t.space\t{n}\n\t.text\n" + s[m.start():]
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


def write_committed(src, name, keys, block, path, text):
    """--update-nonmatching: keep the file the lookup finds if it holds these words; otherwise
    write the plain file (no keys: SCPH-5501) or <func>.<first key>.s."""
    if text is not None and body_of(text) == block:
        return
    d = nonmatching_dir(src)
    os.makedirs(d, exist_ok=True)
    k = keys[0] if keys else None
    own = f"{stem(name)}.s" if k is None else f"{stem(name)}.{k}.s"
    out = path if path is not None and os.path.basename(path) == own else os.path.join(d, own)
    rel = os.path.relpath(src, ROOT)
    head = (f"/*\n * {name}: NON_MATCHING in {rel}; its words as the ROM has them"
            + (f" ({k})" if k else " (SCPH-5501; also v2.1-v4.5)") + ".\n"
            " * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by\n"
            " * name, so the code around it can move; data addresses are fixed words.\n"
            " * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.\n */\n")
    open(out, "w").write(head + block)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--cc", required=True, help="compiler command (split on spaces)")
    ap.add_argument("--rom", help="the ROM: only needed to (re)make committed NON_MATCHING files")
    ap.add_argument("--build-keys", default="", help="lookup order of <func>.<key>.s files (comma-separated, "
                    "most specific first; the plain <func>.s is SCPH-5501's and comes last)")
    ap.add_argument("--update-nonmatching", action="store_true",
                    help="(re)write the committed NON_MATCHING files from --rom")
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
    # (cpp's line markers after a skipped #ifdef block would separate a marker comment from its function)
    text = re.sub(r'(?m)^# \d+ "[^"\n]*"[^\n]*\n', "", text)
    funcs, hand = marked(text), hand_written(text)
    ALL_FUNCS[:] = funcs
    funcs = [f for f in funcs if f not in a.drafts.split(",")]
    os.makedirs(os.path.join(ROOT, "build/tmp"), exist_ok=True)
    with tempfile.TemporaryDirectory(dir=os.path.join(ROOT, "build/tmp")) as tmp:
        base = os.path.splitext(os.path.basename(src))[0]
        subprocess.run(cc + ["-S"] + flags + [src], cwd=tmp, check=True)
        s = open(os.path.join(tmp, base + ".s")).read()
        rodata = tuple(int(x, 0) for x in a.rodata.split(":")) if a.rodata else None
        rom = open(a.rom, "rb").read() if a.rom else None
        keys = [k for k in a.build_keys.split(",") if k]
        s = splice(s, rom, bv, br, int(a.end, 0), funcs, hand, rodata, src, keys, a.update_nonmatching,
                   rdata_pads(text))
        sp = os.path.join(tmp, base + "_spliced.s")
        open(sp, "w").write(s)
        asflags = [x for x in flags if not x.startswith(("-I", "-D", "-U"))]
        subprocess.run(cc + ["-c"] + asflags + ["-o", os.path.abspath(a.out), sp], cwd=tmp, check=True)


if __name__ == "__main__":
    main()
