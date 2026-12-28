# The BIOS toolchain

**The PlayStation BIOS was compiled with MIPS compilers 2.11 as shipped on Sony NEWS-OS 4.2.1R**:
Sony's own MIPS workstation operating system (NEWS, 4.3BSD-based). Run unpatched, its `cc`,
`as` and `ld` rebuild the ROM byte for byte: every C object, every hand-written assembly file,
all three linked segments.

## Evidence
- Source: the NEWS-OS 4.2.1R distribution disc (volume set `RELEASE_421A_RD`, mastered
  1993-06-30 by Sony's workstation division). Package `CC.211` holds the MIPS compilers 2.11
  (`/usr/lib/cmplrs/cc2.11`, binaries dated February 1993); `CC.200` holds 2.00. (Two objects
  come from other compilers on Sony's own media: see the cc 2.0 and 1991 sections below.)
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
- `newscc/fingerprint.py` tells MIPS 2.x, MIPS 3.x and GCC/ASPSX code apart.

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

The voice object of the v1.0/v1.1 shells (src/scph1000/shell/libsnd/voice.c: libsnd, linked from an
older prebuilt library) is MIPS compilers 2.0 code (package CC.200, on the same NEWS-OS 4.2.1R disc
as CC.211), and the build compiles that one file with cc 2.0: `cc2.0` in its cflags.yaml entry. All
24 functions match under it; 2.11 matches 11 of them. The clearest sign in the code: functions that
home a parameter have the minimal frame (0x18 for $ra only, the parameter at frame+0) where 2.11
reserves 8 more bytes.

It fits a prebuilt library: the shell uses libsnd only through jingle.c (the boot jingle and menu
sounds) and linked Sony's libsnd.a, evidently built with the previous NEWS-OS compiler release and
rebuilt with 2.11 for the v2.0 and later shells. SsVabOpenHead shows it best: one source gives the
v1.x ROMs' code with 2.0 and the later ROMs' with 2.11.

This is the one place outside the out-of-scope foreign code (PsyQ, the SCPH-5903 Video CD module)
where an object of the BIOS images isn't 2.11's: everything Sony's shell and BIOS teams compiled is.
Checked, so that 2.0 isn't reached for elsewhere: the rest of the v1.x shells' libraries (libgpu
1.15/1.16, libetc, libspu) is 2.11 code; the later shells' libsnd is; and so are v1.0's sprite.c and
dispbuf.c, whose hard functions (spr_init_from_image, gfx_flip_display_buffer) 2.0 doesn't match
either, while it breaks 5 and 9 of their files' other functions.

2.0's cpp has no `#elif`, so a file built with it can't use one.

## The 1991 build of 2.11 in the v1.0 shell

Sony shipped MIPS compilers 2.11 more than once. The NEWS-OS 4.1R install kit NWF-672R (July 1991)
has packages `cc` (2.0) and `cc211` (2.11) whose passes all differ from the 4.2.1R disc's; both
code generators print the same banner, "MIPS RISCompiler 2.11 (from NEWS-OS 4.0R)", with build
dates of 29 June 1991 and 3 February 1993.

v1.0's sprite.o is the 1991 build's code, and the build compiles src/shell/sprite.c with it for
SCPH-1000 (`shell/sprite@scph1000: cc2.11-1991` in cflags.yaml). The evidence is one statement:
in spr_init_from_image, `info = *info_in` copies 6 bytes, and after such a copy (16 bytes or less)
the 1991 code generator releases its scratch register before the destination's, the 1993 one
after. From there on two temporaries change places (23 register differences, no other change).
No source form or edited ucode makes the 1993 build emit the other order; the 1991 build emits it
from the same source that v1.1 and later compile with the 1993 build.

How far it goes, measured by compiling every C file of an image with both builds:
- v1.0 (SCPH-1000) and v1.1 (SCPH-3000), about 920 functions each: the two builds differ in that
  one function only. It is the only small struct copy in the shells' own code.
- SCPH-1000 and DTL-H2000 build byte-exact entirely with the 1991 compilers; SCPH-3000, v2.0 and
  SCPH-5501 do not (v1.1's sprite.o has the 1993 order).

So the 1993 compilers came into use between v1.0 (1994) and v1.1 (dated 22 January 1995), and
nothing but this object shows which build compiled the rest of v1.0 or the DTL-H2000 ROM: the
code is the same either way, and the build uses the 1993 compilers for it. The 1991 cc 2.0 gives
the same libsnd code as the 1993 one.

Not explained by it: v1.0's gfx_flip_display_buffer needs its stand-in under either build.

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
