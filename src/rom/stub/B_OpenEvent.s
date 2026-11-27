/*
 * rom/stub/B_OpenEvent: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B_OpenEvent
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_OpenEvent
	.globl	B_OpenEvent
B_OpenEvent:
	li	t2, 0xB0
	j	t2
	li	t1, 0x8
	nop
	.end	B_OpenEvent

