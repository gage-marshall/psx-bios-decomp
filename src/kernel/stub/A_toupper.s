/*
 * kernel/stub/A_toupper: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: A_toupper
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_toupper
	.globl	A_toupper
A_toupper:
	li	t2, 0xA0
	j	t2
	li	t1, 0x25
	nop
	.end	A_toupper

