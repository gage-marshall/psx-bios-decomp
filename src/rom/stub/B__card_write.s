/*
 * rom/stub/B__card_write: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B__card_write
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B__card_write
	.globl	B__card_write
B__card_write:
	li	t2, 0xB0
	j	t2
	li	t1, 0x4E
	nop
	.end	B__card_write

