#!/usr/bin/env python3
"""Convert splat/spimdisasm asm (GNU as syntax) to MIPS compilers 2.10 `as` syntax.

    tools/asm2mips.py <in.s> <out.s> [--section text|rdata|data] [--syms out.syms]

The 1991 MIPS assembler has no macros, no %hi/%lo and no `jr` spelling, and its
assembler (as1) treats some mnemonics as macros. So for code that isn't decompiled
yet, this emits every instruction as `.word <encoding>`, taken from the encoding
spimdisasm prints in each line's comment. The result is byte-identical by
construction. Only these stay symbolic, so the linker still resolves them:
  * `.word sym`          (pointers / jump tables in data)
`jal` is emitted as a raw word too. as1 collects the `.word`s that follow a real
instruction in a 256-entry table, so a `jal` followed by a long run of words
overflows it (Pascal range-check trap). With no real instructions, as1 only copies
bytes. The cost: calls from not-yet-decompiled asm aren't relocatable (the layout
is fixed for matching anyway); C code still links against every asm label.
  * labels (glabel/dlabel/alabel/jlabel) become `.globl` symbols C code can use.
Layout is exact: every line's ROM offset is in its comment, and gaps become
`.space`, so `.align` semantics don't matter.

This is a source-format adapter for the asm half of the build; compiled C never
passes through it.
"""
import argparse
import os
import re
import sys

LINE = re.compile(r"^\s*/\*\s*([0-9A-Fa-f]+)\s+([0-9A-Fa-f]+)(?:\s+([0-9A-Fa-f]+))?\s*\*/\s*(\S+)\s*(.*?)\s*$")
LABEL_MACROS = ("glabel", "dlabel", "alabel", "jlabel", "ehlabel")
SKIP_MACROS = ("nonmatching", "endlabel", "enddlabel")
SECTIONS = {".text": "text", ".rodata": "rdata", ".rdata": "rdata", ".data": "data",
            ".bss": "bss", ".sdata": "data", ".sbss": "bss"}
SYM = re.compile(r"^[A-Za-z_.$][A-Za-z0-9_.$]*$")


def sym(name):
    # as0 is happy with '.'-prefixed names, but keep them out of the way of directives.
    return "L_" + name[2:] if name.startswith(".L") else name


def unescape(s):
    out, i = bytearray(), 0
    while i < len(s):
        c = s[i]
        if c == "\\":
            n = s[i + 1]
            i += 2
            if n in "01234567":
                j = i - 1
                while i < len(s) and i - j < 3 and s[i] in "01234567":
                    i += 1
                out.append(int(s[j:i], 8))
                continue
            out.append({"n": 10, "t": 9, "r": 13, "\\": 92, '"': 34, "'": 39, "0": 0, "a": 7,
                        "b": 8, "f": 12, "v": 11}[n])
        else:
            out += c.encode("latin1")
            i += 1
    return bytes(out)


def emit_bytes(out, data):
    for i in range(0, len(data), 16):
        out.append("\t.byte " + ", ".join(str(b) for b in data[i:i + 16]))


def convert(src, force_section=None, base_dir="."):
    out = ["\t.set noreorder", "\t.set noat"]
    label_lines = []  # emitted after any .space padding, so labels land on their item
    defined = []  # (name, rom offset or None)
    cur = None  # current ROM offset
    pending_labels = []
    section = [force_section]
    open_proc = []  # as1 analyses per .ent/.end procedure; unbounded ones overflow its tables

    def close_proc():
        if open_proc:
            out.append(f"\t.end {open_proc.pop()}")

    def flush_labels(off):
        for name in pending_labels:
            defined.append((name, off))
        pending_labels.clear()

    for raw in open(src, encoding="latin1"):
        line = raw.rstrip("\n")
        stripped = re.sub(r"/\*.*?\*/", "", line).strip()
        m = LINE.match(line)
        if m:
            off = int(m.group(1), 16)
            enc, op, args = m.group(3), m.group(4), m.group(5)
            if cur is None:
                cur = off
            if off < cur:
                sys.exit(f"{src}: offset {off:#x} goes backwards (at {cur:#x})")
            if off > cur:
                out.append(f"\t.space {off - cur}")
                cur = off
            out.extend(label_lines)
            label_lines.clear()
            flush_labels(off)
            if op == ".word" and args.startswith(".L") and enc:
                # a code label (jump-table entry): its address is fixed, and the code it points
                # into may be C with spliced ROM words, which defines no such label
                out.append(f"\t.word 0x{int.from_bytes(bytes.fromhex(enc), 'little'):08X}")
                cur += 4
            elif op == ".word" and SYM.match(args) and not args.startswith("0x"):
                out.append(f"\t.word {sym(args)}")
                cur += 4
            elif op in (".asciz", ".ascii"):
                sm = re.match(r'^"((?:[^"\\]|\\.)*)"$', args)
                data = unescape(sm.group(1)) + (b"\0" if op == ".asciz" else b"")
                emit_bytes(out, data)
                cur += len(data)
            elif enc:
                data = bytes.fromhex(enc)  # memory order (little-endian)
                if len(data) % 4 == 0 and op not in (".byte", ".short", ".half"):
                    for i in range(0, len(data), 4):
                        out.append(f"\t.word 0x{int.from_bytes(data[i:i + 4], 'little'):08X}")
                else:
                    emit_bytes(out, data)
                cur += len(data)
            elif op in (".byte", ".short", ".half", ".word"):
                width = {".byte": 1, ".short": 2, ".half": 2, ".word": 4}[op]
                data = b"".join((int(v, 0) & ((1 << (8 * width)) - 1)).to_bytes(width, "little")
                                for v in args.split(","))
                emit_bytes(out, data)
                cur += len(data)
            else:
                sys.exit(f"{src}: can't convert line without encoding: {line.strip()}")
            continue
        if not stripped:
            continue
        word = stripped.split()[0]
        if word in LABEL_MACROS:
            name = sym(stripped.split()[1].rstrip(","))
            if word == "glabel" and section[0] == "text":
                close_proc()
            label_lines.append(f"\t.globl {name}")
            if word == "glabel" and section[0] == "text":
                label_lines.append(f"\t.ent {name}")
                open_proc.append(name)
            if word == "alabel" and section[0] == "text" and open_proc:
                label_lines.append(f"\t.aent {name}")
            label_lines.append(f"{name}:")
            pending_labels.append(name)
        elif word in SKIP_MACROS or word in (".include", ".align", ".type", ".size", ".ent", ".end"):
            continue
        elif word == ".section":
            name = stripped.split()[1].rstrip(",")
            sec = force_section or SECTIONS.get(name)
            if sec is None:
                sys.exit(f"{src}: unknown section {name}")
            close_proc()
            section[0] = sec
            out.append(f"\t.{sec}")
        elif word in (".text", ".data", ".rdata"):
            out.append(f"\t.{force_section or word[1:]}")
        elif word == ".set":
            continue  # we always assemble noreorder/noat
        elif word == ".incbin":
            path = stripped.split(None, 1)[1].strip().strip('"')
            data = open(os.path.join(base_dir, path), "rb").read()
            out.extend(label_lines)
            label_lines.clear()
            flush_labels(cur if cur is not None else -1)  # .incbin lines carry no offset
            cur = cur or 0
            for i in range(0, len(data) - len(data) % 4, 4):
                out.append(f"\t.word 0x{int.from_bytes(data[i:i + 4], 'little'):08X}")
            emit_bytes(out, data[len(data) - len(data) % 4:])
            cur += len(data)
        elif re.match(r"^[A-Za-z_.$][\w.$]*:$", stripped):
            # Plain local labels are branch targets; branches are emitted as raw words,
            # so nothing references them (jump-table targets use jlabel and stay).
            # Dropping them also keeps as1 under its 256-labels-per-procedure table.
            continue
        else:
            sys.exit(f"{src}: don't know how to convert: {line.strip()}")
    out.extend(label_lines)
    close_proc()
    return "\n".join(out) + "\n", defined


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("src")
    ap.add_argument("dst")
    ap.add_argument("--section", choices=("text", "rdata", "data"))
    ap.add_argument("--syms", help="write `name offset` for every global label defined")
    a = ap.parse_args()
    text, defined = convert(a.src, a.section)
    os.makedirs(os.path.dirname(a.dst) or ".", exist_ok=True)
    open(a.dst, "w").write(text)
    if a.syms:
        with open(a.syms, "w") as f:
            for name, off in defined:
                f.write(f"{name} {off if off is not None else -1}\n")


if __name__ == "__main__":
    main()
