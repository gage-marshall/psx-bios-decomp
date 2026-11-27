/*
 * rom/stub/B_open: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B_open
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_open
	.globl	B_open
B_open:
	li	t2, 0xB0
	j	t2
	li	t1, 0x32
	nop
	.end	B_open

