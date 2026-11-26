#!/usr/bin/env python3
"""Boot a BIOS image in DuckStation and compare its TTY output with the original ROM's.

    tools/bootcheck.py [ROM] [--seconds 15] [--duckstation PATH/DuckStation.app]

ROM defaults to build-nonmatching/scph5501.bin. A private portable copy of DuckStation is set
up under build/duckstation/ (the user's own DuckStation settings are never touched), with TTY
logging on and the BIOS search path pointing at the image under test. Both ROMs are booted to
the shell; the TTY lines (kernel banner, configuration, system ROM and pad driver messages) must
be identical.
"""
import argparse
import glob
import os
import re
import shutil
import subprocess
import sys
import time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ORIG = os.path.join(ROOT, "roms/SCPH-5501.BIN")
WORK = os.path.join(ROOT, "build/duckstation")


def find_app(given):
    for c in ([given] if given else []) + ["/Applications/DuckStation.app",
                                           os.path.expanduser("~/Applications/DuckStation.app"),
                                           os.path.expanduser("~/Downloads/DuckStation.app")]:
        if c and os.path.isdir(c):
            return c
    sys.exit("DuckStation.app not found (pass --duckstation)")


def setup(app):
    dst = os.path.join(WORK, "DuckStation.app")
    data = os.path.join(dst, "Contents/MacOS")   # portable mode keeps everything next to the binary
    if not os.path.isdir(dst):
        os.makedirs(WORK, exist_ok=True)
        shutil.copytree(app, dst, symlinks=True)
        open(os.path.join(data, "portable.txt"), "w").close()
    os.makedirs(os.path.join(data, "bios"), exist_ok=True)
    ini = os.path.join(data, "settings.ini")
    if not os.path.exists(ini) or "TTYLogging" not in open(ini).read():
        # let DuckStation write its full defaults once, then patch them
        p = subprocess.Popen([os.path.join(data, "DuckStation"), "-nogui", "-batch", "-bios"],
                             stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        time.sleep(5)
        p.terminate()
        p.wait()
    s = open(ini).read()
    for key, val in (("SetupWizardIncomplete", "false"), ("ConfirmPowerOff", "false"),
                     ("SaveStateOnExit", "false"), ("TTYLogging", "true"), ("LogToConsole", "true")):
        if re.search(rf"^{key} = ", s, re.M):
            s = re.sub(rf"^{key} = .*$", f"{key} = {val}", s, flags=re.M)
        else:
            s = s.replace("[Main]\n", f"[Main]\n{key} = {val}\n", 1)
    if "PathNTSCU" not in s:
        s = s.replace("[BIOS]\n", "[BIOS]\nSearchDirectory = bios\nPathNTSCU = test.bin\n"
                      "PathNTSCJ = test.bin\nPathPAL = test.bin\n", 1)
    open(ini, "w").write(s)
    return data


def boot(data, rom, seconds):
    shutil.copy(rom, os.path.join(data, "bios/test.bin"))
    log = os.path.join(WORK, "boot.log")
    with open(log, "w") as f:       # a file, not a pipe: a full pipe would stall the emulator
        p = subprocess.Popen([os.path.join(data, "DuckStation"), "-nogui", "-batch", "-bios"],
                             stdout=f, stderr=subprocess.STDOUT)
        time.sleep(seconds)
        p.terminate()
        try:
            p.wait(timeout=5)
        except subprocess.TimeoutExpired:
            p.kill()
            p.wait()
    out = open(log, errors="replace").read()
    out = re.sub(r"\x1b\[[0-9;]*m", "", out)
    return [re.sub(r"^\[[ 0-9.]*\] ", "", l) for l in out.splitlines() if "I/TTY:" in l]


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("rom", nargs="?", default=os.path.join(ROOT, "build-nonmatching/scph5501.bin"))
    ap.add_argument("--seconds", type=float, default=15)
    ap.add_argument("--duckstation")
    a = ap.parse_args()
    data = setup(find_app(a.duckstation))
    want = boot(data, ORIG, a.seconds)
    got = boot(data, a.rom, a.seconds)
    for l in got:
        print("  " + l)
    if not want:
        sys.exit("no TTY output from the original ROM: DuckStation didn't boot")
    if got == want:
        print(f"TTY identical to the original ({len(got)} lines)")
        return 0
    print("TTY differs from the original:")
    for l in want:
        if l not in got:
            print("  missing: " + l)
    return 1


if __name__ == "__main__":
    sys.exit(main())
