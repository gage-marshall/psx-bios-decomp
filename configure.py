#!/usr/bin/env python3
"""Generate build.ninja for the SCPH-5501 matching decompilation.

    ./configure.py            # (re)generate build.ninja from scph5501.yaml
    ./configure.py --split    # re-run splat first (regenerates asm/ and assets/)
    ninja                     # build build/scph5501.bin and verify its SHA1
    ./configure.py --bios dtlh2000 && ninja -f build/dtlh2000/build.ninja   # another BIOS

One source tree builds every BIOS: TARGETS lists them. SCPH-5501 is the default and keeps its files
at the top level; each other BIOS has bios/<id>/ (splat.yaml with its layout and SHA1, its
symbol_addrs.txt, optional bss.yaml and nonmatching.yaml). Pieces only one BIOS has are named
<id>/...; pieces shared with SCPH-5501 keep its names, so they build from the same src/ file,
compiled with -DBIOS_<ID> for the differences. Another BIOS's splat output goes to its own
asm/<id>/ and assets/<id>/.

Toolchain: Sony NEWS-OS 4.2.1R's MIPS compilers 2.11, the compiler that built the BIOS, natively
recompiled by newscc (newscc/; a prebuilt prefix with --newscc, or built from the disc's CC.211 and
MAN packages under ref/newsos/). Each segment is linked on its own with the same toolchain's ld:
  C   src/*.c  --cc2.11 (cpp/ccom/uopt/ugen/as1)-->  ECOFF .o
      (a C file with NON_MATCHING functions: tools/splicecc.py compiles it with -S, puts the
       committed words of those functions in their place, and assembles the result)
  asm src/*.s  --cc2.11 (as0/as1)--> ECOFF .o   (a splat listing, while one exists: tools/asm2mips.py)
  per segment: ld2.11 -N -T <text vram> -D <data vram>  -> tools/ecoff2bin.py
  segments concatenated in ROM order -> SHA1 check (tools/sha1check.py)
"""
import argparse
import glob
import hashlib
import json
import os
import shutil
import re
import subprocess
import sys

ROOT = os.path.dirname(os.path.abspath(__file__))
VENV_PY = os.path.join(ROOT, ".venv", "bin", "python")
try:
    import yaml
except ImportError:  # PyYAML lives in the project venv (installed with splat)
    if os.path.exists(VENV_PY) and os.path.abspath(sys.prefix) != os.path.join(ROOT, ".venv"):
        os.execv(VENV_PY, [VENV_PY, os.path.abspath(__file__)] + sys.argv[1:])
    sys.exit("PyYAML missing: python3 -m venv .venv && .venv/bin/pip install 'splat64[mips]'")

sys.path.insert(0, os.path.join(ROOT, "tools"))
import splicecc  # noqa: E402  (which functions of a C file are spliced from the ROM)

TARGETS = {  # id -> splat config, symbol file, bss.yaml, nonmatching.yaml
    "scph5501": ("scph5501.yaml", "symbol_addrs.txt", "bss.yaml", "nonmatching.yaml"),
    "dtlh2000": ("bios/dtlh2000/splat.yaml", "bios/dtlh2000/symbol_addrs.txt",
                 "bios/dtlh2000/bss.yaml", "bios/dtlh2000/nonmatching.yaml"),
    "scph1000": ("bios/scph1000/splat.yaml", "bios/scph1000/symbol_addrs.txt",
                 "bios/scph1000/bss.yaml", "bios/scph1000/nonmatching.yaml"),
}
# BIOSes whose ROM code and kernel (ROM 0x0-0x18000) have the same layout as another target's: their
# splat config is generated (build/<id>/splat.yaml) from that target's, with everything from the
# shell on (0x18000) kept as one binary piece for now. id -> (base target, ROM, SHA1, description)
DERIVED = {
    "scph3000":       ("scph1000", "1.1j_SCPH-3000.bin", "b06f4a861f74270be819aa2a07db8d0563a7cc4e", "SCPH-3000 BIOS (v1.1 Japan)"),
    "scph1001_v20":   ("scph1000", "2.0a_SCPH-1001.bin", "649895efd79d14790eabb362e94eb0622093dfb9", "SCPH-1001 BIOS (v2.0 USA)"),
    "scph1002_v20":   ("scph1000", "2.0e_SCPH-1002.bin", "20b98f3d80f11cbf5a7bfd0779b0e63760ecc62c", "SCPH-1002 BIOS (v2.0 Europe)"),
    "scph1001_v21":   ("scph5501", "2.1a_SCPH-1001.bin", "ca7af30b50d9756cbd764640126c454cff658479", "SCPH-1001 BIOS (v2.1 USA)"),
    "scph1002_v21":   ("scph5501", "2.1e_SCPH-1002.bin", "76cf6b1b2a7c571a6ad07f2bac0db6cd8f71e2cc", "SCPH-1002 BIOS (v2.1 Europe)"),
    "scph3500":       ("scph5501", "2.1j_SCPH-3500.bin", "e38466a4ba8005fba7e9e3c7b9efeba7205bee3f", "SCPH-3500 BIOS (v2.1 Japan)"),
    "scph1001_v22":   ("scph5501", "2.2a_SCPH-1001.bin", "10155d8d6e6e832d6ea66db9bc098321fb5e8ebf", "SCPH-1001 BIOS (v2.2 USA)"),
    "dtlh1100":       ("scph5501", "2.2d_DTL-H1100.bin", "73107d468fc7cb1d2c5b18b269715dd889ecef06", "DTL-H1100 BIOS (v2.2 debugging station)"),
    "scph1002_v22":   ("scph5501", "2.2e_SCPH-1002.bin", "b6a11579caef3875504fcf3831b8e3922746df2c", "SCPH-1002 BIOS (v2.2 Europe)"),
    "scph5000":       ("scph5501", "2.2j_SCPH-5000.bin", "ffa7f9a7fb19d773a0c3985a541c8e5623d2c30d", "SCPH-5000 BIOS (v2.2 Japan)"),
    "scph5903":       ("scph5501", "2.2v_SCPH-5903.bin", "15c94da3cc5a38a582429575af4198c487fe893c", "SCPH-5903 BIOS (v2.2 Video CD, 1 MB)"),
    "scph5502":       ("scph5501", "3.0e_SCPH-5502.bin", "f6bc2d1f5eb6593de7d089c425ac681d6fffd3f0", "SCPH-5502 BIOS (v3.0 Europe)"),
    "scph5500":       ("scph5501", "3.0j_SCPH-5500.bin", "b05def971d8ec59f346f2d9ac21fb742e3eb6917", "SCPH-5500 BIOS (v3.0 Japan)"),
    "scph7000":       ("scph5501", "4.0j_SCPH-7000.bin", "77b10118d21ac7ffa9b35f9c4fd814da240eb3e9", "SCPH-7000 BIOS (v4.0 Japan)"),
    "scph7001":       ("scph5501", "4.1a_SCPH-7001.bin", "14df4f6c1e367ce097c11deae21566b4fe5647a9", "SCPH-7001 BIOS (v4.1 USA)"),
    "scph7002":       ("scph5501", "4.1e_SCPH-7002.bin", "8d5de56a79954f29e9006929ba3fed9b6a418c1d", "SCPH-7002 BIOS (v4.1 Europe)"),
    "scph7000w":      ("scph5501", "4.1w_SCPH-7000W.bin", "1b0dbdb23da9dc0776aac58d0755dc80fea20975", "SCPH-7000W BIOS (v4.1 Net Yaroze)"),
    "scph100":        ("scph5501", "4.3j_SCPH-100.bin", "339a48f4fcf63e10b5b867b8c93cfd40945faf6c", "SCPH-100 BIOS (v4.3 Japan, PS one)"),
    "scph101_v44":    ("scph5501", "4.4a_SCPH-101.bin", "7771d6e90980408f753891648685def6dd42ef6d", "SCPH-101 BIOS (v4.4 USA, PS one)"),
    "scph102_v44":    ("scph5501", "4.4e_SCPH-102.bin", "beb0ac693c0dc26daf5665b3314db81480fa5c7c", "SCPH-102 BIOS (v4.4 Europe, PS one)"),
    "scph101_v45":    ("scph5501", "4.5a_SCPH-101.bin", "dcffe16bd90a723499ad46c641424981338d8378", "SCPH-101 BIOS (v4.5 USA, PS one)"),
    "scph102_v45":    ("scph5501", "4.5e_SCPH-102.bin", "dbc7339e5d85827c095764fc077b41f78fd2ecae", "SCPH-102 BIOS (v4.5 Europe, PS one)"),
}
# Derived BIOSes whose shell is mapped: bios/shell/<shell>/ holds its layout (shell.yaml: the
# segments from ROM 0x18000 on; SCPH-5903's shell is at 0x80000), its symbols (symbol_addrs.txt, shell addresses) and its bss.yaml;
# configure merges them with the base target's ROM/kernel files into build/<id>/. BIOSes with the
# same shell (e.g. v2.1A and v2.2A) share one.
SHELLS = {
    "scph1001_v21": "us21", "scph1001_v22": "us21",
    "scph1002_v21": "eu21", "scph1002_v22": "eu21",
    "scph5502": "eu30",
    "scph5903": "vcd22",
    "scph1001_v20": "us20",
    "scph1002_v20": "eu20",
    "scph3500": "jp21", "scph5000": "jp21",
    "dtlh1100": "dtlh1100",
    "scph5500": "jp30",
    "scph3000": "jp11",
    "scph1000": "jp10",     # (a base target: its shell is described in bios/scph1000/ itself)
    # v4.x: stored packed (`packed:` in shell.yaml; write_unpacked)
    "scph7000": "v40",
    "scph7001": "v41", "scph7002": "v41",
    "scph7000w": "v41",     # (the same code; its libmcrd functions in another order)
    "scph100": "v43",
    "scph101_v44": "v44", "scph102_v44": "v44",
    "scph101_v45": "v45", "scph102_v45": "v45",
}
# A shell that is another one with a few words changed looks up NON_MATCHING files of that one
# after its own (the DTL-H1100's is the Japanese v2.2 shell with the license checks patched out).
SHELL_BASES = {"dtlh1100": "jp21"}
ROM_SIZES = {"scph5903": 0x100000}    # BIOS images other than 512 KB (SCPH-5903's ROM is 1 MB)
# Edits that two original ROMs carry in compiled code (retail code changed in the binary), repeated
# on the built segment by tools/binpatch.py:
#   {bios: {segment: [(offset in the segment, compiled bytes, ROM bytes), ...]}}   (hex strings)
# Each is documented at its function. The only post-processing in the build; keep it so.
def _nops(offset, *words):
    """the compiled instruction words (as disassembled) at offset, overwritten by nops"""
    return (offset, b"".join(w.to_bytes(4, "little") for w in words).hex(), "00" * 4 * len(words))


BIN_PATCHES = {
    # SCPH-5903 is SCPH-5501's v2.2 build with run_shell's memcpy immediates edited (src/rom/main.c)
    "scph5903": {"rom": [
        (0x6FFC, "c1", "c8"),   # lui a1, 0xBFC1      -> lui a1, 0xBFC8      (the shell's ROM address)
        (0x7000, "06", "04"),   # lui a2, 6           -> lui a2, 4           (its length)
        (0x7005, "7f", "df"),   # ori a2, a2, 0x7FF0  -> ori a2, a2, 0xDFF0
        (0x7009, "80", "00"),   # ori a1, a1, 0x8000  -> ori a1, a1, 0       (kept, though it does nothing)
    ]},
    # DTL-H1100 is the Japanese v2.2 shell with its license checks overwritten by nops
    "dtlh1100": {"shell": [
        # shell_check_disc_and_show_logo (src/shell/main.c):
        #   strcmp(disc_license_text, shell_license_ref_text) and its test
        _nops(0x694, 0x3C04800F, 0x3C058006, 0x24A59910, 0x0C016504, 0x2484FC98, 0x14400005),
        #   the `return -1` arm: b <return>; li v0, -1
        _nops(0x6C0, 0x10000021, 0x2402FFFF),
        # disc_check_license (src/shell/disccheck.c): the comparison loop against disc_license_ref
        #   lui/lw t6, shell_strict_license_check
        _nops(0xD7D8, 0x3C0E8008, 0x8DCECBFC),
        #   beqz t6, <after the loop>; move s2, zero        (the two sw of $s0/$s1 around here stay)
        _nops(0xD7E4, 0x11C00016, 0x00009021),
        #   the pointers, the byte compare, shell_set_post_code(7), SystemError(0x42, 0x38D), the count
        _nops(0xD7F0, 0x3C108008, 0x3C118006, 0x8E10CCE0, 0x263199B0, 0x82220000, 0x82030000,
              0x26310001, 0x10620006, 0x26100001, 0x0C00C1D6, 0x24040007, 0x24040042, 0x0C016594,
              0x2405038D, 0x26520001, 0x24013278, 0x1641FFF3),
    ]},
}

# Segments that are programs of their own (linked against their own libraries, e.g. the shell's
# libapi stubs printf, malloc, ...): a name they define is theirs, and the ROM/kernel's is the BIOS's
# (tools/mkexterns.py resolves names within the program first).
PROGRAMS = {"shell": "shell", "vcd": "vcd"}
SHELL_RANGE = (0x80030000, 0x80200000)  # shell code, data and bss (the base's symbols there are its own shell's)
for _id, (_base, *_) in DERIVED.items():
    if _id in SHELLS:
        TARGETS[_id] = (f"build/{_id}/splat.yaml", f"build/{_id}/symbol_addrs.txt", f"build/{_id}/bss.yaml",
                        TARGETS[_base][3])
    else:
        TARGETS[_id] = (f"build/{_id}/splat.yaml",) + TARGETS[_base][1:]
DEFAULT = "scph5501"
YAML, SYMS, BSS, NONMATCHING = TARGETS[DEFAULT]


def write_unpacked(bios, seg):
    """A packed shell (v4.x BIOSes store it compressed, tools/shell/pack.py): build/<id>/unpacked.bin
    is the ROM with the shell area (0x18000 to the segment's `packed` end, the next ROM piece)
    replaced by the unpacked shell image, so splat and the tools see the shell at 0x18000 as in an
    unpacked BIOS. The build packs the linked shell back (src/shellpack/, tools/shell/packrom.py)."""
    sys.path.insert(0, os.path.join(ROOT, "tools", "shell"))
    import unpack
    rom = open(os.path.join(ROOT, "roms", DERIVED[bios][1]), "rb").read()
    shell, _ = unpack.unpack(rom, unpack.find_payload(rom))
    if seg["start"] != 0x18000:
        sys.exit(f"{bios}: a packed shell starts at 0x18000")
    image = rom[:0x18000] + shell + rom[seg["packed"]:]
    path = os.path.join(ROOT, "build", bios, "unpacked.bin")
    if not os.path.exists(path) or open(path, "rb").read() != image:
        open(path, "wb").write(image)
    return image, len(shell)


def write_derived_yaml(bios):
    """build/<id>/splat.yaml: the base target's layout up to the shell, then one binary piece."""
    base, rom, sha1, title = DERIVED[bios]
    cfg = yaml.safe_load(open(os.path.join(ROOT, TARGETS[base][0])))
    rom_path = os.path.join(ROOT, "roms", rom)
    size = ROM_SIZES.get(bios, 0x80000)      # (from the layout: a build without the ROM needs no file)
    if os.path.exists(rom_path) and os.path.getsize(rom_path) != size:
        sys.exit(f"roms/{rom}: {os.path.getsize(rom_path):#x} bytes, expected {size:#x}")
    o = cfg["options"]
    o.update(basename=bios, target_path=f"roms/{rom}", base_path="../..", asm_path=f"asm/{bios}",
             asset_path=f"assets/{bios}", build_path=f"build/{bios}", ld_script_path=f"linker/{bios}/{bios}.ld",
             undefined_funcs_auto_path=f"linker/{bios}/undefined_funcs_auto.txt",
             undefined_syms_auto_path=f"linker/{bios}/undefined_syms_auto.txt")
    segs = [s for s in cfg["segments"] if (s["start"] if isinstance(s, dict) else s[0]) < 0x18000]
    sdir = os.path.join(ROOT, "bios/shell", SHELLS[bios]) if bios in SHELLS else None
    out = os.path.join(ROOT, "build", bios)
    os.makedirs(out, exist_ok=True)

    def put(name, text):
        path = os.path.join(out, name)
        if not os.path.exists(path) or open(path).read() != text:
            open(path, "w").write(text)
    if sdir:
        shell = yaml.safe_load(open(os.path.join(sdir, "shell.yaml")))
        o["symbol_addrs_path"] = [f"build/{bios}/splat_symbols.txt"]   # (this shell's names, not the base's)
        packed = next((s for s in shell if isinstance(s, dict) and s.get("packed")), None)
        if packed:
            # stored compressed (v4.x): splat splits the unpacked image instead of the ROM
            nxt = shell[shell.index(packed) + 1]
            nxt_start = nxt["start"] if isinstance(nxt, dict) else nxt[0]
            o["target_path"] = f"build/{bios}/unpacked.bin"
            if os.path.exists(rom_path):
                image, n = write_unpacked(bios, packed)
                if nxt_start != 0x18000 + n:
                    sys.exit(f"bios/shell/{SHELLS[bios]}/shell.yaml: the unpacked shell ends at {0x18000 + n:#x}: "
                             "the next piece starts there")
                size, sha1 = len(image), hashlib.sha1(image).hexdigest()   # (the ROM's: DERIVED)
            else:       # no ROM (nothing left for splat): the unpacked layout's size, from the layout
                size = nxt_start + size - packed["packed"]
        cfg.update(name=title, sha1=sha1, segments=segs + shell + [[size]])
    else:
        cfg.update(name=title, sha1=sha1, segments=segs + [[0x18000, "bin", f"{bios}/shell_fonts"], [size]])
    put("splat.yaml", f"# Generated by configure.py from {TARGETS[base][0]} -- do not edit.\n"
        + yaml.safe_dump(cfg, sort_keys=False))
    if sdir:
        import re as _re

        def outside_shell(path):        # the base's lines, less its own shell's symbols
            keep = []
            for line in open(os.path.join(ROOT, path)):
                m = _re.match(r"\s*\w+\s*=\s*(0x[0-9A-Fa-f]+)", line)
                if not (m and SHELL_RANGE[0] <= int(m.group(1), 16) < SHELL_RANGE[1]):
                    keep.append(line)
            return "".join(keep)
        bsyms = TARGETS[base][1]
        own = lambda n: open(os.path.join(sdir, n)).read() if os.path.exists(os.path.join(sdir, n)) else ""
        # (symbol_addrs.<bios>.txt: names one of the BIOSes sharing the shell has elsewhere; later lines win)
        merged = outside_shell(bsyms) + own("symbol_addrs.txt") + own(f"symbol_addrs.{bios}.txt")
        put("symbol_addrs.txt", f"// Generated by configure.py: {bsyms} (less its shell) and "
            f"bios/shell/{SHELLS[bios]}/symbol_addrs.txt\n" + merged)

        def for_splat(text):            # splat's copy: each name and address once (the last, as the link takes it),
            lines, seen = text.splitlines(), set()   # comments cut to the attributes splat reads
            out, at = [], {}
            for line in reversed(lines):
                m = _re.match(r"\s*(\w+)\s*=\s*(0x[0-9A-Fa-f]+)\s*;(.*)$", line)
                if not m:
                    continue
                name, addr = m.group(1), int(m.group(2), 16)
                if addr in seen or (name, addr) in seen:
                    continue                    # (nor two names at one address)
                if name in at:
                    in_shell = lambda a: SHELL_RANGE[0] <= a < SHELL_RANGE[1]
                    if in_shell(addr) == in_shell(at[name]):
                        continue                # (the last definition within one program wins)
                    # the same name in the shell and in the BIOS (printf): both kept
                seen.update((addr, (name, addr)))
                at.setdefault(name, addr)
                attrs = _re.findall(r"\b(?:type|absolute|size|ignore):\S+", m.group(3))
                out.append([name, m.group(2), attrs])
            count = {}
            for name, _, _ in out:
                count[name] = count.get(name, 0) + 1
            text = []
            for name, addr, attrs in reversed(out):
                if count[name] > 1:
                    attrs = attrs + ["allow_duplicated:True"]
                text.append(f"{name} = {addr};" + (f" // {' '.join(attrs)}" if attrs else ""))
            return "\n".join(text) + "\n"
        put("splat_symbols.txt", for_splat(merged))
        blink = os.path.join(os.path.dirname(bsyms), "link_symbols.txt")
        put("link_symbols.txt", (outside_shell(blink) if os.path.exists(os.path.join(ROOT, blink)) else "")
            + own("link_symbols.txt"))
        bss = yaml.safe_load(open(os.path.join(ROOT, TARGETS[base][2]))) or {}
        bss.pop("shell", None)
        bss.update(yaml.safe_load(own("bss.yaml")) or {})
        put("bss.yaml", "# Generated by configure.py -- do not edit.\n" + yaml.safe_dump(bss, sort_keys=False))
# newscc (newscc/): NEWS-OS 4.2.1R's MIPS compilers, natively recompiled from the disc's packages
# into one install prefix, side by side as NEWS-OS installs them: 2.11 (CC.211), which built
# everything here, and 2.0 (CC.200) for the files cflags.yaml marks `cc2.0`. A second, separate
# prefix inside it, 1991/, holds the same compilers as built in June 1991 (NEWS-OS 4.1R, install
# kit NWF-672R), for the files marked `cc2.11-1991`: docs/toolchain.md
NEWS_PKGS = ("ref/newsos/CC.200", "ref/newsos/CC.211", "ref/newsos/MAN")
NEWSDIR = "build/newscc"
NEWS_TOOLS = [f"{NEWSDIR}/usr/lib/cmplrs/cc2.11/{t}2.11" for t in
              ("driver", "cpp", "ccom", "uopt", "ugen", "as0", "as1", "ld")]
NEWS_TOOLS_20 = [f"{NEWSDIR}/usr/lib/cmplrs/cc2.0/{t}2.0" for t in
                 ("driver", "cpp", "ccom", "uopt", "ugen", "as0", "as1")]


NEWS91_PKGS = tuple(f"ref/newsos-nwf672r/root.{p}_tar.Z" for p in ("cc", "cc211", "man"))
NEWS_TOOLS_91 = [f"{NEWSDIR}/1991/usr/lib/cmplrs/cc2.11/{t}2.11" for t in
                 ("driver", "cpp", "ccom", "uopt", "ugen", "as0", "as1")]
COMPILERS = {"cc2.11": "usr/bin/cc2.11", "cc2.0": "usr/bin/cc2.0", "cc2.11-1991": "1991/usr/bin/cc2.11"}


def file_compiler(cflags, name, bios):
    """(compiler, its path in the newscc prefix, flags) of src/<name>.c from cflags.yaml: the entry
    `<name>@<bios>` if there is one, else `<name>`. A leading `cc2.0` or `cc2.11-1991` picks that
    compiler; everything else is built with cc2.11 (the 1993 build)."""
    words = (cflags.get(f"{name}@{bios}", cflags.get(name)) or "").split()
    cc = next((w for w in words if w in COMPILERS), "cc2.11")
    return cc, COMPILERS[cc], " ".join(w for w in words if w not in COMPILERS)


def newscc_platform():
    """The name of this host's prebuilt newscc set: newscc-macos-arm64, newscc-linux-x86_64, ..."""
    import platform
    osname = {"Darwin": "macos", "Linux": "linux"}.get(platform.system(), platform.system().lower())
    arch = {"aarch64": "arm64", "amd64": "x86_64"}.get(platform.machine().lower(), platform.machine().lower())
    return f"newscc-{osname}-{arch}"


def use_prebuilt_newscc(prefix):
    """Point build/newscc at a prebuilt newscc prefix (--newscc, or the release's bundled
    newscc-bin/<platform>/); False when the toolchain is to be built from the disc packages."""
    link = os.path.join(ROOT, NEWSDIR)
    if prefix is None and os.path.islink(link) and os.path.exists(os.path.join(link, "usr/bin/cc2.11")):
        return True                         # (chosen by an earlier --newscc: kept on reconfiguring)
    if prefix is None:
        bundled = os.path.join(ROOT, "newscc-bin", newscc_platform())
        if not os.path.isdir(bundled):
            return False
        prefix = bundled
    prefix = os.path.abspath(prefix)
    if not os.path.exists(os.path.join(prefix, "usr/bin/cc2.11")):
        sys.exit(f"configure.py: {prefix}: not a newscc prefix (no usr/bin/cc2.11)")
    link = os.path.join(ROOT, NEWSDIR)
    if os.path.islink(link):
        if os.path.realpath(link) == prefix:
            return True
        os.remove(link)
    elif os.path.exists(link):
        sys.exit(f"configure.py: {NEWSDIR} is a toolchain built here; move it away to use {prefix}")
    os.makedirs(os.path.dirname(link), exist_ok=True)
    os.symlink(prefix, link)
    return True


ASM, ASSETS = "asm", "assets"  # the target's splat output: asm/ and assets/, or asm/<id>/ and assets/<id>/


def run_splat(bios):
    """Re-split one BIOS: remove its generated listings and assets first. SCPH-5501's are asm/ and
    assets/ minus the other targets' <id>/ directories; another target's are asm/<id>/, assets/<id>/
    (its own trees, so a piece it shares with SCPH-5501 never overwrites SCPH-5501's listing)."""
    others = [t for t in TARGETS if t != DEFAULT]
    for top in ("asm", "assets"):
        d = os.path.join(ROOT, top)
        if not os.path.isdir(d):
            continue
        if bios == DEFAULT:
            for e in os.listdir(d):
                if e in others:
                    continue
                p = os.path.join(d, e)
                shutil.rmtree(p) if os.path.isdir(p) else os.remove(p)
        else:
            shutil.rmtree(os.path.join(d, bios), ignore_errors=True)
    subprocess.run([VENV_PY, "-m", "splat", "split", YAML], cwd=ROOT, check=True)


NM_RENAME = {}  # --non-matching: asm object name -> C file that replaces it (nonmatching.yaml)
NM_OWNED = {"asm": "c", "data": ".data", "rodata": ".rodata"}


def needs_splat(cfg):
    """Whether any piece still comes from splat's output (a listing or a binary from the ROM):
    an asm piece without src/<name>.s, a data/rodata/textbin listing, a bin segment."""
    for seg in cfg["segments"]:
        if isinstance(seg, list):
            if len(seg) >= 3:
                return True
            continue
        if seg.get("type") == "bin" and "fill" not in seg and not seg.get("from_bios"):
            return True
        for sub in seg.get("subsegments", []):
            start, kind, name = (sub[0], sub[1], sub[2]) if isinstance(sub, list) else (sub["start"], sub["type"], sub["name"])
            if kind in ("textbin", "bin") or (kind in ("asm", "data", "rodata") and not hand_source(kind, name)):
                return True
    return False


def hand_source(kind, name):
    """The committed source of an asm/data/rodata piece (src/<name>.s, .data.s, .rodata.s), or None
    while the piece is still splat's listing."""
    path = f"src/{name}.s" if kind == "asm" else f"src/{name}.{kind}.s"
    return path if os.path.exists(os.path.join(ROOT, path)) else None


def subsegments(seg):
    for sub in seg.get("subsegments", []):
        if isinstance(sub, dict):
            item = (sub["start"], sub["type"], sub["name"], sub.get("linker_section_order"))
        else:
            item = (sub[0], sub[1], sub[2], None)
        start, kind, name, order = item
        if name in NM_RENAME and kind in NM_OWNED and order is None:
            item = (start, NM_OWNED[kind], NM_RENAME[name], order)
        yield item


C_OWNED = (".data", ".rodata", ".rdata", ".bss")  # emitted by the C file itself: no asm piece


def asm_path(kind, name):
    return {"asm": f"{ASM}/{name}.s", "textbin": f"{ASM}/data/{name}.s", "data": f"{ASM}/data/{name}.data.s",
            "rodata": f"{ASM}/data/{name}.rodata.s"}[kind]


def read_symbol_addrs():
    import re
    out = {}
    for line in open(os.path.join(ROOT, SYMS)):
        m = re.match(r"\s*([A-Za-z_]\w*)\s*=\s*(0x[0-9A-Fa-f]+)\s*;", line)
        if m:
            out[m.group(1)] = int(m.group(2), 16)
    return out


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--split", action="store_true", help="re-run splat before generating")
    ap.add_argument("--bios", choices=sorted(TARGETS), default=DEFAULT,
                    help=f"which BIOS to build (default {DEFAULT})")
    ap.add_argument("--newscc", metavar="PREFIX",
                    help="a prebuilt newscc install prefix (its usr/bin/cc2.11 ...) instead of building one from "
                         "ref/newsos/CC.211 and MAN; default: the bundled newscc-bin/<platform>/ if present")
    ap.add_argument("--builddir", default=None, help="default: build (build-nonmatching with --non-matching)")
    ap.add_argument("--non-matching", action="store_true",
                    help="compile the NON_MATCHING functions' C drafts instead of splicing in the ROM's code "
                         "(not byte-exact; for testing the C drafts)")
    ap.add_argument("--drafts", help="with --non-matching: compile the drafts only in these pieces, or only "
                    "these functions (comma-separated: shell/libgpu/sys or shell/libgpu/sys:_addque); the rest "
                    "keep the ROM's code")
    ap.add_argument("--update-nonmatching", action="store_true",
                    help="have splicecc (re)write the committed NON_MATCHING files from the ROM")
    ap.add_argument("--nm-files", default="",
                    help="with --non-matching: comma-separated C files to build from C even if not drop-in "
                         "(calls from asm into them break)")
    a = ap.parse_args()
    a.toolchain = "news"            # (the only toolchain: the BIOS compiler)
    global YAML, SYMS, BSS, NONMATCHING
    YAML, SYMS, BSS, NONMATCHING = TARGETS[a.bios]
    if a.bios in DERIVED:
        write_derived_yaml(a.bios)
    sub = "" if a.bios == DEFAULT else f"/{a.bios}"
    B = a.builddir or (f"build-nonmatching{sub}" if a.non_matching else f"build{sub}")
    load = lambda f: (yaml.safe_load(open(os.path.join(ROOT, f))) or {}) if os.path.exists(os.path.join(ROOT, f)) else {}
    nm_cfg = load(NONMATCHING)
    if a.non_matching:
        forced = set(filter(None, a.nm_files.split(",")))
        NM_RENAME.update({v["asm"]: c for c, v in (nm_cfg.get("files") or {}).items() if v.get("dropin") or c in forced})
    prebuilt = use_prebuilt_newscc(a.newscc)
    # Sony NEWS-OS 4.2.1R MIPS compilers 2.11 (cc and ld), natively recompiled (newscc/)
    CC_CMD = f"env NEWSCC_TIME=0 {NEWSDIR}/usr/bin/cc2.11"
    LD_CMD = f"env NEWSCC_TIME=0 {NEWSDIR}/usr/bin/ld2.11"
    tool_dep = " ".join(NEWS_TOOLS)
    cfg = yaml.safe_load(open(os.path.join(ROOT, YAML)))
    opts = cfg["options"]
    SHA1, base = (DERIVED[a.bios][2] if a.bios in DERIVED else cfg["sha1"]), opts["basename"]
    first = cfg["segments"][0]
    first_name = first["name"] if isinstance(first, dict) else first[2]
    global ASM, ASSETS
    ASM, ASSETS = opts.get("asm_path", "asm"), opts.get("asset_path", "assets")
    if a.split or (needs_splat(cfg) and not os.path.isdir(os.path.join(ROOT, ASM, first_name))):
        run_splat(a.bios)
    # segments: dicts, or [start, type, name] lists (bin); a final [end] list gives the ROM size
    segs = [s if isinstance(s, dict) else {"start": s[0], "type": s[1], "name": s[2]}
            for s in cfg["segments"] if isinstance(s, dict) or len(s) >= 3]
    rom_end = next(s[0] for s in cfg["segments"] if isinstance(s, list) and len(s) == 1)
    symaddrs = read_symbol_addrs()
    defs = f"-DBIOS_{a.bios.upper()}"

    n = []
    w = n.append
    w("# Generated by configure.py -- do not edit.\nninja_required_version = 1.10\n\n")
    if not prebuilt:
        w(f"rule newscc\n  command = rm -rf {NEWSDIR} && {VENV_PY} newscc/mkdist.py --cc {NEWS_PKGS[0]} "
          # (2.11 last: the files both packages have are 2.11's)
          f"--cc {NEWS_PKGS[1]} --man {NEWS_PKGS[2]} --out {NEWSDIR}\n"
          "  description = RECOMPILE NEWS-OS MIPS compilers 2.0, 2.11 -> newscc (one-time, ~1 min)\n  pool = console\n\n")
        w(f"build {' '.join(NEWS_TOOLS + NEWS_TOOLS_20)}: newscc {' '.join(NEWS_PKGS)} | newscc/mkdist.py newscc/recomp.py "
          "newscc/runtime.c newscc/runtime.h newscc/ecoff.py\n\n")
        # (its own step, needed only by the images with a `cc2.11-1991` file; after the step above,
        # which clears the whole prefix)
        w(f"rule newscc91\n  command = rm -rf {NEWSDIR}/1991 && {VENV_PY} newscc/mkdist.py --cc {NEWS91_PKGS[0]} "
          f"--cc {NEWS91_PKGS[1]} --man {NEWS91_PKGS[2]} --out {NEWSDIR}/1991\n"
          "  description = RECOMPILE NEWS-OS 4.1R MIPS compilers (1991) -> newscc/1991 (one-time, ~1 min)\n"
          "  pool = console\n\n")
        w(f"build {' '.join(NEWS_TOOLS_91)}: newscc91 {' '.join(NEWS91_PKGS)} | newscc/mkdist.py newscc/recomp.py "
          f"newscc/runtime.c newscc/runtime.h newscc/ecoff.py || {NEWS_TOOLS[0]}\n\n")
    w(f"rule asm2mips\n  command = python3 tools/asm2mips.py $in $out --syms $syms $flags\n"
      "  description = CONVERT $in\n\n")
    w("rule fillbin\n  command = python3 -c \"import sys; open(sys.argv[1], 'wb').write(bytes([$value]) * $size)\" $out\n"
      "  description = FILL $out\n\n")
    w("rule frombios\n  command = python3 tools/frombios.py $bios $lo $hi $out\n"
      "  description = FROM $bios ${lo}-${hi}\n  restat = 1\n  pool = console\n\n")
    w("build always: phony\n\n")
    w("rule objsyms\n  command = python3 tools/objsyms.py $in $base $out\n  description = SYMS $in\n\n")
    w(f"rule mas\n  command = {CC_CMD} -c -EL -G 0 -o $out $in\n  description = AS $in\n\n")
    w(f"rule sas\n  command = {CC_CMD} -c -EL -G 0 {defs} -Iinclude -o $out $in\n  description = AS $in\n\n")
    cflags = "-O2 -G 0"
    w(f"cc = {CC_CMD}\n\n")               # (a file built with cc 2.0 overrides it: compiler())
    w(f"rule mcc\n  command = $cc -c -EL {cflags} {defs} $extra -Iinclude -o $out $in\n  description = CC $in\n\n")
    rom_file = opts["target_path"]
    listings = "" if a.bios == DEFAULT else f" --listings 'asm/{a.bios}/**/*.s'"
    # NON_MATCHING functions come from committed files (src/<dir>/nonmatching/<file>/<func>[.<key>].s);
    # lookup order: this BIOS, the build it derives from; the plain file is SCPH-5501's
    keys = ([SHELLS[a.bios]] if a.bios in SHELLS else []) + ([a.bios] if a.bios != DEFAULT else [])
    if a.bios in SHELLS and SHELLS[a.bios] in SHELL_BASES:     # then the shell it was made from
        keys.insert(1, SHELL_BASES[SHELLS[a.bios]])
    if a.bios in DERIVED and DERIVED[a.bios][0] != DEFAULT:
        keys.append(DERIVED[a.bios][0])
    nm_args = f" --build-keys {','.join(keys)}" if keys else ""
    if a.update_nonmatching:
        nm_args += f" --rom {rom_file} --update-nonmatching"
    py = ".venv/bin/python" if a.update_nonmatching else "python3"   # (rabbitizer: disassembly comments)
    w(f"rule scc\n  command = {py} tools/splicecc.py --cc '$cc'{nm_args} --symbols {SYMS}{listings} "
      f"--base $base --end $end $rodata "
      f"-o $out -EL {cflags} {defs} $extra -Iinclude $in\n  description = CC $in (NON_MATCHING functions from the ROM)\n\n")
    w(f"rule externs\n  command = python3 tools/mkexterns.py $seg $out {B}/layout.json $cobjs\n"
      "  description = EXTERNS $seg\n\n")
    if a.non_matching:   # the drafts must fit in the ROM's layout: tools/nmfit.py says what grew
        w(f"rule mldfit\n  command = python3 tools/nmfit.py $fit $in && {LD_CMD} -N -T $text -D $data -e $entry -o $out $in\n"
          "  description = LD $out\n\n")
    w(f"rule mld\n  command = {LD_CMD} -N -T $text -D $data -e $entry -o $out $in\n"
      "  description = LD $out\n\n")
    w("rule ecoff2bin\n  command = python3 tools/ecoff2bin.py $in $out --base $base --size $size\n"
      "  description = BIN $out\n\n")
    w("rule pack\n  command = python3 tools/shell/pack.py $in $out\n  description = PACK $in\n\n")
    w("rule packsize\n  command = python3 tools/shell/packrom.py size $in $out\n  description = SIZE $in\n"
      "  restat = 1\n\n")
    w(f"rule pas\n  command = {CC_CMD} -c -EL -G 0 {defs} -Iinclude -I{B} -o $out $in\n  description = AS $in\n\n")
    w("rule packrom\n  command = python3 tools/shell/packrom.py rom $in $size $out\n  description = PACKED $out\n\n")
    w("rule binpatch\n  command = python3 tools/binpatch.py $in $out $patches\n  description = PATCH $out\n\n")
    w("rule cat\n  command = cat $in > $out\n  description = ROM $out\n\n")
    w("rule bssholder\n  command = printf '\\t.lcomm $sym, $size\\n' > $out\n  description = BSS $out\n\n")
    if a.non_matching:
        w("rule sha1\n  command = echo 'NON_MATCHING build: $in (SHA1 not checked)' && touch $out\n"
          "  description = NON_MATCHING $in\n\n")
    else:
        w(f"rule sha1\n  command = python3 tools/sha1check.py {SHA1} $in && touch $out\n"
          "  description = SHA1 $in\n\n")
    w(f"rule configure\n  command = ./configure.py --bios {a.bios} --builddir {B}"
      f"{' --non-matching' if a.non_matching else ''}{' --nm-files ' + a.nm_files if a.nm_files else ''}\n"
      "  generator = 1\n  description = CONFIGURE\n\n")
    ninja_file = "build.ninja" if B == "build" else os.path.join(B, "build.ninja")
    w(f"build {ninja_file}: configure | configure.py {YAML} {SYMS} cflags.yaml "
      f"{' '.join(f for f in (BSS, NONMATCHING) if os.path.exists(os.path.join(ROOT, f)))}\n\n")

    # (the first file naming a symbol wins: the committed files before splat's generated ones, which
    # define a D_<address> name as its own address even where the target's symbol files move it)
    layout = {"segments": [], "extra_symbol_files": [SYMS]}
    link_only = os.path.join(os.path.dirname(SYMS), "link_symbols.txt")  # bios/<id>/: not for splat
    if os.path.exists(os.path.join(ROOT, link_only)):
        layout["extra_symbol_files"].append(link_only)
    layout["extra_symbol_files"] += [opts["undefined_syms_auto_path"], opts["undefined_funcs_auto_path"]]
    all_syms, rom_parts = [], []
    bss_cfg = load(BSS)
    file_cflags = yaml.safe_load(open(os.path.join(ROOT, "cflags.yaml"))) or {}

    def compiler(name):
        """(dependencies, ninja variables) of a C file's build statement: its compiler and flags."""
        cc, path, extra = file_compiler(file_cflags, name, a.bios)
        extra = extra or ("-unsigned" if a.toolchain == "news" else "")
        if cc == "cc2.11":
            return tool_dep, f"  extra = {extra}\n"
        if prebuilt and not os.path.exists(os.path.join(ROOT, NEWSDIR, path)):
            sys.exit(f"configure.py: src/{name}.c needs MIPS {cc}, which {os.path.realpath(NEWSDIR)} lacks "
                     f"({path}): use newscc 0.4.0 or later (see README.md, The toolchain)")
        return (tool_dep + " " + " ".join(NEWS_TOOLS_91 if cc == "cc2.11-1991" else NEWS_TOOLS_20),
                f"  extra = {extra}\n  cc = env NEWSCC_TIME=0 {NEWSDIR}/{path}\n")
    for i, seg in enumerate(segs):
        start = seg["start"]
        end = segs[i + 1]["start"] if i + 1 < len(segs) else rom_end
        if seg["type"] == "bin" and "fill" in seg:
            # erased space (an unprogrammed EPROM reads 0xFF): no data, just its value and length
            part = f"{B}/fill_{start:x}.bin"
            w(f"build {part}: fillbin\n  value = {seg['fill']:#x}\n  size = {end - start:#x}\n")
            rom_parts.append(part)
            continue
        if seg["type"] == "bin" and seg.get("from_bios"):
            # bytes another BIOS has identically (SCPH-5903's first half is SCPH-5000's): taken from
            # that BIOS's own build, which checks its SHA1 first
            other = seg["from_bios"]
            part = f"{B}/from_{other}_{start:x}.bin"
            w(f"build {part}: frombios | always\n  bios = {other}\n  lo = {start:#x}\n  hi = {end:#x}\n")
            rom_parts.append(part)
            continue
        if seg["type"] == "bin":
            rom_parts.append(f"{ASSETS}/{seg['name']}.bin")
            continue
        vram = seg["vram"]
        objs, syms, c_syms = [], [], {}
        fit = []   # --non-matching: each C object's place in the ROM, for tools/nmfit.py
        bss = bss_cfg.get(seg["name"])
        if a.non_matching and (nm_cfg.get("bss") or {}).get(seg["name"]):
            extra = [o for o in nm_cfg["bss"][seg["name"]] if o[2] in NM_RENAME.values()]
            bss = dict(bss, owners=sorted(bss.get("owners", []) + extra))
        holders = {}  # owner C file name -> placeholder object to put before it (None key = trailing)
        if bss:
            cur, idx = bss["vram"], 0
            for addr, size, owner in bss.get("owners", []) + [[bss["end"], 0, None]]:
                gap = addr - cur
                if gap < 0:
                    sys.exit(f"bss.yaml: {seg['name']}: {owner} at {addr:#x} overlaps previous owner")
                if gap:
                    hs, ho = f"{B}/sgi/bss/{seg['name']}_{idx}.s", f"{B}/obj/bss/{seg['name']}_{idx}.o"
                    w(f"build {hs}: bssholder\n  sym = __bss_{seg['name']}_{idx}\n  size = {gap}\n")
                    w(f"build {ho}: mas {hs} | {tool_dep}\n")
                    holders[owner] = ho
                    idx += 1
                cur = addr + ((size + 15) & ~15)
        data_start = None
        subs = list(subsegments(seg))
        text_names = {n for _, k, n, o in subs if k in ("asm", "c", "textbin") or o == ".text"}
        data_only = set()
        pending = {}  # owner name -> data/rodata objects to place right after the owner
        obj_of = {}   # code piece name -> its object
        data_obj_of = {}  # data piece name -> its object
        prev_owner = None  # owner of the previous data piece (a data-only C file links after it)
        rodata_of = {}     # file -> (vram, rom offset, end vram) of its rodata piece (its jump tables)
        for j, (sub_start, kind, name, order) in enumerate(subs):
            if kind == ".rodata" and order != ".text":   # C-owned: the splice re-emits spliced functions' tables
                sub_end = subs[j + 1][0] if j + 1 < len(subs) else end
                rodata_of[name] = (vram + sub_start - start, sub_start, vram + sub_end - start)
        for j, (sub_start, kind, name, order) in enumerate(subs):
            sub_end = subs[j + 1][0] if j + 1 < len(subs) else end
            owner_before = prev_owner
            if kind.lstrip(".") in ("data", "rodata", "rdata") and order != ".text" and data_start is None:
                data_start = sub_start
            if kind in C_OWNED:
                if kind != ".bss" and name not in text_names and name not in data_only:
                    # a C file with data but no code (e.g. a table): compile it and link it
                    # right after the previous data piece's owner
                    data_only.add(name)
                    obj = f"{B}/obj/{name}.o"
                    if os.path.exists(os.path.join(ROOT, f"src/{name}.s")):    # hand-written (e.g. .rdata words)
                        w(f"build {obj}: sas src/{name}.s | {tool_dep} include/regdef.h\n")
                    else:
                        dep, cvars = compiler(name)
                        w(f"build {obj}: mcc src/{name}.c | {dep} cflags.yaml\n{cvars}")
                    pending.setdefault(prev_owner, []).append(obj)
                if kind != ".bss":
                    prev_owner = name
                continue
            if kind.lstrip(".") in ("data", "rodata", "rdata"):
                prev_owner = name
            if kind == "c":
                if name in holders:
                    objs.append(holders.pop(name))
                obj = f"{B}/obj/{name}.o"
                dep, cvars = compiler(name)
                lo, hi = vram + sub_start - start, vram + sub_end - start
                ctext = open(os.path.join(ROOT, f"src/{name}.c")).read()
                # (--non-matching: compile the C drafts of the NON_MATCHING functions instead,
                # to test them; hand-written asm functions are always the ROM's)
                want = a.drafts.split(",") if a.drafts else []
                drafts = a.non_matching and (not a.drafts or name in want)
                funcs = ",".join(d.split(":")[1] for d in want if d.startswith(name + ":"))
                # (a marker inside an #ifdef, for one shell, isn't directly above its definition
                # in the raw text: any NON_MATCHING comment sends the file through splicecc, which
                # reads the markers from the preprocessed source)
                marked = splicecc.marked(ctext) or re.search(r"/\*[\s*]*NON_MATCHING", ctext)
                if splicecc.hand_written(ctext) or (marked and not drafts):
                    ro = rodata_of.get(name)
                    ro = f"--rodata {ro[0]:#x}:{ro[1]:#x}:{ro[2]:#x}" if ro else ""
                    nmf = sorted(glob.glob(os.path.join(ROOT, "src", os.path.dirname(name), "nonmatching",
                                                        os.path.basename(name), "*.s")))
                    nmf = " ".join(os.path.relpath(f, ROOT) for f in nmf)
                    w(f"build {obj}: scc src/{name}.c | {dep} cflags.yaml tools/splicecc.py {SYMS} {nmf}\n"
                      f"{cvars}  base = {lo:#x}:{sub_start:#x}\n  end = {hi:#x}\n"
                      f"  rodata = {ro}{' --drafts ' + funcs if funcs and a.non_matching else ''}\n")
                else:
                    w(f"build {obj}: mcc src/{name}.c | {dep} cflags.yaml\n{cvars}")
                c_syms.update({k: v for k, v in symaddrs.items() if lo <= v < hi})
                fit.append({"obj": obj, "lo": lo, "hi": hi,
                            "syms": {k: v for k, v in symaddrs.items() if lo <= v < hi}})
            else:
                src = asm_path(kind, name)
                conv = f"{B}/sgi/{src}"
                sy = conv[:-2] + ".syms"
                flags = "--section text" if order == ".text" else ""
                hand = hand_source(kind, name) if kind in ("asm", "data", "rodata") else None
                if hand:
                    # hand-written assembly source, or a listing committed as the ROM's words
                    # (tools/listing2src.py); its labels (for the other segments' equates) come
                    # from the object, so no splat listing is needed
                    obj = f"{B}/obj/{name}.o" if kind == "asm" else f"{B}/obj/{name}.{kind}.o"
                    w(f"build {obj}: sas {hand} | {tool_dep} include/regdef.h\n")
                    w(f"build {sy}: objsyms {obj} | tools/objsyms.py\n  base = {sub_start:#x}\n")
                else:
                    w(f"build {conv} | {sy}: asm2mips {src} | tools/asm2mips.py\n  syms = {sy}\n  flags = {flags}\n")
                    obj = f"{B}/obj/{src[:-2]}.o"
                    w(f"build {obj}: mas {conv} | {tool_dep}\n")
                syms.append(sy)
            if kind in ("c", "asm", "textbin") or order == ".text":
                obj_of[name] = obj     # the piece's object, for placing the data it owns
            else:
                data_obj_of.setdefault(name, obj)   # a data piece can be the owner of the next
            if kind in ("data", "rodata") and order != ".text" and name in text_names:
                pending.setdefault(name, []).append(obj)
                continue
            if kind in ("data", "rodata") and order != ".text" and owner_before is not None:
                # data with no code of its own (a data-only object): after the previous piece's owner
                pending.setdefault(owner_before, []).append(obj)
                continue
            objs.append(obj)
        # IRIX ld lays out .rdata and .data in object order: each piece follows its owner.
        ordered = []
        work = list(objs)
        while work:
            o = work.pop(0)
            ordered.append(o)
            for owner, extra in list(pending.items()):
                if o in (obj_of.get(owner), data_obj_of.get(owner), f"{B}/obj/{owner}.o",
                         f"{B}/obj/asm/{owner}.o", f"{B}/obj/asm/data/{owner}.o"):
                    work[0:0] = extra      # placed next; a piece can own the next one in turn
                    del pending[owner]
        if pending:
            sys.exit(f"{seg['name']}: data pieces without an owner object: {sorted(pending)}")
        objs = ordered
        if bss:
            if None in holders:
                objs.append(holders.pop(None))
            if holders:
                sys.exit(f"bss.yaml: {seg['name']}: owners not found as C subsegments: {sorted(holders)}")
        all_syms += syms
        ext_s, ext_o = f"{B}/sgi/{seg['name']}_externs.s", f"{B}/obj/{seg['name']}_externs.o"
        cobjs = " ".join(o for o in objs if "/obj/asm/" not in o and "/obj/bss/" not in o)
        w(f"build {ext_s}: externs | {B}/layout.json tools/mkexterns.py ALLSYMS {cobjs}\n  seg = {seg['name']}\n"
          f"  cobjs = {cobjs}\n")
        w(f"build {ext_o}: mas {ext_s} | {tool_dep}\n")
        data_vram = vram + ((data_start if data_start is not None else end) - start)
        # entry: the function at the segment start (named func_<vram> or in symbol_addrs.txt)
        if subs[0][1] != "c":
            hand = os.path.join(ROOT, f"src/{subs[0][2]}.s")
            if subs[0][1] == "asm" and os.path.exists(hand):        # the source's first label
                import re as _re
                entry = _re.search(r"(?m)^(\w+):", open(hand).read()).group(1)
            else:
                lst = open(os.path.join(ROOT, asm_path(subs[0][1], subs[0][2]))).read()
                entry = (lst.split("glabel ") if "glabel " in lst else lst.split("dlabel "))[1].split()[0]
        else:
            entry = next((l.split("=")[0].strip() for l in open(os.path.join(ROOT, SYMS))
                          if "=" in l and l.split("=")[1].split(";")[0].strip().lower() == f"{vram:#x}"),
                         f"func_{vram:08X}")
        out, bin_ = f"{B}/{seg['name']}.out", f"{B}/{seg['name']}.bin"
        bssflag = f" -B {bss['vram']:x}" if bss else ""
        fitdep, rule, fitvar = "", "mld", ""
        if a.non_matching:
            # the layout is the ROM's (data and .bss at fixed addresses), so the drafts must fit
            # in the ROM's code: tools/nmfit.py checks that before the link and names what grew
            fj = f"{B}/fit/{seg['name']}.json"
            os.makedirs(os.path.join(ROOT, os.path.dirname(fj)), exist_ok=True)
            json.dump({"segment": seg["name"], "text": vram, "data": data_vram, "objects": fit},
                      open(os.path.join(ROOT, fj), "w"), indent=1)
            fitdep, rule, fitvar = f" {fj} tools/nmfit.py", "mldfit", f"  fit = {fj}\n"
        w(f"build {out}: {rule} {' '.join(objs)} {ext_o} | {tool_dep}{fitdep}\n  text = {vram:x}\n  data = {data_vram:x}{bssflag}\n"
          f"  entry = {entry}\n{fitvar}")
        w(f"build {bin_}: ecoff2bin {out}\n  base = {vram:#x}\n  size = {end - start:#x}\n\n")
        if seg.get("packed"):
            # stored compressed: stub + pack(shell image) + decompressor + zeros up to `packed`
            lz, hdr = f"{B}/{seg['name']}.lz", f"{B}/shellsize.h"
            w(f"build {lz}: pack {bin_} | tools/shell/pack.py\n")
            w(f"build {hdr}: packsize {lz} | tools/shell/packrom.py\n")
            pobjs = []
            for f in ("stub", "decompress"):
                pobjs.append(f"{B}/obj/shellpack/{f}.o")
                w(f"build {pobjs[-1]}: pas src/shellpack/{f}.s | {hdr} src/shellpack/shellpack.h include/regdef.h {tool_dep}\n")
            bin_ = f"{B}/{seg['name']}_packed.bin"
            w(f"build {bin_}: packrom {pobjs[0]} {lz} {pobjs[1]} | tools/shell/packrom.py tools/ecoff2bin.py\n"
              f"  size = {seg['packed'] - start:#x}\n\n")
        patches = BIN_PATCHES.get(a.bios, {}).get(seg["name"])
        if patches:
            patched = f"{B}/{seg['name']}_patched.bin"
            w(f"build {patched}: binpatch {bin_} | tools/binpatch.py\n"
              f"  patches = {' '.join(f'{o:x}:{old}:{new}' for o, old, new in patches)}\n\n")
            bin_ = patched
        rom_parts.append(bin_)
        layout["segments"].append({"name": seg["name"], "vram": vram, "rom": start, "syms": syms,
                                   "c_syms": c_syms, "program": PROGRAMS.get(seg["name"], "bios")})

    w(f"build ALLSYMS: phony {' '.join(all_syms)}\n")
    w(f"build {B}/{base}.bin: cat {' '.join(rom_parts)}\n")
    w(f"build {B}/{base}.ok: sha1 {B}/{base}.bin\n")
    w(f"default {B}/{base}.ok\n")

    os.makedirs(os.path.join(ROOT, B), exist_ok=True)
    json.dump(layout, open(os.path.join(ROOT, B, "layout.json"), "w"), indent=1)
    open(os.path.join(ROOT, ninja_file), "w").write("".join(n))
    print(f"{ninja_file}: {sum(1 for l in n if l.startswith(f'build {B}/obj/'))} objects, "
          f"{len(layout['segments'])} linked segments, NEWS-OS MIPS compilers 2.11")


if __name__ == "__main__":
    main()
