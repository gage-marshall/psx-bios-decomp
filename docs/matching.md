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
  `0xA0009000`–`0xA000C160`. Linking C-defined statics needs BSS support in the build (TODO).
- **Static functions:** declaring a function `static` can make uopt specialise or inline it
  differently (seen in `qsort`'s recursion). Keep functions non-static unless the ROM shows otherwise.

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

These are good candidates for a permuter.
