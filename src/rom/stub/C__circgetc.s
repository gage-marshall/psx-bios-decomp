/*
 * rom/stub/C__circgetc: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: C__circgetc
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	C__circgetc
	.globl	C__circgetc
C__circgetc:
	li	t2, 0xC0
	j	t2
	li	t1, 0x17
	nop
	.end	C__circgetc

