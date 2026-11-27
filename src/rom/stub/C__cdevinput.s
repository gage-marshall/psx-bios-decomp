/*
 * rom/stub/C__cdevinput: BIOS call stub (C__cdevinput).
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

/* C__cdevinput: call BIOS C(15h) _cdevinput() */
	.ent	C__cdevinput
	.globl	C__cdevinput
C__cdevinput:
	li	t2, 0xC0		/* the C0 dispatcher */
	j	t2
	li	t1, 0x15		/* (delay slot) function C(15h): _cdevinput */
	nop			/* pad the stub to 16 bytes */
	.end	C__cdevinput

