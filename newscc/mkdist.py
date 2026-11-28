#!/usr/bin/env python3
"""Build newscc: Sony NEWS-OS 4.2.1R's MIPS compilers 2.11, statically recompiled to native code.

    mkdist.py --cc CC.211 [--man MAN] --out <prefix>

CC.211 and MAN are packages from the NEWS-OS 4.2.1R distribution disc (compress'd tar
archives, as stored on the disc; an extracted directory works too). The result is an
installable prefix laid out like NEWS-OS itself:

    <prefix>/usr/bin/cc2.11, as2.11, ld2.11, ar2.11, nm2.11, ... (the package's own links)
    <prefix>/usr/lib/cmplrs/cc2.11/   driver2.11 cpp2.11 ccom2.11 uopt2.11 ugen2.11 as12.11 ...
    <prefix>/usr/include, usr/lib/*.a  NEWS-OS headers and libraries (MIPS objects, as shipped)
    <prefix>/usr/man/man1/             the compiler tools' manual pages (from MAN)

Every MIPS executable in the package is replaced by a native recompilation (recomp.py +
runtime.c); everything else is copied unchanged. Needs Python 3 with rabbitizer, a C compiler
($CC, default cc) and `uncompress` or `gzip`.
"""
import argparse
import concurrent.futures as cf
import os
import shutil
import struct
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
CC = os.environ.get("CC", "cc")
CFLAGS = os.environ.get("CFLAGS", "-O1").split() + ["-w", "-std=gnu11", f"-I{HERE}"]
MAN_PAGES = {"cc", "as", "ld", "cpp", "ar", "nm", "size", "strip", "dis", "odump", "stdump", "cord",
             "ftoc", "lint", "prof", "pixie", "dbx", "mkshlib", "btou", "utob", "ppu"}


def run(cmd):
    r = subprocess.run(cmd, capture_output=True, text=True)
    if r.returncode:
        raise RuntimeError(f"{' '.join(cmd)}\n{r.stdout}{r.stderr}")
    return r.stdout


def unpack(src, dest, members=()):
    """CC.211 / MAN: compress'd tar, plain tar, or an already extracted directory."""
    if os.path.isdir(src):
        shutil.copytree(src, dest, symlinks=True, dirs_exist_ok=True)
        return
    with open(src, "rb") as f:
        magic = f.read(2)
    os.makedirs(dest, exist_ok=True)
    tarfile_ = src
    if magic == b"\x1f\x9d":
        # (files, not pipes fed from Python: piping the data into uncompress/tar can stall)
        tarfile_ = os.path.join(dest, ".unpack.tar")
        for tool in (["uncompress", "-c"], ["gzip", "-dc"]):
            try:
                with open(src, "rb") as fi, open(tarfile_, "wb") as fo:
                    subprocess.run(tool, stdin=fi, stdout=fo, check=True)
                break
            except (OSError, subprocess.CalledProcessError):
                continue
        else:
            sys.exit(f"{src}: needs `uncompress` or `gzip` to decompress")
    subprocess.run(["tar", "-xf", tarfile_, "-C", dest, *members], check=True)
    if tarfile_ != src:
        os.remove(tarfile_)


def is_mips_exec(path):
    if os.path.islink(path) or not os.path.isfile(path) or path.endswith((".a", ".o")) or ".o2." in path:
        return False
    with open(path, "rb") as f:
        h = f.read(20)
    if len(h) < 20:
        return False
    magic, _, _, _, _, _, flags = struct.unpack(">HHIIIHH", h)
    return magic in (0x160, 0x162) and flags & 0x0002  # F_EXEC


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--cc", required=True, help="CC.211 package (or extracted directory)")
    ap.add_argument("--man", help="MAN package, for the compiler manual pages")
    ap.add_argument("--out", required=True, help="install prefix to create")
    ap.add_argument("--gen", help="keep generated C here (default: a temporary directory)")
    a = ap.parse_args()
    out = os.path.abspath(a.out)
    os.makedirs(out, exist_ok=True)

    print("unpacking", a.cc)
    unpack(a.cc, out)
    # /usr/bin/cc etc. point at usr/lib/cmplrs/cc, NEWS-OS's selected compiler version
    cur = os.path.join(out, "usr/lib/cmplrs/cc")
    if not os.path.lexists(cur):
        os.symlink("cc2.11", cur)
    exes = sorted(os.path.relpath(os.path.join(d, f), out) for d, _, fs in os.walk(out) for f in fs
                  if is_mips_exec(os.path.join(d, f)))
    gen = a.gen or tempfile.mkdtemp(prefix="newscc-gen-")
    os.makedirs(gen, exist_ok=True)
    rt_obj = os.path.join(gen, "runtime.o")
    run([CC, *CFLAGS, "-c", os.path.join(HERE, "runtime.c"), "-o", rt_obj])

    def build(rel):
        guest = "/" + rel
        gdir = os.path.join(gen, rel)
        try:
            msg = run([sys.executable, os.path.join(HERE, "recomp.py"), "--root", out, guest, gdir,
                       "--chunks", "8"]).strip()
            objs = []
            for f in sorted(os.listdir(gdir)):
                if f.endswith(".c"):
                    o = os.path.join(gdir, f[:-2] + ".o")
                    run([CC, *CFLAGS, "-c", os.path.join(gdir, f), "-o", o])
                    objs.append(o)
            exe = os.path.join(out, rel)
            tmp = exe + ".native"
            run([CC, "-o", tmp, *objs, rt_obj, "-lm"])
            os.replace(tmp, exe)
            return rel, None, msg
        except RuntimeError as e:
            return rel, str(e).strip().splitlines()[-1], None

    print(f"recompiling {len(exes)} executables")
    failed = []
    with cf.ThreadPoolExecutor(os.cpu_count()) as ex:
        for rel, error, msg in ex.map(build, exes):
            if error:
                failed.append(rel)
                print(f"  FAILED {rel}: {error}")
            else:
                print(f"  {rel}")

    if a.man:
        print("manual pages from", a.man)
        with tempfile.TemporaryDirectory() as t:
            unpack(a.man, t, ["./usr/man/C/man1"])
            src = os.path.join(t, "usr/man/C/man1")
            dst = os.path.join(out, "usr/man/man1")
            os.makedirs(dst, exist_ok=True)
            for f in sorted(os.listdir(src)) if os.path.isdir(src) else []:
                if f.rsplit(".", 1)[0] in MAN_PAGES:
                    shutil.copy2(os.path.join(src, f), dst)
                    print("  man1/" + f)
    if not a.gen:
        shutil.rmtree(gen, ignore_errors=True)
    print(f"done: {out} ({len(exes) - len(failed)} native executables"
          + (f", {len(failed)} failed: {' '.join(failed)}" if failed else "") + ")")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
