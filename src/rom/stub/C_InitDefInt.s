/*
 * rom/stub/C_InitDefInt: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: C_InitDefInt
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	C_InitDefInt
	.globl	C_InitDefInt
C_InitDefInt:
	li	t2, 0xC0
	j	t2
	li	t1, 0xC
	nop
	.end	C_InitDefInt

