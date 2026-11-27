/*
 * rom/stub/B_putchar: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B_putchar
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_putchar
	.globl	B_putchar
B_putchar:
	li	t2, 0xB0
	j	t2
	li	t1, 0x3D
	nop
	.end	B_putchar

