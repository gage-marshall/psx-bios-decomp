/*
 * rom/stub/B_UnDeliverEvent: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B_UnDeliverEvent
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_UnDeliverEvent
	.globl	B_UnDeliverEvent
B_UnDeliverEvent:
	li	t2, 0xB0
	j	t2
	li	t1, 0x20
	nop
	.end	B_UnDeliverEvent

