/*
 * rom/stub/C_EnqueueTimerAndVblankIrqs: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: C_EnqueueTimerAndVblankIrqs
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	C_EnqueueTimerAndVblankIrqs
	.globl	C_EnqueueTimerAndVblankIrqs
C_EnqueueTimerAndVblankIrqs:
	li	t2, 0xC0
	j	t2
	li	t1, 0x0
	nop
	.end	C_EnqueueTimerAndVblankIrqs

