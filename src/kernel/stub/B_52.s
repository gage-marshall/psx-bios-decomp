/*
 * kernel/stub/B_52: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B_52
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_52
	.globl	B_52
B_52:
	li	t2, 0xB0
	j	t2
	li	t1, 0x52
	nop
	li	t2, 0xB0
	j	t2
	li	t1, 0x5A
	nop
	.end	B_52

