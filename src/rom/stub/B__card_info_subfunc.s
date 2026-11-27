/*
 * rom/stub/B__card_info_subfunc: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B__card_info_subfunc
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B__card_info_subfunc
	.globl	B__card_info_subfunc
B__card_info_subfunc:
	li	t2, 0xB0
	j	t2
	li	t1, 0x4D
	nop
	.end	B__card_info_subfunc

