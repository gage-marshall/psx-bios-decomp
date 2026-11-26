# Matching notes: MIPS compilers 2.10 (`-O2 -G 0`)

Things learned by matching BIOS functions. Most of them are compiler behaviour that a
modern reader wouldn't guess from the C.

## Flags
- Everything so far is `cc -c -EL -O2 -G 0`. `-O1` is far off, and `-O3` is the same as `-O2` here.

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

## Hand-written asm (leave as asm)
- `addi`/`addiu` mixed oddly, use of `$sp` as data, `mtc0`/`rfe`/`syscall`, or register
  save/restore sequences (`setjmp`) all mean hand-written assembly.
- The 16-byte A0/B0/C0 call stubs (`li t2,0xB0; jr t2; li t1,N`) are each their own asm object.

## Open (parked) functions
| Function | Status |
|---|---|
| heap `func_BFC01B80` | 18 instructions off: tail scheduling (`n\|1` and `v0=0` computed early); needs statics |
| heap `01C8C`, `01E5C` | not started properly; need statics |
| `lsearch` `func_BFC02D20` | body matches; `$s18` save/restore is placed only around the loop in the ROM |
| `qsort` recursion `func_BFC02F20` | loop test canonicalised differently (`hi < lo` vs `lo < hi+1`) |
| `strpbrk` | 15/16 of the string file match; register swap between `start` and the current char |

Work in progress is kept in `wip/` (tracked but not built), with a status header per file.

These are good candidates for a permuter.
