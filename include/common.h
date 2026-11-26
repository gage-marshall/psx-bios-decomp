#ifndef COMMON_H
#define COMMON_H

typedef signed char s8;
typedef unsigned char u8;
typedef signed short s16;
typedef unsigned short u16;
typedef signed int s32;
typedef unsigned int u32;

#define NULL ((void *)0)

/*
 * The BIOS compiler (a MIPS release between 2.10 and 3.10) leaves 8 bytes just below a
 * function's first stack-resident local (an address-taken scalar, a volatile or an array).
 * MIPS 2.10 doesn't. Writing FRAME_GAP; next to that local's declaration (usually just after
 * it) gives 2.10 the same frame layout. It holds nothing and is never used.
 */
#define FRAME_GAP char frame_gap_[8]

/*
 * MIPS 2.10 has no inline asm, so asm-processor's GLOBAL_ASM can't be used: a C file goes
 * into the build only once every function in it matches (unfinished files live in wip/).
 */

#endif
