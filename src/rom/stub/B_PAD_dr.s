/*
 * rom/stub/B_PAD_dr: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B_PAD_dr
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_PAD_dr
	.globl	B_PAD_dr
B_PAD_dr:
	li	t2, 0xB0
	j	t2
	li	t1, 0x16
	nop
	.end	B_PAD_dr

