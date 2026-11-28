#!/usr/bin/env python3
"""Fingerprint the compiler that built a little-endian MIPS I binary (PlayStation era).

    tools/fingerprint.py FILE [--base 0xADDR] [--offset N] [--size N] [-v]

FILE may be a PS1 BIOS ROM (core and shell are scanned separately), a PS-X EXE, an ECOFF/ELF
object (its .text), or raw code (give --base, and --offset/--size for a region).

Signals (see docs/codegen-patterns.md):
  divides   checked div/divu with mflo hoisted above the zero check: only MIPS 2.11's as1 does
            this (2.10, 2.0 and GCC always put the checks first). Any => MIPS 2.11 (strong).
  temps     which $t registers ALU results go to: the MIPS compilers' code generator starts
            temporaries at $t6/$t7/$t8/$t9 (r14, r15, r24, r25); GCC starts at $t0/$t1.
  moves     register moves as `addu rd,rs,$zero` (MIPS 2.x, GCC) or `or rd,rs,$zero` (MIPS 3.x,
            and some Psy-Q ASPSX versions).
  j local   `j` to a place inside its own function: SN's ASPSX writes branches so; the MIPS
            assembler uses `b`. Checked before moves (=> GCC/ASPSX, strong).
  li        small positive constants: MIPS as encodes `li` as addiu, the GNU assembler and Psy-Q's
            ASPSX as ori. Each one is a near-unambiguous vote (strong).
  ret       `jr $ra` delay slots left empty vs filled: MIPS as fills them when it can.
  fp        functions setting up $fp (`addu $fp,$sp,$zero`): common in GCC code, rare in MIPS cc.
  pad16     functions that end with zero words up to a 16-byte boundary: the MIPS linker pads
            each object's .text to 16 (object boundaries become visible).
"""
import argparse
import collections
import struct
import sys

DIV, DIVU, MFLO, MFHI, BREAK = 0x1A, 0x1B, 0x12, 0x10, 0x0D
MIPS_TEMPS = {14, 15, 24, 25}            # $t6 $t7 $t8 $t9: ugen's first temporaries
T_REGS = set(range(8, 16)) | {24, 25}     # $t0-$t9 (GCC starts at $t0)


def load(path, a):
    data = open(path, "rb").read()
    regions = []
    if data[:8] == b"PS-X EXE":
        pc, gp, taddr, tsize = struct.unpack_from("<4I", data, 0x10)
        regions.append(("exe text", data[0x800:0x800 + tsize], taddr))
    elif data[:4] == b"\x7fELF":
        sys.exit("ELF: extract .text first (or pass raw code with --base)")
    elif data[:2] in (b"\x62\x01", b"\x01\x62", b"\x60\x01", b"\x01\x60"):
        E = "<" if data[:2] in (b"\x62\x01", b"\x60\x01") else ">"
        _, n, _, _, _, oh, _ = struct.unpack_from(E + "HHIIIHH", data, 0)
        for i in range(n):
            nm, _, va, sz, ptr = struct.unpack_from(E + "8sIIII", data, 20 + oh + 40 * i)
            if nm.split(b"\0")[0] == b".text":
                regions.append(("object .text", data[ptr:ptr + sz], va))
    elif len(data) in (0x80000, 0x100000) and a.base is None:
        regions.append(("BIOS core (ROM + kernel)", data[:0x18000], 0xBFC00000))
        # The shell sits uncompressed at 0x18000 in v1.0-v3.x ROMs; later ROMs lay it out
        # differently, so a "2.x, 0 divides" verdict there means the region is wrong.
        regions.append(("BIOS shell (at 0x18000; v1-v3 layout)", data[0x18000:0x64000], 0x80030000))
    else:
        off = a.offset or 0
        size = a.size or (len(data) - off)
        regions.append(("raw", data[off:off + size], a.base or 0))
    return regions


def functions(ws, base):
    starts = {0}
    for i, w in enumerate(ws):
        if w >> 26 == 3:
            t = ((w & 0x03FFFFFF) << 2) | (base & 0xF0000000)
            if base <= t < base + 4 * len(ws):
                starts.add((t - base) // 4)
        if w == 0x03E00008 and i + 2 < len(ws):                 # jr ra; delay; next
            j = i + 2
            while j < len(ws) and ws[j] == 0:
                j += 1
            if j < len(ws):
                starts.add(j)
    s = sorted(starts)
    return list(zip(s, s[1:] + [len(ws)]))


def analyse(code, base):
    ws = struct.unpack(f"<{len(code) // 4}I", code[:len(code) // 4 * 4])
    funcs = functions(ws, base)
    r = collections.Counter()
    dest = collections.Counter()
    for i, w in enumerate(ws):
        op, fn = w >> 26, w & 0x3F
        rs, rt, rd = (w >> 21) & 31, (w >> 16) & 31, (w >> 11) & 31
        if op == 0 and fn in (DIV, DIVU) and rd == 0 and (w >> 6) & 31 == 0:
            win = ws[i + 1:i + 14]
            mf = next((k for k, x in enumerate(win) if x >> 26 == 0 and x & 0x3F in (MFLO, MFHI)), None)
            b7 = next((k for k, x in enumerate(win) if x >> 26 == 0 and x & 0x3F == BREAK and (x >> 16) & 0x3FF == 7), None)
            if mf is not None and b7 is not None:
                r["div mflo-first" if mf < b7 else "div checks-first"] += 1
        if op == 0 and fn == 0x21 and rt == 0 and rd and rs:     # addu rd, rs, $zero
            r["move addu"] += 1
        if op == 0 and fn == 0x25 and rt == 0 and rd and rs:     # or rd, rs, $zero
            r["move or"] += 1
        imm = w & 0xFFFF
        if op == 9 and rs == 0 and rt and 0 < imm < 0x8000:      # addiu rt, $zero, n
            r["li addiu"] += 1
        if op == 13 and rs == 0 and rt and 0 < imm < 0x8000:     # ori rt, $zero, n
            r["li ori"] += 1
        if w == 0x03E00008 and i + 1 < len(ws):                   # jr $ra: delay slot empty?
            r["ret nop" if ws[i + 1] == 0 else "ret filled"] += 1
        if op == 0 and fn == 0x21 and rd == 30 and rs == 29 and rt == 0:
            r["fp setup"] += 1
        # ALU destinations (R-type arithmetic/logic, and addiu/andi/ori/lui/slti)
        if op == 0 and fn in (0x20, 0x21, 0x22, 0x23, 0x24, 0x25, 0x26, 0x27, 0x2A, 0x2B, 0x00, 0x02, 0x03, 0x04, 0x06, 0x07):
            if rd not in (0, 1, 29, 30, 31):
                dest[rd] += 1
        elif op in (8, 9, 10, 11, 12, 13, 14, 15) and rt not in (0, 1, 29, 30, 31):
            dest[rt] += 1
    fstart = [s_ for s_, e_ in funcs]
    for s_, e_ in funcs:                                         # `j` to a place inside its own
        for i in range(s_, e_):                                  # function: a branch written as a
            w = ws[i]                                            # jump (SN's ASPSX; MIPS as uses b)
            if w >> 26 == 2:
                t = (((w & 0x03FFFFFF) << 2) | (base & 0xF0000000)) - base
                if t % 4 == 0 and s_ < t // 4 < e_:
                    r["j local"] += 1
    pad = sum(1 for s, e in funcs if s and ws[s - 1] == 0 and (base + 4 * s) % 16 == 0)
    tot = sum(dest.values()) or 1
    tt = sum(dest[x] for x in T_REGS) or 1
    return dict(funcs=len(funcs), counts=r, t69=sum(dest[x] for x in MIPS_TEMPS) / tt,
                t01=(dest[8] + dest[9]) / tt, pad16=pad / max(1, len(funcs)), dest=dest)


def verdict(x):
    c = x["counts"]
    notes = []
    li = c["li addiu"] + c["li ori"]
    if li > 20 and c["li ori"] > 0.8 * li:
        family = "GCC with the GNU assembler or Psy-Q ASPSX (`li` is `ori`: strong)"
        return family, notes
    if c["j local"] > max(3, 0.5 * x["funcs"]):
        family = "GCC with Psy-Q ASPSX (intra-function `j` for branches: strong)"
        if c["move or"] > c["move addu"]:
            notes.append("moves are `or`: an ASPSX version that writes move as or")
        return family, notes
    if c["move or"] > c["move addu"]:
        family = "MIPS compilers 3.x (moves are `or`)"
    elif c["div mflo-first"]:
        family = "MIPS compilers 2.11 (mflo-first divides: strong)"
        if x["t69"] < 0.4:
            notes.append("but $t6-$t9 are a minority of $t use: mixed code or hand-written asm?")
    elif x["t69"] > 0.4 and c["fp setup"] < 0.05 * x["funcs"]:
        family = "MIPS compilers 2.x ($t6-$t9 temporaries first)"
        if c["div checks-first"]:
            notes.append("divides are all checks-first: 2.10/2.0, or 2.11 without a hoistable case")
    elif x["t01"] > x["t69"]:
        family = "GCC-like ($t0/$t1 temporaries first)"
    else:
        family = "unclear"
    return family, notes


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("file")
    ap.add_argument("--base", type=lambda s: int(s, 0))
    ap.add_argument("--offset", type=lambda s: int(s, 0))
    ap.add_argument("--size", type=lambda s: int(s, 0))
    ap.add_argument("-v", action="store_true")
    a = ap.parse_args()
    for name, code, base in load(a.file, a):
        x = analyse(code, base)
        fam, notes = verdict(x)
        c = x["counts"]
        print(f"{name}: {len(code):#x} bytes, ~{x['funcs']} functions")
        print(f"  divides: {c['div mflo-first']} mflo-first, {c['div checks-first']} checks-first | "
              f"moves: {c['move addu']} addu, {c['move or']} or | local j: {c['j local']} | fp setups: {c['fp setup']} | "
              f"pad16: {x['pad16']:.0%}")
        print(f"  $t use: $t6-$t9 {x['t69']:.0%}, $t0/$t1 {x['t01']:.0%} | li: {c['li addiu']} addiu, "
              f"{c['li ori']} ori | jr ra delay slot: {c['ret filled']} filled, {c['ret nop']} nop")
        if a.v:
            print("  top destinations:", ", ".join(f"r{r}:{n}" for r, n in x["dest"].most_common(10)))
        print(f"  => {fam}" + "".join(f"\n     note: {n}" for n in notes))


if __name__ == "__main__":
    main()
