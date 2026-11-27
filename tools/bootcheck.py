#!/usr/bin/env python3
"""Boot a BIOS image in DuckStation and compare its TTY output with the original ROM's.

    tools/bootcheck.py [ROM] [--seconds 15] [--duckstation PATH/DuckStation.app]

ROM defaults to build-nonmatching/scph5501.bin. A private portable copy of DuckStation is set
up under build/duckstation/ (the user's own DuckStation settings are never touched), with TTY
logging on and the BIOS search path pointing at the image under test. Both ROMs are booted to
the shell; the TTY lines (kernel banner, configuration, system ROM and pad driver messages) must
be identical, and the last frame (DuckStation's window, captured with screencapture just before
it is closed) must look the same: the TTY alone misses a corrupted or blank screen. Both frames
are kept as build/duckstation/last_{orig,test}.png. Capturing needs the Screen Recording
permission for the terminal (System Settings > Privacy & Security); without it the frame check
is skipped with a note.
"""
import argparse
import ctypes
import ctypes.util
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


def window_of(pid):
    """The CGWindowID of the largest on-screen window owned by pid (CoreGraphics via ctypes)."""
    cg = ctypes.cdll.LoadLibrary(ctypes.util.find_library("CoreGraphics"))
    cf = ctypes.cdll.LoadLibrary(ctypes.util.find_library("CoreFoundation"))
    cg.CGWindowListCopyWindowInfo.restype = ctypes.c_void_p
    cg.CGWindowListCopyWindowInfo.argtypes = [ctypes.c_uint32, ctypes.c_uint32]
    cf.CFArrayGetCount.restype = ctypes.c_long
    cf.CFArrayGetCount.argtypes = [ctypes.c_void_p]
    cf.CFArrayGetValueAtIndex.restype = ctypes.c_void_p
    cf.CFArrayGetValueAtIndex.argtypes = [ctypes.c_void_p, ctypes.c_long]
    cf.CFDictionaryGetValue.restype = ctypes.c_void_p
    cf.CFDictionaryGetValue.argtypes = [ctypes.c_void_p, ctypes.c_void_p]
    cf.CFStringCreateWithCString.restype = ctypes.c_void_p
    cf.CFStringCreateWithCString.argtypes = [ctypes.c_void_p, ctypes.c_char_p, ctypes.c_uint32]
    cf.CFNumberGetValue.argtypes = [ctypes.c_void_p, ctypes.c_int, ctypes.c_void_p]
    cg.CGRectMakeWithDictionaryRepresentation.argtypes = [ctypes.c_void_p, ctypes.c_void_p]

    def key(k):
        return cf.CFStringCreateWithCString(None, k.encode(), 0x08000100)   # UTF-8

    def num(d, k):
        v = ctypes.c_int64(0)
        ref = cf.CFDictionaryGetValue(d, key(k))
        if ref:
            cf.CFNumberGetValue(ref, 4, ctypes.byref(v))                     # kCFNumberSInt64Type
        return v.value

    rect = (ctypes.c_double * 4)()
    arr = cg.CGWindowListCopyWindowInfo(1, 0)                                # on-screen windows
    best, area = None, 0
    for i in range(cf.CFArrayGetCount(arr)):
        d = cf.CFArrayGetValueAtIndex(arr, i)
        if num(d, "kCGWindowOwnerPID") != pid:
            continue
        b = cf.CFDictionaryGetValue(d, key("kCGWindowBounds"))
        if b and cg.CGRectMakeWithDictionaryRepresentation(b, rect) and rect[2] * rect[3] > area:
            best, area = num(d, "kCGWindowNumber"), rect[2] * rect[3]
    return best


def read_bmp(path):
    """(width, height, rows of (r, g, b) bytes) from a 24/32-bit BMP (what screencapture -t bmp writes)."""
    d = open(path, "rb").read()
    off, w, h, bpp = struct_u("<I", d, 10), struct_u("<i", d, 18), struct_u("<i", d, 22), struct_u("<H", d, 28)
    step = bpp // 8
    stride = (w * step + 3) & ~3
    rows = []
    for y in range(abs(h)):
        r = d[off + y * stride: off + y * stride + w * step]
        rows.append(bytes(r[x * step + c] for x in range(w) for c in (2, 1, 0)))
    if h > 0:
        rows.reverse()
    return w, abs(h), rows


def struct_u(fmt, d, o):
    import struct
    return struct.unpack_from(fmt, d, o)[0]


def frame_diff(a, b):
    """Fraction of pixels that differ by more than 32 in some channel (None if sizes differ)."""
    wa, ha, ra = read_bmp(a)
    wb, hb, rb = read_bmp(b)
    if (wa, ha) != (wb, hb):
        return None
    top = round(64 * wa / 1280)      # the window's title bar (the title names the BIOS by its hash)
    ra, rb, ha = ra[top:], rb[top:], ha - top
    bad = 0
    for x, y in zip(ra, rb):
        for i in range(0, len(x), 3):
            if max(abs(x[i] - y[i]), abs(x[i + 1] - y[i + 1]), abs(x[i + 2] - y[i + 2])) > 32:
                bad += 1
    return bad / (wa * ha)


def boot(data, rom, seconds, shot=None):
    shutil.copy(rom, os.path.join(data, "bios/test.bin"))
    log = os.path.join(WORK, "boot.log")
    with open(log, "w") as f:       # a file, not a pipe: a full pipe would stall the emulator
        p = subprocess.Popen([os.path.join(data, "DuckStation"), "-nogui", "-batch", "-bios"],
                             stdout=f, stderr=subprocess.STDOUT)
        time.sleep(seconds)
        if shot:
            if os.path.exists(shot):
                os.remove(shot)
            wid = window_of(p.pid)
            if wid:
                subprocess.run(["screencapture", "-x", "-o", "-t", "bmp", f"-l{wid}", shot],
                               stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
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
    ap.add_argument("--frame-tolerance", type=float, default=0.02,
                    help="fraction of pixels allowed to differ in the last frame (default 0.02)")
    a = ap.parse_args()
    data = setup(find_app(a.duckstation))
    shots = [os.path.join(WORK, f"last_{n}.bmp") for n in ("orig", "test")]
    want = boot(data, ORIG, a.seconds, shots[0])
    got = boot(data, a.rom, a.seconds, shots[1])
    for l in got:
        print("  " + l)
    if not want:
        sys.exit("no TTY output from the original ROM: DuckStation didn't boot")
    ok = got == want
    if ok:
        print(f"TTY identical to the original ({len(got)} lines)")
    else:
        print("TTY differs from the original:")
        for l in want:
            if l not in got:
                print("  missing: " + l)
    if all(os.path.exists(s) for s in shots):
        for s in shots:
            subprocess.run(["sips", "-s", "format", "png", s, "--out", s[:-4] + ".png"],
                           stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        frac = frame_diff(*shots)
        if frac is None:
            print("last frame: window sizes differ (see build/duckstation/last_*.png)")
            ok = False
        elif frac > a.frame_tolerance:
            print(f"last frame differs: {frac:.1%} of pixels (see build/duckstation/last_*.png)")
            ok = False
        else:
            print(f"last frame matches ({frac:.2%} of pixels differ)")
    else:
        print("last frame not checked: no window capture (Screen Recording permission for the terminal?)")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
