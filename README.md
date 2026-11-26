# SCPH-5501 BIOS decompilation

Matching decompilation of the PlayStation BIOS v3.0 (USA), `SCPH-5501.BIN`,
SHA1 `0555c6fae8906f3f09baf5988f00e55f88e9f30b`.

## Build

```sh
./configure.py --split    # splat: ROM -> asm/, assets/, linker/  (needs .venv)
ninja                     # -> build/scph5501.bin, verified against the SHA1
```

Requirements: `mipsel-linux-gnu-binutils` (Homebrew), `ninja`, Python 3 with
`.venv` (`python3 -m venv .venv && .venv/bin/pip install 'splat64[mips]'`),
and the toolchains under `tools/` (see `tools/README.md`).

## ROM layout

| ROM | Segment | VRAM | Notes |
|---|---|---|---|
| `0x00000` | `rom` | `0xBFC00000` | executed in place: reset vector, header at `0x80`, boot code, function table at `0x4300` (copied to RAM `0x200`), rodata from `0xDC60` |
| `0x10000` | `kernel` | `0x00000500` | copied to RAM by the boot code; data from `0x16760` |
| `0x18000` | `shell` | `0x80030000` | copied and entered by the boot code; data from `0x42C40` |
| `0x64000` | `fonts` | n/a | raw data read from ROM |

## Rules

- **No post-processing of compiler output.** Every byte of a C-built object must come
  from the compiler itself. If a function can't match with the compiler we have, it stays
  as `GLOBAL_ASM` with the C kept under `#ifdef NON_MATCHING` and a note on the gap.
  Matching C must stay readable; source-level tricks are fine only if a human can still follow it.
- **No ROM data in the repo.** `roms/` (any BIOS images), the splat output (`asm/`, `assets/`) and the
  generated linker files are ignored and rebuilt locally with `./configure.py --split`.

## Compiler

The BIOS was built with **MIPS compilers 2.10** (IRIS Development Option 4.0). The ROM code
and kernel (`0x0`–`0x18000`) are byte-identical in BIOS v2.2 (1995), v3.0 (1996) and v4.1 (1997),
so they were compiled once, around 1994–95. MIPS 2.x is the last generation whose assembler
encodes `move` as `addu`, as the BIOS does; 3.x and all later IDO releases use `or`.

`tools/irix4cc` runs the original 2.10 binaries (see `tools/irix4cc/README.md`). With
`cc -c -EL -O2 -G 0`, `bcopy`, `bzero` and `bcmp` match the ROM byte-for-byte.

The build still compiles with IDO 5.3 (`tools/cc.sh ido5.3`) until linking moves to IRIX 4 `ld`
inside irix4cc. Until then `src/rom/bstring.c` stays `NON_MATCHING`.

## Workflow

1. Pick a file range: IDO pads each object's `.text` to 16 bytes, so zero-padding
   gaps mark original file boundaries (`splat split` prints suggestions).
2. In `scph5501.yaml`, change that range to `[0xADDR, c, segment/name]` and name
   its functions in `symbol_addrs.txt`.
3. `./configure.py --split` creates `src/segment/name.c` with a `GLOBAL_ASM` pragma per function.
4. Replace pragmas with C one at a time. Check single functions with
   `python3 tools/match.py build/src/....o func 0xADDR` or the aligned diff
   `python3 tools/fdiff.py build/src/....o func 0xADDR`, and finish with `ninja` (SHA1).

Progress: `rom/bstring.c` is decompiled (`bcopy`, `bzero`, `bcmp`) but `NON_MATCHING` until the right compiler is found.
