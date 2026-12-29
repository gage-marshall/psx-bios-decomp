#!/usr/bin/env python3
"""Matching progress: functions built from matching C or hand-written assembly, against the C
functions whose code is still spliced in from their committed words (NON_MATCHING).

    tools/progress.py            # the tables, as Markdown
    tools/progress.py --readme   # rewrite README.md's progress section (between its markers)

Counts the functions of every image as built (run tools/buildall.sh first): each object's text
symbols, by the segment it is linked into (rom, kernel, shell). Code kept as the ROM's words because
it wasn't built with this toolchain (the PsyQ-built scope graphics, SCPH-5903's Video CD module,
DTL-H2000's SN target code) counts as neither. A function shared by several images counts once
per image; the headline is over all images.
"""
import argparse
import os
import re
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, ROOT)
import configure  # noqa: E402

NM = [os.path.join(ROOT, "build/newscc/usr/bin/nm2.11"), "-B"]
FOREIGN = ("src/shell/sgfx/", "src/scph5903/vcd/", "src/dtlh2000/sn/")
SEGMENTS = ("rom", "kernel", "shell")
BEGIN, END = "<!-- progress: tools/progress.py --readme -->", "<!-- /progress -->"


def text_symbols(obj):
    out = subprocess.run(NM + [obj], capture_output=True, text=True, cwd=ROOT,
                         env=dict(os.environ, NEWSCC_TIME="0")).stdout
    return [f[2] for f in (line.split() for line in out.splitlines()) if len(f) == 3 and f[1] in "Tt"]


def image(target):
    """{segment: [functions, non-matching]} for one built image."""
    path = os.path.join(ROOT, "build.ninja" if target == configure.DEFAULT else f"build/{target}/build.ninja")
    nin = open(path).read()
    m = re.search(r"--build-keys (\S+)", nin)
    keys = m.group(1).split(",") if m else []
    rules = {}          # object -> (rule, source, nonmatching words files)
    for m in re.finditer(r"build (\S+\.o): (mcc|scc|sas) (\S+)( \|[^\n]*)?", nin):
        words = [d for d in (m.group(4) or "").split() if "/nonmatching/" in d]
        rules.setdefault(m.group(1), (m.group(2), m.group(3), words))
    out = {}
    for m in re.finditer(r"build \S+/(\w+)\.out: mld ([^|\n]*)", nin):
        seg = m.group(1)
        if seg not in SEGMENTS:
            continue
        n = nm = 0
        for obj in m.group(2).split():
            if obj not in rules or rules[obj][1].startswith(FOREIGN) or not os.path.exists(os.path.join(ROOT, obj)):
                continue
            rule, src, words = rules[obj]
            fns = text_symbols(obj)
            n += len(fns)
            if rule == "scc":
                files = {}
                for d in words:
                    f, _, k = os.path.basename(d)[:-2].partition(".")
                    files.setdefault(f.replace("^", ""), set()).add(k)
                nm += sum(1 for f in fns if f in files and ("" in files[f] or any(k in files[f] for k in keys)))
        out[seg] = [n, nm]
    return out


def pct(n, nm):
    """Rounded down: 100.0% only when nothing is left."""
    if not n:
        return "-"
    return f"{int(1000 * (n - nm) / n) / 10:.1f}%"


def tables():
    rows, total = [], {s: [0, 0] for s in SEGMENTS}
    for t in configure.TARGETS:
        img = image(t)
        rows.append((t, img))
        for s in SEGMENTS:
            if s in img:
                total[s][0] += img[s][0]
                total[s][1] += img[s][1]
    n = sum(v[0] for v in total.values())
    nm = sum(v[1] for v in total.values())
    out = [f"**{pct(n, nm)} of functions match** across all {len(rows)} BIOS images "
           f"({n - nm:,} of {n:,}" + ("; the rest are C drafts whose code the build still splices in)." if nm else
                                       "): every function is compiled from C or assembled from its hand-written source."), "",
           "| Segment | Functions (all images) | NON_MATCHING | Matching |", "|---|---|---|---|"]
    for s in SEGMENTS:
        out.append(f"| {s} | {total[s][0]:,} | {total[s][1]} | {pct(*total[s])} |")
    out += ["", "| Image | Functions | NON_MATCHING | Matching | ROM | Kernel | Shell |",
            "|---|---|---|---|---|---|---|"]
    for t, img in rows:
        n = sum(v[0] for v in img.values())
        nm = sum(v[1] for v in img.values())
        out.append(f"| `{t}` | {n:,} | {nm} | {pct(n, nm)} | "
                   + " | ".join(pct(*img[s]) if s in img else "-" for s in SEGMENTS) + " |")
    return "\n".join(out) + "\n"


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--readme", action="store_true", help="rewrite README.md's progress section")
    a = ap.parse_args()
    text = tables()
    if not a.readme:
        sys.stdout.write(text)
        return
    path = os.path.join(ROOT, "README.md")
    readme = open(path).read()
    if BEGIN not in readme or END not in readme:
        sys.exit(f"README.md: no progress markers ({BEGIN} ... {END})")
    i, j = readme.index(BEGIN) + len(BEGIN), readme.index(END)
    open(path, "w").write(readme[:i] + "\n" + text + readme[j:])


if __name__ == "__main__":
    main()
