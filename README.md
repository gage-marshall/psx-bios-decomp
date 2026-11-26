# SCPH-5501 BIOS decompilation

Matching decompilation of the PlayStation BIOS v3.0 (USA), `SCPH-5501.BIN`,
SHA1 `0555c6fae8906f3f09baf5988f00e55f88e9f30b`.

## Build

```sh
./configure.py --split    # splat: ROM -> asm/, assets/  (needs .venv)
ninja                     # -> build/scph5501.bin, verified against the SHA1 (~1.3 s)
```

The whole ROM is built with the original 1991–92 toolchain, **MIPS compilers 2.10**
(IRIS Development Option 4.0). By default its binaries are statically recompiled to native
executables (`tools/recomp`, built once by `ninja` in about 40 s). `./configure.py --toolchain irix4cc`
runs the original binaries in the reference emulator (`tools/irix4cc`) instead; both produce
byte-identical output.

| Step | Tool |
|---|---|
| C → object | 2.10 `cc` (acpp → accom → uopt → ugen → as1) |
| asm → object | `tools/asm2mips.py` (splat syntax → 2.10 syntax), then 2.10 `as0`/`as1` |
| link | IRIX 4 `ld -N -T <text> -D <data>`, one link per segment (ROM, kernel, shell) |
| image | `tools/ecoff2bin.py` per segment, then concatenate with the font data |

Requirements:
- `ninja`
- a C compiler (clang or GCC) on macOS/Linux
- Python 3 with `.venv` (`python3 -m venv .venv && .venv/bin/pip install 'splat64[mips]'`).
  Add `unicorn` only if you want the reference emulator (`--toolchain irix4cc`).
- the IRIX 4 sysroot built from your own discs: `tools/irix4cc/mksysroot.py` (see `tools/irix4cc/README.md`)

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

The BIOS was built with **MIPS compilers 2.10**. The ROM code and kernel (`0x0`–`0x18000`) are
byte-identical in BIOS v2.2 (1995), v3.0 (1996) and v4.1 (1997), so they were compiled once,
around 1994–95. MIPS 2.x is the last generation whose assembler encodes `move` as `addu`, as
the BIOS does; 3.x and every later IDO release use `or`.

## Workflow

Not-yet-decompiled code is splat asm, one file per original object file. IDO pads each
object's `.text` to 16 bytes, which gives the boundaries; `scph5501.yaml` is split along them.
MIPS 2.10 has no inline asm, so a C file can't mix C and asm functions: a file moves to C
once every function in it matches.

1. Pick an asm file (`asm/<segment>/text_<offset>.s`) and write its functions in C.
2. Check each function as you go:
   ```sh
   IRIX4_ROOT=$PWD/ref/irix4-root build/irix4-native/usr/lib/driver -c -EL -O2 -G 0 -Iinclude -o build/try.o try.c
   python3 tools/match.py build/try.o func 0xBFC0xxxx     # or tools/fdiff.py for a diff
   ```
3. When all of a file's functions match: change its subsegment in `scph5501.yaml` from `asm` to
   `c`, name the functions in `symbol_addrs.txt`, put the C in `src/<segment>/<name>.c`, run
   `./configure.py`, then `ninja`. The SHA1 check is final.
4. Data: a file's strings and tables live in its own `data`/`rodata` subsegments (named after
   the file). Once the C file emits them itself, change their type to `.data`/`.rodata`.
   File-statics the C file defines go in `bss.yaml`. See `docs/matching.md`.

Progress: `src/rom/bstring.c` (`bcopy`, `bzero`, `bcmp`) is linked as C.

Known limitation: calls *from* asm files are emitted as raw words (see `tools/asm2mips.py`), so
the layout has to stay fixed while code is still asm. That's fine for matching, but not shiftable yet.

## Distribution plan

This tree is the working copy. When it's time to publish, it splits into two projects:
1. **MIPS compilers 2.10, natively recompiled**: `tools/recomp` + `tools/irix4cc` (reference)
   + `tools/sgi`, shipped with prebuilt native binaries and a minimal sysroot.
2. **The BIOS decompilation**, built with (1), aiming to cover every ROM that shares this code.

