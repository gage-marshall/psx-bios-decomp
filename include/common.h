#ifndef COMMON_H
#define COMMON_H

#include "version.h"

typedef signed char s8;
typedef unsigned char u8;
typedef signed short s16;
typedef unsigned short u16;
typedef signed int s32;
typedef unsigned int u32;

#define NULL ((void *)0)

/*
 * MIPS 2.10 has no inline asm, so asm-processor's GLOBAL_ASM can't be used: a C file goes
 * into the build only once every function in it matches (unfinished files live in wip/).
 */

#endif
