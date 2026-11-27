/*
 * rom/stub/B_getchar: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B_getchar
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_getchar
	.globl	B_getchar
B_getchar:
	li	t2, 0xB0
	j	t2
	li	t1, 0x3C
	nop
	.end	B_getchar

