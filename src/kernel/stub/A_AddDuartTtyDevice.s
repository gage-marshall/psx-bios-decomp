/*
 * kernel/stub/A_AddDuartTtyDevice: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: A_AddDuartTtyDevice
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_AddDuartTtyDevice
	.globl	A_AddDuartTtyDevice
A_AddDuartTtyDevice:
	li	t2, 0xA0
	j	t2
	li	t1, 0x98
	nop
	.end	A_AddDuartTtyDevice

