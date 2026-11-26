#!/usr/bin/env python3
"""Run decomp-permuter over a queue of near-miss functions, a fixed time each.

    tools/permute_queue.py queue.txt [--minutes 20] [-j 8]

queue.txt lines: <c file> <asm file> <function> [extra cflags...]
Results: build/permute/<func>/ (best candidates in output-*), summary appended to
build/permute/queue.log. Candidates still need a human check for semantic equivalence.
"""
import argparse
import os
import re
import subprocess
import sys
import time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BASE = "-O2 -G 0 -Wo,-do_opt_saved_regs"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("queue")
    ap.add_argument("--minutes", type=float, default=20)
    ap.add_argument("-j", type=int, default=8)
    a = ap.parse_args()
    log = open(os.path.join(ROOT, "build/permute/queue.log"), "a")
    for line in open(a.queue):
        if not line.strip() or line.startswith("#"):
            continue
        c, asm, func, *extra = line.split()
        cflags = " ".join([BASE] + extra)
        subprocess.run([sys.executable, "tools/permute.py", c, asm, func, "--cflags", cflags],
                       cwd=ROOT, check=True, stdout=subprocess.DEVNULL)
        d = os.path.join(ROOT, "build/permute", func)
        out = open(os.path.join(d, "run.log"), "w")
        p = subprocess.Popen([os.path.join(ROOT, ".venv/bin/python"), "tools/decomp-permuter/permuter.py",
                              d, f"-j{a.j}", "--stop-on-zero"], cwd=ROOT, stdout=out, stderr=subprocess.STDOUT)
        try:
            p.wait(timeout=a.minutes * 60)
        except subprocess.TimeoutExpired:
            p.terminate()
            p.wait()
        text = open(os.path.join(d, "run.log"), errors="replace").read().replace("\r", "\n")
        base = re.search(r"base score = (\d+)", text)
        scores = [int(m) for m in re.findall(r"output-(\d+)-", " ".join(os.listdir(d)))]
        best = min(scores) if scores else None
        log.write(f"{time.strftime('%H:%M')} {func}: base {base.group(1) if base else '?'} best {best}\n")
        log.flush()


if __name__ == "__main__":
    main()
