#!/usr/bin/env python3
"""Compile a C file with MIPS 2.10 and compare it, function by function, with the
splat asm file it replaces.

    tools/check.py src/rom/foo.c asm/rom/text_1b80.s          # summary
    tools/check.py src/rom/foo.c asm/rom/text_1b80.s -d func   # aligned diff of one function
    tools/check.py --draft asm/rom/text_1b80.s > src/rom/foo.c # m2c first draft

A file is ready to switch from `asm` to `c` in scph5501.yaml when every function
MATCHes and the object's .text is exactly the asm file's size.
"""
import argparse
import os
import re
import struct
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "tools"))
from match import load_function, function_relocs  # noqa: E402

# CHECK_NATIVE / CHECK_SYSROOT select another recompiled toolchain (e.g. build/irix4-native for
# plain 2.10). The default is the build's: 2.10 with IDO 4.0.1's ugen (configure.py MIXDIR).
NATIVE = os.path.join(ROOT, os.environ.get("CHECK_NATIVE", "build/bios-native"))
# Default: the BIOS compiler, NEWS-OS MIPS compilers 2.11 (tools/news). CHECK_DRIVER=native selects the
# patched 2.10 mix; any other value is a cc-like command.
_cd = os.environ.get("CHECK_DRIVER", "news")
DRIVER = os.path.join(ROOT, "tools/news/cc211") if _cd == "news" else os.path.join(NATIVE, "usr/lib/driver") if _cd == "native" else _cd
SYSROOT = os.path.join(ROOT, os.environ.get("CHECK_SYSROOT", "ref/irix4-root"))
ROM = os.path.join(ROOT, "roms/3.0a_SCPH-5501.bin")
SYMS = os.path.join(ROOT, "symbol_addrs.txt")  # --bios switches both


def asm_functions(path):
    """[(name, rom_offset, size_bytes)] in file order, from splat asm."""
    funcs, cur = [], None
    first = re.compile(r"^\s*/\*\s*([0-9A-F]+)\s+[0-9A-F]+\s+[0-9A-F]{8}\s*\*/")
    for line in open(path):
        m = re.match(r"^glabel (\S+)", line)
        if m:
            cur = [m.group(1), None, 0]
            funcs.append(cur)
            continue
        m = first.match(line)
        if m and cur is not None:
            if cur[1] is None:
                cur[1] = int(m.group(1), 16)
            cur[2] = int(m.group(1), 16) + 4 - cur[1]
    return [tuple(f) for f in funcs if f[1] is not None]


def asm_symbol_refs(path):
    """{rom_offset: symbol} for instructions whose operand names a symbol (%lo(...) or a jal)."""
    refs = {}
    pat = re.compile(r"^\s*/\*\s*([0-9A-F]+)\s+[0-9A-F]+\s+[0-9A-F]{8}\s*\*/\s*(\S+)\s+(.*)$")
    for line in open(path):
        m = pat.match(line)
        if not m:
            continue
        lo = re.search(r"%lo\((\w+)\)", m.group(3))
        if lo:
            refs[int(m.group(1), 16)] = lo.group(1)
        elif m.group(2) == "jal":
            refs[int(m.group(1), 16)] = m.group(3).strip()
    return refs


_SYMADDR = None


def sym_address(name):
    """Address of a symbol: from its auto name (D_/func_/L_<hex>) or symbol_addrs.txt."""
    global _SYMADDR
    m = re.fullmatch(r"(?:D|func|L|jtbl)_([0-9A-Fa-f]{4,8})", name)
    if m:
        v = int(m.group(1), 16)
        return v if v >= 0x10000 or v < 0x10000 and len(m.group(1)) > 4 else v
    if _SYMADDR is None:
        _SYMADDR = {}
        for l in open(SYMS):
            mm = re.match(r"\s*(\w+)\s*=\s*(0x[0-9A-Fa-f]+)", l)
            if mm:
                _SYMADDR[mm.group(1)] = int(mm.group(2), 16)
    return _SYMADDR.get(name)


def symbol_mismatches(obj, name, code, off, refs):
    """Instructions whose relocation points at a different address than the original's symbol."""
    bad = []
    for roff, rtype, sym in function_relocs(obj, name):
        if sym is None or rtype not in (3, 5) or roff >= len(code):
            continue
        want = refs.get(off + roff)
        if want is None:
            continue
        w, = struct.unpack_from("<I", code, roff)
        addend = (w & 0xFFFF) - ((w & 0x8000) << 1) if rtype == 5 else (w & 0x03FFFFFF) << 2
        a, b = sym_address(sym), sym_address(want)
        if a is None or b is None:
            if sym != want:
                bad.append((roff, sym, want))
        elif (rtype == 5 and (a + addend - b) & 0xFFFF) or (rtype == 3 and (a + addend) & 0x0FFFFFFF != b & 0x0FFFFFFF):
            bad.append((roff, sym if not addend else f"{sym}+{addend:#x}", want))
    return bad


def compile_c(src, obj, cflags):
    # IRIX4_NATIVE must be explicit: otherwise the runtime follows the driver's symlink and runs
    # that toolchain's passes instead of the mixed set
    env = dict(os.environ, IRIX4_ROOT=SYSROOT, IRIX4_TIME="0", IRIX4_NATIVE=NATIVE)
    r = subprocess.run([DRIVER, "-c", "-EL", *cflags.split(), f"-I{ROOT}/include", "-o", obj, src],
                       env=env, capture_output=True, text=True)
    sys.stderr.write(r.stdout + r.stderr)
    return r.returncode == 0


def text_size(obj):
    d = open(obj, "rb").read()
    E = "<" if d[:2] in (b"\x60\x01", b"\x62\x01") else ">"   # little-endian-host ECOFF (DEC)
    _, nscns, _, _, _, opthdr, _ = struct.unpack_from(E + "HHIIIHH", d, 0)
    for i in range(nscns):
        name, _, _, size = struct.unpack_from(E + "8sIII", d, 20 + opthdr + 40 * i)
        if name.split(b"\0")[0] == b".text":
            return size
    return 0


def compare(code, mask, off):
    rom = open(ROM, "rb").read()[off:off + len(code)]
    bad = 0
    for i in range(0, len(code), 4):
        c, = struct.unpack_from("<I", code, i)
        m, = struct.unpack_from("<I", mask, i)
        w, = struct.unpack_from("<I", rom, i) if i + 4 <= len(rom) else (None,)
        bad += w is None or (c & m) != (w & m)
    return bad


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("src", nargs="?")
    ap.add_argument("asm")
    ap.add_argument("-d", "--diff", metavar="FUNC")
    ap.add_argument("--draft", action="store_true", help="print an m2c draft for the asm file")
    ap.add_argument("--cflags", default="-O2 -G 0 -signed")
    ap.add_argument("--bios", help="another BIOS (configure.py TARGETS): its ROM and symbol file")
    a = ap.parse_args()
    if a.bios:
        global ROM, SYMS
        import yaml
        sys.path.insert(0, ROOT)
        import configure
        cfg, syms = configure.TARGETS[a.bios][:2]
        ROM = os.path.join(ROOT, yaml.safe_load(open(os.path.join(ROOT, cfg)))["options"]["target_path"])
        SYMS = os.path.join(ROOT, syms)
        # a packed (v4.x) shell: the listings' offsets are in the unpacked image
        unpacked = os.path.join(ROOT, "build", a.bios, "unpacked.bin")
        if os.path.exists(unpacked):
            ROM = unpacked
        built = os.path.join(ROOT, "build", a.bios, "symbol_addrs.txt")
        if os.path.exists(built):
            SYMS = built

    if a.draft:
        m2c = os.path.join(ROOT, ".venv/bin/m2c")
        out = subprocess.run([m2c, "-t", "mips-ido-c", "--globals", "used", a.asm],
                             capture_output=True, text=True)
        print('#include "common.h"\n')
        print(out.stdout)
        sys.stderr.write(out.stderr)
        return 0

    funcs = asm_functions(a.asm)
    # per-process name: parallel agents checking same-named copies must not share an object
    obj = os.path.join(ROOT, "build/check", f"{os.path.basename(a.src)[:-2]}.{os.getpid()}.o")
    os.makedirs(os.path.dirname(obj), exist_ok=True)
    if os.path.exists(obj):
        os.unlink(obj)
    if not compile_c(a.src, obj, a.cflags):
        return 2
    if a.diff:
        import nmstatus
        hit = [(o, sz) for n, o, sz in funcs if n == a.diff]
        if not hit:
            sys.exit(f"{a.diff}: not a function of {a.asm}")
        off, size = hit[0]
        code, _ = load_function(obj, a.diff)
        rom = open(ROM, "rb").read()[off:off + size]
        nmstatus.print_aligned(list(struct.unpack(f"<{len(rom) // 4}I", rom)),
                               list(struct.unpack(f"<{len(code) // 4}I", code)))
        return 0
    total_ok = 0
    refs = asm_symbol_refs(a.asm)
    for name, off, size in funcs:
        try:
            code, mask = load_function(obj, name)
        except SystemExit:
            print(f"  MISSING  {name}")
            continue
        while len(code) > size and code[-4:] == b"\0\0\0\0":   # 2.11 pads the last function
            code, mask = code[:-4], mask[:-4]
        bad = compare(code, mask, off)
        symbad = symbol_mismatches(obj, name, code, off, refs)
        bad += len(symbad)
        rom = open(ROM, "rb").read()
        pad_ok = len(code) < size and not any(rom[off + len(code):off + size])  # trailing nop padding
        size_note = "" if len(code) == size or pad_ok else f" (size {len(code):#x} vs {size:#x})"
        if symbad and os.environ.get("CHECK_ALLSYMS"):
            for so, ours, want in symbad:
                print(f"           +{so:#x}: {ours} where the ROM has {want}")
        if bad == 0 and not size_note:
            total_ok += 1
            print(f"  MATCH    {name}")
        else:
            print(f"  DIFF     {name}: {bad}/{size // 4} instructions{size_note}"
                  + (f"  [{len(symbad)} wrong symbol(s), e.g. +{symbad[0][0]:#x}: {symbad[0][1]} where the ROM has {symbad[0][2]}]" if symbad else ""))
    # definition order must follow the ROM (the compiler emits functions in source order)
    import re
    src_text = open(a.src).read()
    names = {n for n, _, _ in funcs}
    defined = [m.group(1) for m in re.finditer(r"^[A-Za-z_][^;{}\n]*?\b(\w+)\s*\([^;{]*\)\s*\n?\{", src_text, re.M)
               if m.group(1) in names]
    rom_order = [n for n, _, _ in funcs if n in defined]
    if defined != rom_order:
        first = next(i for i, (x, y) in enumerate(zip(defined, rom_order)) if x != y)
        print(f"  ORDER    source defines {defined[first]} where the ROM has {rom_order[first]}")
        total_ok = min(total_ok, len(funcs) - 1)
    want = (sum(s for _, _, s in funcs) + 15) & ~15
    got = (text_size(obj) + 15) & ~15  # ld pads each object's .text to 16
    print(f"{total_ok}/{len(funcs)} functions match; .text {got:#x} vs {want:#x}"
          + ("  -> READY" if total_ok == len(funcs) and got == want else ""))
    return 0 if total_ok == len(funcs) else 1


if __name__ == "__main__":
    sys.exit(main())
