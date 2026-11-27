/*
 * rom/stub/B__card_read: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B__card_read
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B__card_read
	.globl	B__card_read
B__card_read:
	li	t2, 0xB0
	j	t2
	li	t1, 0x4F
	nop
	.end	B__card_read

