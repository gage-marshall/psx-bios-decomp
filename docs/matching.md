# Matching notes: MIPS compilers 2.10 (`-O2 -G 0 -Wo,-do_opt_saved_regs`)

Things learned by matching BIOS functions. Most of them are compiler behaviour that a
modern reader wouldn't guess from the C.

## Flags
- Everything is `cc -c -EL -O2 -G 0 -Wo,-do_opt_saved_regs`. `-O1` is far off, and `-O3` is the
  same as `-O2` here.
- **`-Wo,-do_opt_saved_regs`** (a uopt option, listed in its option strings): shrink-wraps the
  saves of callee-saved registers. The ROM saves an `$s` register only in the region that uses it
  (after an early-exit test, or just around a loop), in an extra slot above `$ra`, and paths that
  never reach that region don't restore it. Without the flag, every save is in the prologue.
  Only a few ROM functions are affected (lsearch, GPU_dw, the pad tests), but the flag doesn't
  change any other function: the whole ROM still builds to the same SHA1 with it on.

## Parameters and narrowing
- **`char` parameters:** an ANSI `char` parameter is narrowed twice (once on entry, once
  at use). The ROM narrows once, so the original took an `int` and narrowed explicitly:
  - `memset`/`memchr`: `int c; ... c &= 0xff;`
  - `toupper`/`tolower`: `int c; c = (signed char)c; ... c = (signed char)(...)`
- **Signedness:** `char` is unsigned by default (`lbu`). Where the ROM uses `lb`/`sra 24`, the
  source said `signed char` explicitly (the ctype table, `toupper`).
- K&R and ANSI definitions produced the same code in every case tried.

## Per-file flags
- Some files were built with `-signed` (`char` is signed): the string library (`text_3190`)
  uses `lb` throughout and matches only with `-signed`. `mem*` and `bstring` use unsigned chars.

## Variables and evaluation order
- **Walking pointers:** library code often walks the parameter itself and keeps a copy for the
  result: `ret = dst; while (*dst++ = *src++); return ret;` (`strcpy`, `strcat`). In `strtok` it
  is the reverse: a separate walking pointer `p`, with the parameter only used to set it up.
- **Comparison operands:** their order is visible in the code (`beq a,b`). If the only
  difference is swapped registers in a compare, swap the operands (`*q == *p`).
- **Declaration and initialisation order:** this decides register choice. Permute them when a
  function differs only in registers (`strstr` matched that way).
- **Pre-decrement vs index:** `*--s2` and `s2[-1]` generate different code.

## Loops
- Counting loops are usually written decrement-first inside the body:
  `while (n > 0) { n--; *d++ = *s++; }`. That gives the rotated form with `n--` in the delay slot.
- `while (--n >= 0)` and `while (n >= 0) { n--; ... }` generate different code; check both.
- A plain `if (x) return p; return NULL;` beats a result variable (`bsearch`).

## Globals
- **`extern` globals** with `-G 0` compile to `lui`/`addiu` and match as long as the original was also a
  normal global.
- **File-static globals** behave differently: uopt promotes a `static` whose address is never
  taken into a register and keeps it there across pointer stores. If the ROM keeps a global in a
  register across stores, the original was a `static` defined in that file (example: the heap
  globals at `0xA0009000`). Those live in the ROM segment's BSS, which the boot code clears at
  `0xA0009000`–`0xA000C160`. Define them in the C file and list the file in `bss.yaml`.
- **Static functions:** declaring a function `static` can make uopt specialise or inline it
  differently (seen in `qsort`'s recursion). Keep functions non-static unless the ROM shows otherwise.

## Sections and data layout
- **Where MIPS 2.10 puts things:** double constants and `switch` jump tables go in `.rdata`;
  string literals and initialised (static or global) data go in **`.data`** (later IDO uses
  `.rodata` for strings).
- **Layout:** IRIX `ld` lays out each section in object (link) order, padding each object's
  piece to 16 bytes. The ROM's data area is therefore all objects' `.rdata` (`0xDC60`–`0xDD10`)
  followed by all objects' `.data` (from `0xDD10`).
- **In `scph5501.yaml`:** each piece is a subsegment named after its owning text file
  (`[0xDF20, data, rom/text_4610]`), and `configure.py` links it right after the owner.
  - When a C file emits the data itself (literals, initialised tables), change the type to
    `.data` / `.rodata`: splat then generates no asm for it.
  - Until then the C file uses `extern` and the asm piece stays.
- **BSS:** the ROM's `.bss` starts at `0xA0009000` (`ld -B`). C files that define file-statics
  are listed in `bss.yaml` as `[vram, size, file]`; generated `.lcomm` placeholders fill the gaps.
  Example: `rand.c`'s `static unsigned long next` at `0xA0009010`.

## Stack frames and locals
- Locals are laid out from the top of the frame down, in declaration order: the first-declared
  local gets the highest address.
- A local that is never referenced still gets its frame slot if it is an array (`int x[2]`).
  `Load` and `test_pad6_quick` have 8 unexplained bytes at the top of the frame that only a dead
  `int unused[2]` declared first reproduces. Prefer a real temporary where one exists:
  `func_BFC0D688`'s +8 turned out to be an `unsigned char c` temp for a register read.
- Scalar locals kept in registers can still get a stack home (`LoadExec`'s `p`/`q`).
- **Fixed addresses shared with the shell** (e.g. the CD-reset flag at `0xA000DFFC`, which the
  shell writes) are accessed as `*(int *)ADDR`, not as an `extern`. The two programs are
  linked separately. The code differs: the `lui` and the `lw` use different registers.
- **Hardware register pointers** are `static volatile T *NAME = (T *)ADDR;` in `.data` (GPU, CD,
  DMA). With `static`, uopt knows a store through one can't change the pointer variables, so it
  doesn't reload them.

## Variables vs temporaries (register choice)
- uopt's register-allocated *variables* get `$v0`, `$v1`, `$a*` (and `$s*` across calls); ugen's
  expression temporaries get `$t6`, `$t7`, ... So `$v0`/`$v1` holding a pointer in the ROM
  usually means the source had a local variable (or a promoted file static) there.
- Data used by one file only should be `static`: uopt then promotes the static itself into a
  variable register (e.g. the kernel's I_STAT pointer, the CD driver state). An `extern`
  stays an expression, so you get a temp register and extra reloads.
- An assigned local can still get a frame slot even if it ends up in a register. A frame that
  is 4–8 bytes larger than ours usually means a temporary the original had and we don't (e.g.
  CdGetStatus's `unsigned char r` for the results of the calls).

## Control-flow shapes
- `switch` with few cases: the case tests go at the *end* of the switch, and bodies are laid
  out in source order. Code after the `switch` comes after the test, so a 1-case `switch` plus
  code after it is not the same as `switch` with `default:`.
- Retry loops in the CD code are `while (call() == 0) if (--i <= 0) break;`.
- Store order sometimes only shows through scheduling: permute the statements (try.py).
- Results saved in a variable before a status store (`r = op(f); f->status = 0; if (r)`)
  account for several kernel I/O functions.

## The compiler: MIPS 2.10 + IDO 4.0.1 ugen
The build uses MIPS compilers 2.10 (IDO 4.0) with the code generator (`ugen`) from IDO 4.0.1
(`configure.py` links `build/bios-native`; `tools/check.py` uses it by default). Passes were
compared one at a time; only `accom` and `ugen` differ between 4.0 and 4.0.1:
- 4.0.1's `ugen` narrows `char`/`unsigned char` once, like the ROM. Write plain `char` /
  `unsigned char` parameters and locals (`_cdevinput(struct ttybuf *q, char c)`,
  `func_00004360(unsigned char c)`, `func_BFC05DB0`, `func_BFC060DC`); no `int` + mask needed.
  The `& 0xFFFF` on root-counter / event / thread specs in event.c is real source (the specs
  are `0xF2000000 | n` style values), not a workaround.
- 4.0.1's `accom` puts `char` stack locals in byte 3 of their slot; the ROM uses byte 0 like
  4.0's, so 4.0.1's front end is not used.

## Known compiler-version limits (the BIOS compiler vs 2.10 + 4.0.1 ugen)
These all look like optimiser (`uopt`) behaviour, and neither release's `uopt` reproduces them:
- After unrolling, the ROM keeps a loop that runs exactly once (e.g. `func_BFC0884C`,
  `func_BFC0D600`, `func_BFC05C50`, `func_BFC06038`); 2.10 removes it.
- The ROM recomputes array index scaling (`i*4`, `i*24`) for each access in a statement
  sequence (`func_BFC0BFF0`, `func_BFC0B648`, `dev_cd_nextfile`, `dev_tty_open`, kernel
  `_card_read`/`_card_write`/`_card_info_subfunc`); 2.10 shares one computation. `volatile`,
  pointer arithmetic and -O1 don't reproduce it. (The permuter matched `dev_tty_open` with
  `ch ^ 0`, which confirms the cause; it's a trick, so it isn't used.)
- The ROM keeps dead copies (`DequeueCdIntr` copies each queue address to `$v0`) and tests on
  propagated constants (`gpu_sync`'s BG2 timeout); 2.10 deletes or folds them.
- Some functions have an 8-byte gap in the frame next to a memory-resident local. This is
  source, not the compiler: most functions with address-taken locals have no gap (`getchar` beside
  `getc`), and the gap is exactly what a dead `int unused[2];` produces. The original evidently had
  dead 8-byte locals (perhaps used by #ifdef'd-out code); we write them as `int unused[2];`
  (`Load`, `test_pad6_quick`, `getc`, `dev_cd_firstfile`, `func_BFC0C3AC`, `func_BFC057B0`).
  `tools/framegap.py` finds where one fits. (An earlier FRAME_GAP macro modelled this as a
  compiler quirk; a ugen branch-flip scan found no such rule.)
- `p + 1 >= end` stays as is in the ROM; 2.10 rewrites it to `p >= end - 1` (`_circputc`).
- Divide-by-zero checks: all 7 `break 7` sites in ROM+kernel (0x12CC, 0x28A8, 0x2A88, 0x126FC,
  0x12738, 0x12868, 0x128A4) read `divu $0; mflo/mfhi rd; bnez rt; nop; break 7`: the result
  move comes before the check. ugen emits the `divu rd, rs, rt` macro and as1 expands it; 2.10's,
  4.0.1's and 3.10's as1 all put the move after the check, and no as1 option changes it
  (`-no_div_rem_opts`, `-trapuv`). Fixed in the toolchain: see "Found in as1" below.
- No uopt switch changes any of this: every option was swept over all WIP files
  (`build/exp/optfn.sh`) without a single new match.
- IDO 4.1 (MIPS 3.10) emits `or` moves and 48-byte leaf frames, so it isn't the BIOS compiler.
  A weaker optimiser than 2.10's (keeping dead copies, not sharing index arithmetic) suggests
  the BIOS `uopt` may be older than 2.10, not newer.

## Optimiser investigation (2026-11-26)
`tools/patterns/t.c` has one small function per pattern; `tools/patterns/classify.py [flags]` compiles
it and labels each pattern ROM-like or 2.10-like.
- **Survey of the ROM:** no function anywhere in 0x0-0x18000 reuses a scaled array index from one
  statement in a later one (12 functions recompute it, all unmatched); within one statement it is
  shared (`func_BFC0CD80`). Expressions such as `n * 28` and parameters such as `ch` are likewise
  recomputed or reloaded per statement (`func_BFC0472C`, `func_BFC04678`, `func_BFC0CD80`).
- **-O1 (no uopt)** gives the ROM's shape for cross-statement scaling, recomputed expressions,
  parameter reloads, unfolded constant tests and `p + 1 >= end`, but loses register allocation,
  so whole functions get worse. The BIOS optimiser looks like uopt's register allocation and
  local optimisation without its global CSE / constant propagation.
- **Loops:** 2.10 unrolls a constant 4-iteration loop completely; the ROM unrolls it by 4,
  removes dead stores in the body, but keeps the loop branch. `-loopunroll`, `-varref` and
  `-unrolllimit` just disable unrolling.
- **No uopt switch reproduces any of this** (all options, the `-O` level passed to uopt itself,
  `-moremotion` only changes the parameter case). uopt's strings also hold phase names
  (`zaloc`, `zscm`, `zstor`, `zcomo`, `zcopy`, `zmovc`, `zdbug`, `zvref`, `zmark`). The IRIX 5.3
  uopt(1) page gives the syntax: `-Wo,-zNAME:n`; `:0` turns a phase off. `-zstor:0` makes the
  dead-copy and constant-test cases ROM-like, `-zcopy:0` the constant test, `-zcomo:0` crashes
  uopt (internal error 411). Turning a phase off for a whole file loses many matches (223 -> 163
  for zstor, 195 for zcopy, no gains), so the BIOS uopt runs these phases, only less eagerly.
  `-zdbug:n` with `-l file` traces a phase (4 = live ranges of global CSEs).
- **IDO 4.0 release notes, 5.1.10:** 4.0's uopt "now does a better job eliminating redundant
  loads and stores"; earlier releases "sometimes left redundant code ... alone". The BIOS uopt
  probably predates IDO 4.0.

## Alias model: the main optimiser difference (from uopt traces, 2026-11-26)
`-Wo,-zdbug:1 -Wo,-l,trace.txt` dumps uopt's local hash table. For `A[i] = 0; B[i] = 0; C[i] = 0;`
2.10 builds one `umpy(i, 4)` node used by all three `uixa` (index) operations: the function is
one basic block, and 2.10's local CSE shares the scaled index across the three indirect stores
(`uistr`). It does so even when `i`'s address is taken, because it knows a store into a named
global array can't reach a stack variable.

The ROM recomputes the index after every indirect store or call, and shares it only within a
statement. Every repeated index computation in 0x0-0x18000 follows a store or a call in source
order (the scheduler sometimes hoists the second `sll` above the first store; `func_BFC0DC50`'s
hits are data). Working model: **the BIOS uopt treats an indirect store or a call as possibly
changing every variable**, so expressions built from variables are dropped and recomputed;
register allocation still keeps the variable itself in a register (`func_BFC0BFF0` keeps `port`
in `$v1` and redoes the `sll`). This one rule covers the cross-statement index scaling,
recomputed expressions across calls (`n * 28`), parameter-derived values after calls, and plausibly
the kept dead copies (a call may read any variable, so a store before it isn't dead). It matches
IDO 4.0's release note that older uopt "left redundant code alone". The one-pass unrolled loop
and `p + 1 >= end` are separate.

## Found in uopt: index-stride factoring (2026-11-26)
uopt 2.10's `uoptloc.p` has a procedure at 0x41EA68 (156 bytes, 12 call sites) that takes an
index operation (`ixa`) whose element size (field 0x2C) is 2 or more, moves the multiplication
into its own expression node (`func_40F438(0x44, ...)`) and leaves a stride of +-1. Local CSE can
then share `i * 4` across statements. Skipping the procedure (patching its entry to return)
keeps the scaling inside each `ixa`, so ugen recomputes it per access while a single statement
still shares it: exactly the ROM's behaviour.
- Pattern tests: cross-statement scaling and the parameter case become ROM-like.
- Regression suite: gains `func_BFC0BFF0` and `dev_cd_nextfile`, loses nothing (223 -> 225), and
  the whole ROM still builds to the right SHA1.
- `build/exp/killscan.py` (patch each function to return 0/1, run in irix4cc, classify) and
  `build/exp/buildpatched.sh NAME ADDR[:VAL]...` (native rebuild + mix dir) are the tools.
Other candidates from the scan (pattern effect only, not yet regression-tested): uoptkill
0x40B860 / 0x40CDF4 return 1 (expressions recomputed after calls), 0x40C09C / 0x40D3A4 return 1
(dead copy kept); uoptloc 0x41B2D0 / 0x41B870 (constant test), 0x419A58 (`p + 1`), 0x41B128
(one-pass loop), 0x41FEDC (same as 0x41EA68 but loses 7 functions).

## Second rule: propagated constants aren't cleaned up (2026-11-26)
Regression tests of the cruder patches (on top of the stride fix, 225 matches):
uoptkill 0x40B860 / 0x40CDF4 -> 1 lose 85 (calls don't kill everything in the ROM);
0x40C09C / 0x40D3A4 -> 1 lose 5; uoptloc 0x41B2D0 -> 1 loses 10, 0x41B870 loses 38. None gains.
What the losses show:
- The dead-copy patches keep every variable copy, including ones loaded from memory (`f` in
  `nextfile`, `s` in `func_000043E8`); the ROM only keeps variables assigned a constant or an
  address (`q = &D_A00091D0` in `DequeueCdIntr`).
- The constant-test patch stops all folding, including address-constant loop tests the ROM does
  fold (`f < &D_8648[16]` in `func_00003060`); the ROM only leaves tests on a constant that copy
  propagation put in a variable (`i = 0x100000` in `gpu_sync`, loaded into a register but the
  branch not folded).
Rule: **the BIOS uopt propagates constants into a variable's uses, but doesn't then fold branches
on them or delete the now-dead assignment.** Constants written directly are folded normally.
The decision is spread across helpers (0x40D3A4 walks a list and asks 0x40C09C / 0x40BFB8 about
each entry after an opcode-class test), so the next place to look is uoptcopy.p (0x4247F4-0x429904):
scan its functions with the t_dead / t_const tests, then regression-test the hits.

## Near-miss survey with the BIOS uopt (2026-11-26)
After adopting the stride patch (225 WIP matches), `docs/near-misses.txt` lists every remaining
WIP function by distance, split into: opcode-identical (registers/immediates only, 2 functions),
same size but opcodes differ (30: mostly scheduling and constant-load order; 11 are within 10
instructions), and size differs (55: structure, or the known patterns: one-pass unrolled loops
`func_BFC0884C`/`func_BFC05C50`/`func_BFC06038`/`func_BFC05120`/`func_BFC0D600`, the dead copy
in `DequeueCdIntr`, the constant test in `gpu_sync`). The stride patch improved 18 more
functions (e.g. `dev_tty_open` 55 -> 2, `func_BFC08B3C` 293 -> 219); `func_BFC0472C`,
`dev_card_read` and `dev_card_write` got worse, i.e. their source was shaped around 2.10's
index sharing and needs revisiting. Declaration order, dead-local and comparison-order searches
find nothing new under the new toolchain.

## Found in uopt: complete unrolling of short constant loops (2026-11-26)
In uoptroll.p (around 0x45D6F4), when a loop's trip count is a known constant (flag at +0x27)
2.10 computes it as (end - start) / step; below twice the unroll factor it takes a path that
unrolls the loop away completely, otherwise it calls the general unroller (func_45B1B0), which
keeps the loop. The BIOS optimiser always used the general unroller. Making the branch at
0x45D750 never taken reproduces the ROM's one-pass loops exactly (found by flipping every
conditional branch in uoptroll.p, tools/patterns/branchscan.py). It's the second patch in
tools/recomp/bios_uopt.py: +func_BFC0884C, func_BFC05D04, func_BFC06038, nothing lost; then plain
loops match (func_BFC0D600 -> cdexec.c integrated, func_BFC05C50).

## Hand-written asm (leave as asm)
- `addi`/`addiu` mixed oddly, use of `$sp` as data, `mtc0`/`rfe`/`syscall`, or register
  save/restore sequences (`setjmp`) all mean hand-written assembly.
- The 16-byte A0/B0/C0 call stubs (`li t2,0xB0; jr t2; li t1,N`) are each their own asm object.

## Open (parked) functions
| Function | Status |
|---|---|
| heap `func_BFC01B80` | 18 instructions off: tail scheduling (`n\|1` and `v0=0` computed early); needs statics |
| heap `01C8C`, `01E5C` | not started properly; need statics |
| `qsort` recursion `func_BFC02F20` | loop test canonicalised differently (`hi < lo` vs `lo < hi+1`) |
| `LoadExec` | code identical; frame 80 vs 88 (`p`/`q` get stack homes here, none in the ROM) |
| GPU `GPU_dw`, `gpu_send_dma`, `GPU_cwp`, `gpu_sync` | 23/17/2/11 off; `gpu_sync` keeps a never-firing timeout test in the ROM |
| CD `func_BFC0D600` | ROM keeps a 4-iteration store loop unrolled x4; this compile folds it away |
| `strpbrk` | 15/16 of the string file match; register swap between `start` and the current char |

Work in progress is kept in `wip/` (tracked but not built), with a status header per file.

These are good candidates for a permuter.

## Found in as1: div/rem expansion order

Located by tracing as1 under irix4cc (`IRIX4_COVER`) on two files that differ only by a divide:
the blocks unique to the divide are the macro expander at 0x412E58. It emits the divide
(0x413144), then the zero check (`bnez`, `nop`, `break 7`, 0x41319C-0x41322C), then the move
(`mflo` 0xE / `mfhi` 0xC, 0x41336C-0x4133B0). `tools/recomp/bios_as1.py` reorders it to divide,
move, check; configure.py builds the patched as1 into build/bios-native. Result: `read` and
`write` match (WIP 223 -> 225, none lost), the ROM SHA1 is unchanged, and `strtol` loses this
difference (it still has others). The ROM has no signed divides, so the signed (overflow-check)
path is untested against the ROM; it emits the move first as well.

