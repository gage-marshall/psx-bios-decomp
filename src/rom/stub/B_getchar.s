/*
 * rom/stub/B_getchar: BIOS call stub (B_getchar).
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

/* B_getchar: call BIOS B(3Ch) getchar() */
	.ent	B_getchar
	.globl	B_getchar
B_getchar:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x3C		/* (delay slot) function B(3Ch): getchar */
	nop			/* pad the stub to 16 bytes */
	.end	B_getchar

