/*
 * rom/stub/B_ReturnFromException: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B_ReturnFromException
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_ReturnFromException
	.globl	B_ReturnFromException
B_ReturnFromException:
	li	t2, 0xB0
	j	t2
	li	t1, 0x17
	nop
	.end	B_ReturnFromException

