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
 * Non-decompiled functions inside a C file are spliced in by asm-processor:
 *     #pragma GLOBAL_ASM("asm/nonmatchings/rom/boot/func_BFC01A90.s")
 * (IDO's preprocessor can't emit #pragma from a macro, so write it out.)
 */

#endif
