/*
 * shellpack.h: the layout of a packed shell (v4.x BIOSes), shared by stub.s and decompress.s.
 *
 * ROM 0x18000 holds, in this order (the boot code copies it to 0x80030000 and jumps there):
 *   stub          0x4C bytes, runs at SHELL_BASE (stub.s)
 *   payload       the linked shell image, compressed (tools/shell/pack.py), padded to 4 bytes
 *   decompressor  0x110 bytes (decompress.s)
 * The stub copies payload and decompressor up to COPY_BASE and jumps to the decompressor's copy,
 * which unpacks the payload to SHELL_BASE, zeroes from the image's end up to itself and enters it.
 *
 * SHELL_PACKED, the padded payload size, comes from the build: build/<bios>/shellsize.h is
 * written by tools/shell/packrom.py from the payload.
 */
#include "regdef.h"
#include "shellsize.h"

#define SHELL_BASE      0x80030000      /* where the shell runs (and the stub) */
#define STUB_SIZE       0x4C
#define DECOMPRESS_SIZE 0x110
#define COPY_BASE       0x80190000      /* where the stub copies payload and decompressor */
#define DECOMPRESS      (COPY_BASE + SHELL_PACKED)      /* the decompressor's copy */

/* a 32-bit constant as lui + addiu (the low half sign-extends) */
#define HI(x)           ((((x) + 0x8000) >> 16) & 0xFFFF)
#define LO(x)           ((((x) & 0xFFFF) ^ 0x8000) - 0x8000)
/* a j target: as1 takes the low 28 bits (the top 4 come from the jump's own address) */
#define JTARGET(x)      ((x) & 0x0FFFFFFF)
