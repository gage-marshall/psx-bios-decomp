/*
 * rom/stub/B_write: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B_write
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_write
	.globl	B_write
B_write:
	li	t2, 0xB0
	j	t2
	li	t1, 0x35
	nop
	.end	B_write

