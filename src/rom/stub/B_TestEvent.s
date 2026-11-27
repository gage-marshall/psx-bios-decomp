/*
 * rom/stub/B_TestEvent: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B_TestEvent
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_TestEvent
	.globl	B_TestEvent
B_TestEvent:
	li	t2, 0xB0
	j	t2
	li	t1, 0xB
	nop
	.end	B_TestEvent

