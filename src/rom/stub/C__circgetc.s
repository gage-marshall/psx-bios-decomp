/*
 * rom/stub/C__circgetc: BIOS call stub (C__circgetc).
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

/* C__circgetc: call BIOS C(17h) _circgetc() */
	.ent	C__circgetc
	.globl	C__circgetc
C__circgetc:
	li	t2, 0xC0		/* the C0 dispatcher */
	j	t2
	li	t1, 0x17		/* (delay slot) function C(17h): _circgetc */
	nop			/* pad the stub to 16 bytes */
	.end	C__circgetc

