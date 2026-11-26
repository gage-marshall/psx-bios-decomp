#!/usr/bin/env python3
"""Greedy search over alias-vs-direct spellings inside one function.

    tools/aliasflip.py FILE.c ASM.s FUNC 'ALIAS=EXPR' ['ALIAS=EXPR' ...] [--cflags "..."] [--write]

Each occurrence of ALIAS (as a whole word) in FUNC can be spelled as (EXPR) instead, and each
occurrence of EXPR as ALIAS; e.g. 'dir=D_A000BA88[port]' or 'buf=D_A000BE48[chan / 16]'. The
two spellings mean the same thing, but the BIOS source mixes them and the choice changes
code generation. Flips are tried one at a time and kept while they lower the diff count.
"""
import argparse
import os
import re
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def score(src_path, asm, func, cflags, text):
    tmp = os.path.join(ROOT, "build/exp/aliasflip_tmp.c")
    os.makedirs(os.path.dirname(tmp), exist_ok=True)
    open(tmp, "w").write(text)
    out = subprocess.run([sys.executable, os.path.join(ROOT, "tools/check.py"), tmp, asm, "--cflags",
                          cflags + " -I" + os.path.dirname(os.path.abspath(src_path))],
                         capture_output=True, text=True).stdout
    for line in out.splitlines():
        m = re.search(rf"\b(MATCH|DIFF)\s+{re.escape(func)}\b(?::\s+(\d+)/\d+)?(.*)", line)
        if m:
            if m.group(1) == "MATCH":
                return 0
            return int(m.group(2)) + (1000 if "size" in m.group(3) else 0)
    return 10 ** 6


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("src")
    ap.add_argument("asm")
    ap.add_argument("func")
    ap.add_argument("pairs", nargs="+")
    ap.add_argument("--cflags", default="-O2 -G 0 -signed")
    ap.add_argument("--write", action="store_true", help="write the best version back to FILE.c")
    a = ap.parse_args()
    text = open(a.src).read()
    m = re.search(rf"^[A-Za-z_][^;{{}}\n]*\b{re.escape(a.func)}\([^;{{]*\)\n\{{.*?^\}}\n", text, re.M | re.S)
    if not m:
        sys.exit("function not found")
    pre, body, post = text[:m.start()], m.group(0), text[m.end():]
    head, rest = body.split("{", 1)   # leave the signature alone
    pairs = [p.split("=", 1) for p in a.pairs]

    def sites(r):
        out = []
        for alias, expr in pairs:
            tail = r"\b(?!\s*=[^=])" if alias[-1].isalnum() or alias[-1] == "_" else ""
            for mm in re.finditer(rf"(?<![\w.>]){re.escape(alias)}{tail}", r):
                out.append((mm.start(), mm.end(), expr))
            for mm in re.finditer(re.escape(expr), r):
                if re.search(rf"\b{re.escape(alias.rstrip('.->'))}\s*=\s*&?$", r[:mm.start()]):
                    continue          # the alias's own definition
                out.append((mm.start(), mm.end(), alias))
        return sorted(out)

    best = score(a.src, a.asm, a.func, a.cflags, text)
    print(f"start: {best}")
    improved = True
    while improved and best:
        improved = False
        for s, e, repl in sites(rest):
            # skip declarations and the alias's own definition
            line = rest[rest.rfind("\n", 0, s) + 1:rest.find("\n", s)]
            if re.match(r"\s*(struct|unsigned|int|long|char)\b", line) and ";" in line and "(" not in line:
                continue
            cand = rest[:s] + repl + rest[e:]
            sc = score(a.src, a.asm, a.func, a.cflags, pre + head + "{" + cand + post)
            if sc < best:
                print(f"  {best} -> {sc}: {line.strip()[:70]}  =>  {repl}")
                best, rest, improved = sc, cand, True
                break
    print(f"best: {best}")
    if a.write:
        open(a.src, "w").write(pre + head + "{" + rest + post)


if __name__ == "__main__":
    main()
