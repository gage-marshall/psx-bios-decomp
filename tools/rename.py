#!/usr/bin/env python3
"""Rename functions everywhere, from a mapping file.

    tools/rename.py MAPFILE [--dry-run]

MAPFILE lines: `old new  [# note]` (blank lines and `#` comments ignored). `old` is a
`func_<vram>` / `D_<vram>` name or a name already in symbol_addrs.txt. Functions are recorded
with `type:func`, data without a type.

Each rename is applied, as a whole word, to src/, include/ and docs/ (tracked) and to the
generated asm/ and linker/*_auto.txt (so the tree stays consistent without a re-split), and
recorded in symbol_addrs.txt as `new = 0xADDR; // type:func`: splat names the label from
there after a re-split, and tools/splicecc.py takes NON_MATCHING functions' addresses from
it. The note, if any, goes into the symbol_addrs comment.

Checks before anything is written: valid C identifiers, no keyword, no name used twice,
and no clash with an existing symbol or identifier at a different address.
"""
import argparse
import glob
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SYMS = os.path.join(ROOT, "symbol_addrs.txt")
BLOCK = "// ---- names given with tools/rename.py ----"
KEYWORDS = set("auto break case char const continue default do double else enum extern float for goto if "
               "int long register return short signed sizeof static struct switch typedef union unsigned "
               "void volatile while".split())
TREES = ["src/**/*.c", "src/**/*.h", "src/**/*.s", "include/**/*.h", "docs/*.md", "asm/**/*.s", "linker/*_auto.txt"]


def files():
    out = []
    for pat in TREES:
        out += glob.glob(os.path.join(ROOT, pat), recursive=True)
    return sorted(set(out))


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("mapfile")
    ap.add_argument("--dry-run", action="store_true")
    a = ap.parse_args()

    syms_text = open(SYMS).read()
    addr_of = {m.group(1): int(m.group(2), 16)
               for m in re.finditer(r"(?m)^\s*([A-Za-z_]\w*)\s*=\s*(0x[0-9A-Fa-f]+)\s*;", syms_text)}
    pairs, notes, errors = [], {}, []
    for ln, line in enumerate(open(a.mapfile), 1):
        body, _, note = line.partition("#")
        f = body.split()
        if not f:
            continue
        if len(f) != 2:
            errors.append(f"{a.mapfile}:{ln}: expected `old new`")
            continue
        old, new = f
        m = re.fullmatch(r"(?:func|D|jtbl)_([0-9A-Fa-f]{8})", old)
        addr = int(m.group(1), 16) if m else addr_of.get(old)
        if addr is None:
            errors.append(f"{ln}: {old}: no address (not func_<vram>, not in symbol_addrs.txt)")
        if not re.fullmatch(r"[A-Za-z_]\w*", new) or new in KEYWORDS:
            errors.append(f"{ln}: {new}: not a usable C identifier")
        if new in addr_of and addr_of[new] != addr:
            errors.append(f"{ln}: {new}: already the name of {addr_of[new]:#x}")
        pairs.append((old, new, addr))
        # splat reads any `key:value` in a symbol comment as an attribute, and wants one ';' per line
        notes[new] = note.strip().replace(":", "").replace(";", ",")
    news = [n for _, n, _ in pairs]
    dup = {n for n in news if news.count(n) > 1}
    if dup:
        errors.append(f"names used twice: {sorted(dup)}")
    olds = {o for o, _, _ in pairs}
    texts = {f: open(f, errors="replace").read() for f in files()}
    used = set()
    for f, t in texts.items():
        if f.endswith(".md"):
            continue
        code = re.sub(r"/\*.*?\*/|//[^\n]*|\"(?:[^\"\\\n]|\\.)*\"|'(?:[^'\\\n]|\\.)*'", " ", t, flags=re.S)
        used.update(re.findall(r"\b[A-Za-z_]\w*\b", code))
    for old, new, _ in pairs:
        if new in used and new not in olds and new not in addr_of:
            errors.append(f"{new}: already used as an identifier somewhere (pick another)")
    if errors:
        sys.exit("rename.py: nothing written:\n  " + "\n  ".join(errors))

    rx = re.compile(r"\b(" + "|".join(re.escape(o) for o, _, _ in pairs) + r")\b")
    table = {o: n for o, n, _ in pairs}
    changed = 0
    for f, t in texts.items():
        u = rx.sub(lambda m: table[m.group(1)], t)
        if u != t:
            changed += 1
            if not a.dry_run:
                open(f, "w").write(u)

    # symbol_addrs.txt: rename existing entries in place, add the rest in the shell block
    s = rx.sub(lambda m: table[m.group(1)], syms_text)
    have = set(re.findall(r"(?m)^\s*([A-Za-z_]\w*)\s*=", s))
    def entry(old, n, addr):
        is_func = old.startswith("func_") or re.search(rf"(?m)^\s*{re.escape(old)}\s*=.*type:func", syms_text)
        tag = "type:func" + (f"  {notes[n]}" if notes[n] else "") if is_func else notes[n]
        return f"{n} = 0x{addr:08X};" + (f" // {tag}" if tag else "")
    add = [entry(o, n, addr) for o, n, addr in sorted(pairs, key=lambda p: p[2]) if n not in have]
    if add:
        if BLOCK not in s:
            s = s.rstrip("\n") + f"\n\n{BLOCK}\n"
        s = s.rstrip("\n") + "\n" + "\n".join(add) + "\n"
    if not a.dry_run:
        open(SYMS, "w").write(s)
    print(f"rename.py: {len(pairs)} names, {changed} files{' (dry run)' if a.dry_run else ''}, "
          f"{len(add)} new symbol_addrs entries")


if __name__ == "__main__":
    main()
