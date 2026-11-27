/*
 * shell/libapi/_bu_init: BIOS call stub (func_8005A9D0).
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

/* func_8005A9D0: call BIOS A(70h) _bu_init() */
	.ent	func_8005A9D0
	.globl	func_8005A9D0
func_8005A9D0:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x70		/* (delay slot) function A(70h): _bu_init */
	nop			/* pad the stub to 16 bytes */
	.end	func_8005A9D0

