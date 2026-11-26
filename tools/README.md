# Toolchain

Target: `SCPH-5501.BIN` (SHA1 `0555c6fae8906f3f09baf5988f00e55f88e9f30b`), PS1 BIOS v3.0 (USA).

## Components

| Path | What | How it runs |
|---|---|---|
| `/opt/homebrew/bin/mipsel-linux-gnu-*` | binutils 2.47 (as/ld/objdump) | native (`brew install mipsel-linux-gnu-binutils`) |
| `gcc/gcc-2.7.2-psx-macos`, `gcc-2.7.2-cdk-macos`, `gcc-2.8.1-psx-macos` | decompals/old-gcc 0.17 | native arm64 |
| `gcc/gcc-2.5.7-psx`, `2.6.0-psx`, `2.6.3-psx`, `2.8.0-psx` | decompals/old-gcc 0.17 (static i386 Linux) | Docker via `bin/linux-exec` (persistent `scph5501-tools` container) |
| `psyq/4.0` … `psyq/4.6` | SN CC1PSX.EXE / ASPSX.EXE (mkst/esa) | `bin/wibo` 1.2.0 (x86_64, Rosetta) |
| `psyq/3.3`, `3.5`, `3.6` | DOS-extender binaries: stored for reference only | cc.sh substitutes old-gcc 2.6.0 / 2.6.3 |
| `maspsx/` | mkst/maspsx @ 4ffa8b5 (ASPSX emulation for GNU as) | python3 |
| `ido/5.3`, `ido/7.1` | decompals/ido-static-recomp v1.4 (macOS) | native; **the BIOS compiler family** |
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

## Which compiler built the BIOS: MIPS ucode lineage, older than IDO 5.3

GCC/PSY-Q output doesn't resemble the kernel code (`bcopy` matched 1 of 13 instructions under every version).
IDO 5.3/7.1 (`-EL -mips1 -non_shared -O2 -G 0`) reproduce the code generation, with two toolchain differences:

| Function | ROM | IDO 5.3 / 7.1 |
|---|---|---|
| bcopy | 0xBFC01A90 | identical except 3 `move`s (`or` vs ROM `addu`) |
| bzero | 0xBFC01ACC | identical except 3 `move`s |
| bcmp | 0xBFC01B08 | ROM keeps a dead delay-slot copy that IDO removes; 2 locals in swapped registers |

The ROM has 3,333 `addu rd,rs,$0` and only 31 `or rd,rs,$0`, all of them hand-written reset code.
No post-processing is allowed, so the next step is finding the actual compiler (pre-IRIX 5 IDO, or a
MIPS RISCompiler 2.x/3.x release). IDO 6.2 on decompals/ido-static-recomp is only the C++ front end.
