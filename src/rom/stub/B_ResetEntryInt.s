/*
 * rom/stub/B_ResetEntryInt: BIOS call stub (B_ResetEntryInt).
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

/* B_ResetEntryInt: call BIOS B(18h) ResetEntryInt() */
	.ent	B_ResetEntryInt
	.globl	B_ResetEntryInt
B_ResetEntryInt:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x18		/* (delay slot) function B(18h): ResetEntryInt */
	nop			/* pad the stub to 16 bytes */
	.end	B_ResetEntryInt

