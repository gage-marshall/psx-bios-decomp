#!/usr/bin/env python3
"""Sweep source-level, meaning-preserving transformations over one function.

    tools/sweep.py FILE.c ASM.s FUNC [--cflags "..."] [--only rename,scope,shape] [--write]

  rename  rename every local (one test): any change means identifiers matter
  scope   move a local's declaration into the innermost block that holds all its uses
  reuse   count a for loop with another same-typed local (verify with difftest)
  dead    compiled-out checks: `if (f() == 0) ;`, `if (v) ;` (empty bodies that still shape code)
  shape   per site: `x op= y` <-> `x = x op y`; swap the operands of + * & | ^

Transformations are tried one site at a time and kept while they lower the diff count.
"""
import argparse
import os
import re
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TYPES = r"(?:register |volatile |static |unsigned |signed |const )*(?:struct \w+|union \w+|unsigned|signed|int|long|short|char|void)"


def score(src, asm, func, cflags, text):
    tmp = os.path.join(ROOT, "build/exp/sweep_tmp.c")
    open(tmp, "w").write(text)
    out = subprocess.run([sys.executable, os.path.join(ROOT, "tools/check.py"), tmp, asm, "--cflags",
                          cflags + " -I" + os.path.dirname(os.path.abspath(src))], capture_output=True, text=True).stdout
    for line in out.splitlines():
        m = re.search(rf"\b(MATCH|DIFF)\s+{re.escape(func)}\b(?::\s+(\d+)/\d+)?(.*)", line)
        if m:
            return 0 if m.group(1) == "MATCH" else int(m.group(2)) + (1000 if "size" in m.group(3) else 0)
    return 10 ** 6


def split_func(text, func):
    m = re.search(rf"^[A-Za-z_][^;{{}}\n]*\b{re.escape(func)}\([^;{{]*\)\n\{{\n(.*?)^\}}\n", text, re.M | re.S)
    if not m:
        sys.exit("function not found")
    return text[:m.start(1)], m.group(1), text[m.end(1):]


def locals_of(body):
    """(name, declaration line) for one-name-per-line or comma declarations at the top."""
    out = []
    for line in body.split("\n"):
        if not line.strip():
            continue
        mm = re.match(rf"(\s+){TYPES}\s+([^;=()]+);\s*(/\*.*\*/)?$", line)
        if not mm:
            break
        for d in mm.group(2).split(","):
            name = re.sub(r"[\*\s]|\[.*\]", "", d)
            if name:
                out.append((name, line))
    return out


def pull_decl(body, line, name):
    """Remove NAME from its declaration LINE; return (new body, standalone declaration)."""
    mm = re.match(rf"(\s+)({TYPES})\s+([^;]+);(.*)$", line)
    ind, typ, names, tail = mm.groups()
    parts = [p.strip() for p in names.split(",")]
    mine = next(p for p in parts if re.sub(r"[\*\s]|\[.*\]", "", p) == name)
    rest = [p for p in parts if p is not mine]
    new_line = (f"{ind}{typ} {', '.join(rest)};{tail}\n") if rest else ""
    return body.replace(line + "\n", new_line, 1), f"{typ} {mine};"


def blocks(body):
    """(open, close) offsets of every braced block in body."""
    stack, out = [], []
    for i, ch in enumerate(body):
        if ch == "{":
            stack.append(i)
        elif ch == "}" and stack:
            out.append((stack.pop(), i))
    return out


def scope_candidates(body):
    cands = []
    decls = locals_of(body)
    for name, line in decls:
        if "[" in line:
            continue
        start = body.index(line) + len(line)
        uses = [m.start() for m in re.finditer(rf"\b{re.escape(name)}\b", body[start:])]
        if not uses:
            continue
        uses = [u + start for u in uses]
        inner = [(o, c) for o, c in blocks(body) if o < uses[0] and c > uses[-1]]
        if not inner:
            continue
        o, c = max(inner)                          # innermost
        nb, decl = pull_decl(body, line, name)
        o -= len(body) - len(nb)
        nb = nb[:o + 1] + "\n        " + decl + nb[o + 1:]
        cands.append((f"scope {name}", nb))
    return cands


def split_candidates(body):
    """A local used only inside two or more separate top-level blocks: declare it in each."""
    cands = []
    bl = blocks(body)
    top = [(o, c) for o, c in bl if not any(o2 < o and c < c2 for o2, c2 in bl)]
    for name, line in locals_of(body):
        if "[" in line:
            continue
        start = body.index(line) + len(line)
        uses = [m.start() + start for m in re.finditer(rf"\b{re.escape(name)}\b", body[start:])]
        if not uses:
            continue
        owners = []
        for u in uses:
            own = [(o, c) for o, c in top if o < u < c]
            if not own:
                break
            owners.append(own[0])
        else:
            owners = sorted(set(owners))
            if len(owners) < 2:
                continue
            nb, decl = pull_decl(body, line, name)
            d = len(body) - len(nb)
            for o, c in reversed(owners):
                nb = nb[:o - d + 1] + "\n        " + decl + nb[o - d + 1:]
            cands.append((f"split {name} into {len(owners)} blocks", nb))
    return cands


def loop_extent(body, start):
    """End offset of the for statement whose header starts at START."""
    depth, i = 0, body.index("(", start)
    while True:
        if body[i] == "(":
            depth += 1
        elif body[i] == ")":
            depth -= 1
            if depth == 0:
                break
        i += 1
    j = i + 1
    while body[j].isspace():
        j += 1
    if body[j] == "{":
        depth = 0
        while True:
            if body[j] == "{":
                depth += 1
            elif body[j] == "}":
                depth -= 1
                if depth == 0:
                    return j + 1
            j += 1
    return body.index(";", j) + 1


def reuse_candidates(body):
    """Count a for loop with another local of the same type (it must be dead there: difftest)."""
    cands = []
    decls = locals_of(body)
    typ = {}
    for name, line in decls:
        if "[" in line:
            continue
        mm = re.match(rf"\s+({TYPES})\s", line)
        star = "*" if re.search(rf"\*\s*{re.escape(name)}\b", line) else ""
        typ[name] = (mm.group(1) if mm else "?") + star
    for m in re.finditer(r"\bfor \((\w+) = ", body):
        var = m.group(1)
        if var not in typ:
            continue
        end = loop_extent(body, m.start())
        seg = body[m.start():end]
        for other, t in typ.items():
            if other == var or t != typ[var] or re.search(rf"\b{other}\b", seg):
                continue
            nxt = re.search(rf"(?<![.>])\b{other}\b(\s*=(?!=))?", body[end:])
            if nxt and not nxt.group(1):
                continue                          # still live after the loop
            if re.search(r"\b(while|for|do)\b", body[:m.start()][-400:]) and nxt is None:
                pass
            nseg = re.sub(rf"(?<![.>])\b{var}\b", other, seg)
            cands.append((f"reuse {other} for {var} at {seg[:30]!r}", body[:m.start()] + nseg + body[end:]))
    return cands


def dead_candidates(body):
    """Compiled-out checks: `f(...);` -> `if (f(...) OP K) ;` and a dead `if (v) ;` after `v = ...;`."""
    cands = []
    for m in re.finditer(r"^(\s+)(\w+\([^;]*\));\n", body, re.M):
        ind, call = m.groups()
        if call.split("(")[0] in ("if", "while", "for", "switch", "return", "sizeof"):
            continue
        for cond in ("== 0", "!= 0", "!= 1", "== 1", "< 0"):
            nb = body[:m.start()] + f"{ind}if ({call} {cond})\n{ind}    ;\n" + body[m.end():]
            cands.append((f"dead test {call[:30]} {cond}", nb))
    for m in re.finditer(r"^(\s+)(\w+) = [^;=]+;\n", body, re.M):
        ind, var = m.groups()
        nb = body[:m.end()] + f"{ind}if ({var})\n{ind}    ;\n" + body[m.end():]
        cands.append((f"dead if ({var}) after line {body[:m.start()].count(chr(10)) + 1}", nb))
    return cands


def shape_candidates(body):
    cands = []
    for m in re.finditer(r"\b(\w+(?:\[[^\]]*\])?) ([+\-*&|^]|<<|>>)= ([^;]+);", body):
        lhs, op, rhs = m.groups()
        cands.append((f"expand {m.group(0)}", body[:m.start()] + f"{lhs} = {lhs} {op} {rhs};" + body[m.end():]))
    for m in re.finditer(r"\b(\w+(?:\[[^\]]*\])?) = \1 ([+\-*&|^]|<<|>>) ([^;]+);", body):
        lhs, op, rhs = m.groups()
        cands.append((f"compound {m.group(0)}", body[:m.start()] + f"{lhs} {op}= {rhs};" + body[m.end():]))
    for m in re.finditer(r"(?<![\w\)\]])(\w+) ([+*&|^]) (\w+)(?![\w\(\[])", body):
        a, op, b = m.groups()
        if a == b:
            continue
        cands.append((f"swap {m.group(0)}", body[:m.start()] + f"{b} {op} {a}" + body[m.end():]))
    return cands


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("src")
    ap.add_argument("asm")
    ap.add_argument("func")
    ap.add_argument("--cflags", default="-O2 -G 0 -signed")
    ap.add_argument("--only", default="rename,scope,shape,reuse")
    ap.add_argument("--write", action="store_true")
    a = ap.parse_args()
    kinds = a.only.split(",")
    text = open(a.src).read()
    pre, body, post = split_func(text, a.func)
    best = score(a.src, a.asm, a.func, a.cflags, text)
    print(f"start: {best}", flush=True)

    if "rename" in kinds:
        nb = body
        for name, _ in locals_of(body):
            nb = re.sub(rf"(?<![.>])\b{re.escape(name)}\b", "zq_" + name, nb)   # not ->field / .field
        sc = score(a.src, a.asm, a.func, a.cflags, pre + nb + post)
        print(f"  rename all locals: {best} -> {sc}" + ("   <-- NAMES MATTER" if sc != best else ""), flush=True)

    improved = True
    while improved and best:
        improved = False
        cands = (scope_candidates(body) if "scope" in kinds else []) + \
                (split_candidates(body) if "scope" in kinds else []) + \
                (reuse_candidates(body) if "reuse" in kinds else []) + \
                (dead_candidates(body) if "dead" in kinds else []) + \
                (shape_candidates(body) if "shape" in kinds else [])
        for label, nb in cands:
            sc = score(a.src, a.asm, a.func, a.cflags, pre + nb + post)
            if sc < best:
                print(f"  {best} -> {sc}: {label[:90]}", flush=True)
                best, body, improved = sc, nb, True
                break
    print(f"best: {best}", flush=True)
    if a.write:
        open(a.src, "w").write(pre + body + post)


if __name__ == "__main__":
    main()
