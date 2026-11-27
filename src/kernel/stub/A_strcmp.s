/*
 * kernel/stub/A_strcmp: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: A_strcmp
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_strcmp
	.globl	A_strcmp
A_strcmp:
	li	t2, 0xA0
	j	t2
	li	t1, 0x17
	nop
	.end	A_strcmp

