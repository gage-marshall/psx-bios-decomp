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

C is compiled with **IDO** (`tools/cc.sh ido5.3`): `-EL -mips1 -non_shared -O2 -G 0`.
asm-processor splices `#pragma GLOBAL_ASM("...")` blocks for functions that aren't decompiled yet.

IDO 5.3/7.1 match this BIOS's code generation (register allocation, scheduling, layout) but
**not its exact toolchain**:
- IDO's assembler encodes `move` as `or rd,rs,$zero`; the BIOS uses `addu rd,rs,$zero`
  (3,333 times; the only `or` moves are hand-written reset code).
- IDO removes a dead instruction that the ROM keeps after delay-slot filling (`bcmp`).

Both point at an older MIPS compiler (pre-IRIX 5 IDO, or a MIPS RISCompiler release).
Finding it is the top open task. Until then, `src/rom/bstring.c` is `NON_MATCHING`.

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
