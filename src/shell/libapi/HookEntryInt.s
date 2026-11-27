/*
 * shell/libapi/HookEntryInt: BIOS call stub (func_8005AC20).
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

/* func_8005AC20: call BIOS B(19h) HookEntryInt() */
	.ent	func_8005AC20
	.globl	func_8005AC20
func_8005AC20:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x19		/* (delay slot) function B(19h): HookEntryInt */
	nop			/* pad the stub to 16 bytes */
	.end	func_8005AC20

