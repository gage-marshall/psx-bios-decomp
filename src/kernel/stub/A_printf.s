/*
 * kernel/stub/A_printf: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: A_printf
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_printf
	.globl	A_printf
A_printf:
	li	t2, 0xA0
	j	t2
	li	t1, 0x3F
	nop
	.end	A_printf

