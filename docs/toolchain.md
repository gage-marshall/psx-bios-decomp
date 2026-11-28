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
  allocation without `-do_opt_saved_regs`). See `docs/matching.md` for that history.

## What it tells us
- **Sony was dogfooding.** The early PlayStation's system software was built on Sony's own
  NEWS workstations with the compiler they shipped to NEWS customers, not on SGI or third-party
  hosts. Paired with the build history (ROM and kernel compiled once in 1994 and never rebuilt
  through 2000, `docs/` and the project notes), it pins the BIOS to a 1993-94 NEWS-OS 4.2 era
  development environment.
- The 68k NEWS-OS 4.1C media (pcc-based C compiler) cannot have produced this code; the MIPS
  NEWS-OS 4.2.1R compilers can and do.

## Using it
- `tools/news/README.md`: extracting the compiler tree from the disc image.
- `newscc/`: the self-contained native recompilation of the whole CC.211 package (plus the
  tools' manual pages from MAN). `ninja` builds it into build/newscc.
- `tools/irix4cc` with `IRIX4_OS=newsos`: the reference emulator for NEWS-OS binaries.
- `tools/news/cc211`: a `cc` front door (native when built, emulated otherwise).

## Divide expansions across every BIOS version (2026-11-26)

`build/exp/divscan.py`-style scan of every `div`/`divu` in all retail and DTL ROMs (core =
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

## MIPS cc 2.0 in the v1.x shells' libsnd (2026-11-28)

The voice object of the v1.0/v1.1 shells (libsnd, linked from an older prebuilt library) is MIPS
compilers 2.0 code (NEWS-OS 4.2.1R package CC.200, `tools/news/cc200`, emulated): its functions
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

## Residue classes in the NON_MATCHING functions

`tools/residue.py` sorts each NON_MATCHING function's differing instructions into compare-operand
swaps, register renumbering, stack-offset changes and structural (opcode) differences. Classes that
recur across several functions with nothing else left were treated as compiler-side. **These are
hypotheses, not findings**: every earlier "compiler" class (the frame gap, scheduling, much register
allocation) has since turned out to have a source cause (dead locals, line layout, unsigned types,
variable reuse, alias vs direct indexing, declaration order), which suggests 2.11 is the actual
compiler and the residue is source not yet reconstructed:

- ~~Compare operand order~~ — **withdrawn 2026-11-26: it is source-side.** A pattern-card agent
  found that the hoisted constant register comes first when the comparison reads a fresh load
  (`*p == '\n'`) and second when it reads a local copy (`c = *p; ... c == '\n'`). Every test before
  had used a local `c`. Applied to cnf_get_boot, it now matches.
- **One stack slot placed differently, everything else identical**: atoi, func_BFC0D11C (duart),
  func_00004498 (pad), func_BFC08B3C and func_BFC09598 (card), part of dev_card_erase. In atoi our
  2.11 output (`cc -S`) reserves a slot at sp+48 that no instruction touches and saves the lazily
  saved $s1 at sp+52; the ROM saves $s1 at sp+48 and its frame is one aligned slot smaller. The
  eager register mask and every other slot agree, and the reserved slot survives every variant of
  atoi's only dead code (14 spellings), all local type changes, block scope, declaration order and
  renaming. Tested 2026-11-26; treated as compiler-side (stack-slot assignment in ugen).

  Per function, from the compiled objects (stack offsets used by any instruction, ROM vs ours):

  | Function | Frame ROM / ours | Slots only the ROM uses | Slots only ours uses |
  |---|---|---|---|
  | atoi | 80 / 88 | 48 | 52 |
  | func_BFC09598 | 96 / 96 | 76 | 72 |
  | func_BFC08B3C | 168 / 168 | 72 | 64 |
  | func_BFC0D11C | 72 / 72 | 36 | 32 |
  | func_00004498 | 104 / 120 | none | none (frame size only) |
  | dev_card_erase | 136 / 144 | 40, 48 | 44, 52 |

  In every case one or two values sit 4-8 bytes away and nothing else in the frame differs.
- **malloc / alloc_kernel_memory**: the ROM heap and kernel heap are the same source compiled twice
  and leave identical residue, so they count as one case, not two.

Everything else still has structural differences and is open source work, notably card.c's large
functions, func_BFC07410, func_BFC062CC/063CC and func_BFC01C8C. printf's argument homing (a1/a2
copied through $3/$8) has no second instance in the BIOS to compare against, so it isn't attributed.

## Names don't affect code generation (2026-11-26)

The naming pass renamed 175 functions and 148 data symbols across the ROM and kernel (C sources,
hand-written asm via symbol_addrs.txt, and every partial file). The ROM stayed byte-exact after
each batch and every partial file kept exactly the same match counts, so neither global nor
function names influence 2.11's output (local names were already shown irrelevant by
tools/sweep.py's rename test).

## Known miscompile (2026-11-27)

MIPS 2.11 drops a constant load when storing through an `unsigned long *` in some branch
shapes. In libspu spu_ioctl, case 2:

```c
unsigned long *arg;  ...  if (reg & 0x4000) *arg = 0; else *arg = 1;
```
compiles the else path to `sw $v0, 0($a2)` with no `li $v0, 1` anywhere on that path (an unset
register is stored); with `long *arg` it correctly emits `li $t3, 1; sw $t3, 0($a2)`. The ROM's
code is the correct form, so the original used a signed pointer here. Keep `long *` and cast
where unsigned arithmetic is needed. Not yet isolated into a minimal reproducer.

## Solved: libspu poll-loop store (2026-11-28)

In the libspu functions (_spu_init, spu_write_block, _spu_write, spu_ioctl) the ROM's poll loops
store the counter on the already-ready path from its register (`sw $v0`, holding 0) and rotate the
loop with the exit store duplicated. It is source, not uopt: the loops count in the global itself,
`spu_poll_count = 0; while (busy) { if (++spu_poll_count >= SPU_POLL_LIMIT) { printf(...); break; } }`.
uopt keeps the global in a register through the loop and stores it on every exit, which is the
ROM's code; a local counter copied to the global (the old drafts) gets the propagated `sw $zero`.
_spu_init and spu_write_block match this way (docs/codegen-patterns.md).
