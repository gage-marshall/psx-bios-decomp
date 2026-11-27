/*
 * rom/stub/B_ResetEntryInt: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B_ResetEntryInt
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_ResetEntryInt
	.globl	B_ResetEntryInt
B_ResetEntryInt:
	li	t2, 0xB0
	j	t2
	li	t1, 0x18
	nop
	.end	B_ResetEntryInt

