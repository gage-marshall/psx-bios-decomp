/*
 * rom/stub/C__cdevinput: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: C__cdevinput
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	C__cdevinput
	.globl	C__cdevinput
C__cdevinput:
	li	t2, 0xC0
	j	t2
	li	t1, 0x15
	nop
	.end	C__cdevinput

