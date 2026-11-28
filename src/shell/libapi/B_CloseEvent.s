/*
 * shell/libapi/B_CloseEvent: BIOS call stub (B_CloseEvent).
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

/* B_CloseEvent: call BIOS B(09h) CloseEvent() */
	.ent	B_CloseEvent
	.globl	B_CloseEvent
B_CloseEvent:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x9		/* (delay slot) function B(09h): CloseEvent */
	nop			/* pad the stub to 16 bytes */
	.end	B_CloseEvent

