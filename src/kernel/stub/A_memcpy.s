/*
 * kernel/stub/A_memcpy: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: A_memcpy
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_memcpy
	.globl	A_memcpy
A_memcpy:
	li	t2, 0xA0
	j	t2
	li	t1, 0x2A
	nop
	.end	A_memcpy

