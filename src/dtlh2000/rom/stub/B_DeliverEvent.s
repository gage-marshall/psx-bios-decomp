/*
 * dtlh2000/rom/stub/B_DeliverEvent: BIOS call stub (B_DeliverEvent): jump to the B0 dispatcher with function B(07h)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_DeliverEvent
	.globl	B_DeliverEvent
B_DeliverEvent:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x7		/* (delay slot) function B(07h) */
	nop			/* pad the stub to 16 bytes */
	.end	B_DeliverEvent
