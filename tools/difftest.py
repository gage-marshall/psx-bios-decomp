#!/usr/bin/env python3
"""Differential test: run a function from the original ROM and from a C build side by side.

    tools/difftest.py FUNC [--build build-card] [-n 500] [--args SPEC ...] [--seed N] [-v]

Both images run in unicorn from the same randomised memory and arguments. Every call that
leaves FUNC is stubbed: the callee's name and arguments are logged and both runs get the same
scripted return value, so the function is tested alone, without hardware or its callees.
After each run the return value, the call trace and every RAM write are compared.

Build an image with the C first, e.g. for card.c:
    ./configure.py --non-matching --nm-files rom/card --builddir build-card
    ninja -f build-card/build.ninja

Argument specs (one per argument, default "any"):
    any         small int, -1, or a pointer into random memory
    int:A..B    integer in [A, B]           e.g. int:0..0x1f
    ptr         pointer to random memory    str  pointer to a short random string
    val:X       the constant X
"""
import argparse
import glob
import random
import re
import struct
import subprocess
import sys
import os

from unicorn import (Uc, UC_ARCH_MIPS, UC_MODE_MIPS32, UC_MODE_LITTLE_ENDIAN, UC_HOOK_CODE, UcError,
                     UC_HOOK_MEM_READ_UNMAPPED, UC_HOOK_MEM_WRITE_UNMAPPED)
from unicorn.mips_const import *

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ROM = os.path.join(ROOT, "roms/3.0a_SCPH-5501.bin")
RAM_SIZE = 0x200000
STOP = 0x1FC7FFF0          # return address sentinel (inside ROM space, never code)
SP = 0x801FFF00
BUF = 0x80100000           # random buffers for pointer arguments
STR = 0x80180000
ARGREGS = [UC_MIPS_REG_A0, UC_MIPS_REG_A1, UC_MIPS_REG_A2, UC_MIPS_REG_A3]
NORETURN = {"longjmp", "SystemError", "SystemErrorExit"}


def phys(a):
    return a & 0x1FFFFFFF


def orig_symbols():
    syms = {}
    for f in glob.glob(os.path.join(ROOT, "asm/rom/*.s")):
        for m in re.finditer(r"glabel (\w+)\n(?:.*\n)*?\s*/\* ([0-9A-F]+) ([0-9A-F]+) ", open(f).read()):
            syms[m.group(1)] = int(m.group(3), 16)
    for line in open(os.path.join(ROOT, "symbol_addrs.txt")):
        m = re.match(r"(\w+) = (0x[0-9A-Fa-f]+);", line)
        if m and int(m.group(2), 16) >= 0xBFC00000:
            syms.setdefault(m.group(1), int(m.group(2), 16))
    return syms


def build_symbols(build):
    out = subprocess.run([os.path.join(ROOT, "build/newscc/usr/bin/nm2.11"), "-B",
                          os.path.join(ROOT, build, "rom.out")], capture_output=True, text=True,
                         env=dict(os.environ, NEWSCC_TIME="0")).stdout
    syms = {}
    for line in out.splitlines():
        p = line.split()
        if len(p) == 3 and p[1] in "TtDdBbRr":
            syms[p[2]] = int(p[0], 16)
    return syms


def arities():
    """Parameter counts from the prototypes and definitions in src/ (unknown callee: 4)."""
    ar = {}
    for f in glob.glob(os.path.join(ROOT, "src/*/*.c")) + glob.glob(os.path.join(ROOT, "include/*.h")):
        for m in re.finditer(r"^[A-Za-z_][\w \t\*]*?\b(\w+)\s*\(([^;{}()]*(?:\([^)]*\)[^;{}()]*)*)\)\s*[;{\n]",
                             open(f).read(), re.M):
            params = m.group(2).strip()
            n = 0 if params in ("", "void") else params.count(",") + 1
            if "..." in params:
                n = 6
            ar.setdefault(m.group(1), n)
    return ar


ARITY = arities()


def func_size(syms, name):
    a = syms[name]
    later = sorted(v for v in syms.values() if v > a and v < 0xBFC80000)
    return (later[0] if later else a + 0x1000) - a


class Runner:
    def __init__(self, rom, syms, func):
        self.rom, self.syms, self.func = rom, syms, func
        self.start = syms[func]
        self.end = self.start + func_size(syms, func)
        self.names = {}
        for n, a in syms.items():
            self.names.setdefault(a, n)

    def rom_value(self, v):
        """A pointer into ROM: a function by name, a string by its contents (data layout
        may differ between the images), anything else by name or value."""
        if not 0xBFC00000 <= v < 0xBFC80000:
            return v
        n = self.names.get(v)
        if n and not n.startswith("D_"):
            return n
        o = v - 0xBFC00000
        end = self.rom.find(b"\0", o, o + 256)
        if end > o and all(32 <= c < 127 or c in (9, 10) for c in self.rom[o:end]):
            return "str:" + self.rom[o:end].decode()
        return n or v

    def run(self, ram, args, script, limit=2_000_000):
        uc = Uc(UC_ARCH_MIPS, UC_MODE_MIPS32 + UC_MODE_LITTLE_ENDIAN)
        uc.mem_map(0, RAM_SIZE)
        uc.mem_write(0, bytes(ram))
        uc.mem_map(0x1F800000, 0x4000)       # scratchpad + I/O (writes logged via RAM diff only)
        uc.mem_map(0x1FC00000, 0x80000)
        uc.mem_write(0x1FC00000, self.rom)
        uc.reg_write(UC_MIPS_REG_SP, SP)
        uc.reg_write(UC_MIPS_REG_RA, STOP | 0xA0000000)
        stack_args = []
        for i, v in enumerate(args):
            if i < 4:
                uc.reg_write(ARGREGS[i], v & 0xFFFFFFFF)
            else:
                stack_args.append(v)
        for i, v in enumerate(stack_args):
            uc.mem_write(phys(SP + 16 + 4 * i), struct.pack("<I", v & 0xFFFFFFFF))
        trace, state = [], {"steps": 0, "result": None}

        def hook(uc, addr, size, _):
            state["steps"] += 1
            if state["steps"] > limit:
                state["result"] = "TIMEOUT"
                uc.emu_stop()
                return
            a = addr | 0xA0000000 if addr < 0x20000000 else addr
            if phys(a) == phys(STOP):
                state["result"] = ("ret", uc.reg_read(UC_MIPS_REG_V0))
                uc.emu_stop()
                return
            if phys(self.start) <= phys(a) < phys(self.end):
                return
            # a call out of the function: stub it
            name = self.names.get(a) or self.names.get(a ^ 0x20000000) or f"?{a:08x}"
            regs = [uc.reg_read(r) for r in ARGREGS]
            sp = uc.reg_read(UC_MIPS_REG_SP)
            regs += list(struct.unpack("<2I", uc.mem_read(phys(sp + 16), 8)))
            regs = [self.rom_value(v) for v in regs]
            regs = regs[:ARITY.get(name, 4)]
            # addresses of stack locals move with the frame layout: compare them by kind only
            regs = ["&stack" if isinstance(v, int) and SP - 0x2000 <= v < SP + 0x100 else v for v in regs]
            trace.append((name, tuple(regs)))
            if name in NORETURN:
                state["result"] = ("noreturn", name)
                uc.emu_stop()
                return
            uc.reg_write(UC_MIPS_REG_V0, script(len(trace) - 1, name) & 0xFFFFFFFF)
            uc.reg_write(UC_MIPS_REG_PC, uc.reg_read(UC_MIPS_REG_RA))

        def unmapped(uc, access, addr, size, value, _):
            # wild pointers from random memory: give them zero pages (same in both runs)
            page = addr & ~0xFFF
            try:
                uc.mem_map(page, 0x1000)
            except UcError:
                return False
            return True

        uc.hook_add(UC_HOOK_CODE, hook)
        uc.hook_add(UC_HOOK_MEM_READ_UNMAPPED | UC_HOOK_MEM_WRITE_UNMAPPED, unmapped)
        try:
            uc.emu_start(self.start, 0xFFFFFFFF)
        except UcError as e:
            state["result"] = ("fault", str(e), hex(uc.reg_read(UC_MIPS_REG_PC)))
        mem = bytes(uc.mem_read(0, RAM_SIZE))
        return state["result"], trace, mem


def gen_arg(rng, spec):
    if spec.startswith("int:"):
        lo, hi = (int(x, 0) for x in spec[4:].split(".."))
        return rng.randint(lo, hi)
    if spec.startswith("val:"):
        return int(spec[4:], 0)
    if spec == "ptr":
        return BUF + 4 * rng.randrange(0, 0x1000)
    if spec == "str":
        return STR + 0x40 * rng.randrange(0, 0x100)
    return rng.choice([rng.randint(0, 40), -1, BUF + 4 * rng.randrange(0, 0x1000), rng.randint(0, 0xFFFF)])


def make_ram(rng):
    ram = bytearray(RAM_SIZE)
    # BIOS data/bss area and the argument buffers: random but structured enough to reach code
    for base, size in ((0x9000, 0x3200), (0x100000, 0x4000)):
        ram[base:base + size] = bytes(rng.choice((0, 0, 0xFF, rng.randrange(256))) for _ in range(size))
    for i in range(0x100):  # short strings, mostly printable
        s = bytes(rng.choice(b"ABCD*?\\:.bu0123") for _ in range(rng.randint(0, 20))) + b"\0"
        o = 0x180000 + 0x40 * i
        ram[o:o + len(s)] = s
    return ram


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("func")
    ap.add_argument("--build", default="build-card")
    ap.add_argument("-n", type=int, default=300)
    ap.add_argument("--args", nargs="*", default=[])
    ap.add_argument("--seed", type=int, default=1)
    ap.add_argument("-v", action="store_true")
    a = ap.parse_args()

    rom_o = open(ROM, "rb").read()
    rom_b = open(os.path.join(ROOT, a.build, "scph5501.bin"), "rb").read()
    so = orig_symbols()
    so.update(build_symbols("build"))          # the byte-exact build names C-built code too
    sb = build_symbols(a.build)
    ro, rb = Runner(rom_o, so, a.func), Runner(rom_b, sb, a.func)
    nargs = max(len(a.args), 4)
    fails = 0
    for t in range(a.n):
        rng = random.Random(a.seed * 100003 + t)
        ram = make_ram(rng)
        args = [gen_arg(rng, a.args[i] if i < len(a.args) else "any") for i in range(nargs)]
        rets = [rng.choice([0, 1, -1, 0, 1, rng.randint(0, 20), rng.randint(0, 0xFFFF)]) for _ in range(4096)]
        script = lambda i, name: rets[i % len(rets)]
        res_o, tr_o, mem_o = ro.run(ram, args, script)
        res_b, tr_b, mem_b = rb.run(ram, args, script)
        lo, hi = phys(SP) - 0x2000, phys(SP) + 0x100        # stack frames differ legitimately
        writes = [i for i in range(0, RAM_SIZE, 4) if not lo <= i < hi and mem_o[i:i + 4] != mem_b[i:i + 4]]
        both_fault = bool(res_o and res_b and res_o[0] == res_b[0] == "fault")
        same_res = res_o == res_b or both_fault
        if both_fault:
            writes = []   # which stores landed before the fault depends on scheduling
        if same_res and tr_o == tr_b and not writes:
            continue
        fails += 1
        if fails <= 5 or a.v:
            print(f"test {t}: args {[hex(x & 0xFFFFFFFF) for x in args]}")
            if res_o != res_b:
                print(f"  result: ROM {res_o}  C {res_b}")
            if tr_o != tr_b:
                k = next((i for i, (x, y) in enumerate(zip(tr_o, tr_b)) if x != y), min(len(tr_o), len(tr_b)))
                print(f"  calls diverge at #{k}: ROM {tr_o[k] if k < len(tr_o) else 'end'}")
                print(f"  {' ' * (len(str(k)) + 19)}C   {tr_b[k] if k < len(tr_b) else 'end'}")
            for i in writes[:6]:
                print(f"  mem {0x80000000 + i:08x}: ROM {mem_o[i:i+4].hex()}  C {mem_b[i:i+4].hex()}")
    print(f"{a.func}: {a.n - fails}/{a.n} runs identical")
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
