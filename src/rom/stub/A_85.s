/*
 * rom/stub/A_85: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: A_85
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_85
	.globl	A_85
A_85:
	li	t2, 0xA0
	j	t2
	li	t1, 0x85
	nop
	.end	A_85

