/*
 * rom/stub/B__new_card: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B__new_card
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B__new_card
	.globl	B__new_card
B__new_card:
	li	t2, 0xB0
	j	t2
	li	t1, 0x50
	nop
	.end	B__new_card

