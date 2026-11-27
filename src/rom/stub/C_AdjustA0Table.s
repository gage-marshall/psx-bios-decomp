/*
 * rom/stub/C_AdjustA0Table: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: C_AdjustA0Table
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	C_AdjustA0Table
	.globl	C_AdjustA0Table
C_AdjustA0Table:
	li	t2, 0xC0
	j	t2
	li	t1, 0x1C
	nop
	.end	C_AdjustA0Table

