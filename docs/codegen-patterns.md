# Codegen patterns of the BIOS compiler (Sony NEWS-OS MIPS compilers 2.11)

What a pattern in the original binary means in the C source. Each entry: the **symptom** in the
disassembly, the **source construct** that produces it, a minimal example, and where it was
found. Check this list before calling any residue "compiler behaviour": several patterns first
filed as compiler-side turned out to be source.

When stuck on a pattern that isn't here, write a pattern card (`tools/patterncard.py`) and give
it to a fresh agent with minimal context; record what it finds here.

## Solved patterns

### Constant register compared first (`beq $s1, $v0`)
- **Symptom:** a constant hoisted into a register (`li $s1, 10`) is the *first* operand of the
  comparisons; our build puts it second.
- **Cause:** the comparison reads a fresh load. Comparing a local copy puts the variable first.
  ```c
  while (*p != '\n') { if (*p == '\0') return; p++; }   /* beq $s1,$v0  (constant first) */
  c = *p; while (c != '\n') { ... c = *++p; }            /* beq $v0,$s1  (variable first) */
  ```
- **Found:** cnf_get_boot (pattern card 7). Was wrongly filed as compiler-side.

### Global loaded before an unrelated pointer store
- **Symptom:** a global is loaded *before* a store through a pointer even though the C reads
  it after; our build loads it after the store.
- **Cause:** the source read the global into a local as its own statement first. The compiler
  doesn't reorder across the source's dependencies; there is no type-based alias analysis, so
  `static`, `volatile` and storage class don't matter.
  ```c
  cmd = cd_last_cmd;       /* own statement, before the stores */
  *cd_reg_index = 0;
  *cd_reg_cmd = cmd;
  ```
- **Found:** shell libcd (pattern card 2).

### One `lui` shared by several stores
- **Symptom:** consecutive stores `sw ... %lo(x)($at)` share one `lui $at`, while neighbouring
  globals each get their own.
- **Cause:** those words are one aggregate (array or struct) **defined in the same file with an
  initializer** (`.data`). Extern declarations, separate scalars and `.bss` definitions each
  get their own `lui`.
  ```c
  int state[3] = { 1, 2, 3 };              /* defined, initialised */
  state[0] = 0; state[1] = 0; state[2] = 0; /* lui; sw 0; sw 4; sw 8 */
  ```
- **Found:** shell text_258f0 (pattern card 3). A `static` definition also lets as1 share a
  `lui` in some ROM files (gpu.c's register pointers are `static volatile`).

### Struct argument copied part aligned, part unaligned
- **Symptom:** a by-value argument block copied with `lw`/`sw` for the first part and
  `lwl`/`lwr`/`swl`/`swr` for the rest.
- **Cause:** two struct arguments; the second has 1-byte alignment (chars only).
  ```c
  struct A { long w[0x5C / 4]; };  struct B { char c[0x14]; };
  draw(p, s->a, s->b);
  ```
- **Found:** shell func_8003153C (pattern card 8).

### Only the first argument homed in the prologue (varargs)
- **Symptom:** a printf-style wrapper stores only `$a0` in the prologue; `$a1`/`$a2` go through
  temporaries and are stored later, `$a3` in the call's delay slot.
- **Cause:** the arguments are stored to their own home slots through a pointer: probably an
  old varargs macro that spilled register arguments.
  ```c
  #define VA_SPILL(a, b, c) { int *p_ = &(a); *p_++ = (a); *p_++ = (b); *p_ = (c); }
  ```
- **Found:** ROM printf (pattern card 6). Ugly but comprehensible; kept.

### Instruction one slot earlier/later ("scheduling")
- **Cause:** source line layout. as1 doesn't schedule across `.loc` line markers, so code the
  original had on one line (usually a macro expansion) only matches on one line.
- **Found:** GPU_dw's copy loop is a one-line `do { while (n--) {...} } while (0)` macro;
  libgpu's `setlen`/`setcode` pairs, `setRECT`/`setXYWH` stores. Tool: `tools/linejoin.py`.

### Extra register share / spill differences that follow local types
- **Cause:** signedness and width of locals and parameters. Chain variables compared with an
  `unsigned short` field and `0xFFFF` share one constant register only when unsigned
  (dev_card_erase `unsigned n`). `short`/`char` K&R parameters add entry narrowing; `int`
  parameters don't.

### Register differences that follow a reused vs a separate variable
- **Cause:** the original reused one variable (often a loop counter) where we declared two.
- **Found:** dev_card_undelete counts its loops with `blk` (no `i`).

### `x[i]` via an alias pointer vs indexing the global
- **Cause:** the original mixes `dir[i]` and `GLOBAL[port][i]` per site. Tool:
  `tools/aliasflip.py`. Found: func_BFC08B3C, shell table walks.

### Compiled-out checks
- **Symptom:** registers/liveness only explained by a use that generates no code.
- **Cause:** an `if (cond) ;` whose body (debug print, error handling) is compiled out of retail.
- **Found:** strtol, atoi, func_BFC0B170, cnf_get_hex.

### Uninitialised read on an invalid-input path
- **Symptom:** a local read from its stack slot (`lbu $v1, 0x1C($sp)`) on some paths, never stored.
- **Cause:** a missing `else` in the original: the variable is unset on that path (invalid
  input), so it lives in memory. Keep it.
- **Found:** shell kanji renderer (func_80042D00).

### Missing return
- **Symptom:** a function returns whatever is in `$v0` on one path.
- **Cause:** the original falls off the end. Found: strpbrk.

### Frame too big or slots shifted: the count of declared locals
- **Cause:** every declared local gets a stack slot, in declaration order from the top of the
  locals area, even if it lives in a register (`register` doesn't change this). A frame that's
  too big means the original declared fewer locals (merged or reused variables); a dead local
  adds a slot. The frame rounds to 8 bytes, so a single dead `int` can't fix a 4-byte shift.
- **Found:** pad_poll (frame 120 vs 104: two locals too many, probably `in`/`inp` and
  `out`/`outp` were one variable each), card_find_file, duart_getc (pass-2 ROM agent).

### Loop over a global table: index loop, no pointer variable
- **Symptom:** `move $v0,$zero` first (a dead `i = 0`), then an end pointer `&TABLE[N]` built in
  the same register, a walker in `$v1`, `bne walker,end`.
- **Cause:** the source is `for (i = 0; i < N; i++) TABLE[i]...` with only indexed access: the
  compiler strength-reduces it to a pointer walk. A source pointer loop (`o++ ... o != END`)
  doesn't produce the dead move. Falling off the end leaves the end pointer in `$v0`.
- **Found:** shell object-table helpers (text_2cc40, pass 2).

### Element address recomputed at every use
- **Symptom:** the multiply-by-stride chain (`sll`/`subu`/`addu`) repeated before each access,
  and a frame 8 bytes smaller than with a pointer local.
- **Cause:** the source writes `TABLE[n].field` at each use; there's no `OBJ *o = &TABLE[n]`.
- **Found:** text_2cc40 func_80044CF4 and neighbours.

### Stride multiply that implies a 2-D array
- **Symptom:** `card * 0x5C0` built as `((card*3)*8 - card) * 64`.
- **Cause:** a 2-D array `T[2][16]` indexed `T[card][i]`; a flat `T[card*16 + i]` gives a
  different shift/subtract chain. Found: text_21510's save table.

### Wrong call arity
- **Symptom:** an extra constant register and a `move $a3` before a call.
- **Cause:** our call passes one argument too many. Count the argument registers the ROM sets
  before each `jal`. Found: text_21510 func_8003C2E8.

### Stores on one line come out in a different order
- `d->x = x, d->y = y;` on one line lets as1 emit the y store first (as the ROM does); on
  separate lines the order is x then y. (A case of the line-layout entry.) Found: libgpu.

### Address-taken local declared first
- A local whose address is taken gets the lowest slot when it's declared first (sp+0x18 rather
  than sp+0x1C). Found: libspu func_80054090, func_80055840.

### Other levers that matter
- Dead locals (`int unused[2]`) for frame gaps; declaration order for some slot layouts.
- `static` functions nothing calls are deleted by the optimizer.
- `switch (++x)` with merged `case 0: default:` gives the ROM's compare chain (shell CD player).
- SDK macros (`setXYWH`, `setlen`, `setaddr`, `setSemiTrans`) reproduce libgpu code exactly.

## Patterns that don't matter
Identifier names (local, global, function), block scope, declaration order in most functions,
compound vs expanded assignment, commutative operand order, `register`, K&R vs ANSI definitions,
per-file flags (all alternatives are worse).

## Unsolved
- **Run-time divide of constants** (`li $v1,1; li $t7,0x122; div`): NotPS screen, same code in
  SCPH-5501 and SCPH-9001. ~40 forms fold (pattern card 1); closest: dividing through `*p` of a
  local keeps only the first divide.
- **In-place `$at` multiply on a local without the post-shift mask** (cd_toc_gettn): requires a
  register-resident variable; parameters reproduce the macro but get stored (card 5).
- **Short copies narrowed with `sll`/`sra` before stores** (shell sprite geometry, rotation
  matrices): likely a `setXY4`-style macro with short parameters (card 4, untested).
- **Divide order:** 2.11 hoists `mflo` above the checks only in some contexts; checks-first is
  produced by both 2.10 and 2.11, so it is not a compiler fingerprint.
