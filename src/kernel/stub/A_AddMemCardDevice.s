/*
 * kernel/stub/A_AddMemCardDevice: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: A_AddMemCardDevice
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_AddMemCardDevice
	.globl	A_AddMemCardDevice
A_AddMemCardDevice:
	li	t2, 0xA0
	j	t2
	li	t1, 0x97
	nop
	.end	A_AddMemCardDevice

