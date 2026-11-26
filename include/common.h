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
 * Non-decompiled functions inside a C file are spliced in by asm-processor:
 *     #pragma GLOBAL_ASM("asm/nonmatchings/rom/boot/func_BFC01A90.s")
 * (IDO's preprocessor can't emit #pragma from a macro, so write it out.)
 */

#endif
