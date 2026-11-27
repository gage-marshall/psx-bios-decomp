/*
 * rom/stub/C_get_card_find_mode: BIOS call stub (C_get_card_find_mode).
 * All BIOS functions are reached through three dispatchers at fixed RAM addresses (0xA0,
 * 0xB0, 0xC0, copied there at boot): a caller jumps there with the function number in t1
 * and its arguments in a0-a3 as usual, and the dispatcher calls entry t1 of that table, which
 * returns straight to the caller. Each stub is 16 bytes (li t2; jr t2; li t1 in the delay slot;
 * nop padding).
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* C_get_card_find_mode: call BIOS C(1Dh) get_card_find_mode() */
	.ent	C_get_card_find_mode
	.globl	C_get_card_find_mode
C_get_card_find_mode:
	li	t2, 0xC0		/* the C0 dispatcher */
	j	t2
	li	t1, 0x1D		/* (delay slot) function C(1Dh): get_card_find_mode */
	nop			/* pad the stub to 16 bytes */
	.end	C_get_card_find_mode

