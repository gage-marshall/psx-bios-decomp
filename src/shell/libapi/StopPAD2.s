/*
 * shell/libapi/StopPAD2: BIOS call stub (StopPAD2).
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

/* StopPAD2: call BIOS B(14h) StopPAD2() */
	.ent	StopPAD2
	.globl	StopPAD2
StopPAD2:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x14		/* (delay slot) function B(14h): StopPAD2 */
	nop			/* pad the stub to 16 bytes */
	.end	StopPAD2

