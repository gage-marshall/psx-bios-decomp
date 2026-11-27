/*
 * rom/stub/B_StartCARD2: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B_StartCARD2
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_StartCARD2
	.globl	B_StartCARD2
B_StartCARD2:
	li	t2, 0xB0
	j	t2
	li	t1, 0x4B
	nop
	.end	B_StartCARD2

