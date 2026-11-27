/*
 * rom/stub/B_PAD_init2: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B_PAD_init2
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_PAD_init2
	.globl	B_PAD_init2
B_PAD_init2:
	li	t2, 0xB0
	j	t2
	li	t1, 0x15
	nop
	.end	B_PAD_init2

