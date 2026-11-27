/*
 * rom/stub/B_StartPAD2: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B_StartPAD2
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_StartPAD2
	.globl	B_StartPAD2
B_StartPAD2:
	li	t2, 0xB0
	j	t2
	li	t1, 0x13
	nop
	.end	B_StartPAD2

