/*
 * rom/stub/A_CdAsyncSeekL: BIOS call stub (A_CdAsyncSeekL).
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

/* A_CdAsyncSeekL: call BIOS A(78h) CdAsyncSeekL() */
	.ent	A_CdAsyncSeekL
	.globl	A_CdAsyncSeekL
A_CdAsyncSeekL:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x78		/* (delay slot) function A(78h): CdAsyncSeekL */
	nop			/* pad the stub to 16 bytes */
	.end	A_CdAsyncSeekL

