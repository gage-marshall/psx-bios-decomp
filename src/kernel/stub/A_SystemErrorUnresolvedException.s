/*
 * kernel/stub/A_SystemErrorUnresolvedException: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: A_SystemErrorUnresolvedException
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_SystemErrorUnresolvedException
	.globl	A_SystemErrorUnresolvedException
A_SystemErrorUnresolvedException:
	li	t2, 0xA0
	j	t2
	li	t1, 0x40
	nop
	.end	A_SystemErrorUnresolvedException

