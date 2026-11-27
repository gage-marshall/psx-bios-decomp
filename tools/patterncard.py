#!/usr/bin/env python3
"""Write a pattern card: a minimal-context task for a fresh agent to find the C that produces a
codegen pattern (see docs/codegen-patterns.md).

    tools/patterncard.py SLUG --asm asm/rom/x.s --func NAME [--range LO HI] --ours ours.c \\
        --title "..." --task "..." [--ruled-out "..."]

- --asm/--func/--range: the target instructions (range in bytes from the function start, hex).
- --ours: a minimal standalone C file of our current version (it must compile on its own).
- --task: the pattern in neutral words; --ruled-out: what's already been tried.
Writes build/cards/<SLUG>.md (and copies --ours next to it). Launch an agent with:
"Read build/cards/<SLUG>.md and do exactly what it asks." Record what it finds in
docs/codegen-patterns.md.
"""
import argparse
import os
import re
import shutil
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

COMMON = """## Your tools (run from {root})
- Compile a C file with the target compiler and disassemble it:
  `.venv/bin/python tools/ccdis.py <file.c> [function] --cflags "-O2 -G 0 -signed"`
  (relocated operands print as 0; `lui $t6, 0x0` + `lw $t6, 0x0($t6)` is a global load).
- The compiler is a 1993 MIPS C compiler (K&R and ANSI C both accepted, no inline asm).
- Work in your own directory: {work} (create it; put test files there only).

## Rules
- Find **idiomatic C that a 1990s programmer would plausibly have written**: different types,
  declarations (static/extern/register, arrays, structs, unions), macros, parameter styles,
  control flow, expression forms. No meaningless tricks (`x ^ 0`, pointless temporaries or casts,
  dead code after a return).
- Reproduce the *pattern* below, instruction shape and order. Register numbers and stack
  offsets may differ unless the pattern is about them.
- Keep going through many genuinely different ideas; small tweaks of one idea count once.
- Don't modify anything outside your directory.

## Report (final message)
1. If found: the smallest C that reproduces the pattern, and the output proving it.
2. Every idea tried (one line each) and what it produced, so nobody repeats it.
3. Your best explanation of what the compiler is doing.
"""


def target(asm, func, lo, hi):
    t = open(asm).read()
    m = re.search(rf"glabel {re.escape(func)}\n(.*?)endlabel {re.escape(func)}", t, re.S)
    if not m:
        sys.exit(f"{func} not found in {asm}")
    out, i = [], 0
    for line in m.group(1).split("\n"):
        if "*/" in line:
            if (lo is None or i >= lo) and (hi is None or i < hi):
                out.append(f"  {i:4x}  {line.split('*/', 1)[1].strip()}")
            i += 4
        elif line.strip().startswith(".L") and (lo is None or i >= lo) and (hi is None or i < hi):
            out.append(line.strip())
    return "\n".join(out) + "\n"


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("slug")
    ap.add_argument("--asm", required=True)
    ap.add_argument("--func", required=True)
    ap.add_argument("--range", nargs=2, metavar=("LO", "HI"))
    ap.add_argument("--ours", help="minimal standalone C file of our current version")
    ap.add_argument("--from", dest="src", help="instead of --ours: take the function from this C file "
                    "(all of the file's top-level declarations, plus that one function)")
    ap.add_argument("--title", required=True)
    ap.add_argument("--task", required=True)
    ap.add_argument("--ruled-out", default="")
    a = ap.parse_args()
    lo, hi = (int(a.range[0], 16), int(a.range[1], 16)) if a.range else (None, None)
    outdir = os.path.join(ROOT, "build/cards")
    os.makedirs(outdir, exist_ok=True)
    ours = os.path.join(outdir, f"{a.slug}.c")
    if a.src:
        t = open(a.src).read()
        defs = [m for m in re.finditer(r"(?m)^(?!extern|static|typedef)[A-Za-z][^\n;=]*\b(\w+)\([^;\n]*\)[ \t]*$", t)]
        def above(pos):                      # start of the comment blocks directly above pos
            while t[:pos].rstrip(" ").endswith("*/\n"):
                pos = t.rfind("\n", 0, t[:pos].rstrip(" ").rfind("/*")) + 1
            return pos
        out, pos = [], 0                       # keep all top-level declarations, drop other bodies
        for m in defs:
            b = above(m.start())
            e = re.compile(r"(?m)^\}\n").search(t, m.start()).end()
            out.append(t[pos:b])
            if m.group(1) == a.func:
                out.append(t[b:e])
            pos = e
        out.append(t[pos:])
        open(ours, "w").write(re.sub(r"\n{3,}", "\n\n", "".join(out)))
    elif a.ours:
        shutil.copy(a.ours, ours)
    else:
        sys.exit("give --ours or --from")
    dis = subprocess.run([sys.executable, os.path.join(ROOT, "tools/ccdis.py"), ours], capture_output=True, text=True)
    if dis.returncode:
        sys.exit("our C doesn't compile:\n" + dis.stdout + dis.stderr)
    body = f"# Pattern card: {a.title}\n\n{a.task}\n\n"
    if a.ruled_out:
        body += f"Already ruled out: {a.ruled_out}\n\n"
    body += f"## Target (instructions from the original binary)\n```\n{target(a.asm, a.func, lo, hi)}```\n\n"
    body += f"## Our current C (compiles; produces the output below)\n```c\n{open(ours).read()}```\n\n"
    body += f"## Our output\n```\n{dis.stdout}```\n\n"
    body += COMMON.format(root=ROOT, work=f"build/cards/work-{a.slug}")
    path = os.path.join(outdir, f"{a.slug}.md")
    open(path, "w").write(body)
    print(path)


if __name__ == "__main__":
    main()
