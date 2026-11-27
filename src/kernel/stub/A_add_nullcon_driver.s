/*
 * kernel/stub/A_add_nullcon_driver: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: A_add_nullcon_driver
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_add_nullcon_driver
	.globl	A_add_nullcon_driver
A_add_nullcon_driver:
	li	t2, 0xA0
	j	t2
	li	t1, 0x99
	nop
	.end	A_add_nullcon_driver

