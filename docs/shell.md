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
them. A faithful rebuild generates those headers from the extracted `.tim` files
(`tools/shell/assets.py` writes `.tim`, `.png` previews and `.vab` to the untracked
`assets/shell/`). Quirks to keep: three TIM headers state twice the height that is stored (the
next image starts where the stored rows end; the same happens in every BIOS version), and one
image is a sprite sheet with each label twice (normal and highlighted, by palette).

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

## Two toolchains: developers on NEWS, graphics on IRIX? (theory, 2026-11-26)

The BIOS core (ROM + kernel) is built with Sony NEWS-OS's MIPS compilers 2.11 in every version
(see `toolchain.md`). The shells are mostly 2.11 code too, but a minority of their functions were
compiled with MIPS compilers 2.10, the version SGI shipped with IRIX 4.0. The fingerprint is the
divide expansion: 2.10's `as1` places the zero/overflow checks before `mflo`, 2.11's after.

| BIOS | 2.10-built functions found (by divides) | 2.11 |
|---|---|---|
| v1.0-v1.1 | 3 divides | rest |
| v2.0-v3.0 | 5 divides, two functions | rest |
| v4.x | 16-17 divides, a self-contained block | rest |

What the 2.10 code is:

- in SCPH-5501, the "NotPS" screen (draws the "Please insert PlayStation CD-ROM." image) and a
  second display function, both on the boot path, called from the shell entry;
- in v4.x, a self-contained block (0x80041840-0x8004A620 in SCPH-9001) entered from shell main
  right after startup, with two 10-11 KB functions that build GPU primitives at about 15 times
  the shell's average rate, full of screen-coordinate constants (320, 240, 200, 576...);
- none of it touches hardware directly or uses the GTE; it is display layout and drawing code.

What is 2.11 (where a divide shows the style): the core, Sony's libraries (libgpu, libspu), the
memory card and file code, the menu logic.

**Theory:** system and library developers worked on Sony NEWS workstations with NEWS-OS's 2.11
compilers, while the graphics people (boot screens, menu artwork and its drawing code) worked on
SGI IRIX workstations with 2.10, and their objects were linked into the shell. The growing 2.10
share would then be more graphics code over time, not a regression to an older compiler.

**Caveats:** 2.10 and 2.11 differ in very few places (divide/remainder order, `short` argument
sign extension twice, a switch-table offset), so only functions with a variable divide can be
assigned today: 2-5 functions per shell. "All graphics code is 2.10" is not shown yet.

**How to prove or refute it:**

1. Decompile shell files and match each against both compilers (both run natively here): the
   compiler that matches labels the file. If the drawing/screen files consistently need 2.10 and
   the rest 2.11, the theory holds.
2. Compare what the 2.10 code does across versions (v1.0 -> v4.x): if what was added in v4.x is
   graphics (boot screen, menu effects), that supports it.
3. IRIX defaults to unsigned `char`, NEWS-OS to signed: a 2.10 file using plain `char` should
   show `lbu` where 2.11 files show `lb`, independent of divides.

One 2.10-style divide in the SCPH-5501 shell (0x800419B8) tests overflow on the destination
register instead of the dividend; neither compiler reproduces that in a quick test. Open.
