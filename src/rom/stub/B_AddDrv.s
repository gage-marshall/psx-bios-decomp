/*
 * rom/stub/B_AddDrv: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B_AddDrv
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_AddDrv
	.globl	B_AddDrv
B_AddDrv:
	li	t2, 0xB0
	j	t2
	li	t1, 0x47
	nop
	.end	B_AddDrv

