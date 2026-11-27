/*
 * kernel/stub/A__exit: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: A__exit
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A__exit
	.globl	A__exit
A__exit:
	li	t2, 0xA0
	j	t2
	li	t1, 0x3A
	nop
	.end	A__exit

