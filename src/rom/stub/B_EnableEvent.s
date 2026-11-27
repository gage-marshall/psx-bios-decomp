/*
 * rom/stub/B_EnableEvent: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B_EnableEvent
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_EnableEvent
	.globl	B_EnableEvent
B_EnableEvent:
	li	t2, 0xB0
	j	t2
	li	t1, 0xC
	nop
	.end	B_EnableEvent

