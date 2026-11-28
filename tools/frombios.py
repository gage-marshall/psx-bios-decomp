#!/usr/bin/env python3
"""Take a ROM range from another BIOS's build, for bytes two BIOSes have identically.

    tools/frombios.py <bios> <lo> <hi> <out>

Configures and builds <bios> (its build checks its SHA1), then writes its image's bytes lo..hi to
out (only when they changed, so ninja's restat skips the rest). SCPH-5903's first half is
SCPH-5000's v2.2J image byte for byte: its layout says so with a `from_bios: scph5000` piece.
"""
import os
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
bios, lo, hi, out = sys.argv[1], int(sys.argv[2], 0), int(sys.argv[3], 0), sys.argv[4]
py = os.path.join(ROOT, ".venv", "bin", "python")
if not os.path.exists(os.path.join(ROOT, "build", bios, "build.ninja")):
    subprocess.run([py, "configure.py", "--bios", bios], cwd=ROOT, check=True, stdout=subprocess.DEVNULL)
r = subprocess.run(["ninja", "-f", f"build/{bios}/build.ninja"], cwd=ROOT, capture_output=True, text=True)
if r.returncode != 0 or f"build/{bios}/{bios}.bin" not in r.stdout + r.stderr and not os.path.exists(
        os.path.join(ROOT, "build", bios, f"{bios}.ok")):
    sys.exit(f"frombios: building {bios} failed:\n{r.stdout[-2000:]}{r.stderr[-2000:]}")
data = open(os.path.join(ROOT, "build", bios, f"{bios}.bin"), "rb").read()[lo:hi]
if not os.path.exists(out) or open(out, "rb").read() != data:
    open(out, "wb").write(data)
