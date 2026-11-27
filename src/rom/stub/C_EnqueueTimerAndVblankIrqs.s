/*
 * rom/stub/C_EnqueueTimerAndVblankIrqs: BIOS call stub (C_EnqueueTimerAndVblankIrqs).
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

/* C_EnqueueTimerAndVblankIrqs: call BIOS C(00h) EnqueueTimerAndVblankIrqs() */
	.ent	C_EnqueueTimerAndVblankIrqs
	.globl	C_EnqueueTimerAndVblankIrqs
C_EnqueueTimerAndVblankIrqs:
	li	t2, 0xC0		/* the C0 dispatcher */
	j	t2
	li	t1, 0x0		/* (delay slot) function C(00h): EnqueueTimerAndVblankIrqs */
	nop			/* pad the stub to 16 bytes */
	.end	C_EnqueueTimerAndVblankIrqs

