/*
 * rom/stub/C__ioabort: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: C__ioabort
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	C__ioabort
	.globl	C__ioabort
C__ioabort:
	li	t2, 0xC0
	j	t2
	li	t1, 0x19
	nop
	.end	C__ioabort

