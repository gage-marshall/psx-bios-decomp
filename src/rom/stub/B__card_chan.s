/*
 * rom/stub/B__card_chan: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B__card_chan
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B__card_chan
	.globl	B__card_chan
B__card_chan:
	li	t2, 0xB0
	j	t2
	li	t1, 0x58
	nop
	.end	B__card_chan

