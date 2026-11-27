# Toolchain

Target: `roms/3.0a_SCPH-5501.bin` (SHA1 `0555c6fae8906f3f09baf5988f00e55f88e9f30b`), PS1 BIOS v3.0 (USA).

## Components

| Path | What | How it runs |
|---|---|---|
| `/opt/homebrew/bin/mipsel-linux-gnu-*` | binutils 2.47 (as/ld/objdump) | native (`brew install mipsel-linux-gnu-binutils`) |
| `gcc/gcc-2.7.2-psx-macos`, `gcc-2.7.2-cdk-macos`, `gcc-2.8.1-psx-macos` | decompals/old-gcc 0.17 | native arm64 |
| `gcc/gcc-2.5.7-psx`, `2.6.0-psx`, `2.6.3-psx`, `2.8.0-psx` | decompals/old-gcc 0.17 (static i386 Linux) | Docker via `bin/linux-exec` (persistent `scph5501-tools` container) |
| `psyq/4.0` … `psyq/4.6` | SN CC1PSX.EXE / ASPSX.EXE (mkst/esa) | `bin/wibo` 1.2.0 (x86_64, Rosetta) |
| `psyq/3.3`, `3.5`, `3.6` | DOS-extender binaries: stored for reference only | cc.sh substitutes old-gcc 2.6.0 / 2.6.3 |
| `maspsx/` | mkst/maspsx @ 4ffa8b5 (ASPSX emulation for GNU as) | python3 |
| `recomp/` | **static recompiler**: the 2.10 tools (+ libc_s) → portable C → native executables; the default toolchain | `recomp/build.py` (ninja runs it) |
| `irix4cc/` | **MIPS compilers 2.10 (IDO 4.0): the BIOS compiler**, run in an IRIX 4 user-mode emulator | `irix4cc/irix4cc cc ...`; sysroot from your discs (`irix4cc/mksysroot.py`) |
| `sgi/efs.py`, `sgi/inst.py` | read SGI EFS disc images and IRIX 4 `inst` packages | python3 |
| `ido/5.3`, `ido/7.1` | decompals/ido-static-recomp v1.4 (macOS) | native; same family, but `move`→`or` (doesn't match) |
| `asm2mips.py` | splat (GNU syntax) asm → MIPS 2.10 `as` syntax; byte-exact `.word` encoding | build step |
| `mkexterns.py`, `ecoff2bin.py` | per-segment absolute symbols for IRIX ld; linked ECOFF → raw segment image | build steps |
| `asm/gnu-compat.inc` | encodes `move` as `addu` like the period assemblers (GNU-as path for gcc experiments only) | prepended in the GNU-as path |
| `asm-processor/` | simonlindholm/asm-processor @ f3b2f85 (`GLOBAL_ASM` in IDO C files) | python3, via cc.sh |
| `match.py`, `fdiff.py` | compare a function in an object against the ROM: raw match / aligned diff | python3 |

## Usage

```sh
tools/cc.sh <compiler> src/foo.c build/foo.o            # compile + assemble
KEEP=1 CC1FLAGS="-O1 -G0" tools/cc.sh psyq4.0 ...       # keep .i/.s, change flags
python3 tools/match.py build/foo.o func 0xBFC01A90       # compare against ROM (relocs masked)
```

Compilers: `ido5.3 ido7.1` (default `-O2 -G 0`, override with `IDOFLAGS`), `gcc-2.5.7 gcc-2.6.0 gcc-2.6.3 gcc-2.7.2 gcc-2.7.2-cdk gcc-2.8.0 gcc-2.8.1
psyq3.3 psyq3.5 psyq3.6 psyq4.0 psyq4.1 psyq4.3 psyq4.4 psyq4.5 psyq4.6`.

ASPSX versions emulated for PSY-Q: 3.3→2.21, 3.5/3.6→2.34, 4.0→2.56, 4.1→2.67,
4.3→2.77, 4.4→2.79, 4.5→2.81, 4.6→2.86.

## Which compiler built the BIOS: MIPS compilers 2.10 (IDO 4.0)

| Function | ROM | MIPS 2.10 | IDO 5.3 / 7.1 |
|---|---|---|---|
| bcopy | 0xBFC01A90 | MATCH | 3 `move`s differ (`or` vs `addu`) |
| bzero | 0xBFC01ACC | MATCH | 3 `move`s differ |
| bcmp | 0xBFC01B08 | MATCH (plainest C) | moves + different optimiser layout |

How we got here:
- GCC and PSY-Q output doesn't resemble the BIOS code at all.
- IDO's code generation does, but IDO's as1 hard-codes `move` as `or`
  (decompals/ido-matching-decomp, `src/as1/as1parse.p`).
- The compiler binaries themselves show when that changed: the IDO 4.0 (2.10) tools contain
  0 `or` moves, while IDO 4.1 (3.10) contains thousands.
