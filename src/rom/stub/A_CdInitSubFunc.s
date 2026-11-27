/*
 * rom/stub/A_CdInitSubFunc: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: A_CdInitSubFunc
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_CdInitSubFunc
	.globl	A_CdInitSubFunc
A_CdInitSubFunc:
	li	t2, 0xA0
	j	t2
	li	t1, 0x95
	nop
	.end	A_CdInitSubFunc

