# The BIOS toolchain

**The PlayStation BIOS was compiled with MIPS compilers 2.11 as shipped on Sony NEWS-OS 4.2.1R**:
Sony's own MIPS workstation operating system (NEWS, 4.3BSD-based). Run unpatched, its `cc`,
`as` and `ld` rebuild the ROM byte for byte: every C object, every hand-written assembly file,
all three linked segments.

## Evidence
- Source: the NEWS-OS 4.2.1R distribution disc (volume set `RELEASE_421A_RD`, mastered
  1993-06-30 by Sony's workstation division). Package `CC.211` holds the MIPS compilers 2.11
  (`/usr/lib/cmplrs/cc2.11`, binaries dated February 1993); `CC.200` holds 2.00.
- `-O2 -G 0`, plus `-unsigned` for the files built with unsigned chars (NEWS ccom defaults to
  signed chars).
- Before this disc turned up, the project reconstructed the compiler's behaviour from IRIX's
  MIPS 2.10 (IDO 4.0) plus IDO 4.0.1's ugen, with patches to uopt (index-stride factoring and
  complete unrolling removed) and as1 (div/rem result move before the divide check). Each of
  those patches turned out to describe a real 2.10 -> 2.11 difference: 2.11 behaves that way
  natively. 2.11 also explains differences the patched 2.10 could not reproduce (constant
  order, hoisting above signed-divide fix-ups, compare canonicalisation, saved-register
  allocation without `-do_opt_saved_regs`). That history is in the git log and the project's
  archive branch.

## What it tells us
- **Sony was dogfooding.** The early PlayStation's system software was built on Sony's own
  NEWS workstations with the compiler they shipped to NEWS customers, not on SGI or third-party
  hosts. Paired with the build history (ROM and kernel compiled once in 1994 and never rebuilt
  through 2000, `docs/` and the project notes), it pins the BIOS to a 1993-94 NEWS-OS 4.2 era
  development environment.
- The 68k NEWS-OS 4.1C media (pcc-based C compiler) cannot have produced this code; the MIPS
  NEWS-OS 4.2.1R compilers can and do.

## Using it
- [newscc](https://github.com/gage-marshall/newscc) recompiles the whole CC.211 package (plus the
  tools' manual pages from MAN) into native executables; the build uses it as `build/newscc`
  (`configure.py --newscc PREFIX` for a prebuilt one, or built from `ref/newsos/CC.211` and `MAN`).
- `tools/fingerprint.py` (also part of newscc) tells MIPS 2.x, MIPS 3.x and GCC/ASPSX code apart.

## Divide expansions across every BIOS version

A scan of every `div`/`divu` in all retail and DTL ROMs (core =
ROM + kernel images below 0x18000; shells unpacked for v4.x):

- **Core, v1.0 through v4.5:** no signed divide by a variable at all (every signed divide is by a
  constant, which needs no check, so they say nothing about the compiler); the 7 unsigned divides
  are 2.11-style (`mflo` before the zero check) in every version, v1.0 included. Nothing in the core
  of any version needs a compiler other than NEWS-OS 2.11.
- **Shells:** mostly `mflo`-first (2.11-only) divides, plus a minority with the checks first. That
  minority was first read as IRIX 2.10 code, but **2.11 also emits checks-first divides** in many
  contexts (it hoists `mflo` only sometimes, e.g. for `return y / s + 1`; tested), so checks-first
  is not a 2.10 fingerprint. Nothing in the shells requires a compiler other than 2.11. (An
  earlier "third as1 build" note was also wrong.)
- One 2.10-style sequence in the 5501 shell (0x800419B8) tests the overflow case on the destination
  register instead of the dividend; neither 2.10 nor 2.11 reproduces that in a quick test. Open.

## MIPS cc 2.0 in the v1.x shells' libsnd

The voice object of the v1.0/v1.1 shells (libsnd, linked from an older prebuilt library) is MIPS
compilers 2.0 code (NEWS-OS 4.2.1R package CC.200): its functions
that home a parameter have the minimal frame (0x18 for $ra only, the parameter at frame+0) where
2.11 reserves 8 more bytes, and 2.0 compiles 20 of the 24 functions of
src/scph1000/shell/libsnd/voice.c to the ROM's code (2.11: 11). Everything else checked in those
shells (libgpu 1.15/1.16, libetc, libspu, the shell's own code) is 2.11 code, and the later
shells' libsnd is not 2.0 code either (2.0 is no closer on SCPH-5501's NON_MATCHING voice
functions). Note 2.0's cpp has no `#elif`.

Checked again independently (each function of src/scph1000/shell/libsnd/voice.c compiled and
compared with SCPH-3000's ROM at its symbol address, relocations masked):

| | MIPS 2.11 | MIPS 2.0 |
|---|---|---|
| functions matching exactly | 11 of 24 | 20 of 24 |
| functions closer under 2.11 | - | none |
| the 4 matching under neither | 44-317 instructions differ | fewer differ in each (SpuVmKeyOn 125 -> 50, snd_vm_note_pitch 44 -> 17) |

Every function 2.11 matches, 2.0 matches; the 9 that only 2.0 matches (SpuVmInit, SpuVmFlush,
SpuVmKeyOff, SpuVmSeKeyOn, SpuVmVSetUp, SsVabTransBody, snd_vm_collect_tones, snd_vm_note2pitch,
snd_vm_set_voice_regs) come from the same source. It fits a prebuilt library: the shell uses libsnd
only through jingle.c (the boot jingle and menu sounds) and linked Sony's libsnd.a; the sound
library was evidently built with the previous NEWS-OS compiler release, then rebuilt with 2.11 for
the v2.0 and later shells. This is the one place outside the out-of-scope foreign code (PsyQ, the
SCPH-5903 Video CD module) where an object of the BIOS images isn't 2.11's: everything Sony's shell
and BIOS teams compiled is.

Decision (project owner): the build stays on 2.11 alone. The 2.0-only functions are NON_MATCHING
(their words committed, each marked "MIPS 2.0 code") rather than adding CC.200 to newscc and a
per-object compiler to the build. MIPS 2.0 itself (package CC.200 on the same NEWS-OS 4.2.1R
disc) reproduces them for anyone checking.

## Names don't affect code generation

The naming pass renamed 175 functions and 148 data symbols across the ROM and kernel (C sources,
hand-written asm via symbol_addrs.txt, and every partial file). The ROM stayed byte-exact after
each batch and every partial file kept exactly the same match counts, so neither global nor
function names influence 2.11's output (local names were already shown irrelevant by
a rename test over the tree).

## Known miscompile

MIPS 2.11 drops a constant load when storing through an `unsigned long *` in some branch
shapes. In libspu spu_ioctl, case 2:

```c
unsigned long *arg;  ...  if (reg & 0x4000) *arg = 0; else *arg = 1;
```
compiles the else path to `sw $v0, 0($a2)` with no `li $v0, 1` anywhere on that path (an unset
register is stored); with `long *arg` it correctly emits `li $t3, 1; sw $t3, 0($a2)`. The ROM's
code is the correct form, so the original used a signed pointer here. Keep `long *` and cast
where unsigned arithmetic is needed. Not yet isolated into a minimal reproducer.

## Solved: libspu poll-loop store

In the libspu functions (_spu_init, spu_write_block, _spu_write, spu_ioctl) the ROM's poll loops
store the counter on the already-ready path from its register (`sw $v0`, holding 0) and rotate the
loop with the exit store duplicated. It is source, not uopt: the loops count in the global itself,
`spu_poll_count = 0; while (busy) { if (++spu_poll_count >= SPU_POLL_LIMIT) { printf(...); break; } }`.
uopt keeps the global in a register through the loop and stores it on every exit, which is the
ROM's code; a local counter copied to the global (the old drafts) gets the propagated `sw $zero`.
_spu_init and spu_write_block match this way (docs/codegen-patterns.md).
