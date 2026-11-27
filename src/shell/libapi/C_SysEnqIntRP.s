/*
 * shell/libapi/C_SysEnqIntRP: BIOS call stub (func_8005AA00).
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

/* func_8005AA00: call BIOS C(02h) SysEnqIntRP() */
	.ent	func_8005AA00
	.globl	func_8005AA00
func_8005AA00:
	li	t2, 0xC0		/* the C0 dispatcher */
	j	t2
	li	t1, 0x2		/* (delay slot) function C(02h): SysEnqIntRP */
	nop			/* pad the stub to 16 bytes */
	.end	func_8005AA00

