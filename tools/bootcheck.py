#!/usr/bin/env python3
"""Boot a BIOS image in DuckStation and compare its TTY output with the original ROM's.

    tools/bootcheck.py [ROM] [--seconds 15] [--duckstation PATH/DuckStation.app]

ROM defaults to build-nonmatching/scph5501.bin. A private portable copy of DuckStation is set
up under build/duckstation/ (the user's own DuckStation settings are never touched), with TTY
logging on and the BIOS search path pointing at the image under test. Both ROMs are booted to
the shell; the TTY lines (kernel banner, configuration, system ROM and pad driver messages) must
be identical, and the last frame (DuckStation's window, captured with screencapture just before
it is closed) must look the same: the TTY alone misses a corrupted or blank screen. Both frames
are kept as build/duckstation/<screen>_{orig,test}.png. Scenarios (each a fresh boot of both
ROMs): the main menu, and with button presses posted to DuckStation the memory card manager and
the CD player. Capturing needs the Screen Recording permission for the terminal, the button
presses the Accessibility permission (System Settings > Privacy & Security); without them those
checks are skipped with a note.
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
ORIG = os.path.join(ROOT, "roms/3.0a_SCPH-5501.bin")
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
    # controller 1: the plain digital pad the shell expects (keyboard bindings as KEYS)
    s = re.sub(r"(\[Pad1\]\n(?:[^\[]*\n)*?)Type = \w+", r"\1Type = DigitalController", s, count=1)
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


# macOS virtual key codes of the controller bindings (settings.ini [Pad1]: Cross = K, ...)
KEYS = {"cross": 40, "circle": 37, "triangle": 34, "start": 36, "up": 126, "down": 125,
        "left": 123, "right": 124}

# what each run does once the shell is up: (seconds after start, button) presses, then the
# frame is captured; each scenario is a fresh boot of both ROMs. The presses wait until the
# main menu takes input (it is up ~13-15 s after start; earlier presses can be lost).
SCENARIOS = {
    "menu": [],
    "memcard": [(18, "cross")],                    # the pointer starts on MEMORY CARD
    "cdplayer": [(18, "down"), (19, "cross")],
}


def press(pid, button):
    """Post a key press to DuckStation's process (needs the Accessibility permission)."""
    cg = ctypes.cdll.LoadLibrary(ctypes.util.find_library("CoreGraphics"))
    cg.CGEventCreateKeyboardEvent.restype = ctypes.c_void_p
    cg.CGEventCreateKeyboardEvent.argtypes = [ctypes.c_void_p, ctypes.c_uint16, ctypes.c_bool]
    cg.CGEventPostToPid.argtypes = [ctypes.c_int, ctypes.c_void_p]
    for down in (True, False):
        cg.CGEventPostToPid(pid, cg.CGEventCreateKeyboardEvent(None, KEYS[button], down))
        time.sleep(0.15)


def input_allowed():
    a = ctypes.cdll.LoadLibrary(ctypes.util.find_library("ApplicationServices"))
    a.AXIsProcessTrusted.restype = ctypes.c_bool
    return a.AXIsProcessTrusted()


def boot(data, rom, seconds, shot=None, inputs=()):
    shutil.copy(rom, os.path.join(data, "bios/test.bin"))
    log = os.path.join(WORK, "boot.log")
    with open(log, "w") as f:       # a file, not a pipe: a full pipe would stall the emulator
        p = subprocess.Popen([os.path.join(data, "DuckStation"), "-nogui", "-batch", "-bios"],
                             stdout=f, stderr=subprocess.STDOUT)
        t0 = time.time()
        for at, button in inputs:
            time.sleep(max(0, at - (time.time() - t0)))
            press(p.pid, button)
        time.sleep(max(0, seconds - (time.time() - t0)))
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
    ap.add_argument("--screens", default="all",
                    help="comma-separated scenarios (menu, memcard, cdplayer; default all)")
    ap.add_argument("--frame-tolerance", type=float, default=0.02,
                    help="fraction of pixels allowed to differ in the last frame (default 0.02)")
    a = ap.parse_args()
    data = setup(find_app(a.duckstation))
    ok = True
    names = list(SCENARIOS) if a.screens == "all" else a.screens.split(",")
    if any(SCENARIOS[n] for n in names) and not input_allowed():
        print("note: no Accessibility permission for the terminal, so no button presses: only the menu")
        names = [n for n in names if not SCENARIOS[n]]
    for name in names:
        shots = [os.path.join(WORK, f"{name}_{n}.bmp") for n in ("orig", "test")]
        # presses come once the menu takes input (~15 s in); capture 8 s after the last one
        secs = max(a.seconds, max((t for t, _ in SCENARIOS[name]), default=0) + 8)
        want = boot(data, ORIG, secs, shots[0], SCENARIOS[name])
        got = boot(data, a.rom, secs, shots[1], SCENARIOS[name])
        if not want:
            sys.exit("no TTY output from the original ROM: DuckStation didn't boot")
        if name == names[0]:
            for l in got:
                print("  " + l)
        if got == want:
            print(f"{name}: TTY identical ({len(got)} lines)")
        else:
            ok = False
            print(f"{name}: TTY differs from the original:")
            for l in want:
                if l not in got:
                    print("  missing: " + l)
        if all(os.path.exists(x) for x in shots):
            for x in shots:
                subprocess.run(["sips", "-s", "format", "png", x, "--out", x[:-4] + ".png"],
                               stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
            frac = frame_diff(*shots)
            if frac is None:
                print(f"{name}: window sizes differ (see build/duckstation/{name}_*.png)")
                ok = False
            elif frac > a.frame_tolerance:
                print(f"{name}: last frame differs: {frac:.1%} of pixels (see build/duckstation/{name}_*.png)")
                ok = False
            else:
                print(f"{name}: last frame matches ({frac:.2%} of pixels differ)")
        else:
            print(f"{name}: last frame not checked: no window capture (Screen Recording permission?)")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
