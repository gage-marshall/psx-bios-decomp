#!/usr/bin/env python3
"""Build the irix4cc sysroot (MIPS compilers 2.10 + IRIX 4 runtime) from SGI media.

    tools/irix4cc/mksysroot.py --ido "IRIS Development Option 4.0 812-0017-001.iso" \\
                               --irix "IRIX 4.0.2 (February 1992).iso" --out ref/irix4-root

Nothing from SGI is shipped with this project: you supply your own discs.
  * IDO 4.0 (MIPS compilers 2.10): cc driver, acpp/accom/ccom, uopt, ugen, as0/as1,
    ld, libraries and headers.
  * IRIX 4.0.x base OS (eoe1): /lib/libc_s, the static shared C library that the
    2.10 tools are linked against, and /lib/cpp, plus system headers.
Key binaries are checked against MANIFEST so everyone builds with identical tools.
"""
import argparse
import hashlib
import os
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
SGI = os.path.join(HERE, "..", "sgi")

# sha1 of the binaries that determine code generation (IDO 4.0 / IRIX 4.0.2).
MANIFEST = {
    "usr/lib/driver": "b9b38a225d50df65ecf62cb0cdb5f7a49fc90db2",
    "usr/lib/acpp": "6e15775e27ce41f1d5189de7348c18cb6890c453",
    "usr/lib/accom": "e50bc7a168806d6f7ac76941618609516d30654f",
    "usr/lib/ccom": "77cf7a21853a368d884d2567dad12ae33a24de9f",
    "usr/lib/uopt": "2f6c7240ac3e95431a06b90ed684c9b771cf2f88",
    "usr/lib/ugen": "0a41a48f4cb025957a040ddcc2d6abf58bb6e3ab",
    "usr/lib/as0": "cdfc396344b989ad42ffd364455330ba04438e80",
    "usr/lib/as1": "ef8df19d6d01257e9654fd732a0c5fb4bf87379c",
    "lib/libc_s": "e9e8498e3609c111fa1ad662c9e37278a5d923f6",
    "lib/cpp": "69e3410fe8140b754efaa2389c58e8c7ec705cdc",
}


def run(*args):
    subprocess.run([sys.executable, *args], check=True)


def find_dist(root):
    d = os.path.join(root, "dist")
    return d if os.path.isdir(d) else root


def sha1(path):
    return hashlib.sha1(open(path, "rb").read()).hexdigest()


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--ido", required=True, help="IRIS Development Option 4.0 disc image")
    ap.add_argument("--irix", required=True, help="IRIX 4.0.x base OS disc image")
    ap.add_argument("--out", required=True)
    ap.add_argument("--keep-going", action="store_true", help="don't fail on checksum mismatch")
    a = ap.parse_args()

    out = os.path.abspath(a.out)
    with tempfile.TemporaryDirectory() as tmp:
        ido_fs, irix_fs = os.path.join(tmp, "ido"), os.path.join(tmp, "irix")
        ido_x, irix_x = os.path.join(tmp, "ido-x"), os.path.join(tmp, "irix-x")
        print("extracting EFS filesystems...")
        run(os.path.join(SGI, "efs.py"), a.ido, "extract", ido_fs)
        run(os.path.join(SGI, "efs.py"), a.irix, "extract", irix_fs)
        print("unpacking inst packages...")
        for product in ("dev", "c"):
            run(os.path.join(SGI, "inst.py"), find_dist(ido_fs), product, ido_x, "usr/lib/", "usr/bin/", "usr/include/")
        run(os.path.join(SGI, "inst.py"), find_dist(irix_fs), "eoe1", irix_x, "lib/libc_s", "lib/cpp", "usr/include/")

        if os.path.exists(out):
            shutil.rmtree(out)
        for d in ("lib", "usr/lib", "usr/bin", "usr/include", "tmp"):
            os.makedirs(os.path.join(out, d), exist_ok=True)
        shutil.copytree(os.path.join(irix_x, "usr/include"), os.path.join(out, "usr/include"), dirs_exist_ok=True)
        shutil.copytree(os.path.join(ido_x, "usr/include"), os.path.join(out, "usr/include"), dirs_exist_ok=True)
        shutil.copytree(os.path.join(ido_x, "usr/lib"), os.path.join(out, "usr/lib"), dirs_exist_ok=True)
        shutil.copytree(os.path.join(ido_x, "usr/bin"), os.path.join(out, "usr/bin"), dirs_exist_ok=True)
        for f in ("libc_s", "cpp"):
            shutil.copy2(os.path.join(irix_x, "lib", f), os.path.join(out, "lib", f))
        # As on IRIX (eoe1): /usr/lib/cpp -> ../../lib/cpp; the driver uses it for .s files.
        os.symlink("../../lib/cpp", os.path.join(out, "usr/lib/cpp"))

    bad = 0
    for rel, want in MANIFEST.items():
        p = os.path.join(out, rel)
        got = sha1(p) if os.path.exists(p) else "missing"
        ok = got == want
        bad += not ok
        print(f"{'ok ' if ok else 'BAD'} {rel} {got}")
    if bad and not a.keep_going:
        sys.exit(f"{bad} file(s) differ from the manifest")
    print(f"sysroot ready: {out}")


if __name__ == "__main__":
    main()
