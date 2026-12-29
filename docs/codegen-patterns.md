# Codegen patterns of the BIOS compiler (Sony NEWS-OS MIPS compilers 2.11)

What a pattern in the original binary means in the C source. Each entry: the **symptom** in the
disassembly, the **source construct** that produces it, a minimal example, and where it was
found. Check this list before calling any residue "compiler behaviour": several patterns first
filed as compiler-side turned out to be source.

When stuck on a pattern that isn't here, reduce it to a small test function and compile minimal
variants until one reproduces the ROM; record what it finds here.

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
- **All or nothing:** mixing a fresh load at one site with a local `c` elsewhere adds an `andi`
  copy and shuffles registers. Drop the local entirely and write `*p` at every use (the loads
  are CSE'd into one per iteration). Found: text_2a460 font_get_tim_size (card nm-42460).
- **cnf_get_hex (card cnf-hex):** fresh `*p` in all five compares, `x = *++p` as the only copy (the
  ctype index), and a compiled-out `if (x) ;` before the printf, which keeps `x` live so `v`
  ranks into `$s1` as in the ROM. startup.c is now fully C.
- **Rule of thumb:** constant-first compares with no extra copies mean the original had no
  character local at all, just `*p` at every use (uopt CSEs the reads into one load that serves
  the compares, the arithmetic and the ctype index). strtod: deleting `char c` entirely matched
  (card strtod-cmp); any `c` copy, whatever its type, adds a move or a sign re-extension.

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
- **Cause:** those words are one aggregate (array or struct) **defined in the same file**: an
  initialised definition (`.data`) or a `static` one in `.bss`. Extern declarations, separate
  scalars and non-static `.bss` (common) definitions each get their own `lui`.
  Check where the ROM keeps the object before picking: libsnd's snd_reverb_param/DEE08/DEE18 and the
  CD player's cdp_getid_status matched as initialised definitions, but they live in the ROM's .bss;
  as `static` uninitialised definitions they match just the same and link at their addresses
  (2026-11-27, during the splice integration).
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
- **Found:** shell gfx_submit_buffer (pattern card 8).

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
- **Cause:** the original mixes `dir[i]` and `GLOBAL[port][i]` per site, or indexes the global
  at every use with no entry pointer at all. Found: shell table walks; card_mount,
  card_check_chain, dev_card_open and dev_card_undelete write `card_dir[port][i].f` at every
  use (2026-11-30, from the POPS sources: see "Source forms from the POPS BIOS").

### Compiled-out checks
- **Symptom:** registers/liveness only explained by a use that generates no code.
- **Cause:** an `if (cond) ;` whose body (debug print, error handling) is compiled out of retail.
- **Found:** strtol, atoi, card_format, cnf_get_hex.

### Uninitialised read on an invalid-input path
- **Symptom:** a local read from its stack slot (`lbu $v1, 0x1C($sp)`) on some paths, never stored.
- **Cause:** a missing `else` in the original: the variable is unset on that path (invalid
  input), so it lives in memory. Keep it.
- **Found:** shell kanji renderer (font_sjis_to_glyph_index).

### Missing return
- **Symptom:** a function returns whatever is in `$v0` on one path.
- **Cause:** the original falls off the end. Found: strpbrk.

### Frame size formula (card frame-size)
- Frame = align8(0x44 + 4K) in pad_poll's shape, where K = function-scope locals that are
  referenced (chars, register and dead ones each cost a word; unreferenced block-scope locals
  cost nothing). The first declared sits highest; the parity of K decides whether the spill
  slots below the locals land at 0x3C/0x40 or 0x38/0x3C. So a too-big frame with every slot
  right means the original declared fewer locals: look for pointer locals that are only CSE
  temporaries (`outp = &pad_buf[port]`), locals caching a static pointer (write `sio_regs->x`,
  and define the callee earlier in the file so uopt knows it doesn't change the static), and
  dead locals. Found: pad_poll (0x78 -> 0x68, match; `port != 0` compiles to the ROM's pointer
  compare).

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
- **Found:** text_2cc40 obj_create_from_tim and neighbours.

### Stride multiply that implies a 2-D array
- **Symptom:** `card * 0x5C0` built as `((card*3)*8 - card) * 64`.
- **Cause:** a 2-D array `T[2][16]` indexed `T[card][i]`; a flat `T[card*16 + i]` gives a
  different shift/subtract chain. Found: text_21510's save table.

### Wrong call arity
- **Symptom:** an extra constant register and a `move $a3` before a call.
- **Cause:** our call passes one argument too many. Count the argument registers the ROM sets
  before each `jal`. Found: text_21510 mc_continue_copy.

### Stores on one line come out in a different order
- `d->x = x, d->y = y;` on one line lets as1 emit the y store first (as the ROM does); on
  separate lines the order is x then y. (A case of the line-layout entry.) Found: libgpu.

### Address-taken local declared first
- A local whose address is taken gets the lowest slot when it's declared first (sp+0x18 rather
  than sp+0x1C). Found: libspu SpuInit, spu_write_adpcm.

### Global kept in a register across stores: `static`
- **Symptom:** a global pointer or state word is loaded once and kept in a register across
  stores through other pointers (reloaded only after calls); our build reloads it before each
  statement.
- **Cause:** the global is `static` (file-local, address never taken), so uopt knows no pointer
  store can alias it. An `extern` global may be aliased by any store. (This is a different
  symptom from "global loaded before a store", where storage class doesn't matter.) Not every
  state word is static: check each against the ROM's reloads.
  ```c
  static struct IntrRegs *regs;
  regs->mask = regs->mask & ~4; regs->stat = -5;   /* one pointer register */
  ```
- **Found:** shell libcd register pointers and state (20 -> 28 functions), intr, SIO, libgpu's
  `static volatile unsigned long *` GP0/DMA pointers, text_31800's `static RECT`s (pass 2).

### Negative constant multiplier
- **Symptom:** `negu` in place on a product (`negu $t6,$t6`) where ours negates into a new temp.
- **Cause:** the source multiplies by a negative constant (`-320 * a / b`); `-(a * 320) / b`
  gives the fresh temp. Table reads likewise: `*(short *)((char *)T + -2 * a)` (ugly but
  followable; kept by decision). Found: libgte-area matrix helpers (text_33ea0).

### Parameter advanced or reused directly
- **Cause:** the original advances or reuses the parameter itself (`ot = nextprim(ot)`,
  `w = spr->w * w / 0x1000`); a local copy changes allocation and splits shared loads.
  Found: libgpu gpu_draw_otag_checked/DumpOTag, text_2c320 sprite helpers.

### Repeated expression not held in a local
- **Cause:** an expression used several times (`j * w / 2`) was written out at each use; a
  local adds spills. Found: text_32a20 bg_draw_random_gradient_quads.

### Inverted if/else changes block layout
- `if (a == 0 && !b) {...} else if (a != 0) {...}` and `if (a != 0 || b) {...} else {...}`
  lay out blocks (and which path loads a global) differently. Found: text_19640 cdp_check_disc_status.

### Count-down loop with a strength-reduced multiply
- `r -= sr` in the ROM comes from `for (i = n; i > 0; i--) r = sr * i;`; don't hand-write the
  subtraction. Found: text_2f240 disp_fade_out.

### Function matches alone but not in its file: position-dependent CSE
- **Symptom:** a function matches when compiled alone or after only some of its neighbours.
- **Cause:** uopt's reload-vs-CSE choice depends on what was compiled before it in the unit,
  so either the original file boundary is elsewhere or an earlier function's source differs
  from the original. Bisect the preceding functions, then check the candidate boundary is
  16-byte aligned: the linker pads each object's .text to 16, so every real boundary is.
- **Found:** cdp_install_event_handlers matches only when its unit starts at cdp_build_time_display. That address is
  not 16-aligned (the only such boundary in the ROM), and every aligned start before it
  (cdp_get_track_start_time, ...D90, ...D80, ...D50, ...B00) breaks the match: so it is NOT a file
  boundary. Suspect our cdp_get_track_start_time (cdp_toc index, /10 and %10) differs from the
  original in a way that changes uopt's treatment of a later function. (Now matches in the
  whole file.) The Japanese v2.1 shell settles the boundary question: it pads the text with three
  nops before cdp_get_track_start_time and its .rdata before cdp_build_time_display's table (the
  8 bytes once filed as RDATA_PAD), so cdp_get_track_start_time does start an object: cdctrl.c
  (2026-11-27). Look at another BIOS's layout of the same code when a boundary is in doubt:
  where its neighbour has a different size the padding shows (menuinit.c, tim.c and
  libetc/sio.c were found the same way).

### Locals in odd slots below the others: declared in a block
- **Symptom:** some locals (loop counters) sit at stack slots below the function-scope ones
  (0x60, 0x58 under 0x74..0x68); adding function-scope dead locals moves the saved registers
  or grows the frame instead.
- **Cause:** they're declared inside blocks (`case 2: { int i; ... }`); block-scoped locals are
  allocated below the function-scope ones without growing the frame. (So block scope DOES
  matter for slot layout.)
- **Found:** cdp_build_time_display (CD player time display; 683 -> 0 differing instructions).

### Loop keeps a counter where the ROM compares pointers: empty `else ;`
- **Symptom:** a loop over a global table with a global bound reloaded after a call: the ROM
  walks a pointer and recomputes the end `&T[N+1]` on both paths (no integer counter); ours
  keeps both a counter (`addiu; slt`) and a pointer.
- **Cause:** the body is `if (...) ; else f(...);` with an empty (compiled-out) branch: it makes
  uopt replace the loop test with a pointer compare. Empty branch first also gives the ROM's
  block order. A case of "compiled-out checks".
  ```c
  for (i = first; i < last + 1; i++) if (T[i] >= 0x15) ; else draw(T[i], 0x28);
  ```
- **Found:** cdp_handle_number_key (CD player key handler; 505 -> 0 differing instructions).

### Nested early return instead of one combined condition
- The ROM's `if (a) { if ((b && c == 99) || v >= 11) return; ... }` is not the draft's single
  `if (!a || (...))`: the nested form also gives uopt shared loads of the globals involved.
  Found: cdp_handle_number_key (504 -> 279 from this alone).

### Load scheduled above stores and register saves: `volatile`
- **Symptom:** a global's load sits above an unrelated store and the prologue saves in the ROM;
  ours loads it later, after other loads.
- **Cause:** the global is `volatile` (an interrupt-mask word changed from interrupt context);
  the scheduler keeps volatile loads in source order. Found: libetc intr_reset_callback (card nm-5a190);
  libcd VSync (the VSync counter vsync_count: a plain load was hoisted above a volatile
  one, which changed the delay-slot filler; card nm-59cb0).

### Entry masks before a parameter copy: `unsigned short` K&R parameters
- **Symptom:** the ROM has `andi a0; slti; andi a1; bnez` with the copy of another parameter
  in the branch delay slot; ours copies first, then masks.
- **Cause:** the parameters are declared `unsigned short` (the compiler's own entry narrowing
  comes first), not `int` with `&= 0xFFFF` in the body; an `(int)` cast keeps a signed compare.
  ```c
  int f(port, baud, flags) unsigned short port, baud; int flags;
  { if ((int)port >= 3) return 0; ... }
  ```
- **Found:** libetc sio_init_port (card nm-59e60).

### Loop bound written in the condition, not a local
- `while (f() < n * 0x108)` lets uopt hoist the multiply into a saved register; a `limit` local
  costs a frame slot and moves the saved registers. Found: text_253a0 gfx_send_queued_frame.

### Parameter as the loop counter
- A K&R function that counts with its own (otherwise dead) parameter has no slot for `i`;
  our extra local made the frame 8 bytes too big. Found: text_19640 cdp_reset_play_mode.
- Generally: when the frame is too big, look for a local the original didn't have (unused
  `j`: text_27940 audio_set_reverb_mode) before adding dead ones.

### Condition split across lines
- `cdp_first_track < cdp_play_index` with the operands on two lines keeps the ROM's load order
  (line layout again). Found: text_19640 cdp_prev_track.

### Assignment in an else, not hoisted
- `if (w > 0 && h > 0) {...} else { ok = 1; }` and a hoisted `ok = 1` before a nested if get
  different delay-slot fills. Found: text_31800 vram_alloc_rects.

### Dead-local slots: arrays always, scalars sometimes
- A dead `int unused[k]` always gets a slot; a dead scalar `int unused;` is sometimes dropped
  (text_32a20) and sometimes kept (dma_irq_handler). First declared = highest in the frame, so to
  move a live local down, declare the dead array before it. A brute-force search over
  permutations with 1-3 dead arrays solved four functions in minutes (near-miss group B:
  bmp_find_free_rect, bg_make_blob_mask, DumpOTag, gte_matrix_near_identity).

### Store order of narrowed K&R short parameters
- The order of `b->w = w; b->h = h; b->bpp = bpp;` decides where as1 puts the spill and the
  delay-slot fill: permute the statements rather than joining lines. Found: bmp_init.

### `while` instead of `for` for a narrow counter
- `i = 0; while (i < N) { ...; i++; }` schedules an `unsigned char` counter's `andi` where the
  ROM does; `for` puts it one slot early. Found: libgpu SpuVmFlush.

### Trailing `jr $ra; nop` after a function = an empty function
- A function that seems to have an extra unreachable return is followed by an empty stub:
  declare it in symbol_addrs.txt. Found: ptr_debug_stub_2, gpu_nop2.

### Global used directly as the loop bound, no local copy
- **Symptom:** a register copy of a just-stored value is emitted after a store's `lui` in our
  build, before it in the ROM.
- **Cause:** the original stores the clamped count straight into the global and loops on the
  global (`D = m >= 0x18 ? 0x18 : m; for (i = 0; i < D; i++)`); uopt reuses the stored
  register. A local `nv` stored to the global was ours. Found: libgpu SpuVmInit (nm-522f0).

### Loop unrolled by 4 (andi n,3 remainder prologue): static bound in the condition
- The ROM unrolls `for (j = 0; j < cnt; j++) Q[j] = Q[j+1];` when `cnt` is a static global
  used directly in the condition; a local copy or an extern bound gives a plain pointer loop.
  Found: CD event poller cdp_poll_events (queue shifts).

### `i = 1` kept in a register across a call: initialised in the for header
- `for (i = 1, n = f(); i <= n; i++)` puts `i = 1` before the call (`li` in the jal delay slot,
  bound and end pointer spilled); `n = f(); for (i = 1; ...)` folds it. Found: cdp_poll_events.

### `andi 0xFF` before a byte store: explicit mask in the source
- `Q[k] = x & 0xFF;` emits the `andi`; a `(unsigned char)` cast or plain store doesn't.

### Initialisation inside the loop body, hoisted by uopt
- A `found = 0` store placed after the first loop test (skip path reads it uninitialised)
  comes from `found = 0` written inside the loop body. Found: cdp_poll_events.

### Separate-looking globals are fields of one struct (as1 scheduling)
- **Symptom:** a store's `lui $at` hoisted above a load in our build but not the ROM's, around
  loads from one global and stores to another.
- **Cause:** both are fields of the same object (here the per-display-buffer struct: clip rect
  loads, background polygon stores at +0x1070). as1 tracks memory references by base symbol
  plus offset and only keeps the ROM's order when they share the object. Write the struct.
- **Found:** text_2f240 disp_set_video_mode (card nm-47240), via `setXYWH(&buf.bg, buf.clip.x, ...)`.

### Chained assignment stores the rightmost target first
- `a = b = 3;` stores `b` then `a`. The ROM's store order tells you which way round the source
  wrote the chain. Invisible to check.py (it masks relocated operands, so the symbol in each
  store wasn't compared); caught by the byte-exact build. Found: text_2f240. check.py now
  compares the address each %lo/jal relocation points at with the ROM's symbol (2026-11-27);
  that also exposed two hidden errors (text_2cc40: `.h.type` for `.h.id`, and a `+ 0` trick
  standing in for `&spr.f.poly`, the POLY_FT4 inside the sprite).

### Operation on a constant that survives: a constant-valued local
- **Symptom:** a divide of two constants at run time (`li $v1,1; li $t7,0x122; div` with all
  the checks), or an identity operation that forces a temp (narrowing into `$v1`, then
  `move $a2`).
- **Cause:** an operand is a local variable holding a constant. ccom can't fold an expression
  on a variable; uopt substitutes the known value but keeps the operation.
  ```c
  int hires = 1;  ...  draw(a, 0x148, 0x122 / (hires ? 1 : 2));   /* resolution scale */
  int scale = 1;  ...  spu_ioctl(0, 1, arg * scale);
  ```
  Literal spellings (`/ 1`, `* 1`, `(1 ? 1 : 2)`, sizeof, enums, casts) all fold; `+0`, `|0`,
  `&-1`, `%1` fold even with a variable.
- **Found:** NotPS notps_build_text_sprites and SpuSetMute (identity-ops agent); the only two places in
  the ROM with this fingerprint. text_284c0 uses the same scale with a real flag.

### Function about twice the ROM's size: the C was unrolled by hand
- The compiler unrolls counted loops 4x itself. A hand-unrolled body gets unrolled again. Write
  the rolled loop; `q[i*N + k]` stores become 4N stores with one `addiu ptr, 4N`.
  ```c
  for (i = 0; i < 100; i++) { q[i*3] = 0; q[i*3+1] = 0; q[i*3+2] = 0; }
  ```
- **Found:** libcd CdGetToc, CdGetToc2 (0x1A8 -> 0xE0; size-gap agents).
- **A dead `li $a0, 4` before a loop of 4-store groups is the compiler's own unrolled start
  index:** the source is a plain `for (i = 1; i < 8; i++)` copy (uopt peels i = 1..3); a
  hand-unrolled version moves the dead value to another register. Found: libcd cd_report_ready
  (card dead-li).
- The same peeling explains a *second pointer register* (base+1) for the first stores of a
  copy: the peeled iterations of `for (i = 1; i < 8; i++)` use their own strength-reduced
  pointer (libcd cd_int2_handler, card base-plus-one); and a discarded-read loop
  `for (i = 0; i < 5; i++) *REG;` gives "one read, then a 4-read loop" (cd_getlocl_result).
  Whenever the ROM shows peeled stores plus a 4x loop, write the rolled loop.
- **But a 3x unroll without a remainder was written by hand:** the compiler's own unroll is 4x
  with a peeled remainder. Three offset induction registers stepping 3x the stride mean
  `for (k = 1; k < 16; k += 3) { e[k]...; e[k+1]...; e[k+2]...; }` (memory card
  mc_build_card_labels). Read the real trip count from the exit compare (0x120/0x30 = 5, not 6).
- `f08 + (k << 4)` stays as written; `f08 + k * 16` gets strength-reduced into extra induction
  variables (mc_build_card_labels).

### Function shorter than the ROM: empty case labels
- Cases that do nothing still shape the compiler's compare tree. Cases branching to the epilogue
  are `return;`, cases branching to the end of the switch are `break;`. Found: libcd interrupt
  handler cd_int3_handler (ten empty cases; 45 instructions short -> match).

### `volatile` sweep: no further cases
- Trying `volatile` on every scalar global declared in the
  unintegrated shell files. No function newly matched; four declarations only shrank diffs in
  still-non-matching functions (disp_buffer_index, the display-buffer index used by 10 files; menu_pad;
  ptr_press_anim_timer; spu_trans_addr) and were rejected. Real cases make a function match outright and are
  values an interrupt changes (intr_enabled_mask, vsync_count, the GPU queue indices).

### Global re-read at every use (function too short): `volatile`
- A queue index shared with the DMA/interrupt side is reloaded in every expression in the
  ROM (three separate loads for three array indexes); ours loads it once and comes out ~17
  instructions short. Declare it `volatile`. Found: libgpu _exeque/_reset.

### A pointer local defeats strength reduction of table fields
- `POLY3 *poly = &T[buf][i];` gives one pointer; the ROM walks `&T[buf][i].x0`, `.x1`, `.x2`,
  `.r0` as separate induction pointers: write `T[buf][i].field` at each use. Found:
  intro_run_scene. (Opposite case: a hoisted base stepped in the for header, mc_load_file_headers_step.)

### ROM spills more and uses more saved registers: no element-pointer temps
- **Symptom:** the ROM spills the loop counter and long-lived locals, uses more saved
  registers, and is longer; a computed pointer's setup sits after the loop guard and includes
  the counter.
- **Cause:** direct `T[a].field` at each use and the pointer recomputed with `+ k * 4` inside
  the loop, instead of an `an = &T[a]` temp and a hand-stepped `p += 2`; the temps lower
  register pressure and change everything downstream.
- **Found:** memory card mc_start_copy_all (281 -> 0 differing; also fixed a missing early exit and
  [idx] vs [idx+1] indexing). Its sibling mc_start_copy_file has the same shape.

### Extra `andi 0xFFFF` after 16-bit operations: an `unsigned short` local with compound ops
- `x &= m` / `x |= m` on an `unsigned short` local adds the redundant narrowing `andi 0xFFFF`
  the ROM has in read-modify-write register sequences (`lhu; andi m; andi 0xFFFF; sh`); a plain
  assignment doesn't. Found: libspu spu_ioctl (size gap closed: 0x714 -> 0x7B8 = ROM).
- Beware `unsigned long *` pointers in that function: see the miscompile in docs/toolchain.md.
- An explicit `field = reg[i] & 0xFFFF;` on each 16-bit register copy gives the ROM's `andi`
  after every `lhu` (spu_get_common_attr was 13 instructions short without it).
- `(unsigned short)` on the OR'd operand of a 16-bit read-modify-write (`r = r | (unsigned
  short)((u & 0x3F) << 8);`) gives the ROM's `andi 0xFFFF` after the shift; spelled `* 2`
  instead of `<< 1` the mask is folded away. Signed fields read with `lh` are `((short *)a)[n]`
  (spu_set_common_attr).
- `base + (n << 3)` stays per-iteration arithmetic; `base + n * 8` is strength-reduced into a
  stepped pointer (libspu _spu_init voice reset; same lever as `f08 + (k << 4)`).

### Global stored before a call and reloaded after: used directly, no local copy
- uopt promotes a global used directly in the source to a temp register, storing it back
  before calls and reloading after. A local copy (`n = D_x; ...`) instead takes a saved
  register, more frame and extra saves. Found: logo_fade_palettes (palette fade; 201 -> 0).

### `divu` where the ROM has `div`: an unsigned bitfield operand
- `px.r * t / n` with an `unsigned short` bitfield divides unsigned; the ROM's signed `div`
  needs `(int)px.r * t / n`. Found: logo_fade_palettes.

### Two values swapped between registers: uopt's priority order (copy the parameter first)
- **Rule:** uopt ranks register candidates by use count weighted by loop depth, ties broken by
  order of definition, and hands out the lowest free register ($v1, $a0, $a1, ...; or $s0...)
  in that order. A parameter used once in a loop loses to a local with an entry use plus loop
  uses.
- **Fix:** copy the parameter into a local as the FIRST statement and use the local: the copy
  is a new candidate defined first, so it outranks its rival. (Placed after the rival's
  definition, it doesn't work.) For a loaded value, define it earlier than its rival.
  ```c
  void f(p) unsigned long p; { unsigned long addr; int i, n; ...  addr = p; i = 0; n = cnt; ... }
  ```
- **Found:** SpuFree (card reg-swap; 6 -> 0).

### Register order follows the order of first assignment
- uopt hands out `$v0`..`$a3` in order of first assignment: initialise the accumulators first
  and load `n = global` just before the loop if the ROM has them that way round. Two-stage
  arithmetic (`l = x*a/b; r = ...; l = l*c/d; r = r*c/d;`) differs from one expression `x*a/b*c/d`.
  `int v = (short)field;` gives a plain `lh` of an unsigned field. Found: libsnd SpuVmAlloc,
  SpuVmKeyOnNow (size gaps -14/+10 -> -2/+2).

### Loop counter in memory (sw/lw each iteration): a `volatile` delay counter
- A short delay loop `for (i = 2; i < 4; i++)` whose counter lives on the stack in the ROM has
  `volatile int i`; without it the loop folds into a register and the function is ~12
  instructions short. Found: libcd cd_int5_handler.

### Increment repeated at every branch tail: explicit `i++; b++; continue;`
- `addiu i; b top; addiu ptr` duplicated at each exit means the source increments before each
  `continue`; `for (;; i++, b++)` shares one tail (~10 instructions shorter). Found: SpuMallocWithStartAddr.

### Walker pointer and index mixed in one function
- One loop walks `o` (in `$fp`) and also keeps the index `i` (spilled): the source uses
  `o->field` for field accesses and `T[i].spr[..]` for address arguments. Check the ROM's base
  register per access before unifying (20 instructions in obj_update_and_draw_all).
- `o->tick > 0x1E / o->nframes` loads tick before the divide checks; `0x1E / n < tick` doesn't.

### Test after the body: a `switch` with stacked cases, not an `if`
- An `if (x == 7 || x == 8) {...} else {...}` whose compare chain sits *after* the body (with a
  `b` over the else code) is `switch (x) { case 7: case 8: ...; break; default: ...; }`; the
  `if` form tests first and is ~8 instructions shorter per occurrence. Found: SpuSetReverbModeParam.

### Named pointer locals cost frame slots and reorder registers
- A pointer kept in a named local (`buf = card_sector_buf[port]`, `state = &...`, `e = &dir[i]`,
  `e++`) takes a frame word even when it lives in a register, and changes allocation. The ROM
  wrote the expression at each use (`card_sector_buf[port]`, `card_dir[port][i]`); a ROM loop
  pointer spilled to a low temp slot means an indexed array in the source. Found: card_ev_done
  (355 -> 0 differing; also one common return after an if/else, and local order `chan` first).

### Temps never share a register within a basic block: split it with a block macro
- uopt promotes CSE'd temps per basic block and never lets one block's temps share a register;
  they only share across blocks. A long run of bit extractions in one block exhausts the temp
  pool, spills into `$s` registers and pushes long-lived variables onto the stack. A code-free
  block boundary (a `do { ... } while (0)` macro per unit of work, `if (1) ;`) lets the next
  block reuse the registers. Where the boundary goes matters: copy the ROM's register-sharing
  groups. Found: font renderer font_render_string (bold branch as two `BOLD_BYTE` macro uses: +40 -> 0).

### Stores in index order; a short counter local forces a re-extension
- `col[0] = ..; col[1] = ..; col[2] = ..;` in index order gives the ROM's `li` register order;
  reversed source order flips the temps (menu_init_display_buffers).
- A global counter copied into a `short` local, incremented and compared, gets an extra
  sign-extended copy (+2 instructions): `g++` and compare the global directly (logo_step_mesh_slide).

### Comma-chained short stores narrow via sll/sra; a pointer loop temp reorders coloring
- In a comma chain of short stores (SDK `setXYWH`), ccom narrows each assigned value (`CVTL 16`
  = sll/sra) and uopt keeps the narrowing on all but one use of each CSE'd value; so the
  sll/sra pairs come from the macro itself, not from a cast in the source.
- Which temp gets `$v0` there can depend on a *loop elsewhere in the function*: an int loop
  value vs a pointer-typed one changes the order uopt colors temps in. intro_init_buffer_bg matched
  with `POLY3 *p = intro_polys[k ? ...]; f(&p[i]);` instead of an int `k` (card narrow-sra).

### A branch the ROM keeps that adds nothing: a zero-valued constant
- `beqz; nop; b end; nop` around an if/else chain that ours collapses: the kept branch ORs in a
  mode constant whose value is 0 (`cmd |= GP1_HRES_256;` with `#define GP1_HRES_256 0`). An
  empty `{}` is deleted by uopt; a real zero OR is kept, and its extra use also re-ranks the
  variable's register. Found: libgpu PutDispEnv (PutDispEnv-like; 200 -> 22).

### Frame bigger than the visible locals: a local struct used through constant fields
- uopt scalarises a local aggregate (`MATRIX d`) accessed only as `d.m[i][j]`, keeps stores only
  for fields it reloads, but the whole struct still counts toward the frame; its field stores
  narrow through sll/sra by themselves. Found: gte_matrix_orthonormalize (MATRIX + six VECTORs: ROM frame).

### Call-loop and early-return shapes (memory card pass)
- `call; beq exit; L: call; bne L` is a plain `while (f() != X);`; an `if (f() != X) while (...)`
  duplicates the call.
- An out-of-line body at the end of a function with a duplicated epilogue is
  `if (c == 0) return; body;` (an empty-branch `if (c == 0) ; else {...}` doesn't give it).
- A merged tail store from a nested test: `if (a == 0 && b == -1) {...} else x = a;`.
- A parameter stored in a call's delay slot with no argument set-up before the `jal` means
  the call passes that parameter: check arities against the delay slot too.
- check.py's ccom warnings ("illegal combination of pointer and integer") can be real bugs: an
  undefined macro compiles as an implicit function call.
- A no-op `g = g;` store exists in the ROM where the source used the global directly
  (mc_render_label_sprite ends `return mc_label_count++;`).
- Found: mc_handle_pad_file_list, mc_poll_card_event, mc_handle_pad_cursor, mc_render_label_sprite, mc_read_directory, mc_start_copy_file
  (memory card 16 -> 22 of 29).

### A statement copied into a branch delay slot belongs to the target block
- When as1 fills a branch's delay slot with a copy of the target's first instruction, that
  statement sits after the branch in the source: `if (b != 0x63) return b; d = 0; ...` (not
  `d = 0;` before the `if`). Found: libsnd SpuVmAlloc.
- `static` on a global lets uopt hoist it out of a loop of narrow stores (snd_voice_count); the same
  on a global the ROM reloads around calls (snd_vm_cur) is wrong: check each against the ROM.

### A "local copy of a global" that costs temps: update the global directly
- When ours spends an extra register/moves or a frame slot on a local copy, the original
  updated the global in place (`G += x; if (G >= 60) { G -= 60; H += 1; }`, `if (G == 0) G = K;
  ... T[G]`); uopt promotes it to a register over a call-free region and stores it back at the
  exits. Found: CD player cdp_add_track_to_program_time, cdp_toggle_pause, cdp_play_track (all matched).
- Loop exits: `if (i >= N) break;` (not a guarded body) when the ROM's test jumps out of the
  loop; `i < G + 1` vs `i <= G` changes register use (cdp_update_ui).

### `lhu` where a cast still gives `lh`: unsigned struct fields
- A short field read with `lhu` and stored into another short comes from the struct declaring
  it `unsigned short` (a `(unsigned short)` cast is dropped when the store narrows); pass it as
  `(short)` where the ROM reads it signed. Found: tim_upload_to_vram (URECT w/h).

### libcd shapes (13 functions matched by one switch form)
- "b dispatch; bodies first; dispatch at the end": a `switch` with stacked cases that return
  or break, an empty `case 0xFFFF: break; default: return 0;`, and the body AFTER the switch.
- A non-rotated loop (test at top, `b top` at the bottom) over volatile stores is
  `for (;;) { if (n == 0) break; n--; ... }`; `while (n--)`/`while (n != 0)`/`for (i...)` rotate.
- A register read into a local first (`status = *REG; if ((status & 8) != 8)`) puts the load in
  `$v0` and the test in another register; read-modify-write through a local temp
  (`v = *P; v = (v & m) | k; *P = v;`) reuses the register in place.
- Found: libcd 34 -> 57 of 67 (also: a byte buffer written to [0] only, a spurious `a = 0xE6`,
  wrong argument counts in six functions).

### Global kept in a saved register, reloaded after each call: index loops, no pointer walker
- uopt promotes a global, even a read-only one, over a loop into a callee-saved register
  (reloading it after each call and at joins) only when the loop's accesses are `tab[i].field`
  style; any explicit pointer induction variable (`o++`, `o = &tab[i]`) in the loop disables it.
  It's also cost-based: few uses per call-free stretch don't promote. Found: obj_update_and_draw_all
  (card promote: disp_buffer_index in a saved register as in the ROM; size gap +11 -> +1). This
  supersedes the earlier "walker pointer and index mixed" note for that function.

### A promoted static stored in each arm: use the static directly, no state copy
- When the ROM keeps a file-static global in one register across a condition chain and stores
  it in each arm (or across calls), the source used the static directly in every test and
  assignment; a `state = G` copy defeats the promotion and merges the stores (the reverse of
  copy-parameter-first). Found: libcd cd_int4_handler (107 -> 0).
- Frame side of "no pointer walker": unused/CSE-temp pointer locals each cost a word; spelling
  accesses as `T[i].field` cut obj_update_and_draw_all's frame 208 -> 176 (but one temp, `done`, had to
  stay: which to drop is function-specific). obj_add_anim_frame matched the same way.

### Un-rotated loops and sunk single-use temps
- `while (1) { if (v == K) break; ... }` gives the ROM's un-rotated loop (test at the top, load
  in the back-branch delay slot); `while (v != K)` rotates it. Found: jingle_scale_timing_for_pal, disc_poll_status.
- A single-use local is forward-substituted to its use, so as1 can't use it to fill divide
  latency; a compiled-out use (`if (mask == 0) ;`) keeps it where the ROM computes it
  (tried on bmp_get_pixel; not what matched it). Writing `v <<= s` on a parameter gives the
  ROM's entry copy of it.
- **Locals versus repeated expressions decide who gets $v1/$a3** (bmp_get_pixel, bmp_set_pixel,
  solved 2026-12-14): uopt hands its registers out in the order $v0 (void functions), $v1,
  $a3, $t0... to user variables first and to CSE'd expressions after them. The ROM had the
  remainder in $v1 and the copy of x in $a3 with bpp, the per-word count and the shift in $t0+,
  which is `mod`, `mask` and `p` as the only locals and `b->bpp`, `32U / b->bpp` and
  `32 - b->bpp` written out at each use. `p = base + row; p += col;` as two statements gives
  the in-place `addu`. When a draft has every instruction right and the registers rotated,
  try inlining its single-definition locals (searched as local-or-inline subsets times
  statement orders).
- **More register-rotation fixes of the same kind** (2026-12-14):
  - *A remainder local before the quotient* (snd_vm_note_pitch): `m = n % 12; oct = n / 12;`
    puts n/oct in $a2/$a3; `(short)(n % 12)` inline at the use swaps them.
  - *A value that sits in $a0 up to a call is probably its argument* (SpuVmKeyOn):
    `SpuVmAlloc(snd_vm_cur.vag)` to a function that takes no parameter keeps the sample
    number in $a0 and pushes tone to $a1, with the global stored, tested and re-read plainly
    (no local, no volatile cast).
  - *A global can own a register* (spu_ioctl): when the ROM loads a global into the same
    uopt register in unrelated switch cases and builds its new value there, write the
    expression into the global itself (`g = e & 0xFFFF; reg = g;`), not through a local.
    A local in one case only (`x = ...; g = x; reg = x;`) is what made `v` and the global
    take $v1/$a1 there: two values in one block interfere even when their uses don't overlap.
  - *Stack slots follow ccom's order of appearance* (cdp_poll_events, 2026-12-14): `-K` and
    `btou` on the `.B` file show each local's offset. ccom gives slots to the function-level
    locals first, then to block variables and to call-result temporaries as it meets them:
    one temporary per call in a statement, reused by later statements, so `a && f() && g() &&
    h()` claims three while four nested ifs claim one. A spilled flag two words below where a
    function-level declaration can put it was a block variable declared after the first
    call statement; the statement that would have claimed the slots in between became
    nested ifs.
  - *A constant loaded for nothing before a call* (cdp_poll_events, `li $v0,0x3A` in a `jal`
    delay slot): an empty `if (g == 0x3A) { }` leaves it. uopt drops the test but has already
    made the constant a shared expression with later uses. The v4.x shells have a real test
    in that place.
  - *uopt's own temporaries also size the frame* (mc_create_icon_sprites, frame 16 bytes
    too big): at emit, uopt reserves a 4-byte stack temp for every expression used more than
    once in a block, register or not, and reuses one only after its last use (gettemp in the
    decompiled IDO uopt). So the frame counts ccom's locals plus the most such expressions
    alive at once, and taking a local away can make the frame bigger. The fix here was fewer
    pointer locals, not more: no `cs`/`blk`/`spr`/`pos`, the table accesses written out
    (`mc_card_state[slot].f00`, `&mc_icon_sprites[slot][first]`) and plain `for` loops. A
    register save scheduled after a hoisted address computation was the sign that the
    address was a loop invariant uopt hoisted, not a user local assigned before the loop.
  - *An initializer's temporary sits between the locals* (SpuSetReverbModeParam): ccom
    allocates the temporary of a `?:` (or a call) in a declaration initializer right after
    the variable being declared, and later statements reuse it, so no temporary is added at
    the end. `int all = (mask == 0) ? 1 : 0;` put the flag's second copy in the ROM's slot
    (uopt keeps the temporary alive as the value of `all` until `all` is reassigned), where
    a second local needed a word more.
  - *Stores and a load in source order: fields of one extern struct* (SpuSetReverbModeParam):
    as1 hoists a load above stores to other symbols, but not above stores to other offsets
    of the same symbol. Globals at consecutive addresses that mirror a parameter block
    (preset, volumes, depths = struct SpuAttr) are one object. nmstatus does not compare
    relocated operands, so check the store targets against the words too: this draft had
    two stores swapped that only the full build showed.
  - *Index the static table; let uopt make the pointers* (spu_mem_compact): a draft written
    with `cur`/`p` pointers and locals for the count and table was 4 edits off in how `i + 1`
    was shared. `spu_malloc_tbl[i]`/`[j]` with `for` loops on the file statics matches: uopt
    strength-reduces to the same pointers and decides the sharing itself. The inner scan is
    `for (j = i + 1;; j++) { if (tbl[j].addr != DEAD) break; }`; the `while` and
    condition-in-`for` forms differ.
  - *Nested ifs, and the file static itself as the loop bound* (SpuVmSeKeyOff, $s2/$s3):
    `for (i = 0; i < snd_voice_count; i++) if (a) if (b) if (c) if (d) { ... }` gives the
    ROM's order (count in $s2, table base in $s3). Neither half works alone: nested ifs with
    a local copy of the bound stay swapped (2 differences at best), and `&&` with the static
    stays at 11. The static is register-allocated across the call anyway, so no local is
    needed; try both together on other callee-saved swaps.
- A test copy sharing a register with a variable: `while ((rx = n--) != 0)` (gen_noise_image).
- A frame short by 8-12 bytes may be a dead array in the middle of the declarations; scan
  sizes 1-4 at every position (gen_noise_image's `int unused[3]`).

### Spill slot one word off: ccom's slot order, then uopt's homes (block-scoped local after a VREG)
- **How the frame is laid out** (read it off `cc2.11 -K -S`: `btou2.11 x.B` is ccom's u-code,
  `x.O` uopt's): ccom gives every function-scope local a slot in declaration order (`DEF M n` in
  x.B), then hands out VREGs (`?:` results, call results stored through pointers, ...) and
  block-scoped locals *in source order as it meets them*. uopt then appends its own homes below
  that (`DEF M` grows in x.O): one per value it saves around a call (a variable it promoted spills
  to a new home, not its declared slot) and one per shrink-wrapped callee-saved register; some
  homes stay unused but still count.
- **Symptom:** a value spilled across a call one word lower in ours (sp+32 vs sp+36), everything
  else equal: the ROM's ccom area is one word smaller, or a VREG sits *between* the locals.
- **Cause / fix:** the original had one local fewer (a variable reused for a second job), and a
  block-scoped local declared after the code that makes the VREG, so the VREG takes the freed
  slot and the block local the one below it. duart_getc: no `n` (the overrun drain counts in
  `sr`, dead after the test) and the final delay counter declared in its own block:
  ```c
  c = u->data;
  {
      volatile int d3;

      for (d3 = 30; --d3 > 0; )
          ;
  }
  ```
  Moving a function-scope local into a later block is a code-free way to slide it below a VREG.
- **Found:** duart_getc (2026-11-28; 3 -> 0, all 20 images).

### A promoted global updated in place: one statement per step, parameter shifted in place
- **Symptom:** a file-static shadow word (`siocons_ctrl`) built up in one register in place
  (`lw $v0; and $v0,$v0,$at; or $v0,$v0,$t9; or $v0,$v0,$t1; sw $v0`) and a parameter shifted in
  its own register (`sra $a2,$a2,16`); ours combines the terms in fresh temps and only then
  stores, and a `c = arg & 0xF` local moves the register choice.
- **Cause:** the source updates the static step by step (`x &= ~m; x |= a; x |= b;`), shifts the
  parameter itself (`arg >>= 16;`), and writes the masked value at each use instead of keeping it
  in a local:
  ```c
  if ((arg & 0xF) < 9) {
      siocons_ctrl &= ~0xCC;
      siocons_ctrl |= ((arg & 0xF) - 5) << 2;
      arg >>= 16;
      siocons_ctrl |= (arg & 3) << 6;
  }
  ```
- **Found:** DTL-H2000 kernel dev_sio_ioctl (2026-11-28; 47 -> 0, with a dead `int unused[2]`
  for the frame: the kernel now builds entirely from C).

### Dead `i = 0` plus an `sltu` loop end: an index loop tested on addresses
- **Symptom:** a strength-reduced table loop that starts with a dead `move $v0,$zero` and ends
  with `sltu $at,ptr,end; bnez` where ours (`i < 9`) ends with `bne ptr,end` one instruction
  shorter.
- **Cause:** the loop counts with `i` and indexes the table, but its test compares addresses;
  uopt replaces an integer test with `!=` on the pointer, an address test stays `<`:
  ```c
  for (i = 0; &help2msg[i] < &help2msg[9]; i++)
      printf("%s\n", help2msg[i]);
  ```
  (`help2msg + i < help2msg + 9` is the same.) A pointer loop drops the dead `i = 0`.
- **Found:** DTL-H2000 monitor cmd_help2 (2026-11-28).

### `slti i,N` loop test kept (no `bne` against a saved constant): `if (i < N) continue; break;`
- **Symptom:** a counting loop whose counter is used in the body (`i % 20`) ends with
  `slti $at,i,N; bnez` in the ROM; ours (`for (i = 0; i < N; i++)`) turns the test into
  `bne i,$sN` and keeps N in one more saved register (8 bytes longer: the extra save/restore).
- **Cause:** uopt rewrites a `for`/`while` loop's `<` exit test into `!=` against a register
  constant; a test written as a `continue` at the bottom of an infinite loop stays `<`:
  ```c
  i = 0;
  for (;;) {
      ...
      printf("%s\n", helpmsg[i]);
      i++;
      if (i < 39)
          continue;
      break;
  }
  ```
  (`if (++i < 39) continue; break;` is the same; `do ... while (++i < 39)`, `if (++i >= 39)
  break;`, cast or `<=` spellings are all rewritten. `(i < 39) != 0` keeps the `slti` but
  computes it into a temp instead of `$at`.)
- **Found:** DTL-H2000 monitor cmd_help (2026-11-28). The same bottom test matches
  cdp_highlight_transport_button in every shell: `for (i = 0xC9; i < 0xD0; i++)` was `bne`
  against a hoisted 0xD0. v4.1's copy also needs `int unused[1]` (`unused[2]` leaves the
  sprite-pointer spill at 0x28 instead of 0x2C; the frame stays 0x40 either way). The other
  copies keep `unused[2]` for that 0x40 frame.

### Locals 8 bytes off, `lbu` where the ROM has `lb`: declaration order and the file's char sign
- DTL-H2000 cmd_dir (2026-11-28): the "temporaries area 8 bytes bigger" note was wrong. `path[132]`
  sat 8 bytes high because the original declared it last (`struct DIRENTRY d; int n; char *p;
  char path[132];`), and the ROM's `lb` on `*p` means filecmd.c was built `-signed` (added to
  cflags.yaml; the rest of the file matches either way). Check a file's signedness before
  chasing a load: the default for files not in cflags.yaml is `-unsigned`, so a quick-compile
  harness must pass the same flag.

### A global stored on every path, the default on its own path: static, default assigned first
- **Symptom:** a count kept in `$a1` and stored to a global separately on each path (the default
  path stores 1 and branches straight past the range check); ours stores once ahead of the test.
- **Cause:** the global is file-static (uopt promotes it and stores it before each call), the
  source assigns it directly with the default first, and only the explicit path is checked:
  ```c
  step_count = 1;
  if (c->argc == 2) {
      step_count = c->argv[0].val;
      if (step_count <= 0)
          bp_error("illegal count: %8x\n", step_count);
  }
  do_step(BP_STEP);
  ```
- **Found:** DTL-H2000 monitor step_cmd/Step_cmd (2026-11-28; bp.c's step_count, step_func and
  bp_kind are statics in its .bss at 0xA0009260, bios/dtlh2000/bss.yaml).

### Frame smaller but save area higher: call-result temps in conditions
- A call result compared explicitly in an `&&`/`||` chain (`f() != 0`, `f() == 0`) gets a
  ucode temporary (VREG) with its own stack home just below the locals; a bare call used as
  the condition (`f()`, `!f()`) doesn't. These homes shift the shrink-wrapped save area, so a
  frame 8 smaller with saves 4 higher means one fewer call-result temp, not fewer locals.
  Count them with a ucode dump (`cc211 -j`, then `btou2.11`). Found: card_find_file
  (`strlen(e->name) != 0 && card_match_name(e->name, name)`: card frame-parity). atoi and
  card_mount, once thought to be this, were a dead local (see "Frame 8 bytes off"); duart_getc
  may still be.

### An independent store hoisted into a delay slot: move the statement later
- When as1 fills a multiply's delay slot with an independent store the ROM leaves elsewhere,
  move that statement later in the source; the right position can be several statements down
  (a brute-force position search solved RotMatrix and RotMatrixYXZ).
- A `volatile` local reproduces a stack store immediately reloaded at each use (spu_mem_carve).
- Sizes compare signed (`slt`) while addresses compare unsigned (`sltu`): a struct can mix
  `unsigned long addr` with `long size` (SPU allocator BLK).

### Memory-mapped register struct fields are volatile
- A DMA channel struct's fields (MADR, BCR, CHCR) declared `volatile`: their stores keep source
  order, so a constant's `lui` lands after the preceding volatile store as in the ROM (all three
  fields needed). Found: libcd cdlib_dma_start (card lui-early).

### One volatile store blocking a hoisted `lui`: cast that store
- **Symptom:** one instruction pair. The ROM puts the next call's `lui` above a store to a
  volatile struct field; ours stores first. Joining the store onto the call lets as1 move the
  `jal` as well and gets worse.
- **Cause:** `.set volatile` around the store stops as1 from lifting the call's address setup
  over it. `*(long *)&field = 0` is the same store without that barrier, and the `lui` then sits
  between the field's `lui` and the store.
- **Found:** libmcrd MemCardExist and MemCardAccept (`mcrd_ctl.done`), every v4 shell
  (2026-11-28).

### One register value read into a local (only where it's used once)
- A status register read into a local first (`s = *GPUSTAT;` then `(s & m) ? 1 : 0`) takes
  `$v0` and shifts the later temps, where a direct `*GPUSTAT & m` is an expression temp from the
  `$t` pool. Only the first flag in gpu_timeout_check went through a local; doing it for both, or
  hoisting both, breaks the numbering (card flag-regs).

### Where the call-result / expression temps (VREGs) come from (frame-parity follow-up)
- Count them with build/cards/work-frame-parity/uc2.sh (VREG lines of a whole file) or ucfn.sh
  (ucode between two COMM source lines). A VREG gets a 4-byte home even when uopt keeps it in a
  register, so every extra one grows the frame (8-byte rounding: effects come in pairs).
- `call()` stored through a pointer (`*p = f(*p)`, `a[i] = f()`) always makes a VREG; so does
  an assignment whose type differs from the call's (`unsigned n = int_call()`: CVT L J) and a
  `?:` result. A bare `x = f()` into a same-typed local and `if (!f())` do not.
- In a comma expression every store except the last gets a VREG when its value needs a CVTL/CVT
  (short/char fields): SDK-style `setXY4`/`setRGB4` macros of N stores cost N-1 VREGs. Writing
  some of them as separate statements removes those temps. Found: shell bg_draw_random_gradient_quads (frame
  376 -> 360 by making setRGB's first nine stores plain statements: 91 -> 66 diffs).
- `w[k++] = f(...)` with an index local `k` (instead of `*p++`) lets uopt strength-reduce to a
  pointer off the frame top, which is what the ROM's `addiu $17,$sp,FRAME` / `sw $2,-64($17)`
  is. Declaring h/ww before the array puts them above it. Found: bmp_median_filter (now matches).
- Declaration order of address-taken locals vs others moves them: menu_setup_screen got its
  t/spr offsets (0x40/0x64) by declaring `int i; Sprite spr; Item *it; t; Rect6 *r; ...`.

### Frame right in total, saved-register slots 8 too low
- The area below the saved registers is 16 + max(16, 4 * most args of any call). A real 6-, 7-
  or 9-argument call moves `$s0`'s slot up by 8, 16 or 24; a dead local array grows the locals
  instead and moves the save slots the other way. So a correct total with save slots 8 low means
  the original had a bigger outgoing-argument area (in the kanji/font renderers no visible call
  explains it; compiled-out debug code is a guess). A dead `int[3]` declared first reproduced
  font_render_string's 12-byte gap above its arrays (4 mod 8).

### Typed array index vs `base + n*size`
- `&T[idx]` on a struct-typed extern (`E8 T[]`, `Spr T[][99]`) is one index-address op: the
  multiply is redone at each use and not CSE'd or strength-reduced. Two `sll ...,3` for the same
  `mode*8` in the ROM, or a loop that recomputes `i*0x70` each pass, mean the original indexed
  a typed array where we wrote `(char *)T + i * size` (mc_init_screen, mc_update_screen; also fixed
  saved-register roles in mc_select_entry). Locals that only hold such addresses cost frame slots.
- Sweep results: typing `mc_dir_entries` as `SaveEnt [2][16]` took obj_update_and_draw_all 1180 -> 1016;
  `VagAtr *` for the libsnd tone table took snd_vm_set_voice_regs 43 -> 21. But a *negative* index
  (`*(short *)((char *)T + -2*a)`) must stay byte arithmetic: `T[-a]` compiles differently and
  broke two matching functions (rsin_lookup/C9E8).
- A NON_MATCHING note blaming "register choice" can be a wrong arity too: DrawOTag's
  `gpu_draw_otag_checked(ot, ot)` should take one argument.
- An extra `sw $a0, G` in a `jal` delay slot means we pass a promoted global to a callee that
  takes no arguments: check the callee's real arity.
- Unsolved: `G = 0` on a promoted global goes through a register (`addu $v1,$zero,$zero; sw $v1`)
  in the ROM, `sw $zero` in ours (mc_copy_file_step).

### One formula from per-field statements
- A ROM formula with its loads grouped first and the ALU ops interleaved came from four field
  locals loaded up front, one statement per field, then one combined return (libgpu
  gpu_cmd_texwindow, getTexWindow-style). A one-expression return is forward-substituted and as1
  interleaves the loads. Both the load order and the statement order matter: brute-force both.

### File-local aggregate: loads hoisted past char stores
- If the ROM hoists struct-field loads (loop bound, invariants) out of a loop that stores
  through `char *` and ours reloads them each pass, the struct is `static` in its file (uopt
  proves no alias). Named locals only approximate it. Once it is static, locals that forced a
  load order stop working: use statement order and compiled-out uses instead (libsnd
  `static SVMCUR snd_vm_cur = { 0 };` matched snd_vm_collect_tones and snd_vm_set_voice_regs).
- Mirrored compares set temp numbering: `min <= note && note <= max` matched where
  `note >= min && max >= note` didn't. Compute order of two temps (`tone` before `vag`) too.

### Frame 8 too big, slots shifted by a word: one variable, two lifetimes
- The original reused a dead variable for a second job (dev_card_erase's chain walker was
  `n = card_dir[port][n].next`, not a separate `b`). Merge the dead variable, then re-run the
  declaration-order permutation (6! orders take ~2 minutes). Check register numbers before
  keeping a merge: merging `i` into `k` fixed the frame but not the registers.

### Result written back into its operand; doubled masks
- `l = l*l/N; ... = l;` makes the product reuse the operand's register; `x*x/N` inside a
  store gets a fresh temp (SpuVmKeyOnNow 62 -> 8). Try it wherever the ROM's `mflo` lands in an
  operand's register.
- `& 0xFFFF` / `& 0xFF` before assigning to an `unsigned short` / `unsigned char` doubles the
  `andi`: drop the mask when the ROM has one.
- A sign extension the ROM recomputes after a call: `(x << 24) >> 24` is not CSE'd with an
  earlier `(signed char)x` (SpuVmKeyOn); a stored signed-char field is forwarded and doesn't
  help.
- With a static struct, `if (X.f == 0) ...; s.f = X.f;` keeps the register; store-then-test
  reloads.

### Rounding in place; `n - 2 < i`; exit stubs; unrotated skip loops
- `x = ((x + r) >> s) << s;` uses three temps; the ROM rounds in place: write
  `x = x + r; x = x >> s; x = x << s;` (exact for SpuMallocWithStartAddr's a1 rounding).
- ccom turns `n - 2 < i` into `n < i + 2` (loads swapped); `i > n - 2` gives `addiu -2; slt`.
- A search-loop exit stub placed after the loop's other exit (`bnez; stub; stub`) comes from
  `if (!(f & END)) { ... } else { idx = i; break; }`, not `if (f & END) { idx = i; break; }`.
- `while (1) { b = p->addr; if (b != K) break; p++; }` gives load / `bne` / `b top` with the
  value reused after the loop; `while (p->addr == K) p++;` rotates.
- Unsolved (heap compaction SpuMalloc/56664/569B0): the ROM gives hoisted constants and
  loop pointers the low temps ($a0/$a2) and the scalars the high ones ($t0-$t5); ours reverses.

### Switch arms in source order; one field through a temp
- Jump-table switch arms are laid out in source order, not case order: if the arm bodies
  differ only in position, reorder the cases (gte_matrix_orthonormalize had 6-8, 3-5, 0-2).
- In a function with a scalarised local struct, routing one field through an `int` temp
  (`t = m->f - 0x1000; d.f = t;`) changes which fields uopt keeps in registers vs stores and
  reloads (`sh X; ... lh X`). Try each field in turn; only one of nine worked in gte_matrix_orthonormalize.
- Unsolved: libgte RotMatrixX/Y/Z-style RotMatrixX/C624/C778 sign-extend each `>> 12`
  result (sll/sra) before its short store in the ROM; ~25 forms don't produce it.

### `if (f())` vs `if (f() != 0)`; falling off a branch; lui per pair
- An explicit `f() != 0` in an `if` creates a call-result temp with its own stack home; the
  bare `if (f())` doesn't. A save area 4 bytes lower than the ROM's at an equal frame size can
  mean the ROM has no such temp (libgpu _exeque, _sync; extends the &&/|| entry).
- No `return` at the end of a first branch turns the rest into an `else` and shapes the shared
  epilogue (_sync: size gap of 8 closed).
- A file-static, uninitialised struct of word pairs makes as1 share a `lui` within each pair and
  reload it between pairs; an initialised aggregate shares one across everything; an extern
  array or global .bss struct shares none (_clr's gpu_clear_pkt).
- A constant used twice from a register (`lui; ori; and x,y,$2`) needs a local holding it
  (`m = 0xFFFFFF;` per branch); the literal is expanded through `$at` instead.
- `volatile` on a queue entry's fields (not just the index) keeps as1 from hoisting the index
  reloads above the entry loads.

### Arguments already in place; dead K&R parameters
- When the ROM sets only `$a0` before a call, the other arguments may already sit in
  `$a1..$a3` and cost nothing. Each call's arity decides whether uopt keeps values in argument
  registers (spill to homes, rematerialise) or promotes them to saved registers: going from 4
  args to the real 1 on obj_handle_keys's handler call took it from 117 to 0 diffs.
- The choice looks per-function: in obj_navigate_keys only *mixed* arities reproduce the ROM (three
  K&R calls with just the key, one with `(key, keys, table)`; brute force over per-site arities).
  Too many arguments also grows the frame and can hide a real dead-local gap (ptr_hit_test_buttons).
- Unsolved: intro_unpack_model is a leaf but the ROM saves $ra and 8 $s registers as if it had a
  call; unreachable calls are dropped before allocation and don't reproduce it.
- An unreferenced first parameter still gets a home store (`sw $a0,N($sp)`) that shifts what
  follows; a compiled-out `if (unused) ;` keeps it in its register and removes the store
  (obj_set_sprite).
- Use the same element expression at every access (`T[cur].h.field`, no `o = &T[cur]` local):
  it decided the $v0/$v1 split in obj_handle_keys.

### Saved registers 4 bytes too high (hole at sp+32): add a dead local
- **Symptom:** identical code, but our callee-saved register slots sit 4 bytes above the ROM's.
- **Cause:** the original declared one more (dead) local; `int unused;` anywhere in the list
  fixes it. Found: libetc dma_irq_handler (near-miss pass).

### Store written directly, not through a temp
- `if (c) g = 0x15; else g = 0x16;` lets as1 put the store in the call's delay slot; computing
  `cmd` first and storing it once doesn't. Found: libcd cd_start_seek.

### Dead locals: position among the live ones
- A dead local's place in the declaration list moves both the locals and a lazily saved
  register's slot; brute-force permutations with 1-3 dead ints (cheap, worked twice: text_19640).

### Braced vs unbraced loop body
- `while (n--) *GP0 = *p++;` unbraced puts the `n` decrement before the pointer increment, as
  in the ROM; braces add a line boundary. Varies by function: try both. Found: libgpu _cwb.

### Clamp as nested ternary
- `x = x < 0 ? 0 : (x > 0x3FF ? 0x3FF : x);` gives one result temp and one store; if/else
  stores in each branch. Found: libgpu.

### `?:` temps shared between statements: two clamps in one comma expression
- **Symptom:** two clamps (or other `?:`s) whose result temps the ROM keeps in different
  registers ($v0 for x, $a2 for y, the y limit in $v1) where ours puts both in one register and
  the limit into the variable's own register; or the reverse, the ROM using one register ($v1)
  for every `?:` in a run of statements where ours alternates.
- **Cause:** ccom numbers the `?:` result VREGs per statement, from the bottom again in each
  statement: the first `?:` of every statement reuses the same VREG (M -4), and uopt colours a
  VREG as one candidate over all its statements. Two clamps in *one* expression statement get
  separate VREGs; inline `?:`s in separate statements all share one.
- **Fix:** join the clamps with a comma, one per line:
  ```c
  x = x < 0 ? 0 : (x > 0x3FF ? 0x3FF : x),
  y = y < 0 ? 0 : ((gpu_type ? 0x3FF : 0x1FF) < y ? (gpu_type ? 0x3FF : 0x1FF) : y);
  ```
  and the other way, write a `?:` inline instead of through a local (`w = s.w ? s.w : 0x100;
  x2 = x1 + w * 10;` -> `x2 = x1 + (s.w ? s.w : 0x100) * 10;`) so it shares the statement-start
  VREG. The extra VREG takes a frame word, so a dead local may shrink (`int unused[2]` -> `int
  unused`). Check the VREG lines with `cc2.11 -K` and `btou2.11 x.B x.t` (`VREG J M 4 -4 ...`).
- **Found:** libgpu sys.c (2026-11-28): gpu_cmd_drawarea_tl/br and _clr/_dws/_drs (comma-joined
  w/h clamps), PutDispEnv (inline w/h and pad0 `?:`s, separate clamps); 6 functions, all builds.
  _dws/_drs also needed `n = cnt % 16;` right after `cnt = ...` (n then lives in its own
  register through the waits, the ROM's `move $3,$n` before the loop test) and the unbraced
  `while (n--) *GP0 = *p++;`.

### A static struct field used directly instead of a local copy (promoted, stored in each arm)
- **Symptom:** a value loaded once (`lb $s1, buf[i]`) and kept in a saved register through a
  loop body and a call, used in several index computations, and stored to a field of a file-
  static struct at *each* exit of an if/else (once in a `b` delay slot, once before a `jal`);
  the draft has a local (`t = progbuf[i]`) plus `snd_vm_cur.tone = t;` in both arms, and the
  saved registers of the local and the loop counter come out swapped.
- **Cause:** uopt promotes fields of a file-static struct like static scalars (see "File-static
  globals are promoted"): the source assigned the field and used it directly
  (`snd_vm_cur.tone = progbuf[i]; ... TONE(...) indexed by snd_vm_cur.tone ...`), no local.
  The promoted field gets its own priority, so the loop counter keeps `$s0`; one local fewer
  also moves the frame (SpuVmSeKeyOn then needed a dead `int unused[2]` first).
- **Limit:** our uopt promotes such a field only while nothing reads it after a call in the same
  function; `x.f = e; if (x.f == 0) return; call(); ... = x.f;` gets a store and a reload instead
  (SpuVmKeyOn's vag, still unsolved).
- **Found:** libsnd SpuVmSeKeyOn (2026-11-28; 26 -> 0 with the next two entries).

### Store order with a hoisted load: the first stored field is the one whose load comes first
- as1 fills a load's delay with the *following* independent stores, so ROM `lb t5, ch; sh vab;
  sh base; sh t5` means source order ch, vab, base (not vab, base, ch). Permute the stores
  (720 orders for six; SpuVmSeKeyOn's voice fields f0A, f12, f0C, f0E, f10, f08).
- `x = f(); if ((short)x >= n)` on two lines lets as1 move the store of `x` above the
  sign-extension; the ROM's store after the `sra` is the assignment inside the condition
  (`if ((short)(x = f()) < n)`) or both on one line.

### Named element pointer assigned before a competing variable
- Two values swapped between `$a2`/`$a3` where one is a CSE'd element address
  (`&snd_voices[voice]`, used for two stores) and the other a variable (`vox = voice * 8`):
  a named `VOICE *v = &snd_voices[voice];` assigned *before* `vox` takes the lower register
  as in the ROM (assigned after `vox` it changes nothing). Found: libsnd SpuVmKeyOnNow.
- Store order alone (vab, prog, base instead of vab, base, prog) matched SpuVmVSetUp once
  snd_vm_cur was static; an older NON_MATCHING note had ruled that order out under extern.

### Statement order feeds as1's load hoisting
- Storing x, y, w, h in that order let as1 hoist an `lh` into a load delay slot; x, w, y, h
  left a `nop`. Found: text_31800 vram_alloc_rects.

### Draft-size pass (shell growers, 2026-11-29)
- **A store through a pointer variable kills loads through another pointer; a store to an
  indexed global kills only that global.** With `cs = &mc_card_state[slot]`, every char store
  through `HDR(slot, last)` (an address built on mc_header_buf) made uopt reload `cs->f10`; written
  `mc_card_state[slot].f10` the load survives the stores (one CSE'd address register, as `cs`
  was). Found: mc_load_file_headers_step (447 -> 433; the ROM's 434).
- **`move $v1,$0; sw $v1,G` = the global itself is the variable.** A local `fd` copied into
  `mc_src_fd` stores `$zero`; assigning the call result straight to the global (`mc_src_fd =
  B_open(...); if (mc_src_fd == -1)`) gives the promoted register and the ROM's
  constant-through-the-register stores. Likewise ptr_poll_pad matched once its pad word was
  worked on in `menu_pad` (uopt keeps it in `$a3`, stores it at each exit) instead of a
  `buttons[0]` copy written back.
- **Extra call arguments are often just registers left in place.** `B_write(fd, buf, n, fd)`,
  `SpuMalloc(total, total, vagsz, 0x100)`, `spu_transfer_pending(vab)`: the ROM sets up only the
  real arguments; the others are whatever `$a1`-`$a3` held (a promoted global, a loop bound).
  Check the callee's definition before copying a register into an argument list.
- **Retry loops with the call at the top and the counter test at the bottom** (`jal; li at,-1;
  bne v0,at,ok; ...; addiu s0,1; slti; bnez top`): `top: if (f() == -1) { if (++retry < 10)
  goto top; fail...; return -1; }`. `while (f() == -1)` duplicates the call; `while (1) { if
  (f() != -1) break; ... }` gave it for three of mc_copy_file_step's loops but not the first.
- **A return-0 block between a test and the final return**: `if (g) { ... } else return 0;
  return 0;` (mc_copy_file_step's tail: the slot test's path jumps over the else's block).
- **A strength-reduced search loop with `move $v1,$0` at each exit** (and before the loop) is
  `i = 0; while (1) { if (T[i].id == 0) break; if (id == T[i].id) break; i++; }` followed by a
  second `i = 0;` loop: the dead `i = 0`s survive the strength reduction into the exits.
  Found: ptr_check_hot_buttons (with the `T[i].func == K` compares written on a fresh load:
  constant register first).
- **A register used with no definition in the function** (ptr_check_hot_buttons compares
  `b->func` with `$a3`, `$t0` in the PS one shells): the original compared with a local it never
  assigned. Unsolved: our never-assigned local always gets a stack home (one hoisted `lw` and
  a bigger frame), whatever its type, scope, `register` class or a dead store after the use.
- **uopt ranks short row-address temps above strength-reduced pointers.** notps's
  `shell_sprite_pool[k][j]` everywhere in a k loop gives the ROM's three induction pointers and
  its row recomputation, but rows 3-7 then take the saved registers and rows 1/2 go to the
  stack (the ROM spills rows 3-5); unsolved.

### Draft-size pass, older shells (v1.0J, v1.1J, v2.0, 2026-11-29)
- **A grower 60+ instructions over the ROM is usually a missing #ifdef, not codegen.** Before
  touching registers, disassemble the build's own words file with branch targets: v1.1J/US v2.0's
  obj_init_from_packed_image has no 8x8 test and no run-length branch (163 vs 225 words; now
  matches), v2.0's disc_check_license has no strict licence comparison, v1.0's mc_copy_file_step
  has no retry loops, the v2.x cdp_poll_events has no GetID (0x16) retry, and v1.1J's is the v1.0
  report/scan logic with v2.0's command cases. Draft size then equals the ROM's.
- **Loop stores through `list[i]` vs `G[k][i]` (the same lever as above, in a loop).** The European
  mc_select_entry's 16-entry loop through `list` reloaded the four template-sprite bytes in every
  iteration (each int store kills char loads through any pointer); written to
  `mc_dir_entries[cardi][i]` the loads become loop-invariant and uopt loads them once, in the
  peeled first iteration, as the ROM does (-106 instructions).
- **An empty `else if` that uopt keeps**: v1.1J's error branch has `beq x,0x3A,end; bne x,0x3B,end;
  b end` = `} else if (cdp_cmd_state == 0x3A || cdp_cmd_state == 0x3B) { }` (one load for both
  tests because they share a condition; two separate empty `else if`s reload the global).
- **A global reloaded where uopt would keep it in a register**: v1.0's menu_poll_card_status
  reloads menu_current_screen after an unrelated global store and in the last block; reading it
  through `*(volatile int *)&menu_current_screen` at exactly those two places matches (the other
  reads stay plain: one load serves `== 0 || == 3`).
- **A dead `int unused[2]` first** gave v1.1J/v2.0's obj_init_from_packed_image its 0x40 frame
  (permutation search over the declarations; with no dead local no order fits).

### Other levers that matter
- Dead locals (`int unused[2]`) for frame gaps; declaration order for some slot layouts.
- `static` functions nothing calls are deleted by the optimizer.
- `switch (++x)` with merged `case 0: default:` gives the ROM's compare chain (shell CD player).
- SDK macros (`setXYWH`, `setlen`, `setaddr`, `setSemiTrans`) reproduce libgpu code exactly.

- **Top-tested loop that uopt doesn't rotate** (DTL-H2000 CdAsyncTest: `beqz n` at the top,
  `b` back from the bottom): `for (;;) { if (n == 0) break; ...; n--; i++; }`. `while (n)`,
  `while (n != 0)`, `for (...; n != 0; ...)` and comma forms are all rotated.
- **One constant register for several stores** (DTL-H2000 mon_loop, four globals = 0xA0040000):
  the stored objects must have the same type; a pointer global among ints gets its own `lui`.
  Separate statements or a chain both work once the types agree.
- **Store hoisted out of a loop, base in a register** (DTL-H2000 cmd_load, `*p = 0` with p
  never advanced, sic): the pointer is a local (`p = (char *)exec.b_addr;` before the loop);
  `*(char *)exec.b_addr = 0` in the loop reloads the field and keeps the store inside.
- **Common code after an if/else duplicated into both arms** (DTL-H2000 cmd_readfile: the same
  `lw` in each arm, one in a delay slot): write it once after the if/else.
- **BCD/`n *= 10` through as1's `mul` macro** (cd_toc_gettn, solved 2026-11-30): the track
  number lives in the global itself (`cd_cur_track = (c >> 4) * 10; cd_cur_track += c & 0xF;`),
  not in locals.

### Source forms from the POPS BIOS (2026-11-30)
shoui520's decompilation of the PSP's PS1 BIOS (POPS; github.com/shoui520/psp2, offered in issue
#4) builds its ROM code with the same cc 2.11, and its C gave nine of our ROM functions in every
build: atoi, card_mount, card_check_chain, dev_card_open, dev_card_undelete, qsort_sub,
heap_resize, cd_toc_gettn, cd_toc_gettd. What they teach:
- **Frame 8 bytes off with everything else right: a dead scalar local.** atoi declares
  `unsigned int limit;` (after its other locals) and never uses it; card_mount has `int unused2;`
  before its array. Without them the frame is 8 smaller and the save slots shift. Our earlier
  dead *arrays* and 720-order permutations missed it because the local's type and position both
  matter (one or two dead ints don't fix duart_set_baud).
- **Index the global at every use** instead of an entry pointer (`card_dir[port][i].attr`), for
  the card driver's directory walks.
- **A parameter copy used in some places only** (`int pivot = hi;` in the compares) settles a
  callee-saved register order.
- **The global itself as the working variable** (`cd_cur_track` built in place from BCD) gives
  as1's in-place `mul` macro.
- **Write the overflow test inline in the loop condition** (`val > (unsigned)-1 / base ||
  (unsigned)-1 - val < digit`, empty body) instead of hoisting a cutoff.

### Second pass with the POPS forms (2026-11-30)
- **Skip test at the top of a loop body: `if (x == NONE) continue;`** (DTL-H2000 install_bps,
  remove_bps). Wrapping the body in `if (bp->type != BP_NONE) { ... }` hoists the constant and
  the loop end in the other order: the ROM's table end and constant register were swapped
  ($a0/$a1, $a3/$t0) and nothing else. `if (bp->type == BP_NONE) continue;` followed by the
  body gives the ROM's order (an empty-then `if (bp->type == BP_NONE) ; else if (...)` does
  too). Nested ifs, `&&`, switch, do-while, end-pointer locals and index loops do not.
- **Index the global at every use, two more:** spu_mem_dump (`spu_malloc_tbl[i].addr` in the
  printf and the end test, no BLK pointer; the ROM's "element pointer through a `$v0` temp" was
  our pointer variable) and bp_cmd (`bptable[i]` in the listing loop: the `bp` pointer local
  cost the unused uopt home ahead of `$s0`/`$s3`, so the save slots sat a word low).
- **A hoisted constant shared by only some of its uses: give the others another type.**
  ptr_init_cursor_sprites: the ROM keeps 1 in a saved register only for the `flag = 1` store;
  the extra shade argument and the `menu_current_screen != 1` test load their own 1. uopt
  shares a constant only between uses of the same type: a prototype with an `unsigned char`
  parameter for the argument, and `!= 1U`, separate them (`(unsigned)screen != 1` too; making
  the extern `unsigned` breaks another function).
- **Frame bigger below the saved registers** (probes, cc2.11 -O2): the area under the saved
  registers is 20 bytes plus 4 per caller-saved value uopt homes across a call (a parameter
  homed in the caller's area counts; homes of shrink-wrapped callee-saved registers don't),
  before the 8-byte rounding: `f(x){g(x);}` 24, `f(x){g(x);g(x+1);}` 32, two or three
  parameters homed 32/40, `y = gg;` spilled plus `x` 40, two locals plus `x` 48. Dead calls
  (`if (0) f6(1,2,3,4,5,6)`), unprototyped or varargs callees and dead K&R parameters add
  nothing; a struct argument does. Refined 2026-12-14 by editing uopt's output and running ugen
  on it: what ugen counts is the distinct memory locations uopt marks with a `VREG` line (a
  variable or parameter read or written in memory; type and size don't matter, a byte counts).
  A value uopt only saves around a call with `RSTR`/`RLOD` is not counted unless the location
  also has a `VREG`, and dead locals make none. uopt writes the `VREG` when a variable is
  stored to or loaded from its home by a real `STR`/`LOD`: a variable defined from a call
  result or from an expression the call can change is stored at its definition (`STR` +
  `VREG`, later `RLOD`; cdp_set_display_digit's `b`, ptr_hit_test_buttons's `spr`), where a
  pointer to `table[param]` is merged with the CSE'd address and only `RSTR`-saved.
  duart_set_baud's ROM frame needs three such locations and its code shows two (`ch`, mr2):
  the third must be the saved `&duart_baud[ch]`, and turning its `RSTR` into `VREG` + `STR` in
  the u-code gives the ROM exactly, but no C form found makes uopt do that (the function's
  note lists what was tried).
- **POPS forms that changed nothing here:** the POPS tty_set_baud (duart_tty.c) gives our
  duart_set_baud's code exactly (block-scoped `volatile int` delays from a DELAY macro, `code |=
  code << 4`, the baud table indexed at both uses) but the same 8-byte-small frame; `static`
  and `void`/`int` parameter variants don't move it. POPS uses dead `int pad;` locals in
  dev_tty_open/dev_tty_ioctl as we do.

## Patterns that don't matter
Identifier names (local, global, function), commutative operand order, `register`,
K&R vs ANSI definitions, per-file flags (all alternatives are worse). Usually but not always:
declaration order (it moves stack slots), compound vs expanded assignment (`x -= e` scheduled
differently from `x = x - e` in cdp_add_track_to_program_time).

## Unsolved
- **libcd cd_wait_response/56FAC status spill at 0x1C (ours 0x18), frame 0x28:** card spill-slot,
  ~900 compiles. Three live locals always put the spill in the bottom slot; 0x1C only comes with
  a 4th slot (frame 0x30) or with two locals plus a temp (`return *REG` directly, but then the
  load moves after the compare). Frame ~ align8(0x18 + 4 * (declared locals + ?:/switch/
  return-of-load temps)). Files: build/cards/work-spill-slot/.
- **Callee-saved register swaps** (libsnd SpuVmSeKeyOff $s2/$s3 solved 2026-12-14, see the register-rotation fixes above; _spu_write $s4/$s0, and
  others; install_bps/remove_bps solved 2026-11-30 by `if (type == NONE) continue;`; 2026-11-30
  also tried on SpuVmSeKeyOff without effect: continue/empty-then/nested forms of the match test,
  n types x assignment orders x declaration orders (148), guard on the static with the loop on
  n and the reverse, dead ints; on _spu_write: dead scalars instead of the array (5 ints give
  the same 2 edits), `len -= chunk` placement, chunk forms, a copy of len or src, `register`; qsort_sub $s5/$s6 solved 2026-11-30 by a copy of a parameter, `int pivot = hi;`, used
  in the comparisons while `hi` is used elsewhere: the copy shifts the use weights without code.
  `register` on its locals makes no difference): card sreg-swap (~60 variants). The allocator seems to rank saved-register
  candidates by use weight relative to live-range length: i, count, then the table base (range
  starts after the guard), then n (its load is hoisted above the guard). The ROM's order needs n
  to gain weight without emitting code (three real extra uses reproduce it, with extra stores).
  It was a source form (nested ifs on the static, above), and cdp_poll_events's delay slot
  was too (an empty `if`, below), so neither is evidence that the ROM's compiler build differs
  from ours. Files: build/cards/work-sreg-swap/. _spu_write (2026-11-28): the ROM copies
  len to $s4 between the two status `andi`s and src to $s0 after the second. `if (len == 0);`
  before the status load leaves src first; swapping the K&R parameter declarations stays at 2 edits.
- (Solved 2026-11-30 from the POPS sources: `int size`, no running `total` copy, `*hdr` read at
  every use, plain `break`s instead of the gotos; the notes below are what was tried before.)
  **heap_resize: the same header word loaded twice, and two `-4` masks not shared** (card
  two-loads, best 64 -> 25, not applied). uopt value-numbers loads by address *and type*, and
  shares a constant between ANDs of the same type: reading the entry header as
  `((int *)ptr)[-1]` keeps the two loads apart, and masking `(long)total & ~3` keeps the second
  `-4` from sharing the hoisted constant. The first might be a header-access macro in the
  original; the second matches the existing `((long *)p)[1]` signed-header access. Both applied
  (owner decision, 2026-11-27).
  The remaining 25 are an `$a3`/`$t0` swap. Files: build/cards/work-two-loads/m2.c.
- (Solved 2026-11-30: `spu_malloc_tbl[i]` at every use, no BLK pointer; see "Second pass with
  the POPS forms". The notes below are what was tried before.)
  **Element pointer through a `$v0` temp instead of straight into `$s0`** (text_3e050
  spu_mem_dump, `b = spu_malloc_tbl + i` in a do/while): uopt makes the address an available
  expression in a temp. Only `i++` between the assignment and the test removes it (but moves
  the increment to the wrong block). `extern` on the table: no change; `BLK *volatile`: 9 -> 6
  differing but breaks another function. ~30 loop/expression forms tried (card nm-56de4).
- **CSE'd value allocated to `$v0`/an argument register where ours picks a `$t`:** function-
  table pointer gpu_funcs (libgpu ClearImage family), GP0/count registers, colour pointers.
  Instruction order, frame and branches otherwise identical. Candidate for a pattern card.
- (Solved 2026-11-30) **In-place `$at` multiply on a local without the post-shift mask**
  (cd_toc_gettn): the variable is the global itself, not a local (see "Other levers that
  matter" above).
- **Divide order:** 2.11 hoists `mflo` above the checks only in some contexts; checks-first is
  produced by both 2.10 and 2.11, so it is not a compiler fingerprint.
- (Solved 2026-11-28) **"Temporaries area 8 bytes bigger"** (DTL-H2000 CdromIoIrqFunc1, cmd_dir):
  both were declaration order: the local sitting 8 bytes high was declared too early (cmd_dir's
  `path` goes last; CdromIoIrqFunc1's `volatile int i` after `st` and `irq`).

- **Spill home in the variable's own slot vs a fresh word below the block (cd_wait_response, solved
  2026-11-29):** a value spilled across a call lands one word low: the ROM spills it at the
  variable's own ccom slot, ours four bytes lower at the same frame size. uopt allocates the
  spill home (`RSTR/RLOD J M lvl off 4 id`) below ccom's locals block (`DEF M` grows by 4) —
  *unless* ccom's u-code contains one more read of the spilled variable's M slot, in which case
  the home is that own slot. The extra read: a dead reassignment of *another* local from it
  (`status = raw & 7; raw = status;` — uopt eliminates the copy, but the home stays). Registers,
  instructions and frame are then the ROM's. Found: shell libcd cd_wait_response/cd_wait_response2
  (2/29 each -> 0; the phase pipeline also runs standalone: `ccom2.11 -Xsigned -EL -Xg0 -O2 -XSsym.T
  in out`, `uopt2.11 -G 0 -EL -g0 -O2 in out -t sym.T -t sym2.T`, `ugen2.11 -G 0 -EL -g0 -O2 in -l
  out.s -t sym.T`, and `btou2.11` prints any u-code as text).
- **Unused uopt homes (duart_set_baud open; atoi and card_mount solved 2026-11-30 by dead
  locals, see "Frame 8 bytes off"; bp_cmd solved 2026-11-30 by indexing `bptable[i]`, no `bp`
  pointer local; duart_set_baud is now the POPS form with every slot right relative to the frame
  top and the frame 8 small, see "Second pass with the POPS forms"):** with `cc2.11 -K` the x.O
  u-code shows uopt's `DEF M` and every `RSTR/RLOD` home. Each shrink-wrapped callee-saved
  register gets a home (the `REGS 0 1 <reg>` lines are the shrink-wrapped ones, `REGS 0 2` the
  prologue-saved), but some *prologue-saved* registers get a home too, which is then never used
  and still costs a frame word. atoi: homes for $s0..$s4 where only $s1/$s3/$s4 are used (the ROM
  has exactly those three: frame 8 smaller); bp_cmd: one unused home ahead of $s0/$s3; card_mount:
  three unused homes ahead of the &dir[i] spill (-104 vs the ROM's -96). An unreferenced extra
  local changes which registers get these homes without changing the code (atoi `int c;` drops
  $s2's, bp_cmd `int unused;` drops its one: every slot then matches, but the frame is 8 too big),
  so the choice depends on the frame layout, not on the instructions. Declaration permutations,
  block scoping and dead locals did not find the ROM's set at the ROM's frame size.
  duart_set_baud, once the shift is its own statement before the `duart_regs` load, the baud-code
  call is stored before the `< 0` test, and the drain counts in `code`, has the same gap inside a
  matching 0x58 frame (`int unused[2]`): ra at 0x1C vs 0x24, $s0 at 0x20 vs 0x2C, the baud spill
  at 0x24 vs 0x30. `unused[1]` scores the same; `unused[3]` grows the frame to 0x60.
- **card_check_chain (solved 2026-11-30: `card_dir[port][i]` at every use; before that,
  2026-11-28):** all 720 declaration orders of dir/e/want/blocks/k/first stay
  4/31. Folding `first` into `next` is 12/44. The 4 edits are delay-slot copies on the failure
  path (`return 0` in the bnez slot, blocks copied into k before the attr stores, the 0xFFFF
  store in the blez slot). Hoisting `k = blocks` does not move them.
- **dev_card_undelete (solved 2026-11-30, as card_check_chain; before that, 2026-11-28):** locals for 0xA1/0xFFFF/0x52 grow the frame from 0x90 to
  0x98 and do not put n in $a3. Joining the tail test onto card_flush_dir turns the 2 delay-slot
  edits into 4.
- **cdfs_read_pvd (solved 2026-12-14):** the four header words are one **file-static struct**
  (`cd_vol`, the start of cdfs.c's .bss), which is what the ROM's one `lui $at` for the adjacent
  root-LBA and disk-ID stores says ("One `lui` shared by several stores"); the earlier "each sw
  has its own lui" reading missed that pair. With the struct static, the POPS statement order
  (size, path-table LBA through a `volatile long *`, root LBA built in the field, disk ID) is the
  ROM's code in every build: the volatile read keeps the path-table LBA in `$v1` (stored, then
  copied to `$a1` in the call's delay slot), and the field built in place is the `$v0`. The same
  forms on extern scalars or an extern/common struct stay at 9+ edits. The notes below are what
  was tried before. (2026-11-28) The four header words are separate globals. One-lining the
  root-LBA block and reordering the buf loads stays at 20-25 edits. The ROM interleaves those
  loads with the shifts and passes the LBA in the CdReadSector delay slot. (2026-11-30: reading
  the path-table LBA second, through a `volatile long *`, as the POPS sources do, gives 17; their
  header words are a struct, which is bigger here.) 2026-11-30: all 24 orders of the four header statements x root
  LBA in the global or a local x path-table LBA plain/local/volatile (144) stay at 9+ edits; the
  root LBA built in a local gives the ROM's load order but temps, built in the global gives the
  ROM's in-place `$v0` but the wrong order.
- **libmcrd _mcrd_exist_step (2026-11-28):** `volatile` on `mcrd_known` reloads it but the
  function grows (123 to 125 words, 5/37 to 9/33). The single `|=` sites in MemCardCreateFile,
  MemCardDeleteFile, MemCardFormat and MemCardGetDirentry each gain 4 real diffs, and
  _mcrd_test_hw, which does not use the flag, shrinks by 2 words.
- **libmcrd _mcrd_result (2026-11-28):** one epilogue, `addu $v0, $v1`. The default branch
  (r >= 5) lands on the last case's `b`, so that case's delay slot `ori $v1, $a0, 0x8000` runs.
  A declared result, `register` included, is spilled (frame 0x8). Returning from each case is
  five `jr` with the value in $v0. Reusing the argument shares the epilogue but keeps the value
  in $a0, and the default branch lands on the epilogue.
- **libmcrd _mcrd_readfile_step / _mcrd_writefile_step (2026-11-28):** the ROM stores the result
  before loading the file handle and leaves a nop in B_close's delay slot. Ours puts the store
  in that slot and is one word shorter. Joining the store onto the close, splitting the call,
  and a volatile load of mcrd_fd stay at 2/15 or get worse.

## Data layout: first declaration order
A file's `.data` follows the order in which each name is **first declared**, extern declarations
included, not the order of the definitions. A definition of a name that an earlier `extern`
already declared takes that extern's place; an unreferenced filler defined later lands at the
end. So data definitions go where the names are first declared (replace the `extern` lines).
Initialised `short` globals take a word each (`.word`), and every item is word-aligned.

### File-static globals are promoted to registers (v4.0J)
- **Symptom:** a global reloaded into the *same* s-register after every call (`lui $s0;
  lh $s0, %lo(x)($s0)` again and again), or a few pointer globals all loaded up front into
  $v0/$v1/$a0 and kept, where an `extern`/global version reloads at each use (or not at all).
- **Cause:** uopt register-promotes `static` file-scope variables (it can see every use): the
  value lives in a register within the function, reloaded after calls and stored back before
  them and at the exits (a store `x = i` at the end can appear as `x ^= 1` on the promoted copy).
  Globals and externs aren't promoted. `volatile` stops it.
- **Found:** framequeue.c (v4.0J): gfx_queue_index and the SPU/DMA register pointers as statics
  matched gfx_send_queued_frame and gfx_capture_spu at once; libmcrd's step statics.
- Pairs of statics sharing one `lui` (cmd/result, done/chan): each pair is one 8-byte struct
  (see "lui per pair" above); the 8-alignment explains the gaps between them in .bss.

## A global used as the loop counter
`g = 0; while (busy) { if (++g >= LIMIT) { ...; break; } }` with `g` a file-scope variable: uopt
promotes `g` to a register for the loop and stores it on every exit (`sw $v0`, the register, even
where it is known to be 0), and rotates the loop. Counting in a local and assigning the global on
each exit gives `sw $zero` instead. libspu's poll loops are written so (_spu_init, spu_write_block).

### `#include` of a .c file schedules differently: the included text is one source line
ccom gives every statement of an included file the line of the `#include` (`.loc 2 3` for all of
it), so as1, which doesn't schedule across `.loc` lines, schedules the whole included text as one
line: stores and loads move across statements. A function that matches in its own file stops
matching when the file is `#include`d into another (seen with ring.c's gen_noise_image in the PS
one's bgimage.c). An object that combines functions of two files needs their text in the file.

### Odd conditions the scope code needed (v4.x scope.c)
- `slt; andi 0xFF; beqz` loop test: `(u_char)(i < n)`; `lw; andi 0xFF; slt`: `i < (n & 0xFF)`.
- A constant CSE'd into a register between `pad == 1` and `mode != 1`: an `unsigned` pad keeps
  them apart (constants of different types are separate expressions to uopt).
- `s += a, s += b;` adds in two steps where `s += a + b` adds a + b first.
- `x >= sizeof(t) / sizeof(t[0])` for an unsigned compare (`sltiu`) of an int.
- An early `return` for `if (r != 0 && r != 3) return r;` where a switch or `if (r == 0 || r ==
  3)` lays the blocks out differently.


### Levers from the PS one shells' main .. pointer
- `sll 16; sra 16` on a value stored to two shorts: a chained assignment `a = b = expr;` (the
  assignment's value is a short); a short local or a cast gets folded away.
- `x ? h : h` is folded to `h` by uopt; `x ? h * 1 : h` keeps the branch with two identical arms
  (the PS one's PAL_H/PAL_Y).
- A constant shared between a struct field store and a global char array store (`sb` of the
  same `li`): both unsigned char (a plain `char` array under -signed makes 0x96 another constant).
- Separate `setRGBn` statements per line where the stores of a one-line macro come out reversed.
- A declared but dead local (`ret`, `idx`) costs a frame slot and moves the saved registers or a
  struct: drop it when the ROM's layout is 4 bytes tighter (menu_build_buttons in v4.1,
  cdp_update_time_display in the PS one).

## Shell graphics and pointer pass (2026-11-30)

- **Reuse a live-range slot after its value is dead.** In `bmp_median9`, the first value from
  row A drops out after the initial exchanges. Loading each row C value into that same local
  recovers all 86 register differences without changing the 110-word exchange network.
- **Name just the colour components the ROM keeps in variable registers.** In
  `ring_make_slice`, the green and blue byte reads go through two reusable `int` locals.
  This puts the colour pointers in `$a1/$a2` and the green and blue values in `$v0/$v1`.
  Replacing the old two-word dead array with one dead scalar then puts the second angle's
  spill at `sp+0x40` in the original 0x68-byte frame.
- **Step to the block length before reading a TIM palette.** `tim_parse_header` advances
  `p` to the palette length word and computes `q = p + (p[0] >> 2)` before the rectangle
  stores. The compiler schedules the address arithmetic among those stores and allocates
  `q` to `$v0`. Saving the unshifted length in a separate local kept `q` in `$v1`.
- **One comma expression and source line per vertex colour.** In
  `bg_draw_random_gradient_quads`, four separate RGB macro invocations give the 360-byte
  frame and the ROM's interleaved colour loads and coordinate stores. Joining the four
  invocations to the XY macro kept the opcode sequence but left eight register differences.
- **Separate loop rejection tests can alter register allocation.** In
  `ptr_hit_test_buttons`, three `continue` guards replace one compound test and reduce
  the register differences from 60 to 24. The six opcode edits remain, including the
  draft's two handler address loads. In `notps_build_text_sprites`, an early
  `continue` after drawing the default label improves the later shells' branch layout.
- **A right save layout can coexist with a large frame.** In `obj_duplicate_group`,
  a dead scalar between the loop index and slot moves the shrink-wrapped saves into
  place while growing the frame by eight bytes. Reading both coordinates into locals
  also reproduced the loop-tail opcode order, with a larger frame and more slot differences.

## Shell library matching pass (2026-11-30)

- **Keep a reused calculation in a local.** In `gte_matrix_orthonormalize`, the
  same cofactor goes into two array entries with other calculations in between.
  Computing it into `cof03` keeps it in the ROM's register through the intervening
  stores. Declaring the last adjusted matrix element as `short` makes the load,
  subtraction and narrowing stay in one register. With the two loop counters
  between the cofactor array and the vectors, the six vector stack slots also
  match. The function went from 0 edits and 71 register differences to a match
  in every shell.
- **Copy an input pointer after the first hardware read.** In `_spu_write`, keep
  the input as `data` and assign the walking `src` local after the status read.
  The entry copy of `len` then lands between the two masks and the copy of
  `data` follows. The live pointer takes the place of one unused stack word,
  keeping the frame and save slots. The function matches in every shell.
- **A packet length bitfield has its own read-modify-write sequence.** In
  `SetDrawEnv`, `((P_TAG *)dr)->len = (unsigned char)len - 1` produces the
  mask, subtract and XOR sequence at the end. Setting the high byte with
  `setlen` uses a word AND/OR. The draw-area call order and bitfield reduce the
  instruction edits substantially. The frame and packet-base register still differ.
- **Explicit sign extension can keep shifts that a cast loses.** In
  `RotMatrixX/Y/Z`, `(int)((unsigned int)x << 16) >> 16` retains the shift
  pair before a halfword store. A cast to `short` is removed there. This gets the
  ROM's instruction count, with different expression temporary allocation.
- **Give a repeatedly updated value a named unsigned local.** In
  `SpuSetReverbModeParam`, loading the flags and masking, shifting and
  incrementing `shift` in separate statements keeps the computation in one
  register. This reproduces the `$v1` save and reload across the ioctl calls.
  The spill slot and the order of the depth clears around the preset load still
  differ.

## CD, memory card and boot pass (2026-11-30)

- A dead self-assignment can keep a discarded volatile read in a result register. In DTL-H2000
  `boot_main`, `dip = DIP_SWITCH; dip = dip;` emits the ROM's lone `lbu $v0` in each arm.
  The standalone volatile read and a dead assignment by itself both emit `lbu $zero`.
- The field read immediately after a signed division affects the scheduling of unrelated
  stores. In `menu_setup_screen`, writing `t.h = r->d;` immediately after the assignment of
  `t.g` puts the palette and page stores after the division branch. Putting `i` above
  `spr`, and `r` between `spr` and `t`, gives the US and early v4.x stack layout.
  In v2.1J and v3.0J, indexing `menu_screens[n]` at each use gives the frame 8 bytes
  smaller. The screen address comparison is written with the constant address first
  for those variants. The v1.1J items have a 0x34-byte stride.
- An indexed byte copy can retain the counter's initialization after strength reduction.
  The license text loop in `disc_check_license` starts with `i = 0` in $s2 and walks
  both arrays in pointer registers. A named newline byte and two separate break tests give
  the ROM's first compare operands. Rearranging the locals restores the two status-buffer
  offsets. Only the fallback region byte's register differs in SCPH-5501.
- In `disc_read_sector`, a top-tested event loop with explicit `break` and a separate
  `one` local preserves the shared comparison constant. A guarded do/while with the retry
  decrement first keeps the initial retry count in a saved register. Setting `ret = mode`
  before breaking lets the successful read use the common return path.
- Compute an index before a guard and its pointer inside the guard when the ROM splits
  them that way. In `mc_create_icon_sprites` that split gives the ROM's saved registers.
  Initializing the constant packet fields before `menu.a` and `menu.b` also brings the
  prologue into order. The remaining differences are one save's scheduling and a 16-byte
  frame excess.
- Deferring the shuffle endpoint copies until the random-number loop finishes drops their
  spills across calls. A copy of the filename parameter used only by the first concatenation
  in `mc_copy_file_step` improves the frame and register offsets. The retry loops still differ.

## Matrix rotation and disc-check pass (2026-11-30)

- In `RotMatrixX/Y/Z`, calculate the three differences into `short` locals,
  then write the three sums directly to the matrix before copying the
  differences back. Reading each input from the matrix at each use lets
  uopt keep the six inputs in registers. The three live results account for
  both the in-place subtractions and the sign-extension shifts before the
  halfword stores.
- In `disc_check_license`, copy all four GetID bytes into the global region
  string, terminate it, then test its first byte and replace zero with a
  space. This keeps both the first byte and its fallback in `$v0`.
- Read the symbolic instructions in the words file when the comparison shows
  a register with no definition. The second handler test in
  `ptr_check_hot_buttons` gets its address from `la $7, cdp_exit_to_main_menu`.
  The status tool skips `la`, which expands into two words here. Comparing
  the function pointers directly removes the uninitialized local and its
  stack load.
- In `disc_poll_status`, compare both event results directly with 1. Naming
  the constant and assigning it after the GetID poll changes the *preceding*
  loop's entry branch. The literal gives the ROM's branch through the
  second jump on an immediately successful GetID.
- The sound scope recording is part of the shared menu work area. In every
  v4.x symbol map the events start 0xAAA4 bytes after the B sprite list.
  Indexing the event member of that aggregate makes the checksum loop walk
  from the list base plus 0x8000, using offsets starting at 0x2AA4. The
  standalone event array gave the same opcodes with different addresses.
- Recover switch case values from the jump table as well as the branch labels.
  In `_mcrd_result` the four explicit cases, in source order, are 0, 2, 4, 1.
  Case 3 and out-of-range inputs both take the default and set bit 15. With
  every path assigning the result, the compiler returns it in a register.

## Shell pass from pull request 7 (2026-12-15)

- **A loop bound re-read at every test, compared unsigned.** `cdp_shuffle_tracks` matched in
  every shell once the track count stopped being a local: both inner loops test
  `(unsigned int)i < (unsigned int)(cdp_last_track - cdp_first_track + 1)`, and every later
  loop reads `cdp_first_track`/`cdp_last_track` directly instead of `lo`/`hi` copies. The
  count local was what held `$s1` for the whole function. `i` is reused as the counter of
  every loop, `best = 0` sits in the inner `for` initialiser, and the locals are declared
  `i, j, best, rnd[100], out[100]` (plus a dead `int unused[2]` before v4.1) for the frame.
  `A_2F()` takes no argument.
- **An inner `switch` fixes the layout of an outer case's blocks.** `_mcrd_accept_step`
  (v4.x) tested `mcrd_now.result` with two `if`s inside `case 10`; the ROM's block order and
  the register of the step pointer came from `switch (mcrd_now.result) { case 3: ...; case 0:
  ...; default: return 1; }`, cases in that source order.
- **Source order of `switch` cases is the layout order.** v1.0's `cdp_cycle_time_display`
  has `case 0: default:` written last, after cases 1 and 2; written first, the same code is
  laid out in another order and comes out 12 bytes short.
- **A value computed before the waits takes the earlier register.** In v1.x `_dws` and `_drs`
  the word count's remainder (`n = cnt % 16;`) is assigned right after `cnt`, before the GPU
  status loops, not where it is first used. The two clamps are one comma expression.
- **No `return` on one path.** v1.x `cdp_recheck_disc` returns `r` inside the `if` and falls
  off the end otherwise; a single `return r;` after the block homes `r` on the stack and
  makes the frame 8 bytes bigger. (v1.1's copy also needed its lid test corrected to
  `cdp_lid_open != 0 || cdp_disc_unidentified != 0`.)
- **A global reloaded at each test in one function only: a cast at the use.** v1.0's
  `cdp_handle_pad_buttons` reads `*(volatile int *)&cdp_play_state` at its three tests.
  Declaring the variable `volatile` for the file makes the shell too big to link (its other
  24 uses must stay in registers); a block-scope `extern volatile` is a "redeclaration"
  error in ccom; a local `volatile int *` also comes out too big.
- **Several stores as one comma expression** change scheduling and temporaries where separate
  statements with locals did not: `menu_add_line` (v1.0, the count in `$t3`) and v2.0's
  `obj_flip_sprite_horizontal` (eight byte stores, no locals) both matched that way. The
  same form on `ptr_update_press_anim_and_draw` does not match (see its note).
- **Size locals named before the bounds test.** `ptr_hit_test_buttons` matched outside the
  European v2.0-v3.0 shells with `w = obj_table[i].w; h = obj_table[i].h;` read once,
  locals declared `id, type, i, w, bx, h, by, spr`, and the cursor sprite indexed at each use
  instead of through a pointer. The US v2.0 loop stops at 0x50 entries, not 0x60.
- **A frame fixed by declaration scope under `#ifdef`.** v4.1's `cdp_update_time_display`
  declares `int idx;` before the time struct and drops the struct's `f8`; the other shells
  keep the old order.

## libspu allocator pass (2026-12-15)

`SpuMalloc` matched in every shell from a draft that already had every instruction right and
67 register differences. What moved it, in order:

- **Loads in `$t6`/`$t7` where the draft has `$v0`/`$a0`: the values are not variables.** uopt
  hands out `$v0`-`$t5` (then the saved registers); `$t6`-`$t9` belong to ugen's expression
  temporaries. The ROM's split block loads the two words of the next entry into `$t7` and
  `$t6`, so they were never locals: the source copies them directly,
  `tbl[next + 1].addr = tbl[next].addr; tbl[next + 1].size = tbl[next].size;`, and then
  writes `tbl[next]`. The compiler still emits both loads first and the second copy's store
  last, which is why the draft with `end_addr`/`rest` locals had the right instruction order.
- **A value in a variable register that is computed in a different register from its
  operand: a local whose right-hand side is a memory expression.** The ROM has the block size
  in `$a2` and `size - request` in `$v0`. With an `avail` local, `left = avail - size` is
  forwarded into a temporary and `avail = avail - size` reuses `$a0`. Reading the table at
  both uses (`if (size < tbl[idx].size ...)`, `left = tbl[idx].size - size;`) makes the size a
  common subexpression that the following stores kill, so `left` has to be kept in a
  register. `left` is assigned before `new_addr`.
- **Signedness of a local that is only subtracted and shifted.** The last 24 differences were
  `$a2`/`$a3` swapped between (the shift count, `spu_malloc_next`) and (the 0x40000000
  constant, the block size). `unsigned long reserve` instead of `long` swaps them; nothing
  else of a dozen forms did.
- **Colouring is not a simple usage ranking.** Changing only the split block moved registers
  in the first twenty instructions of the function. Small changes to the number of register
  candidates reorder everything, so fix the candidates (variables against expressions) first
  and tune declarations and types last.
- **Removing locals shrinks the frame.** The two locals that went away are replaced by a dead
  `int unused[2]` in the same position.

`SpuMallocWithStartAddr` (still open, 2 edits / 36 register differences):

- **`while (1)` and `for (;;)` are different loops to uopt.** With the table indexed as
  `spu_malloc_tbl[i]`, `while (1)` gives the ROM's `$v0`/`$v1` for the entry pointer and the
  block address; `for (;;)` and `do ... while (1)` give them swapped.
- **ugen's temporary numbers show evaluation order.** The ROM's first-block branch has
  0x80001000 in `$t6`, `start - 0x1000` in `$t5` and `end | BLK_END` in `$t8`; ours had the OR
  in `$t6`. Writing the stores as `tbl[1]`, `tbl[0]`, `tbl[2]` gives the ROM's numbering, though
  the `tbl[2].addr` store is still emitted before the `tbl[0]` stores.
- Open: `start` in `$a1` against the masked block address (see the function's note).

## Volatile-at-the-use pass (2026-12-16)

Six functions matched from one idea, plus a closer draft of a seventh.

- **A cast changes one function where the declaration would change the file.** A variable
  that one function re-reads at every use and the rest keep in a register takes
  `*(volatile T *)&var` at the reads in that function. The reverse also occurs: a field of a
  volatile struct that one function reads once takes `*(T *)&s.field`. `_mcrd_exist_step`
  needed both at once (`mcrd_known` re-read, `mcrd_ctl.chan` read once per case), and the
  assignment `mcrd_exist_status = 4` before the `|=` it guards.
- **One cast can be enough, and it need not sit where the difference shows.** uopt keeps a
  global in a register across a whole function once enough plain reads of it line up.
  `cdp_poll_events` (v4.x) kept `cdp_cmd_state` in `$a0` from the first switch on (123 edits);
  a volatile cast on the `== 0x33` read just before the v4.x scanning test matches all five
  v4.x shells and leaves the others unchanged. `menu_poll_card_status` (SCPH-5903) is the same
  with `menu_current_screen` at the last check. Try each read in turn: several positions can
  score zero, and positions upstream of them do not.
- **as1 moves a plain load down a block to fill a later load-delay slot; it does not move a
  volatile one.** ROM symptom: a load at the top of a block and an unfilled `nop` after a later
  load, where ours has the first load sitting in that `nop`. `cc -S` shows the compiler's own
  order. `_mcrd_vsync`: `func = (long (*)())*(volatile long *)&mcrd_callback;`. ccom drops
  `volatile` on a function-pointer type (typedef, cast or declaration), so the cast goes
  through `long`. The struct read back for the call (`mcrd_last`) is volatile as well.
- **The same for a `jal` delay slot.** ROM `sw result; lw $a0, fd; jal close; nop` against ours
  with the store in the delay slot: the argument's load is volatile
  (`B_close(*(volatile long *)&mcrd_fd)`), so the store cannot pass it. Taking the address
  makes every other read of the variable a reload, so `(mcrd_fd = B_open(...)) < 0` became a
  local tested after the store. `_mcrd_readfile_step`, `_mcrd_writefile_step`.
- **A store and immediate reload at the bottom of the frame may be uopt's own spill, not a
  variable.** `spu_mem_carve`: thirteen values are live in one block, uopt has twelve
  registers, and the loser is the common subexpression `sz - gap`, stored at `0($sp)` and
  read back in the next instruction. A `volatile` local reproduces the traffic but, unlike the
  spill, kills reuse of an earlier load through a pointer; an ordinary local for it gets a
  register and something else is spilled. With no local the frame is also right: here the
  frame is the declared locals plus 24 bytes, and the spill slot is below them.
- **A dead `addiu reg, reg, 8` after a counter's increment is strength reduction.** It is
  uopt stepping its own `&tbl[next]` when `next++` is written, and it appears only when the
  table is indexed with the global at each use; pointer locals do not produce it.
- **`x = *p; ...; *p = x & M` with a register copy of `x` right after the load** is the
  load's value shared between a local and a later re-read of `*p` (`tbl[idx].addr &= M`),
  not two locals.
- **Open in `spu_mem_carve`:** with all of the above the draft has every instruction and the
  frame, and differs only in which register uopt gives five values (table/address word,
  base/reserve, gap/flag, the promoted `spu_malloc_next`). Declaration order, `register`,
  the if/else shapes and locals for the entry pointer, table or flag do not move them.
- **Deleting a words file alone does not rebuild the object.** The next configure drops the
  file from the object's inputs, which does not make the object dirty, so the build still
  reports OK from the old spliced object (seen once, with ten files removed and the source
  untouched). Change or touch the source before trusting the verdict.

## Loop and type forms from `mc_build_card_labels` (2026-12-16)

Found while closing in on `mc_build_card_labels` (60 edits to 33; still spliced), so each is
confirmed in the compiler's output but not yet by a full match.

- **A `for` loop keeps the guard the ROM has.** `for (i = 0; i < n - 1; i++)` enters with
  `addiu t,n,-1; blez t`. Writing the guard by hand (`if (n - 1 > 0) do { } while`) lets the
  compiler fold it to `slti at,n,2`.
- **Array indexing makes the walking pointer; a shift does not.** `((T (*)[15])buf)[card][i].title`
  used three times becomes one pointer that steps by `sizeof(T)`. The same address written as
  `buf + card * 0x1E00 + (i << 9) + 4` is rebuilt from `i` at each use. Multiplications by the loop
  counter are strength-reduced; shifts are left alone.
- **An unsigned local holds a product apart from the sum it feeds.** With `int i`,
  `unsigned y = i * 16; a = f08 + y; b = f0C + y;` gives one running counter for `i * 16` and a
  register copy into `y`. With `int y`, or the product written inside the sums, the compiler makes a
  running counter for each sum (six in this function, where the ROM has three).
- **A pointer-typed constant is not shared with the same integer constant.** `(char *)0x80166000 + n`
  and `m + 0x80166000` each build the constant; two integer uses share one in a saved register.
- **A stored byte is never reused.** `s->v0 = s->v1;` after `s->v1 = y;` always loads the byte back
  (`lbu`), through a parameter, a local pointer or direct indexing. A run of `andi r2,r1,0xFF`
  on values that were already masked comes from `int` locals, each assigned from the one before
  with its own `& 0xFF`; byte-typed locals lose their masks when they are only stored.
- **The optimizer's size limit is not in play.** `-Olimit` exists (default 1000 basic blocks);
  the largest function in the SCPH-5501 build has 227, and every draft scores far worse with
  the optimizer skipped.

## Session notes, 2026-12-23 (not yet merged into the sections above)

Findings reported by the matching agents of one session, as they came in; each was the lever
for a build-confirmed match unless it says otherwise. The script paths in them were scratch
files of that session and are gone.

Ten functions matched so far today with these levers. Check your diff against each symptom.

### uopt prints its own register-allocation trace (the big one for register-only residue)
`cc2.11 ... -Wo,-zdbug:N` writes a file `uoptlist` in the current directory (run in build/tmp/x/).
- `-zdbug:6`: expression/variable table (hash index, bit number, kind, operands) and each colouring
  decision `bit assigned (constrained|unconstrained) reg`. Register numbers: 1=$v0 2=$v1 3-6=$a0-$a3
  7-12=$t0-$t5.
- `-zdbug:5`: per live range: register, priority (adjsave), forbidden set, interference list, blocks.
- `cc2.11 -K -S` + `btou2.11 x.O x.Ou` shows uopt's output ucode (`R 0 <4*regnum>`).
- Example wrappers (hard-wired to malloc.c, adapt them): /home/user/wt/shared/spu-w/{dbg.py,lr.py,h.py};
  /home/user/wt/shared/{tryv.py,ucdump.py,astest.py}; per-line insertion sweep
  /home/user/wt/shared/pointer-w/sweep.py.
How uopt colours (matches the IDO 7.1 uopt decompilation's `globalcolor`):
- Leaf functions: a live range interfering with >= ~22 others is "constrained"; constrained ranges
  are coloured first by descending priority (savings / blocks spanned); the rest in BIT-NUMBER order,
  each taking the lowest free register. Bit numbers follow the order in which expressions/variables
  first appear in the SOURCE TEXT (declaration order has no effect there). So an expression mentioned
  early, even in a dead store that generates no code (`gap = start - (a & MASK);` re-assigned in both
  arms later), moves its register earlier. Copy-propagated expressions get late bit numbers.
- Non-leaf functions: every range is constrained: pure priority order, block weight 10^loop depth. A
  value passed as a call argument is precoloured to that argument register; a cast on the argument
  (`f(i, (long)(unsigned expr), n)`) makes a separate CVT value and frees the underlying expression.
- Signedness: mixed signed/unsigned assignments add CVT nodes that are their own candidates; making
  everything `long` (not `unsigned long`) changed 98 -> 54 register differences in one function.

### Source-form levers
- Working value is a file static itself, not a local copy: `G = (a >> 4) * 10; G += a & 0xF; A = G;
  ... G / 10 ...; G++;`. Symptom: one register built in place, stored to globals at each exit; a
  local spreads it over $t6..$t9 with extra moves/frame. Each assignment to a byte static emits one
  `andi 0xFF`, which tells you the statement split.
- Global assigned and then passed as the global (`G = f(); g(G, v, v);`), not via a local.
- Bare `return;` where a draft says `return K;` in an int function (symptom: a promoted global in
  $v1 where the ROM has $v0, plus an extra `li $v0,K`).
- uopt hoists a constant (e.g. -1) into a saved register when two loops containing calls use it with
  the same type; an `unsigned n = call(); if (n == -1)` in one of them stops the sharing.
- Index global tables directly (`tab[slot].x = other[slot].h.x;`), no element-pointer local: gives
  `lw; lw; sw; sw` with loads in ugen temps. Conversely a sub-struct pointer declared in an OUTER
  block (`p = (T *)((char *)g + K);`) gives a kept dead `addiu rX,rX,K` with offsets folded.
- Call results in named locals (`src = f(a, b); ... &t[src]`) vs nested calls (`&t[f(a, b)]`): the
  nested call makes a ccom VREG after all function-scope locals (frame +8 or a slot a word off).
- `p = param; len = 1; p[len++] = f(...);` (index fill on a local copy of the parameter) vs `*p++`:
  walker in a caller-saved register spilled around each call ($v1 saved in jal delay slots).
- Copy a parameter to a local first and use only the local, when the ROM has it in $sN and the draft
  homes/reloads it.
- `volatile` parameters (e.g. `volatile int a1, a2;` K&R) when the ROM reloads parameters from their
  homes at each use and loads don't move; two or more non-volatile parameters living in their homes
  across calls cost frame +8.
- Block-scoped aggregates (`RECT r;` inside the `if` block) sit below VREGs made before the block.
- Clamps joined by a comma into one statement change `?:` temp register roles.
- Unreferenced scalars declared BEFORE the live locals get frame slots (after them: nothing).
- Dead consumer one level down keeps a "half-dead" computation: `x1 = sx + sw;` unused keeps the `?:`
  test and temp for sw but drops the store.
- Empty tests the compiler deletes but that change allocation or leave a `b .+8`: `if (i == N) { }`
  after a loop (swaps two $t registers, 0 code), `else if (A || B) { }` (leaves a `b` over nothing).
  A per-line insertion sweep of such an empty test found one in ~200 compiles.
- Eight int locals coloured in use-weight order where the ROM has declaration order: give every
  initialiser an arithmetic operand (`x0 = p->x0 + 0;`).
- Check every build's words when one has a strange instruction: another build's variant of the same
  function often shows the source form plainly.
- Later PsyQ library sources exist decompiled (gcc builds, newer revisions) in Xeeynamo/sotn-decomp
  `src/main/psxsdk/` (libspu, libsnd, libgpu, libcd): not the same code, but they show the authors'
  statement order and variables. (Network: only github is reachable, and maybe not that repo.)

### Added later (from the small-functions agent)
- as1 orders a load against a store BY SYMBOL: it moves a load freely past a store to a different
  symbol but keeps the order when both use the same symbol at different offsets. Symptom: a global's
  `lui/lw` one or two instructions early/late around a struct-field store, 0 register differences,
  line joins don't help. Fix: the "separate" global is really a member of the same struct as the
  stored field (v1.0's `menu_work` extends through menu_btn_a_count, the A sprites,
  menu_button_first, menu_frame_count...). Test by assembling the file's `-S` output by hand with the
  symbol replaced (cc2.11 accepts .s).
- `volatile` struct fields (hardware registers: both stored fields volatile) interleave a following
  comparison's `lui; xor; sltiu` between the stores.
- uopt's cost for the first use of a new callee-saved register grows with the function's basic-block
  count (movcost * blocks * 0.25, clamped 4..60). Symptom A: the ROM does NOT hoist a constant or
  `la` into $sN in a loop with a call where the draft does. Symptom B: the ROM keeps a local in $v1
  and saves it to its home around each call where the draft uses $s1. Cause: the original function
  had more basic blocks, e.g. compiled-out debug code: `if (0) x;` leaves one block, `while (0) ;`
  two, `{ }` none. Diagnostic: `-Wo,-no_const_in_reg` gives the ROM's code in such a case. An unused
  local buffer (`char buf[0x78]`) next to it is evidence of compiled-out debug printing. Only commit
  such dead blocks in a plausible form (a debug macro that expands to a constant-false test, with a
  comment saying it stands in for unknown compiled-out code) and say so prominently in your report.
- uopt diagnostic flags (never for the build, only to learn): -Wo,-no_const_in_reg -no_opt_saved_regs
  -noheurAB -norlodrstropt -noprecolor -doassoc -docopy -docodehoist -moremotion -noixaopt
  -nocreatebb -nogenvreg -norecur -no_r23 -varref.
- ugen expression temps are a FIFO ($t6 $t7 $t8 $t9 $t0..$t5), freed ones go to the tail: a cyclic
  rotation of $t temps from some point on comes from the order temps are released; swapping two
  adjacent statements that share a CSE'd base fixed one. An identity bit-op (`| 0`) blocks uopt's
  reassociation of `(base + K) + n*16`.
- `if ((v = load) > n)` vs a statement before the `if` swaps the order of the two loads.
- The IDO 7.1 uopt decompilation (same algorithm family) is at
  /tmp/claude-0/s/776268277142/scratchpad/ido/ (read-only reference).

### Added later (framequeue agent)
- Value in $v1 copied to an argument register in the jal delay slot (draft colours it straight into
  $aN): a value cast on the argument (`f(a, b, (int)s->len)`); a second use must carry the cast too.
- Address expression with a volatile global read through a value cast (`buf[(short)vol_index]`)
  gives `v0 = E; lw v1,(v0); s0 = v0` and one fewer saved register.
- Parameter copied to $sN after an unrelated init in the prologue: `n = 0; s = src;` in the source.
- `p = &dst[n]; n++; p->len = s->len;` (increment before the store through p).
- Hand-inlined call: operands set up in reverse argument order (k, q, d).

### Added later (font, cdplayer agents)
- No local for a loaded word used by many shifts: repeat the array element through an expression
  macro (`#define PIX(n) ((raw[idx][row] >> (n)) & 1)`), one store per source line.
- Compact one-line arms (`if (..) { a = ..; b = ..; }` / `else if (..) { .. }`) change `lui` placement.
- Scalars declared before arrays give the frame offsets (not a fake unused array).
- `n == K` becomes an address compare `&T[n] == &T[K]` when &T[n] is in a register; to keep compares
  on n, test the global just assigned from n (`G = n; if (G == 3 || G == 2)`).
- An empty trailing `else { }` on an else-if chain flipped a parameter from $sN to its home slot.
- `p = q + K` with one definition is always copy-propagated (K added in each arm); an empty
  `if (p == NULL) { }` right after it keeps it in a register (but as a temp: frame +8).
- A dead `i = 0` plus a second counter incremented mid-loop = two index variables (`src[i]`, `out[j]`).
- Tool traps: `shellmatch.py diff` prints an EMPTY diff when the draft fails to compile (unary plus is
  a syntax error in this ccom); `nmstatus.py` masks li immediates/offsets and can say 0/0 wrongly.
  Confirm with `shellmatch.py check` and the real build.

### Added later (scope, notps, mclabels agents)
- Constant in $v1 before the first of two branches: an empty `if (x == K) ;` before
  `if (x == 0 || x == K)` (uopt sees the constant twice).
- $v0/$v1 swapped between a promoted global and a CSE'd address + final `return 0` not in a delay
  slot: one common `return 0;` after if/else instead of an early return in an arm.
- Dereferencing a named pointer local (`e = &tab[i]; e->x`) stops uopt keeping an ADDRESS-TAKEN local
  in a register; with `tab[g].x` at each use the address-taken local lives in a register, reloaded
  after each call.
- Externs and struct fields are promoted too. A promoted global is stored back where its live range
  ends (last block mentioning it), not at the assignment: one extra mention (even an empty `if (g) ;`)
  moves the store later.
- `t = g; ... f(); t = g;` collapses t into the global; re-reading under a struct alias of the same
  address keeps t its own register.
- Dead branches under a constant local flag (`int hires = 1; ... if (!hires) {...}`, `(hires ? x : x)`)
  emit nothing but their blocks count when uopt ranks live ranges (short ranges drop in priority).
- uopt unrolls/peels a plain `for (i = 0; i < 16; i++)` itself (trace: UNROLLING): do not hand-unroll.
- `slot * 0x10080` gives `sll 9; addu; sll 7` in one register. `TPL(slot * 2)` vs `(slot << 1) + 1`:
  shifts are not folded into the multiply.
- `unsigned x = <int load>` stops x being replaced by the load. A second `andi` survives only through
  a variable or the value of an assignment to a char field.

### Added later (mcheaders, duart agents)
- Base pointer in a stack temp with `base + (i << 7)` recomputed each iteration where the ROM has one
  stepped pointer: index as a typed 2-D array (`((Block (*)[15])buf)[slot][n].frames[i]`), not char*
  arithmetic; uopt then strength-reduces to one induction variable.
- Order of induction-variable increments at the loop end and of their preheader inits follows first
  textual appearance in the loop (`first++` at the end vs `first + i`; a never-read `u = px % 64;` as
  the loop's first statement moves the hoisted expression earlier).
- A local the ROM keeps in its frame slot (loaded to $v0/$v1 in call-free stretches) where the draft
  has $sN: it lost the priority competition (priority = 1000 * weighted uses / blocks spanned); an
  empty `if (flag) { } else { }` before the loop adds blocks to its range only (the else was needed).
- as1 reorders stores within a block (DAG scheduler): final store order != source order; permuting
  ugen's .s statements and re-assembling finds the needed statement order quickly
  (/home/user/wt/shared/mcheaders-tmp/ast.py, perm.py).
- Every declared scalar gets a frame slot, even register-resident or never-read ones: slots above
  the first live local = scalars declared before it; discarded call results assigned to such locals
  (`tpage = GetTPage(...)` unused) are natural.
- CORRECTED: uopt DOES promote fields of a local struct whose address is passed to calls (in
  registers through call-free stretches, stored before each call, reloaded after), UNLESS the
  function loads through a named pointer local (`spr->x`): delete the pointer local and index the
  global table at every use (`tab[slot][first].r1.x`, `first++`).
- A `switch` on a byte of a local buffer re-read at every compare node: another access of a
  different size to the same bytes went through a pointer local (`p = buf; *p = x;`).
- Frame: ugen's area below saved registers is 20 + 4 * (distinct memory locations with a VREG line
  in uopt's output); VREG appears only at a real LOD/STR of a register candidate or spilled CSE temp.

### Added later (jp10cdctrl agent)
- Empty tests of a promoted static place its stores: `if (G == A) { } else if (G == B) { }` counts as
  an appearance of G, so its write-back lands there (symptom: `sw rX,G` duplicated in both arms of a
  pointless diamond before a return; or a chain of empty else-ifs the ROM keeps). v1.0 often has the
  empty tests of code later shells fill in: diff against the later shells' matched source.
- `if (c) for (...) stmt;` WITHOUT braces vs braced: saved-register save moves to the start of the
  enclosing branch (symptom: `sw $s0` many instructions early, one shared `lw $s0` at the join).
- `G = x; T = tab[G];` vs `T = tab[x]; G = x;` swaps the colouring of two promoted globals.
- `a() == 0 && b() != 1` costs one more temporary than nested ifs (a later local moves a word).
- Sequential `if (x == A) x = B; if (x == C) ... else if ...` vs an else-if chain.

### Added later (intro, jp10cdplayer agents)
- A single-use index local never gets a register; an empty `if (idx) ;` after its uses keeps it in
  one (`srl $s3; sll $s3,$s3,1; sll $t,$s3,2`). Empty ifs also split uopt's basic blocks, changing
  which variables interfere; position matters more than what is tested.
- A constant in two registers (a byte store `li $s0,0x20` and `case 0x20` `li $t4,0x20`) where the
  draft shares one: the byte field is `char` (signed), not `unsigned char`.
- Remove cached-word locals (`s2 = base[2]`) and write the expression at each use: smaller frame,
  better registers.
- Random search (statement order, declaration order, empty-if positions; score = edits*4 + regs +
  frame penalty) solved a 10/65 residue in ~2000 compiles: /home/user/wt/intro/build/tmp/s.py.
- No pointer local that is only `&table[n]`: write `table[n].x` out (frame one or two words off).
- Strings in dead code (`if (0) printf("...")`) are still emitted to .data: compiled-out debug prints
  were removed by the preprocessor, leaving empty conditionals (`else { DEBUG_PRINT((buf)); }`).
- Frame arithmetic: every function-scope scalar gets a 4-byte slot in declaration order from the
  frame top (register or not); only an unreferenced one declared after the last referenced local
  gets none; block-scope declarations do not change the total; frame rounds to 8.

### Added later (cdplayer2 agent)
- Keeping `p = q + K` a REAL variable (spilled to its own slot) with no extra code: `p = q;` in an
  earlier basic block (before an early-return test), then `p += K;` later. Not in the same block; not
  when the first definition is a constant address.
- uopt's frame = ccom's locals + 4 bytes per expression temporary: see the `DEF M <n>` line in the
  post-uopt ucode (`cc2.11 -K -S`, `btou2.11 x.O`) vs the .B file's. A copy-propagated
  `scr = &table[n]` held in $sN across the function costs a permanent 4 bytes: index the global
  directly. ccom makes one shared VREG temp slot for any call result used inside an expression.
- Loads of address-taken struct fields are not register candidates; a no-op CVT
  (`(int)(unsigned)spr.px`) makes one.
- $t numbers show statement order where as1 has reordered instructions: operand load and result
  take consecutive temps at the statement's source position.
- Tools: /home/user/wt/cdplayer2/build/tmp/w/{h.py,zd.py,uc2.py,sw.py} (generic over function/BIOS).

### Added later (duart2, scope2 agents)
- A constant-initialised local stored to the stack and reloaded as if volatile, frame 8 short with a
  `volatile` draft: a plain local used through an identity bit-op (`u->mr = mr1 | 0;`): really stored
  and reloaded, and gets a VREG (frame). Identity ops ccom does not fold: `x | 0`, `x * 1`, `x << 0`,
  `x ^ 0`; `x + 0` and int/unsigned casts ARE folded.
- Constant-valued locals (`step = 1; skip = 0;` set at the top) are a lever: `G += step` keeps the
  in-place `addiu` but `&tab[G]` is recomputed at the next join instead of `addiu ptr,ptr,size`;
  `G += skip` generates nothing but counts as a store of G in that block (moves the promoted
  global's write-back there, no branch left); `t = G + skip` keeps a second read a real definition.
  Evidence for them: unexplained local words in the ROM frame.
- uopt writes back a promoted global at the end of the last block of its live range (at the head of
  the outside successor if the block has one successor inside the range and one outside).
- `t > a + b` vs `a + b < t`: same sltu, but temps released in the opposite order, which swaps two
  $t registers in a LATER unrelated expression.
- `cc -K -S` + `btou2.11 x.O x.u` (uopt's output ucode with source-line comments) shows where
  strength-reduction updates, stores and reloads of promoted globals sit: often faster than -zdbug.
  Helpers: /home/user/wt/shared/scope2-tmp/{h.py,uc.py}; /home/user/wt/duart2/build/tmp/w/scanall.py.

### Added later (eu30 agent)
- All struct locals 4 bytes off with the frame equal: ccom's call-result temp (`if (f(x) == -2)`) is
  allocated when first met, right below the function-scope locals; aggregates declared at the top of
  a later inner block go below it. Declare the structs in the block that uses them.

## Session notes, 2026-12-28 (not yet merged into the sections above)

Found while matching `obj_update_and_draw_all`, `mc_select_entry` (PS one; European still open),
and v1.0's `gfx_flip_display_buffer`; and while failing to match v1.0's `spr_init_from_image`.

### uopt

- **A ternary on a runtime variable whose arms fold to one constant emits no code but still
  changes allocation.** `v ? K * 1 : K` (e.g. `PAL_Y(y)` with a scale of 1 on PS one): no load, no
  branch, but the function gets the blocks of the conditional. Symptom: the ROM uses fewer s
  registers than the draft (values spilled to the stack instead) at the same instruction count,
  and dead `while (0) ;` near a call "fix" it. `0 ? K : K` does not do it. Look for version
  macros that degenerate to identical arms.
- **`*p` through a pointer local kills promoted globals in that block.** The indirect load puts
  every altered global in the block's `indiracc` set, so a promoted global is loaded into a
  temporary there and its `$sN` reload lands in a later block. Symptom: a global in `$tN` where
  the ROM has `lui/lw $sN`, plus an extra reload further down. Index the array directly
  (`arr[i] == 0`, not `p = &arr[i]; *p == 0`).
- **A store through a pointer reloads one global but not another**: the one not reloaded is a
  file `static` (`mc_sprite_count` in the European shells).
- **A store to a non-promoted static is hoisted to the top of its region**, placed after the
  expressions uopt hoists there when the statement is written at the END of the block sequence,
  before them when written at the top. Symptom: `li; sw G` and a hoisted address with their `$t`
  numbers in the other order.
- **First-use cost of a saved register is movcost * (basic blocks) / 4, clamped to 4..60**
  (`-Wo,-zmovc:N` scales movcost, for experiments only). A loop constant or address gets a
  register only if the loop saves more. Symptom: the ROM re-materialises a constant or address at
  each use in a loop where the draft hoists it into `$sN`: the original had more basic blocks,
  i.e. statements that compiled to nothing (a switched-off debugging macro). A constant-false
  `if`/`while` leaves its condition's block behind even though ccom drops the body.
- **Address as a value vs folded.** `la X-K` kept in a register with small field offsets = a
  pointer variable assigned in a different basic block from its uses; `la X` with negative
  offsets = the expression written directly or a pointer assigned in the same block. uopt cuts a
  long block after about 30 statements: a pointer assigned in place is folded before the cut and
  materialised (`addiu r,r,-K` in place) after it. A dead `addiu rX,rX,-K` at the end of a
  function = a pointer assigned `&arr[i - c]` whose uses were all folded.
- **Equal-priority constants take registers lowest bit number first**; constant bits are numbered
  in block order of first use, so `&&` versus `if (..) continue; if (..)` changes which is first.
- **The split of a caller-saved constant's live range depends on the number of interfering ranges
  per block**: one more appearance of an unrelated expression in a block moves a reload far away.
- **Declaration order of locals changes caller-saved colouring** even at the same frame size.

### ugen and as1

- **Temporaries are a strict FIFO queue** (`$t6 $t7 $t8 $t9 $t0..$t5`) with use counts; a
  register is requeued when its count reaches 0.
- **Struct copies of 16 bytes or less always free dst, then src, then take and free the scratch**;
  no C or ucode changes that order (checked in the code generator itself). v1.0's
  `spr_init_from_image` has the other order: probably another ugen build.
- **Byte stores from `andi`-masked registers**: members of a comma expression after the first,
  and chained assignments, go through a temporary, masked if the value is int and not if
  unsigned; such temporaries take frame slots. Plain statements and `(unsigned char)` casts do
  not mask.
- **as1's scheduling depends on where the `.loc` lines fall**, i.e. on which source line each
  statement is attributed to. Symptom: an `addu`/`slti` pair swapped before a branch with no
  register differences, which no statement permutation fixes.
- **as1 reorders independent stores off the same base**, so store order within one base is weak
  evidence of source order.

- **Both pointer adjustments disappear into byte-store offsets.** In the European
  `mc_select_entry` draft, `q = &row[count - 4 + first]; spr = &row[count - 4 + second];`
  loses both `addiu -448` instructions. Reuse the index after taking q
  (`first = second; spr = &row[count - 4 + first];`). This prevents substitution of q
  even in the same block as the stores. With the last corner on the same macro line as
  the preceding stores, as1 folds four of the six offsets through spr before the register
  is reused. The draft still differs in register allocation and scheduling.
- **mc_select_entry (European), where the 8/16 residue comes from.** Three causes, each
  checked by editing the draft's compiler output by hand (experiments only):
  - 13 register differences are one colouring permutation: the ROM has the label base in $t5,
    `second` in $ra and `first` in $s1; the draft colours the pieces of `second` and `first`
    before `lab`.
  - All 8 edits are five CUR loads that as1 schedules a few instructions early. With one
    `.noalias $2,$12` in the compiler's output they fall into place (0 edits); a later
    `.alias $2,$12` loses it again. uopt emits that directive only when the address stored
    through $v0 is still an expression rooted at mc_sprites, not a variable.
  - 3 register differences are the order `upos2 + 0xFF` and `vpos2 + 0xF` are computed in.
  The ROM seems to need the label base as a variable (it survives the stores that kill
  disp_buffer_index) and as a propagated expression (for the .noalias) at once.
- **Explicit `addiu -0x1C0` on a pointer** needs no trick: assign the pointer in the block
  before the one that stores through it.
- **A global is reloaded after a store through a pointer** when the pointer is a local assigned
  somewhere in the function. Through a parameter or local never assigned (also `(p - 4)->b`) it
  is not; a parameter that is reassigned, address-taken, `register`, or indexed by a variable
  does cause the reload.
- **`count * 112` computed twice in one block:** the index was written as one sum
  (`count - 4 + first`); the multiply is distributed at code generation, after CSE.
- **The 30-load block cut** counts only loads that are not copy-propagated.
- **A local assigned from a memory load is loaded at its first use,** so the order of two such
  loads follows use, not assignment.
- (From the IDO 7.1 uopt source, not measured on 2.11: colouring priority is savings divided by
  a compressed block count, so a variable assigned several blocks before its uses loses to one
  assigned in the block that uses it.)

### Where `.noalias` comes from (2026-12-29)

Traced for the European mc_select_entry, whose last 8 edits are one missing `.noalias $2,$12`.
Measured on cc 2.11 unless marked (7.1), which is read from the public decompilation of IDO 7.1's
uopt (`uoptemit.c`: `base_in_reg`, `base_noalias`; `uoptkill.c`: `findbaseaddr`, `slkilled`).

- **uopt decides, not ugen.** uopt writes `UNAL r1 r2 1` (open) and `UNAL r1 r2 0` (close) into
  its output u-code (`cc -K -S`, `btou2.11 x.O`); ugen turns them into `.noalias` / `.alias`.
- **as1 uses the state at the END of its block.** A `.noalias $2,$12` anywhere in the block,
  even after the last instruction it affects, gives the ROM's scheduling; a later `.alias` of
  the same pair in the block cancels it. as1's block here is the whole run from the last `jal`
  to the return, so it spans several of uopt's blocks.
- **Only registers uopt allocates take part,** and only when the address in them is rooted at a
  named global (an `LDA`): two such registers with different globals are unaliased. A pointer
  parameter, or a pointer variable the optimizer does not substitute, never is.
- **A pointer variable is "substituted"** when it is assigned and used in the same block with
  nothing between that changes an operand of its value: the store then goes through the
  expression, its constant part is folded into the store offsets, and the register counts as
  rooted. Assigned in an earlier block, or with an operand changed in between (`first =
  second`), it is a real variable: the constant stays an explicit `addiu`, it is never
  unaliased, and a store through it makes the compiler forget every extern global and every
  address computed from one (it reloads `disp_buffer_index`; the file static is kept).
  `(q = expr)->field = x` is substituted like `q = expr; q->field = x`.
- **Closing.** At the start of each of its blocks uopt closes the pairs of every register that
  now holds a different variable or expression than the one recorded. Nothing closes them at
  the end of the function, so a pair opened in the last block stays open.
- (7.1) A register that already has a recorded rooted address keeps it when the same variable
  or expression is used again with an untraceable base: the pair is not re-examined. A pair
  once found aliased is not re-examined either, until the register is reset at a block start.
- **What this says about mc_select_entry.** The ROM needs the pair of $v0 and the entry
  pointer open at the end, and the pair of $a0 (label 1's fourth corner) not open. The two
  middle pointers are real variables (explicit `addiu -0x1C0`), so their stores kill every
  address computed from `disp_buffer_index`; the last address (`$t5 + second * 112`) is
  therefore built on a variable, and a variable base is never unaliased. So the open pair was
  not opened by the last stores themselves. What is left: the register's recorded address
  survived from an earlier rooted use of the same variable or expression in $v0 with no reset
  between (the three uses of $v0 being one variable, the first of them substituted), or 2.11
  differs from 7.1 here. Tried without success: one variable for all three uses (2,112 forms,
  best 11 edits); expression forms for the first and last groups with real variables in the
  middle (the last address is recomputed, 60+ edits); pointers assigned one block early
  (37+).

### `.noalias` and block cuts, measured on 2.11 only (2026-12-29, later)

Follow-up to the section above, using small test functions and the European mc_select_entry on
cc 2.11 itself. Where this disagrees with a "(7.1)" line above, this is the measurement.

- **The block cut counts `LOD`s in the front end's output:** one per read of a variable (local,
  parameter or global), none for constants or for stores to a named global. A straight-line block
  is cut after every 30. `p[k] = q[k]` costs 2, `p[k] = 0` costs 1, `ga[k] = 0` costs 0. IDO 7.1's
  uopt has no such cut at all. The mc_select_entry tail has about 72, so it always holds at least
  two cuts, wherever they fall.
- **A marker is closed (`.alias`) at the start of the next uopt block in which its register holds
  something else.** If the register is never reused it stays open to the end of the function.
- **The macro's outer `do { } while (0)` is a block boundary too.** With it, every marker opened
  in the tail is closed before `mc_cursor_entry_id = CUR.id`. All searches before this note had it.
- **A pointer assigned in the block that stores through it is rooted even if it is a variable.**
  `lab = LABELP(0); lab[first].u0 = ...` in one block gives `.noalias` for the store register, and
  the store still makes the compiler reload `disp_buffer_index` afterwards.
- **A cut that lands inside a run of stores through such a pointer** gives folded offsets before
  the cut, an explicit `addiu -448`, and plain offsets after it, with the marker closed at the cut.
- **After a store through a real pointer variable only variables survive.** Every address
  expression is rebuilt, including ones made only of locals and the file static.
- **Closest forms found, neither better than the 8/16 draft:**
  - label base as a variable assigned in the first group's block: marker opened at the first
    group, both explicit `addiu`s, 11 edits / 21 registers, one extra `move`, marker closed at the
    next cut;
  - `i = disp_buffer_index;` with the first and last groups written on `mc_sprites[i]` and no
    outer `do/while`: `.noalias $2,$12` open at the end in the ROM's registers, 8 edits / 74
    registers at 622 instructions, but only while the middle pointers are folded (no explicit
    `addiu`); making them real variables rebuilds the last address.
- **One pointer for all three uses of $v0, without the outer `do/while`:** 24,192 forms, none
  keeps the marker open together with the two explicit `addiu`s. Each reassignment is a new
  expression to uopt, so the register's occupant still changes at every block.
- **No stand-in is needed for the explicit `addiu`s:** with nothing but the optimizer's own
  30-read cuts (`lab = LABELP(0)` cut off from the first group, `q` and `spr` assigned before the
  next cut) the tail comes out at 624 instructions with both `addiu`s and the second
  `disp_buffer_index` load, 23 edits / 40 registers, no marker.
- **Load order is not a substitute for the directive:** moving the four entry-field loads in the
  compiler's output to any later point, with no `.noalias`, never gives 0 edits (8 to 29).
- **Resolved: the source was two `setUVWH()` calls on a label macro that counts back from the
  end,** `#define LABEL(n) SPR(mc_sprite_count - (4 - (n)))`, with
  `setUVWH(LABEL(first), upos1, vpos1, 0x100, 0x10); setUVWH(LABEL(second), upos2, vpos2, 0x100, 0x10);`
  and no pointer locals, no label-base variable and no stand-ins. (The mechanism in the rest
  of this entry is a reading of the result, not traced.) Written as `count - (4 - n)` the
  `-4` stays a separate term, so the explicit `addiu -448` appears on an address that is still a
  rooted expression: the stores do not make the compiler rebuild anything, the label base is
  reused in $t5, and uopt opens `.noalias $2,$12` again for the last corner. Every earlier form
  wrote the index as `count - 4 + n` or `count + n` on a pre-adjusted base, where the constant
  folds away unless the pointer is forced into a real variable. Symptom to remember: an explicit
  constant adjust on a pointer that the alias markers still treat as rooted -> look for the
  constant inside a parenthesised index term.

### Tools

- `shellmatch.py`/`nmstatus.py` at 0/0 do not check where a file's static data lands: US v2.0's
  `bss.yaml` had `object.c` at the wrong address and only the real build showed it.
- ugen can be run alone: `cc -K -S`, `btou2.11 x.O x.u`, edit, `utob2.11`, then
  `ugen2.11 -G 0 -EL -g0 -O2 y.O -o y.G -l y.s -t x.T -temp dir`.
- A compiled-out print macro must drop its arguments: `if (0) printf args` keeps the format
  strings in .data.
