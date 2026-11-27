/*
 * kernel/stub/A_AddCDROMDevice: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: A_AddCDROMDevice
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_AddCDROMDevice
	.globl	A_AddCDROMDevice
A_AddCDROMDevice:
	li	t2, 0xA0
	j	t2
	li	t1, 0x96
	nop
	.end	A_AddCDROMDevice

