/*
 * rom/stub/C_get_card_find_mode: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: C_get_card_find_mode
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	C_get_card_find_mode
	.globl	C_get_card_find_mode
C_get_card_find_mode:
	li	t2, 0xC0
	j	t2
	li	t1, 0x1D
	nop
	.end	C_get_card_find_mode

