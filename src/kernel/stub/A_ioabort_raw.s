/*
 * kernel/stub/A_ioabort_raw: BIOS call stub (A_ioabort_raw).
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

/* A_ioabort_raw: call BIOS A(B2h) ioabort_raw() */
	.ent	A_ioabort_raw
	.globl	A_ioabort_raw
A_ioabort_raw:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0xB2		/* (delay slot) function A(B2h): ioabort_raw */
	nop			/* pad the stub to 16 bytes */
	.end	A_ioabort_raw

