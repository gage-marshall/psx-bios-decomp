/*
 * rom/stub/C_InstallDevices: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: C_InstallDevices
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	C_InstallDevices
	.globl	C_InstallDevices
C_InstallDevices:
	li	t2, 0xC0
	j	t2
	li	t1, 0x12
	nop
	.end	C_InstallDevices

