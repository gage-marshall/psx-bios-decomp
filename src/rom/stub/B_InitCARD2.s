/*
 * rom/stub/B_InitCARD2: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B_InitCARD2
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_InitCARD2
	.globl	B_InitCARD2
B_InitCARD2:
	li	t2, 0xB0
	j	t2
	li	t1, 0x4A
	nop
	.end	B_InitCARD2

