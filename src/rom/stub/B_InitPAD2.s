/*
 * rom/stub/B_InitPAD2: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B_InitPAD2
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_InitPAD2
	.globl	B_InitPAD2
B_InitPAD2:
	li	t2, 0xB0
	j	t2
	li	t1, 0x12
	nop
	.end	B_InitPAD2

