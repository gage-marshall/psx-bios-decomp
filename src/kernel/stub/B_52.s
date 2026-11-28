/*
 * kernel/stub/B_52: BIOS call stub (B_52).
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

/* B_52: call BIOS B(52h); then b_5a_stub, a stub calling B(5Ah), which is what the B table's
   B(5Ah) slot holds (a call to it would loop: unused) */
	.ent	B_52
	.globl	B_52
B_52:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x52		/* (delay slot) function B(52h) */
	nop			/* pad the stub to 16 bytes */
	.globl	b_5a_stub
b_5a_stub:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x5A		/* (delay slot) function B(5Ah) */
	nop			/* pad the stub to 16 bytes */
	.end	B_52

