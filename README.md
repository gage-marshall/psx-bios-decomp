# SCPH-5501 BIOS decompilation

Matching decompilation of the PlayStation BIOS v3.0 (USA), SCPH-5501, placed at `roms/3.0a_SCPH-5501.bin`,
SHA1 `0555c6fae8906f3f09baf5988f00e55f88e9f30b`.

## Build

```sh
./configure.py --split    # splat: ROM -> asm/, assets/  (needs .venv)
ninja                     # -> build/scph5501.bin, verified against the SHA1 (~1.3 s)
```

The whole ROM is built with the toolchain Sony built it with: **MIPS compilers 2.11 as shipped
on Sony NEWS-OS 4.2.1R** (1993), Sony's own MIPS workstations. Its binaries are statically
recompiled to native executables by **newscc** (`newscc/`, a self-contained project built once by
`ninja` in about 30 s); `tools/irix4cc` with `IRIX4_OS=newsos` runs the originals as a reference. Unpatched, they
reproduce the ROM byte for byte. See `docs/toolchain.md`.

| Step | Tool |
|---|---|
| C → object | 2.11 `cc` (cpp → ccom → uopt → ugen → as1), `-O2 -G 0 [-signed\|-unsigned]` |
| asm → object | `tools/asm2mips.py` (splat syntax → MIPS assembler syntax), then 2.11 `as0`/`as1` |
| link | 2.11 `ld -N -T <text> -D <data>`, one link per segment (ROM, kernel, shell) |
| image | `tools/ecoff2bin.py` per segment, then concatenate with the font data |

`--toolchain native` still builds with the earlier stand-in (IRIX's MIPS 2.10 with patched
uopt/as1 and IDO 4.0.1's ugen), which also reproduces the ROM.

Requirements:
- `ninja`
- a C compiler (clang or GCC) on macOS/Linux
- Python 3 with `.venv` (`python3 -m venv .venv && .venv/bin/pip install 'splat64[mips]'`).
  Add `unicorn` only if you want the reference emulator (`--toolchain irix4cc`).
- the NEWS-OS 4.2.1R compiler tree from your own disc image: see `tools/news/README.md`
  (the IRIX 4 sysroot, `tools/irix4cc/mksysroot.py`, is only needed for `--toolchain native`)

## ROM layout

| ROM | Segment | VRAM | Notes |
|---|---|---|---|
| `0x00000` | `rom` | `0xBFC00000` | executed in place: reset vector, header at `0x80`, boot code, function table at `0x4300` (copied to RAM `0x200`), rodata from `0xDC60` |
| `0x10000` | `kernel` | `0x00000500` | copied to RAM by the boot code; data from `0x16760` |
| `0x18000` | `shell` | `0x80030000` | copied and entered by the boot code; data from `0x42C40` |
| `0x64000` | `fonts` | n/a | raw data read from ROM |

## Rules

- **No post-processing of compiler output.** Every byte of a C-built object must come
  from the compiler itself. A function that doesn't match yet keeps its C draft in `src/`, marked
  `/* NON_MATCHING: <why> */`, and the build puts the original's code in its place: the file
  `src/<dir>/nonmatching/<file>/<func>.s` (SCPH-5501's; `<func>.<build>.s` where another build's
  words differ), one per function, so anyone can pick one up and try to match it
  (`tools/splicecc.py`; `./configure.py --update-nonmatching` remakes them from a ROM).
  Matching C must stay readable; source-level tricks are fine only if a human can still follow it.
- **Data as code is source; ROM images are not.** SCPH-5501 builds byte-exact from a clean
  clone with no ROM (verified: no `roms/`, `asm/` or `assets/`; configure runs no splat): its
  code, data, shell assets (`src/shell/assets/`), ROM header and font (`src/font/`) are source and
  NON_MATCHING code is committed as above. `roms/` (BIOS images), the splat output (`asm/`,
  `assets/`) and the generated linker files are ignored; the other targets still take their
  shells (and DTL-H2000/SCPH-1000 their fill bytes) from a ROM, via `./configure.py --split`.
  BIOS images in `roms/` are named `<version><region>_<model>.bin` after the BIOS they contain
  (version and region letter as in psx-spx, e.g. `2.1e_SCPH-1002.bin`, `2.2v_SCPH-5903.bin`).

## Compiler

The BIOS was built with **MIPS compilers 2.11 on Sony NEWS-OS** (`docs/toolchain.md`). The ROM
code and kernel (`0x0`–`0x18000`) are identical from v1.0 (1994) on, apart from a few functions
changed for v2.1, and byte-identical from v2.1 (1995) to v4.5 (2000): they were compiled once
and never rebuilt.

## Workflow

Not-yet-decompiled code is splat asm, one file per original object file. IDO pads each
object's `.text` to 16 bytes, which gives the boundaries; `scph5501.yaml` is split along them.
The MIPS compilers have no inline asm, so a C file can't mix C and asm functions: a file moves to C
once every function in it matches.

1. Pick an asm file (`asm/<segment>/text_<offset>.s`) and write its functions in C.
2. Check each function as you go:
   ```sh
   python3 tools/check.py src/rom/foo.c asm/rom/text_xxxx.s [-d func]   # NEWS-OS 2.11 by default
   tools/news/cc211 -c -EL -O2 -G 0 -signed -Iinclude -o build/try.o try.c
   ```
3. When all of a file's functions match: change its subsegment in `scph5501.yaml` from `asm` to
   `c`, name the functions in `symbol_addrs.txt`, put the C in `src/<segment>/<name>.c`, run
   `./configure.py`, then `ninja`. The SHA1 check is final.
4. Data: a file's strings and tables live in its own `data`/`rodata` subsegments (named after
   the file). Once the C file emits them itself, change their type to `.data`/`.rodata`.
   File-statics the C file defines go in `bss.yaml`. See `docs/matching.md`.

Progress: every ROM and kernel object that isn't hand-written assembly has C in `src/`. Files
that match completely are built from C (the ROM is still byte-exact); the 13 that don't yet are
listed in `nonmatching.yaml`.

### Non-matching build

    ./configure.py --non-matching && ninja -f build-nonmatching/build.ninja

builds `build-nonmatching/scph5501.bin` with the "drop-in" non-matching files compiled from C:
their functions keep their sizes and addresses (only register allocation and scheduling
differ), so the rest of the ROM is unaffected. The SHA1 isn't checked. Files whose functions
change size stay asm in this build until calls from asm become relocatable.

Known limitation: calls *from* asm files are emitted as raw words (see `tools/asm2mips.py`), so
the layout has to stay fixed while code is still asm. That's fine for matching, but not shiftable yet.

## Distribution plan

This tree is the working copy. When it's time to publish, it splits into two projects:
1. **newscc**: Sony NEWS-OS's MIPS compilers 2.11 natively recompiled (`newscc/`, already
   self-contained), shipped as prebuilt binaries with NEWS-OS's headers, libraries and manual pages.
   The IRIX 2.10 stand-in (`tools/recomp`, `tools/irix4cc`, `tools/sgi`) stays separate.
2. **The BIOS decompilation**, built with (1), aiming to cover every ROM that shares this code.

