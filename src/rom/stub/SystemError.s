/*
 * rom/stub/SystemError: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: SystemError
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	SystemError
	.globl	SystemError
SystemError:
	li	t2, 0xA0
	j	t2
	li	t1, 0xA1
	nop
	.end	SystemError

