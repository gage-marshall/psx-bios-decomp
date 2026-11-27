/*
 * rom/stub/B_close: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B_close
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_close
	.globl	B_close
B_close:
	li	t2, 0xB0
	j	t2
	li	t1, 0x36
	nop
	.end	B_close

