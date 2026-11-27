/*
 * rom/stub/C_AdjustA0Table: BIOS call stub (C_AdjustA0Table).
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

/* C_AdjustA0Table: call BIOS C(1Ch) AdjustA0Table() */
	.ent	C_AdjustA0Table
	.globl	C_AdjustA0Table
C_AdjustA0Table:
	li	t2, 0xC0		/* the C0 dispatcher */
	j	t2
	li	t1, 0x1C		/* (delay slot) function C(1Ch): AdjustA0Table */
	nop			/* pad the stub to 16 bytes */
	.end	C_AdjustA0Table

