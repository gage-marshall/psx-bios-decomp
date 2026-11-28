/*
 * shell/libapi/_96_remove: BIOS call stub (_96_remove).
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

/* _96_remove: call BIOS A(72h) _96_remove() */
	.ent	_96_remove
	.globl	_96_remove
_96_remove:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x72		/* (delay slot) function A(72h): _96_remove */
	nop			/* pad the stub to 16 bytes */
	.end	_96_remove

