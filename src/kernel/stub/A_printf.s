/*
 * kernel/stub/A_printf: BIOS call stub (A_printf).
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

/* A_printf: call BIOS A(3Fh) printf() */
	.ent	A_printf
	.globl	A_printf
A_printf:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x3F		/* (delay slot) function A(3Fh): printf */
	nop			/* pad the stub to 16 bytes */
	.end	A_printf

