#!/usr/bin/env python3
"""Rename symbols across the project (naming pass).

    tools/rename.py MAPFILE [--dry-run]

MAPFILE lines: `old_name new_name  [// comment]` (blank lines and # comments ignored).
For each pair: every whole-word use in src/, include/, nonmatching.yaml and bss.yaml is
renamed, and symbol_addrs.txt gets `new_name = 0xADDR;` (an existing line for old_name is
renamed in place; for placeholders like func_BFC00944 / D_A0009F20 / func_00004498 the
address comes from the name). Afterwards run `./configure.py --split && ninja`: the build
must stay byte-exact, since names can't change any byte.
"""
import argparse
import glob
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def addr_of(name):
    m = re.fullmatch(r"(?:func|D|jtbl)_([0-9A-F]{4,8})", name)
    return int(m.group(1), 16) if m else None


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("mapfile")
    ap.add_argument("--dry-run", action="store_true")
    a = ap.parse_args()
    pairs = []
    for line in open(a.mapfile):
        line = line.split("//")[0].split("#")[0].strip()
        if line:
            old, new = line.split()[:2]
            pairs.append((old, new))
    olds = [o for o, _ in pairs]
    news = [n for _, n in pairs]
    if len(set(news)) != len(news):
        sys.exit("duplicate new names: " + ", ".join(sorted({n for n in news if news.count(n) > 1})))

    syms_path = os.path.join(ROOT, "symbol_addrs.txt")
    syms = open(syms_path).read()
    existing = set(re.findall(r"^(\w+) = ", syms, re.M))
    clash = [n for n in news if n in existing and n not in olds]
    if clash:
        sys.exit("new names already exist in symbol_addrs.txt: " + ", ".join(clash))

    files = (glob.glob(os.path.join(ROOT, "src/**/*.[ch]"), recursive=True)
             + glob.glob(os.path.join(ROOT, "include/*.h"))
             + [os.path.join(ROOT, f) for f in ("nonmatching.yaml", "bss.yaml")])
    pat = re.compile(r"\b(" + "|".join(map(re.escape, olds)) + r")\b")
    mapping = dict(pairs)
    changed = 0
    for f in files:
        if not os.path.exists(f):
            continue
        s = open(f).read()
        t = pat.sub(lambda m: mapping[m.group(1)], s)
        if t != s:
            changed += 1
            if not a.dry_run:
                open(f, "w").write(t)

    # data defined (not just declared) in a C file: mkexterns already leaves those out of the
    # equates only for functions, so a symbol_addrs entry would duplicate the definition
    defined_in_c = set()
    for f in files:
        if f.endswith(".c") and os.path.exists(f):
            for m in re.finditer(r"^(?!static|extern)[A-Za-z_][\w \t\*]*?\b(\w+)\s*(?:\[[^\]]*\])*\s*(?:=[^;]*)?;",
                                 open(f).read(), re.M):
                defined_in_c.add(m.group(1))
    added = []
    for old, new in pairs:
        if new in defined_in_c and not old.startswith("func_"):
            continue
        if re.search(rf"^{re.escape(old)} = ", syms, re.M):
            syms = re.sub(rf"^{re.escape(old)} = ", f"{new} = ", syms, flags=re.M)
        else:
            ad = addr_of(old)
            if ad is None:
                print(f"warning: no address for {old}; symbol_addrs.txt not updated", file=sys.stderr)
                continue
            added.append(f"{new} = 0x{ad:08X};" + (" // type:func" if old.startswith("func_") else ""))
    if added:
        syms = syms.rstrip("\n") + "\n// ---- naming pass (tools/rename.py) ----\n" + "\n".join(added) + "\n"
    if not a.dry_run:
        open(syms_path, "w").write(syms)
    print(f"{len(pairs)} renames; {changed} files changed; {len(added)} symbol_addrs entries added")


if __name__ == "__main__":
    main()
