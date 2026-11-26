#!/usr/bin/env python3
"""Recompile the MIPS compilers 2.10 tools to native executables.

    tools/recomp/build.py --root ref/irix4-root --out build/irix4-native [guest paths...]

Each tool lands at <out><guest path> (e.g. build/irix4-native/usr/lib/uopt), the
layout runtime.c uses to find exec'd stages. Run them with IRIX4_ROOT=<sysroot>.
Uses the host C compiler ($CC, default cc); generated C is portable C11.
"""
import argparse
import concurrent.futures as cf
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
TOOLS = ["/lib/cpp", "/usr/lib/driver", "/usr/lib/acpp", "/usr/lib/accom", "/usr/lib/ccom", "/usr/lib/uopt",
         "/usr/lib/ugen", "/usr/lib/as0", "/usr/lib/as1", "/usr/bin/ld"]
CC = os.environ.get("CC", "cc")
CFLAGS = os.environ.get("CFLAGS", "-O1").split() + ["-w", "-std=gnu11", f"-I{HERE}"]


def run(cmd):
    r = subprocess.run(cmd, capture_output=True, text=True)
    if r.returncode:
        sys.exit(f"failed: {' '.join(cmd)}\n{r.stdout}{r.stderr}")
    return r.stdout


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--root", required=True)
    ap.add_argument("--out", required=True)
    ap.add_argument("--gen", default="build/recomp", help="where generated C goes")
    ap.add_argument("tools", nargs="*", default=TOOLS)
    a = ap.parse_args()
    py = sys.executable
    with cf.ThreadPoolExecutor(os.cpu_count()) as ex:
        # 1. generate C
        gens = {}
        for t in a.tools:
            gdir = os.path.join(a.gen, t.lstrip("/"))
            gens[t] = gdir
        for t, out in zip(a.tools, ex.map(lambda t: run([py, os.path.join(HERE, "recomp.py"), "--root", a.root,
                                                         t, gens[t], "--chunks", "16"]), a.tools)):
            print(out.strip())
        # 2. compile every chunk (and the runtime once) in parallel
        rt_obj = os.path.join(a.gen, "runtime.o")
        jobs = [([CC, *CFLAGS, "-c", os.path.join(HERE, "runtime.c"), "-o", rt_obj], None)]
        objs = {t: [] for t in a.tools}
        for t, gdir in gens.items():
            for f in sorted(os.listdir(gdir)):
                if f.endswith(".c"):
                    o = os.path.join(gdir, f[:-2] + ".o")
                    objs[t].append(o)
                    jobs.append(([CC, *CFLAGS, "-c", os.path.join(gdir, f), "-o", o], t))
        list(ex.map(lambda j: run(j[0]), jobs))
        # 3. link
        for t in a.tools:
            exe = a.out + t
            os.makedirs(os.path.dirname(exe), exist_ok=True)
            run([CC, "-o", exe, *objs[t], rt_obj, "-lm"])
            print(f"linked {exe}")
    # as on IRIX: /usr/lib/cpp -> ../../lib/cpp (the driver runs it for .s files)
    link = a.out + "/usr/lib/cpp"
    if os.path.lexists(link):
        os.unlink(link)
    os.symlink("../../lib/cpp", link)


if __name__ == "__main__":
    main()
