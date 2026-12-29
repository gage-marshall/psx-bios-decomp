# Matching

How to work on the code, and what 2.11's code generation responds to. The longer catalogue of
verified source levers is `docs/codegen-patterns.md`.

## Workflow

Every function is either matching C, hand-written assembly, or a NON_MATCHING C draft whose
original words the build splices in (`src/<dir>/nonmatching/<file>/<func>.s`). Matching work is
improving a draft until the compiler produces those words:

1. `tools/nmstatus.py` ranks the NON_MATCHING functions of SCPH-5501's build by how close they
   are (instructions inserted/deleted/replaced, and register differences).
2. `tools/nmstatus.py -d <func>` shows the original words and the draft's code side by side.
3. Edit the draft; read its NON_MATCHING comment first (what is known, what was tried).
4. When the draft compiles to the words, remove the `/* NON_MATCHING ... */` comment and delete
   the function's words files (`<func>.s` and its `<func>.<build>.s` variants). Every build that
   compiles the function must still say `build/<bios>.bin: OK` (`tools/buildall.sh`).

Builds other than SCPH-5501 have their own variants of some drafts (`#ifdef SHELL_<ID>` in the
file); `./configure.py --bios <bios> --update-nonmatching` (with that BIOS's ROM in `roms/`)
rewrites the words files from a ROM.

`./configure.py --non-matching` builds `build-nonmatching/` with the drafts compiled instead of
spliced (the image isn't byte-exact then, but it runs, which tests the C's behaviour).

## Flags

Everything is `cc2.11 -c -EL -O2 -G 0` (except the v1.x shells' libsnd, `cc2.0`, and v1.0's sprite.c, `cc2.11-1991`: `docs/toolchain.md`), plus `-signed` or `-unsigned` per file (`cflags.yaml`:
2.11's `char` is signed by default; files written for unsigned chars need `-unsigned`). `-O1` is
far off; `-O3` is the same as `-O2` here. 2.11's uopt already shrink-wraps the saves of
callee-saved registers the way the ROM does.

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
- **Where the compiler puts things:** double constants and `switch` jump tables go in `.rdata`;
  string literals and initialised (static or global) data go in **`.data`** (later MIPS compilers use `.rodata` for strings).
- **Layout:** `ld` lays out each section in object (link) order, padding each object's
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
  `cdx_wait_ints`'s +8 turned out to be an `unsigned char c` temp for a register read.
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
- Store order sometimes only shows through scheduling: permute the statements.
- Results saved in a variable before a status store (`r = op(f); f->status = 0; if (r)`)
  account for several kernel I/O functions.

## Hand-written asm (leave as asm)
- `addi`/`addiu` mixed oddly, use of `$sp` as data, `mtc0`/`rfe`/`syscall`, or register
  save/restore sequences (`setjmp`) all mean hand-written assembly.
- The 16-byte A0/B0/C0 call stubs (`li t2,0xB0; jr t2; li t1,N`) are each their own asm object.


## Stand-in matches

These functions match, but through a form that emits no code and only steers the compiler
(an identity operation, an empty test, a constant-valued local, a debug macro that expands to
nothing). The ROM shows that *something* stood there; what it was is a guess. Each is commented
at the spot in the source. A natural form that still matches should replace any of them.

| Function | File | Stand-in |
|---|---|---|
| `SsVabOpenHead` | `src/shell/libsnd/voice.c`, `src/scph1000/shell/libsnd/voice.c` | `((int)vab + 0x20) \| 0` |
| `duart_set_baud` | `src/rom/duart.c` | `mr1 \| 0` (perhaps a zero-valued mode-bit macro) |
| `notps_build_text_sprites` | `src/shell/notps.c` | `NOTPS_X(x)` with identical arms; a dead `if (!hires)` block (v1.x) |
| `cdp_handle_number_key` (v1.0) | `src/scph1000/shell/cdplayer.c` | four empty `else { CDP_DEBUG_PRINT(...) }` branches (any four dead blocks match) |
| `scope_poll_pad` | `src/shell/scope.c` | constant locals `step = 1`, `skip = 0`; placeholders `u1`, `u2` |
| `scope_card_save` | `src/shell/scope.c` | empty `if (result == 6) ;` |
| `intro_unpack_model` | `src/shell/intro.c` | empty `if (i2) ;` in both switch cases |
| `kanji_render_string` | `src/shell/kanji.c` | empty `if (width[n]) ;` |
| `ptr_hit_test_buttons` (European) | `src/shell/pointer.c` | empty `if (i == 0x60) { }` |
| `ptr_poll_input` (European v2.0) | `src/shell/pointer.c` | empty `else if (ret == 0x10 \|\| ret == 0x20) { }` |
| `ccs_poll` (DTL-H2000) | `src/dtlh2000/rom/fiload.c` | dead `char unused[16]` for the frame |
| `mc_select_entry` (European draft, still NON_MATCHING) | `src/shell/memcard.c` | in `SET_LABEL_UVS()`, the empty `if (first >= 4 \|\| second >= 4) {}` the inner `do { ... } while (0)`, and `first = second` after the first label's pointer is formed (it only changes which index the second pointer is taken from, to keep both `addiu -0x1C0`), all for register allocation |
| `gfx_flip_display_buffer` (v1.0) | `src/shell/dispbuf.c` | 12 uses of an empty `DBUF_DEBUG_PRINT((""))` macro (`do { if (0) ; } while (0)`): the function needs about 23 more basic blocks than its code shows for uopt not to hoist two loop constants; a switched-off debug print is the guess, the contents unknown |
| `obj_update_and_draw_all` | `src/shell/object.c` | one empty test, `if (obj_move_done[i]) ;` (keeps uopt from reloading the table's end address); the unused local `char *done` is the ROM's frame word |

## Hand-patched ROM code (cannot match from C)

Two images are retail code edited in the binary. The build repeats the edits instead of keeping
the functions' words: it compiles the retail source and `tools/binpatch.py` changes the bytes in
the built segment (`configure.py`'s `BIN_PATCHES`; every range is checked to hold the compiled
bytes first, so a patch cannot hide a difference). This is the only post-processing of compiler
output in the build, allowed because the originals were made the same way; it is not a tool for
making other functions match. Each case is documented at its function.

- `run_shell` on SCPH-5903 (`src/rom/main.c`): the ROM has `lui a1,0xBFC8; ori a1,a1,0`. Every C
  spelling of 0xBFC80000 reaches as1 as `li $5, 0xBFC80000`, which it assembles to the `lui`
  alone (checked 2026-12-23: the literal, `| 0`, base + offset, a shifted local; an extern
  symbol gives `lui`/`addiu`). as1 emits `ori a1,a1,0` only when the assembly says so. Sony
  changed the immediates of SCPH-5501's `lui 0xBFC1; ori 0x8000` (and the length) in the binary:
  four bytes.
- `shell_check_disc_and_show_logo` (`src/shell/main.c`) and `disc_check_license`
  (`src/shell/disccheck.c`) on DTL-H1100: the Japanese v2.2 shell's code with the license text
  `strcmp`, its `return -1` arm and the whole license sector comparison loop overwritten by
  `nop`s (29 words; the two `sw` that save `$s0`/`$s1` for the loop are left in the middle of the
  nops). Compiled as for the Japanese v2.2 shell, the two functions differ from the ROM in
  exactly those 29 words.
