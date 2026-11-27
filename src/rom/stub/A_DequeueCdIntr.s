/*
 * rom/stub/A_DequeueCdIntr: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: A_DequeueCdIntr
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_DequeueCdIntr
	.globl	A_DequeueCdIntr
A_DequeueCdIntr:
	li	t2, 0xA0
	j	t2
	li	t1, 0xA3
	nop
	.end	A_DequeueCdIntr

