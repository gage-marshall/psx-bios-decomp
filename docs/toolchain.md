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

## The shells' compiler (2026-11-26)

Divide expansions in the shells (0x18000+) match neither surviving compiler: unsigned divides put
`mflo`/`mfhi` before the zero check (as NEWS-OS 2.11 does; IRIX 2.10 puts them after), but signed
divides put the zero and overflow checks first and `mflo` after `break 6` (as IRIX 2.10 does;
NEWS-OS 2.11 moves it first). So the shells were assembled by a third build of the 2.x as1, not
2.11 as shipped on NEWS-OS 4.2.1aRD. The BIOS core has no signed divides to compare, so it may
share that build, which would also explain its residual differences.
