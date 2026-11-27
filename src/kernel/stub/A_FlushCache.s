/*
 * kernel/stub/A_FlushCache: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: A_FlushCache
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_FlushCache
	.globl	A_FlushCache
A_FlushCache:
	li	t2, 0xA0
	j	t2
	li	t1, 0x44
	nop
	.end	A_FlushCache

