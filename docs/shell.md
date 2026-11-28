# The shell (SCPH-5501: ROM 0x18000-0x64000, loaded at 0x80030000)

The shell is the BIOS's user interface: the boot logos, the disc check, the memory card manager
and the CD player. The ROM's boot code copies 0x67FF0 bytes from 0xBFC18000 to 0x80030000 and
jumps there. (v4.x ROMs store the shell compressed; `tools/shell/unpack.py` decompresses it.)

## Layout

| ROM | vram | Size | Contents |
|---|---|---|---|
| 0x18000-0x33720 | 80030000 | 110 KB | shell application code (22 objects) |
| 0x33720-0x42C40 | 8004b720 | 62 KB | Sony's libraries: libgte, libgpu, libspu, libetc, plus 48 kernel-call stubs (libapi) |
| 0x42C40-0x42E50 | 8005ac40 | 0.5 KB | `.rdata`: switch jump tables of three objects |
| 0x42E50-0x61E20 | 8005ae50 | 124 KB | `.data`: 15 TIM images (65 KB), one VAB sound bank (47 KB), strings and tables |
| 0x61E20-0x64000 | 80079e20 | 8 KB | zeros |
| 0x64000-0x80000 | - | 112 KB | kanji font, read directly from ROM (not loaded with the shell) |

## The assets were compiled in as C arrays

The 15 TIMs (all 4-bit, 16-colour CLUT: menu buttons, memory card manager labels, "Please insert
PlayStation CD-ROM.") and the VAB were not linked in as separate objects by a build script:

- several images start at offsets that are 4, 8 or 12 modulo 16 and follow the previous image
  with no padding; ld pads every object's `.data` to 16 bytes, so separate objects would be
  aligned;
- images share objects with ordinary data: the image at ROM 0x4A3CC is followed directly by
  integers and the string "Can't Malloc Size [%d]", which is MIPS 2.11's own layout (a file's
  named data in declaration order, then its string literals);
- code addresses the images by their start, as it would a C array symbol.

So the originals were `unsigned long` arrays in header files included into the C files that use
them, and the source does the same: each named asset's initializer is a header in
`src/shell/assets/<symbol>.h` (data as code, so the tree builds without a ROM; `tools/shell/assets.py
--headers` makes or refreshes them), and the owning C file defines the array around an `#include` (done: pointer.c, notps.c, logo.c,
jingle.c; the menu images in shell/data_42f20 wait for its Btn/Item tables in C). The same layout
holds in every BIOS version: assets start at 4, 8 or 12 mod 16 and run back to back or into other
data. Other tools: `tools/shell/assets.py` alone extracts files
(`tools/shell/assets.py` writes `.tim`, `.png` previews, `.vab` and `.tmd` to the untracked
`assets/shell/`; `--all` does every BIOS, v4.x unpacked first, each distinct asset once, with a
manifest of which shell has which). Quirks to keep: many TIMs store less pixel data than their
header states because they are packed, decoded by obj_init_from_packed_image (shell/cdplayer.c):
2 bits per pixel (exactly half the size; SCPH-5501's three "half-height" images) or run-length
coded (pixel value in the high nibble, run in the low nibble, 0 = 16); and one image is a sprite
sheet with each label twice (normal and highlighted, by palette).

All the shells' assets are headers in `src/shell/assets/` (75 distinct by stored bytes; names in
`tools/shell/asset_names.txt`, which shell has which at what address in `src/shell/assets/MANIFEST.txt`;
regenerate with `tools/shell/assets.py --all --headers src/shell/assets --names tools/shell/asset_names.txt`).
The image sets by region: Japanese shells have Japanese-text buttons, a 256x226 "not a PlayStation
format disc" atlas and the green v1 cursor (to 3.0J); US shells the English sheets; European
shells (2.0E-3.0E) a language-free icon menu (console, cards, notes, check/cross icons, an INSERT
DISC arrow) and a CD player sheet with reverb modes; PS one shells (4.3-4.5) new CD and card icons.
Boot logos: one set for v1.0-3.0, smaller grey ones in 4.0, 240-wide ones with TM from 4.1 (R on
the PS one).

Across all 25 BIOSes (2026-11-27): 18 distinct shells, 89 distinct assets: 87 TIMs, one VAB (the
jingle, the same in every shell) and one TMD (337 vertices, 560 flat triangles: the intro's 3D
model, stored in every Japanese shell and the PS one shells, built by code in the US/European
v2.0-v4.1 ones). Every image decodes; which form is the
call site's choice (mode 1 = 2bpp). The 2bpp decoder reads (block length & 0xFFF3) / 2 bytes,
which for a few images runs into the next image's header: their last pixels come from there.

## Other BIOS versions (2026-11-27)

Shells built from the shared sources (configure.py SHELLS, bios/shell/<id>/): us21 (SCPH-1001
v2.1/v2.2), jp21 (SCPH-3500, SCPH-5000), dtlh1100 (DTL-H1100: jp21 with the license
comparisons patched to nops), jp30 (SCPH-5500: jp21 with SCPH-5501's cdp_poll_events and
mc_continue_copy). The Japanese shells (SHELL_JP) have no mouse pointer (no pointer.c; the pad
through PadInit/PadRead/PadStop), the strict license check on with the intro TMD in main.c's
.data, their own menu images and positions, and link tim.c after object.c and libetc's pad.c
before sio.c.

SCPH-5501 shell functions found unchanged in each other ROM (relocations masked), by code bytes:
SCPH-7003 100%, SCPH-1001/DTL-H1101/DTL-H3000 96%, SCPH-5500 92%, SCPH-3500/5000 89%,
DTL-H1202/3002/SCPH-5552 83%, DTL-H1001 82%, SCPH-1002 75%, SCPH-3000 57%, SCPH-5502 56%,
SCPH-1000 38%. The v4.x ROMs (SCPH-7000/7001/7002/7502/9001, 100/101/102) store the shell
compressed twice: the ROM loader's copy routine (func_BFC02B50) unpacks a GCC-built stub at
0x80030000, which moves its payload to 0x80190000 and unpacks the real shell back to 0x80030000.
Unpacked (by emulating both stages), the v4.1 shell is MIPS 2.11 code and contains 74% of
SCPH-5501's shell code unchanged; it is ~0x5AD39 bytes. SCPH-18000 has a different layout.

## DTL-H2000 (development board) BIOS (2026-11-27)

`BOOTSTRAP LOADER Type C Ver 2.1 03-JUL-1994`, MIPS 2.11 core. It predates SCPH-1000 and is an
ancestor of it: of SCPH-5501's functions, almost everything the DTL ROM contains SCPH-1000 also
contains (one 0x28-byte routine is DTL-only), while SCPH-1000 adds ~24 KB of ROM and ~14 KB of
kernel code the DTL lacks. Layout differs from retail:
- 0x00000-0x10000: the ROM core. vs SCPH-1000: 206 of 389 functions identical, 31 changed
  (>60% similar; e.g. CdGetStatus, cdfs_wait_ready), ~150 on each side unmatched. Absent from
  the DTL: the whole memory-card driver (card_mount, dev_card_open/read/write, ...), i.e. the
  card support came with retail.
- 0x10000-: `PS-X ROM monitor Ver.2.3`, a command-line debug monitor ("load and execute a PS-X
  EXE file", "display/change kernel configuration", "reset debug monitor") and an S N Systems
  PSY-Q 1994 stub (part GCC-built); no consumer shell.
- 0x30000-0x35000: the kernel (`PS-X Realtime Kernel Ver.2.5`): 100 of 139 functions identical
  to SCPH-1000's (heap, interrupt queues, events, threads, TTY, device table, basic pad setup).
Tools: build/exp/romdiff.py (SCPH-5501 functions present per ROM), build/exp/dtldiff.py
(boundaries from calls/returns, pairing by masked identity then similarity).

## Built from C

Fully matching shell files linked into the byte-exact build (cflags `-signed`): text_30990,
text_2ffa0 (owns its `.rdata` jump table), text_193d0, text_3dfc0, text_3d8a0, text_3df50,
text_3bec0, text_3df00. First pass overall: 359/604 C functions match (agents, 2026-11-26).

## Objects that own their data and .bss (2026-11-27)

libetc's interrupt code was three original files, not one: intr.c (0x8005A090, data at
0x80079D40 incl. its RCS id "intr.c,v 1.1 1995/02/15 shima", .bss 0x800DEF20..0x800DFF80: a
1024-int handler stack, 11 IRQ callbacks, the mask and a jmp_buf whose sp is &stack[1004]),
the VSync hook (0x8005A570, data 0x80079DD0 incl. the VSync counter, .bss 0x800DFF80) and the
DMA dispatcher (0x8005A670, data 0x80079DE0, .bss 0x800DFF90). Each is now its own C file and
owns its .data and .bss (bss.yaml lists the owners; .lcomm placeholders fill the rest). The data
at 0x80079D00 is pad.c's (two unused words + "pad.c,v 1.1 1995/02/15 shima") and is emitted by
pad.c with the SIO data before it. String literals of these files are in .data, in
source order, among the variables. Commons start at 0x800DFFB0, right after the DMA .bss.

## Data split per object (2026-11-26)

The data region is cut into per-object pieces named after the code object that owns them, as in
the ROM build (`scph5501.yaml`): 7 `.rdata` pieces (switch jump tables, 0x42C40-0x42E50), 28
`.data` pieces (0x42E50-0x61E20) and one zero-filled tail (0x61E20-0x64000, the objects' `.bss`;
uninitialised globals are linker-placed "common" symbols, so it can't be split by object order).

Ownership comes from data addresses referenced by exactly one code object (string literals and
file statics are file-local): each object's references are placed by their median, the longest
chain of increasing medians fixes the order, and cuts fall at the 16-byte boundary after the
previous object's last item. All cuts are 16-aligned, so the ROM stays byte-exact whatever the
ownership; a wrong owner shows up (and gets fixed) when that object's C is integrated. Not placed
yet: text_2ffa0's and text_33ea0's `.data` (their only references are cross-file uses of image
data). The images sit inside the owning objects' pieces (e.g. the nine unaligned ones in
text_19640's), and several objects reference images defined in another object.

## Object files

ld pads each object's `.text` to 16 bytes, so an object ends where a function's `jr ra` + delay
slot is followed by zero words up to a 16-byte boundary. The 94 code pieces in `scph5501.yaml`
are exactly those boundaries plus the one-stub objects. Objects whose code happens to end on a
16-byte boundary leave no trace, so some pieces are still several files (the 32 KB piece at
0x19640 with 82 functions; 0x284C0, which holds both 2.10 and 2.11 code). A data-ordering test
(each object's data lies wholly before the next object's) found only weak candidates; matching
will settle them, since a change of compiler between neighbouring functions marks a boundary.

Identified by their strings and behaviour:

| Piece | Contents |
|---|---|
| 0x18000 | entry and startup ("System ROM Version") |
| 0x19640 | CD and memory layer ("Can't Malloc Size", "cdPause() is Cancelled") |
| 0x21510 | memory card file access ("bu00:", "bu10:") |
| 0x26C40 | disc check ("Not PS Disk", "Audio Disk", "Shell Opened") |
| 0x271C0 | "NotPS" (please insert a PlayStation disc) screen, 2.10-built |
| 0x2A460, 0x2B290 | kanji text rendering ("bad sjis code") |
| 0x33720, 0x33EA0 | GTE-heavy 3D code (library or application: at the boundary) |
| shell/libgte | matrix stack ("Can't pop matrix, stack is empty") |
| shell/libgpu | "DrawPrim", TPage/CLUT dumps, "DumpOTag" |
| shell/libspu | "SPU : Timeout" |
| shell/libetc | "VSync: timeout", "Too many interrupts", "ResetCallback", "DMA Bus Error" |
| shell/libapi | 48 kernel-call stubs (`li t2,0xA0/B0/C0; jr t2; li t1,N`), named after the call |

The `.data` also carries RCS ident strings of Sony's libraries: libetc `intr.c`, `pad.c`, `vsync.c`
and libgpu `ext.c`, `font.c`, `prim.c`, `sys.c`, `otag.c` (authors suzu, shima, noda, 1994-96), and
the kernel's `kmem.c` (kaol, 1994-01-24).

## Two toolchains? (theory, 2026-11-26; evidence withdrawn the same day)

The theory: system and library developers worked on Sony NEWS workstations (MIPS 2.11), the
graphics people on SGI IRIX (MIPS 2.10), and their objects were linked into the shell. Its only
evidence was the divide expansion order, and that evidence turned out to be invalid:

- MIPS 2.10's `as1` always puts the zero/overflow checks before `mflo`.
- MIPS 2.11's `as1` hoists `mflo` above the checks **only in some contexts** (e.g. `return y / s
  + 1`); for a quotient passed to a call, a loaded operand or a local it emits the same
  checks-first order as 2.10 (tested with both compilers on the same source).

So `mflo`-first proves 2.11, but checks-first proves nothing. The shells' checks-first divides
are compatible with 2.11, and SCPH-5501's func at 0x800417A0 has both orders in one function. The
v4.x "2.10 block" and the NotPS screen code therefore show no 2.10 fingerprint either. Nothing
currently requires a second compiler for the shells; per-file matching remains the way to find
out. (The NotPS screen's run-time divides of constants, `li $v1,1; li $t7,0x122; div`, are a
separate open puzzle: the same code is in SCPH-9001's shell, so it is a source construct.)

One 2.10-style divide in the SCPH-5501 shell (0x800419B8) tests overflow on the destination
register instead of the dividend; neither compiler reproduces that in a quick test. Open.

## SCPH-5903 (v2.2, Video CD; HK/TW, NTSC-J)

ROM 0x0-0x80000 is SCPH-5000's v2.2J image byte for byte, except a 5-byte hand patch (the ROM
size field in reset, run_shell's source address and length) that makes the console load a second
shell from ROM 0x80000: the US v2.2 shell plus Video CD hooks (bios/shell/vcd22). The Japanese
shell, font and version text ("System ROM Version 2.2 12/04/95 J") remain at 0x18000, unused; the
build takes them from SCPH-5000's (`from_bios: scph5000`, tools/frombios.py). The new shell copies
the Video CD control module from ROM 0xD0000 to 0x80010000 and calls it (checks, play); see below.
The rest of the 1 MB ROM is erased flash: 0xFF from 0xC9F30 to 0xD0000 and from 0xDA710 to the end
(`fill: 0xFF` pieces, generated by configure.py).

### The Video CD control module (ROM 0xD0000-0xDA710, RAM 0x80010000; segment `vcd`)

`cdp_run_vcd_helper` (shell/cdctrl.c) copies 0x20000 bytes from 0xBFCD0000 to 0x80010000, takes the
CD player's interrupt hooks out, calls `vcd_main(step)` and afterwards zeroes 0x80010000-0x80030000.
Layout: .text 0x80010000-0x80018880, .rdata (string literals and jump tables of every object, in
link order) to 0x800191D0, .data to 0x8001A710, then .bss and commons up to 0x800297E4. 226
functions in 44 objects as far as the padding shows, plus libc's ctype table
(bios/shell/vcd22/shell.yaml, names in its symbol_addrs.txt):

| vram | objects | contents |
|---|---|---|
| 80010000 | main | `vcd_main`: step 0 = `vcd_check_disc`, 1 = `vcd_wait_response`, 2 = `vcd_play` |
| 80010080 | vcdctl | the handshake with the Video CD decoder ("Check VideoCD...", the request dispatcher) |
| 80011120 | cdctl | its own CD controller driver: 0x1F801800-3 command/parameter/response access, INT1-5 callbacks, an interrupt handler on SysEnqIntRP, a VBlank counter, SPU CD-audio volume |
| 80011D30 | vcdplay | pad edges, CD init ("Initialize CD Control Module", Nop/SetMode/Stop), system init, the step-2 loop, an 11-line text log on KanjiFntPrint |
| 800122E0 | libetc pad, intr (1.73), video, vsync, intr_vb, intr_dma | PsyQ libetc |
| 80013020 | libgpu sys (1.120), kanjifnt, krom, ext, prim | PsyQ libgpu, with the Kanji font stream (KanjiFntOpen/Print/Flush over Krom2RawAdd) |
| 80017D20 | libc printf ... memchr | PsyQ libc (printf engine `vcd_prnt`, putchar writes through B(35h) write) |
| 80018780 | libapi | 16 BIOS call / syscall stubs (hand-written: src/scph5903/vcd/libapi/) |

**Protocol.** The console talks to the decoder board through CD command 0x1F, which the SCPH-5903's
CD controller passes to the board. Parameters: a sub-command byte, then (sub-command 1, "status")
five status bytes: 16 active-low key bits (the pad's buttons and the lid), the drive state from
Getstat (1 playing, 0 motor off, 2 spinning), an event code from Getstat/GetID (0xFF none, 0x80 no
disc ID, 0 after a TOC read, 1 once the lid is closed again, 0x0A lid opened while reading) and a
flag byte (2 while waiting for the acknowledgement).
Sub-command 2 sends a single request byte. The response bytes after the status are a request that
`vcd_handle_request` carries out with ordinary CD commands: 1 play (Setloc to the given
min/sec/frame, SeekP, Mute, an INT1 callback, Play), 2 pause (Pause), 3 stop (Stop), 4 tocread
(SetSession 1), 5 vcd ack, 6 ff (Forward), 7 fr (Backward), 0x80 "found", 0x81 "not found".
Step 0 polls until found/not found (or there is no disc ID); step 1 waits up to 10 polls for the ack;
step 2 sets up the GPU and pad and then polls once a frame forever, drawing an empty frame: the
decoder plays the disc. `vcd_simulate_request` (unused) fakes requests from pad buttons ("sim play
1", "sim stop", ...); debug printfs ("-- play --", "param:", "status(...)") depend on `vcd_verbose`,
which `vcd_main` clears.

**Toolchains: not the BIOS compiler.** The code is in two parts, neither from NEWS-OS 2.11:
- Its own objects (0x80010000-0x800122E0) were built by a **MIPS cc 3.x at -O1**: moves are `or`,
  temporaries start at $t6, every variable lives in its frame slot, parameters are homed and
  reloaded, `register` locals sit in $s0. IDO 4.1's cc (MIPS 3.10, in tools/irix4cc with
  ref/ido41-root) at -O1 reproduces the frames, the homing and the prologues exactly, but puts a
  switch's compare chain or jump-table dispatch after the cases, string literals in .data, folds
  `buf[1]` into `0x45($sp)` and narrows `c & ~4` to `andi 0xFB`; the ROM has the dispatch first,
  literals in .rdata, `addiu $t7, $sp, 0x44; lbu 1($t7)` and `addiu $at, $zero, -5; and`: a later
  3.x code generator (IDO 5.x-like). No such compiler is in the tree.
- The Sony libraries (0x800122E0 on) are the **PsyQ SDK's**, built with GCC and SN's assembler:
  `sw $ra, 16($sp)` with $s0 lowest (GCC frames), temporaries in $v0/$v1/$a*, never $t6-$t9;
  intra-function `j` instead of `b` (146 of them; 2.11 code has none: an ASPSX trait), string
  literals in .rdata, `$Id: ... $` idents behind a `static char *`. (tools/fingerprint.py's
  "MIPS 2.11" verdict comes from one mflo-first divide in this part; it doesn't apply.)
- Hand-written assembly assembles fine with 2.11's as: the 16 BIOS stubs and libc's setjmp/longjmp
  are source (src/scph5903/vcd/).

So the C objects are splat listings for now (data as listings too, one piece per owner). C for
them needs those compilers: a 3.x cc with the IDO 5-style switch placement and .rdata literals for
the module's own code, and the PsyQ GCC (2.6/2.7-era, with an ASPSX-compatible assembler) for the
libraries. The 1996 libraries differ a lot from the shell's 1995 ones (intr.c 1.73 dispatches
through a callback table; sys.c 1.120 through a driver table `vcd_gpu_driver`), so even with GCC
they get their own sources, not shell variants.

## Fill between the parts of an image

DTL-H2000's unused ROM is erased space (0xFF, an unprogrammed EPROM): layout pieces with
`fill: 0xFF`, generated by the build. The v1.0-v2.0 images instead carry stale bytes after their ROM
data and kernel, left in the image builder's buffer by earlier builds (an older build of the ROM
code, and a ROM monitor's help text close to DTL-H2000's): documented garbage, committed as
src/scph1000/stale/*.s so the image builds without a ROM. From v2.1 on those areas are zero.

## The v4.x shells (2026-11-27)

Packed in the ROM (stub, payload, decompressor: src/shellpack/, docs/shell-porting.md "Packed
shells"); configure splits the unpacked image, so their shell.yaml offsets are unpacked-image
offsets. Six descriptions cover the nine BIOSes: v40 (SCPH-7000), v41 (SCPH-7001, 7002 and the Net
Yaroze's 7000W, whose libmcrd functions are only in another order), v43 (SCPH-100), v44
(SCPH-101/102 v4.4), v45 (SCPH-101/102 v4.5); the three PS one shells have one layout (v4.3J 0x20
lower and v4.5 0x10 higher than v4.4). All nine build byte-exact.

From C so far: the libraries (libgte, libgpu, libsnd, libspu, libcd, libetc, the libapi stubs:
five new ones for libmcrd), disccheck, jingle, font, kanji, genimage, vram, swdraw, bgfx, median,
fixmath/transform (hand-written), tim, sprite, object, shape, libmcrd (src/shell/libmcrd/: mcrd.c
and the step stack mcrdstep.c) and scopecap.c everywhere; also menuinit, intro, display, logo,
notps (v4.0J), ring/bitmap (v4.0J, v4.1), menu (v4.0J, v4.1), and all of v4.0J's shell code up to
pointer: main, menu, dispbuf, cdplayer, cdctrl, memcard (mc_select_entry in mcselect.c, included
where each shell defines it: v4.0J moved it to the end), framequeue, pointer; all of v4.1's
shell code from main to pointer (memcard included: the icon upload split out of
mc_load_file_headers_step is mc_upload_icons, the PAL icon grid mc_icon_positions_pal) and its
notps, logo, intro and display (2026-11-28). Since then (2026-11-28, later) also from C in every
v4.x shell: the CORDIC libgte object (src/shell/libgte/cordic.c: RotMatrixC, cordic_sincos with
the 0x9B7 gain, csin/ccos, clog, csqrt, catan; all matching) and the sound scope's control code
(src/shell/scope.c, below); the menudata of v4.0J and v4.1 (menudata.c: the cursor first, no
malloc-failure strings, MENU_IMAGES 64 KB higher, v4.1's VRAM split in menu_screens; v4.0J the
Japanese menus, MENU_JA); in the PS one shells grid (scph1002/shell/grid.c), bitmap.c without the
flood fill (as in the European shells), ring.c's ring primitives, bgimage.c (gen_noise_image,
gen_ring_image and the flood fill, one object there) and dbuf.c (DBUF_SIZE 0x20F0).
Since then (2026-11-28, last) the PS one shells' main, menu, menuinit, dispbuf, cdplayer, their
menus (src/scph100/shell/menudata.c) and pointer are from C too: all of their 2.11 code is C.
Still listings: only the PsyQ GCC sound scope graphics in every v4.x shell (out of scope).

The PS one shells' main .. pointer (SHELL_PSONE blocks; v4.3J, v4.4 and v4.5 the same code but
for one v4.5 change): v4.1's code in the European shells' direction.
- main.c: shell_main picks the PAL or NTSC main menu items (menu_items_main_pal: the PAL icons
  menu_cd_icon_pal/menu_card_icon_pal) and no-disc rectangles (menu_rects_nodisc_pal) and sets
  obj_select_scale_off (as SHELL_EU); shell_format_bios_version sets the strict license check
  except on an "A" ROM; on PAL the license text may be either of SCEE's two
  (shell_license_ref_text_eu/_eu2; .data from intro_logo_tmd on). The frame loop resets
  shell_screen_height, fades the jingle out (as SHELL_EU), writes both buffers' PAL display
  heights (`D_800EA912 = D_800EBD32 = (shell_screen_height - 2) / 2;`: the chained assignment
  gives the ROM's short sign extension) and draws the background (dbuf_draw_background).
- menu.c: v4.x's scope check, the European reverb reset; the no-disc screen also gets the red
  background (menu_init_bg_polygon_alt on both buffers). v4.5 only: the no-disc screen also
  wants the lid closed.
- menuinit.c: the European version on dbuf_init_env, sized by shell_screen_height, its images
  in other colours and places (six more solid images); menu_init_bg_polygon_alt (red quads, red
  grids: menu_grid_color_dark/light are unsigned char, so 0x96 is one constant with the quads').
- dispbuf.c: dbuf_flip and the European quads and grids.
- cdplayer.c: the European reverb buttons and fade-in (CDP_REVERB: cdp_handle_reverb_button,
  cdp_fade_volume_step; the bss statics as SHELL_EU without the unreferenced words), the European
  track button sizes and minus sign, track 21's button (sprite 0x79), PAL_H/PAL_Y with a scale of
  1 (`(h) * 1`: uopt keeps the two identical arms then), mc_handle_confirm_dialog back to the copy
  button when no file is chosen, menu_setup_screen cutting the no-disc screen from its own 2bpp
  sheet (menu_nodisc_image_psone, the PAL one menu_nodisc_shadow_psone), packed images at
  0x801C4A00.
- pointer.c (PTR_EU = SHELL_EU or SHELL_PSONE): the European debug stubs 1-10 and 16, stub 1
  empty, 11-15 gone (with ptr_unused_f04/f10 and ptr_debug_flag); the European bounds, the
  confirm dialog's YES/NO at the screen's bottom, the reverb marker one line higher.
NON_MATCHING in the PS one shells: obj_init_from_packed_image, menu_setup_screen,
cdp_highlight_transport_button, cdp_shuffle_tracks, cdp_update_transport_highlight,
ptr_hit_test_buttons, ptr_check_hot_buttons, ptr_poll_pad, ptr_update_press_anim_and_draw (as in
the other shells) and ptr_init_cursor_sprites (PS one only: without v4.1's stub 11 call uopt
shares the constant 1 differently). menu_build_buttons and cdp_update_time_display match here
(no `ret`/`idx` declared); the former now matches in v4.1 too.

The sound scope (scope.c, names ours): SELECT in the CD player. scope_update is the frame loop
while it runs; the pad drives the PsyQ graphics (sgfx_* in the symbol files, the functions of
the listing it calls) except the shoulder buttons and START (CD player). It has four pulsing
corner markers (gen_ring_image rings made sprites, scope_marker/scope_pulse) and a recorder of
the pad (scope_events, 900 events of time/length/buttons): CROSS+R1 records, CROSS+L1 plays back,
CROSS+R2/L2 save/load it to/from a memory card file "BPLAYSTATION" (header scope_save, title
"SoundScope" in Shift-JIS, icon = the three menu_wave_tile assets, checksum). v4.1 on: sgfx_start
gets shell_is_pal, the pointer and markers follow shell_screen_height, the file type follows PAL
(not the strict license check), a full recording ends instead of stopping; PS one: the random
skip loop counts to (scope_frame_count & 0xFF), the rings render at 0x801C4A00, v4.4/v4.5 VSync
between them. NON_MATCHING everywhere: scope_enable, scope_rewind (one store scheduled),
scope_card_save (a constant in $v1), scope_checksum (the ROM's loop pointer is biased by -0x2AA4),
scope_poll_pad, scope_record_key (register allocation), scope_make_sprite (stack layout).
SCPH-7000W's graphics block has one function elsewhere: bios/shell/v41/symbol_addrs.scph7000w.txt
(configure appends bios/shell/<id>/symbol_addrs.<bios>.txt; later lines win) gives its sgfx_*.

v4.1's changes to v4.0J's code (the #ifdef SHELL_V41ON blocks): the PAL screen through
shell_screen_height (480, or 512 on PAL: set in shell_main) and per-item stretches (cdplayer.c
PAL_H/PAL_Y: h * 512 / 440, y * 512 / 440 - 28; pointer.c's panel rectangles), the environments,
background and frame submission moved to the dbuf_* helpers, the frame switch and the queue reset
as framequeue functions of their own (gfx_present_queued_frame for the sound scope), the hardware
registers by address, fewer unreferenced words in .data/.bss, and no dead locals where SCPH-5501's
sources need them for its frames (main, menuinit, ptr_poll_input, cdp_handle_number_key): when a
v4.1 frame is smaller than the C gives, look for a dead local first. NON_MATCHING for v4.1 only:
cdp_highlight_transport_button and cdp_shuffle_tracks (loop/register allocation),
cdp_update_time_display and cdp_update_transport_highlight (stack layout: frames 8 bytes
smaller than the C gives, no dead local to drop), mc_upload_icons (new in v4.1: register allocation); the rest are SCPH-5501's or v4.0J's
own NON_MATCHING functions. Further v4.1 changes: memcard's icon grid and label sprites move on
PAL (mc_icon_positions_pal, PAL_Y), mc_card_status_table shrinks; notps, logo and intro use one
set of sprites/meshes for both buffers and the dbuf_*/disp_present helpers (display.c is down
to six functions, no .data); the logo has PAL images (logo_tim_0_pal/1_pal) and a taller mesh
(logo_mesh_height); the intro resets shell_screen_height to 480. The object table is followed by
the sound scope's buffers (scope_buffer), the sprite pool 0x2800 later (as in v4.0J).
The PS one shells (SHELL_PSONE) run v4.1's code with the European shells' icon-menu habits in
the memory card manager: the button and its two shadow objects (as SHELL_EU, without the
debug-stub calls or button depths), the European icon grid and label position for NTSC and PAL
alike, labels not moved on PAL; the CD player's track buttons sized as in the European shells; the NotPS screen always shows its first logo; the boot logo has
its own PAL second image and small image. Their display buffers are 0x20F0 apart (v4.1: 0x1420).
Frames: 2.11 often keeps a slot for a declared local even when it lives in a register (in declaration
order from the top): mc_start_copy_all and logo_build_mesh_objects match with their locals
reordered or an unused `b`, disp_fade_bg_in/out with unused accumulators `ar, ag, ab`, so a
frame that is a few words off may want a declaration, not a dead array. A chained assignment
`a = b = x;` stores `a` first.

Link order of the new code: v4.0J pointer, GCC graphics, scopecap, libmcrd, sound scope; v4.1
pointer, libmcrd, GCC graphics, scopecap, sound scope; PS one pointer, libmcrd, scopecap, the rest.

What is new or different from SCPH-5501's code:
- Sony's libmcrd (memory card library: "libmcrd: event overflow", "Access Denied. : ...") is
  0x8003F510-0x80041840 (v4.1 addresses) and **2.x code**, from C now (src/shell/libmcrd/, 42 of
  51 functions matching, the same bytes in every v4.x shell). Two objects (the step stack from
  0x80041710 is its own); as a library its sections are padded to 8 bytes, not 16: the step
  stack's .data and .bss start where the first object's 16-padded sections end, and in v4.0J the
  GCC data ends 8 bytes into the line where libmcrd's starts (mcrd.c keeps those two words). Its
  card initialisation is the card manager's (menu_card_lib_ready). After it, 0x80041840-0x8004A690 is new graphics code (rsin/
  rcos, a sprite pool) that tools/fingerprint.py calls "3.x" for its `or` moves but which is
  PsyQ GCC-built (intra-function `j`, temporaries in $v0/$v1/$a*, $ra at 0x10 of a 0x18 frame,
  leaf functions saving s-registers at 0($sp)): an SN assembler that emits `or` for move, a newer
  SDK than the Video CD module's (`addu`). Neither MIPS 3.10 nor 3.11 comes near it; it stays a
  listing. From 0x8004A6C0 on it is 2.x code again.
- No heap: InitHeap/malloc stubs are gone; obj_init_from_packed_image builds its TIM in a fixed
  buffer (0x801DFA00 in v4.0J); the CD player's two interrupt hooks are a .bss array the caller
  passes (cdp_install/remove_event_handlers(cdp_hook_buf)); the menu images are built 64 KB
  higher (0x801B0000, v4.0J).
- The CD player's sound scope (SELECT in the CD player; scope_enable/scope_update, its graphics
  PsyQ GCC code): the frame loop hands it the frame while it runs (scope_active), the frame queue
  takes a per-frame mode (bit 0: draw the list in place, bit 1: ResetGraph(1) first) and starts an
  SPU capture DMA with the next frame (gfx_capture_spu); the CD player's events and command
  buffers became cdctrl.c statics, the frame queue's state framequeue.c statics.
- libgte gains ratan2 (its own object) with an atan table in .data before transform.s's data.
- v4.1 on: PAL screen offsets (objects' y scaled 512/440 - 28, a PAL card-icon grid, shapes
  centred on a screen-height variable), a new VRAM page split, "VRAM is Full!!!", STP bits set in
  the TIM before upload (also v4.0J), a restructured display layer (display.c shrinks; notps and
  the menus call new buffer functions).
- v4.0J: its own grey boot logos (each TIM followed by a zero word), spr_init_from_tim mode 0 for
  the logo and NotPS images.

### MIPS cc 3.11 (RISC/os 5.01) and the Video CD module (smoke test, 2026-11-28)

tools/irix4cc runs RISC/os 5.01's cc 3.11 (`IRIX4_OS=riscos5`: rld replaced by mapping the
quickstarted libc/libbsd/libmld at their fixed addresses; see tools/irix4cc README). On drafts of
the module's own functions at -O1 it fixes three of IDO 4.1's (3.10) four differences (switch
dispatch first, `buf[1]` via a base register, `&~4` via `addiu $at,-5; and`): 5 of 8 drafts match
exactly, 3 match except the frame. Still wrong in 3.11: string literals in .data (the ROM: .rdata),
and functions saving only $ra get an 8-byte larger frame than the ROM's ($ra at out-area+4 there).
So the module's compiler is a 3.x later than 3.11 (or a 3.11 ugen with those two changes).

## The ROM font in every BIOS

The font area is the same glyphs in every BIOS (src/font/font_[a-e].inc); the Japanese shells'
data run past 0x64000, so their font piece starts at 0x66000. What differs is the version text at
0x7FF32: the version and copyright strings in a zero-filled 0x60-byte block written over the
glyphs (v1.0J has none, so the glyphs show). v3.0J's longer copyright took 0x70 bytes, and v4.0J's
block was written over v3.0J's: its tail still holds v3.0J's "Inc.". src/font/font.s has the
table, keyed by BIOS ID. (The v1.0J/v1.1J font pieces come with their shells' port.)

## PsyQ-built code stays a listing (policy)

Code built with the PsyQ SDK's GCC and ASPSX (SCPH-5903's 1996 libraries; the v4.x shells' sound
scope graphics block, rsin/rcos and the sprite pool) is out of this project's scope: it isn't the
BIOS toolchain's output, and the PsyQ libraries are their own subject. Those pieces are kept as
objects in the link (splat listings with their own names and data), which is an honest
description of what they are. tools/fingerprint.py identifies them by their intra-function `j`.

## The v1.x shells: SCPH-1000 (v1.0J) and SCPH-3000 (v1.1J) (2026-11-28)

Both are described piece by piece and build byte-exact: v1.1J in bios/shell/jp11 (configure.py
SHELLS), v1.0J in the base target's own bios/scph1000/ files (SHELLS maps scph1000 to the shell id
jp10, so its NON_MATCHING files are `*.jp10.s` and never shadow the derived shells' lookups).
Macros: SHELL_JP11, SHELL_JP10, SHELL_V1X (both; part of SHELL_JP). Where v1.x behaves like v2.0
the SHELL_V20/SHELL_US20 conditions read `|| defined(SHELL_V1X)`.

Layout: the Japanese v2.1 link order (no pointer.c, tim.c after object.c, pad.c before sio.c), no
genimage.c, a 16-byte card/memset difference in the libapi stubs (v1.1: an A(2Bh) memset stub;
v1.0: B(3Fh) puts and seven uncached-jump wrappers for the card calls at 0x80059160, which the
5501 names _card_info/_card_auto/B__new_card denote there). libgte's transform.s is three
objects (transform, rottrans, rotnclip): v1.1 links rotnclip before rottrans; v1.0 has an older
libgte (transform, regs, rottrans, regmat, rotnclip in that order, older code) and an older
fixmath. After the shell's .data (v1.1: to 0x64410, v1.0: to 0x64C00) the image holds stale bytes
up to the font (an earlier build's libraries; `bin` pieces for now). Data quirks: the license
TMD sits after logo.c's data (intro's object or one of its own), memcard's button names are in
cdctrl.c's data, several files order their data differently.

From C (both unless noted): font, kanji, tim, shape, ring, vram, bitmap, bgfx, swdraw, median, the
hand-written GTE code (v1.1), libgte regs/regmat (v1.1), libspu (all, siv.c split from spu.c),
libsnd mvol, libcd (v1.1), libetc sio, the libapi stubs (v1.1), sprite, display, jingle, logo,
memcard, notps, intro, object, libetc pad.c 1.10 and intr.c 1.21 (own sources in
src/scph1000/shell/libetc/: the same code in both shells), and in v1.1 also main, menu,
menuinit, dispbuf, cdplayer, cdctrl, framequeue, disccheck. NON_MATCHING per shell:
gfx_dump_queued_packets and cdp_recheck_disc (v1.x-only functions, one register each),
sio_init_port (v1.x, scheduling), spr_init_from_image (v1.0, $t9/$t0 exchanged),
notps_build_text_sprites (v1.x: register allocation, as in the later shells), and, as in every
shell, intro_unpack_model, obj_update_and_draw_all and obj_duplicate_group.

v1.1's application code (2026-11-28): shell_main has no PAL or license options (heap at
0x80166000, SystemError for a bad controller, returns int); the frame loop draws the
not-a-PlayStation-disc screen twice, stops the CD and hangs there; shell_format_bios_version reads
fixed 32/59-character fields. 0x96A8-byte display buffers: OT, a block-fill background, a 15x15
grid of six POLY_F4 cells, the ring and 64 LINE_F2s (initialised, never drawn); the two solid
images are rendered inline in menu_init_display_buffers (no genimage.c), and gfx_submit_buffer
draws directly (no frame queue). The object table has 80 objects of 0x680 bytes (no u14/u18
header words), followed by the selection stack, which is the third argument of the update
callbacks (OBJ_END). intro keeps its polygons in the display buffers (two 0x3F60-byte buffers)
and moves the camera in steps (intro_camera_step); its data holds the licence model as the
disc's seven sectors (the TMD, then 0xFF), and its last variables are the four words that font.c
used to hold (the other shells' font_unused_80d0 is the end of intro.c's translation vector too).

v1.0 differs again: intro calls SetGraphDebug and prints "ps_logo_1();" around the scene, its data
order is matrices, model, strings, then rotation/translation; main.c (shell_main, the frame loop,
the disc check, an empty shell_set_post_code, then menu.c's two functions in the same listing
piece) prints debugging text and has no version banner, menu_poll_frame has a 0xFB hold timer.

The old libraries (2026-11-28, own sources: different library revisions, not shell variants):
src/scph1000/shell/libgpu/sys.c 1.16 (no function table; a 16-entry command queue whose image
transfers take their RECT from a ring of 16 buffers; a counter timeout; the OT and environment
dumps; a fixed horizontal display range in PutDispEnv), ext.c 1.15 and prim.c 1.15 (CheckPrim
there), font.c 1.15 (v1.1 only: FntLoad/FntOpen/FntPrint/FntFlush/SetDumpFnt, the built-in font
as fntdata.h) and src/scph1000/shell/libsnd/voice.c. Each file's .data, .rodata and .bss come from
the C. **The v1.x libsnd voice object was compiled with MIPS cc 2.0 (NEWS-OS CC.200), not 2.11**:
frames of functions with a homed parameter are 8 bytes smaller (no reserved slot), and with
tools/news/cc200 the later library's voice.c plus two changes (SsUtSetReverbDepth sets the reverb
depth through SpuSetReverbModeParam; snd_vm_set_voice_regs keeps the register offset in
snd_vm_cur.regofs) compiles 20 of its 24 functions to the ROM's code; 2.11 matches 11. The build
has no cc 2.0, so the other 13 are NON_MATCHING with that note (a per-file cc 2.0 would turn 9 of
them into matches; cc 2.0's cpp has no #elif). libgpu and the shells' own code are 2.11 code.
v1.0's disc check (disc_check_license with debugging printfs and POST codes 4-8,
disc_poll_status/disc_read_sector that examine the CD error status) is C under SHELL_JP10 in
src/shell/disccheck.c (v1.0's "framequeue" piece: v1.0 has no frame queue object there).

NON_MATCHING added: libgpu sys.c _dws, _drs, SetDrawEnv (as the later library's), PutDispEnv
(frame, a dead clamp); voice.c (13, see above); disc_read_sector (v1.0: frame/locals).

v1.0 from C since (2026-11-28, second pass): the libapi stubs (A_strcpy and B_puts stubs of their
own; the seven card calls through uncached-jump wrappers, src/scph1000/shell/libapi/cardcall.s),
fixmath and libgte (the later code without the repeated GTE reads, `#ifndef SHELL_JP10`, except
MulMatrix/MulMatrix2/MulRotMatrix's doubled TRX clears; regs.s and regmat.c between rottrans.s
and rotnclip.s; regmat.c's TransposeMatrix written out and the sine table its .data,
src/shell/libgte/sintable.h), libcd (src/scph1000/shell/libcd/cdrom.c: before
cd_clear_param_fifo; CD_init sends CdlInit and waits), and own revisions of the application
files in src/scph1000/shell/: main.c, menu.c and cdctrl.c (five CD events, CD_init retried, the
disc-less state set in place, simpler track logic, no firmware check). The menu work area is one
object at 0x800FCC50 (the background's state, then the B buttons' sprites at +0xCD4: main.c's
frame loop indexes them from its start).

NON_MATCHING added (v1.0): menu_poll_card_status (uopt keeps menu_current_screen in a register),
cdp_play_track (play_state/play_index registers swapped), cdp_poll_events (an empty if/else chain
the ROM keeps, frame 8 bytes bigger); as in every shell gte_matrix_orthonormalize and
cd_toc_gettn_result.

v1.0 from C since (2026-11-28, third pass), so the v1.0 shell has no listings left:
menuinit.c and dispbuf.c (shared, `SHELL_JP10`): the lit background grid's set-up (the cube's
corners and face normals, menu_set_light, the grid colours from a 16x16 table, the fog distance,
and menu_init_stub's v1.0 body, which v1.1 emptied) and the grid's drawing helpers after
gfx_submit_buffer (menu_init_cube_prims, the only one called; a height-map scroll, a debugging
line list, a lit cube of flat or textured quads), split at 16-byte padding from a small animation
object (src/scph1000/shell/anim.c, initialised by menu_init_stub, never stepped). The menu work
area at 0x800FCC50 is one struct, MENUWORK (main.c, menu.c, menuinit.c, dispbuf.c, cdplayer.c):
matrices, per-point wave amplitudes, the cube (corners, normals, face colours), the grid's
rotation/translation, flags (bg_mode, bg_phase, lit, fog_far), the 15x15 cell colours, the
animation, then the B buttons' sprites at +0xCD4. cdplayer is an own revision,
src/scph1000/shell/cdplayer.c (it starts with menu_bg_step, writes status-line messages through
an empty cdp_show_message, shows the program step, has 0x34-byte Items, eight empty left-over
functions and its own byte copy; the old L_ "functions" were jump-table case labels and
cdp_clear_display the head of cdp_reset_display_state), and the data from 0x421F0 to cdctrl's is
src/scph1000/shell/menudata.c (the status-line texts interleaved with the images, the tables,
menu_screens; two image headers are two bytes shorter than their TIMs: the next text starts
there, assets.py `size:`).

NON_MATCHING added (v1.0): gfx_flip_display_buffer (the ROM keeps the sprite tables' addresses
and 0x3FE out of registers), menu_add_line (register numbering), menu_bg_step (one scheduling
slot), cdp_handle_number_key (v kept in $v1 and spilled), cdp_cycle_time_display (switch
layout; the same-shaped cdp_cycle_repeat_mode matches), cdp_handle_pad_buttons (cdp_play_state
reloaded per test), and, as in the other shells, menu_setup_screen,
cdp_highlight_transport_button, cdp_shuffle_tracks, cdp_recheck_disc.

v1.1's menudata from C too (2026-11-28), its last listing, so neither v1.x shell has listings
left: the data from 0x41440 to cdctrl's is the same src/scph1000/shell/menudata.c (`SHELL_JP10`
for v1.0's parts). v1.1 has no status-line texts (the images are back to back, the cursor first),
no CheckShellOpen() format and no unused game strings; its main menu and CD player button sheets
are new (176x47, the later shells' menu_main_btn_tim_ja/menu_cdp_btn_tim_ja), its card manager
image stores the same words as v1.0's; the tables are v1.0's except that the card manager's slot
buttons and file rows moved a few pixels (CARD_SLOT_X1/X2, CARD_FILE_Y1-3, in both the Items and
the B buttons).

Behaviour differences found so far (v1.x): no PAL handling anywhere; display buffers with a
4096-entry OT and a block-fill background; a stopped CD player re-reads the disc after the lid
was opened; the card manager initialises the pad with PadInit; v1.0 clears freed directory
entries by value (no effect) and keys off the voices through a wrong SPU base (0x801F1C00).
