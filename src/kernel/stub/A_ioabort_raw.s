/*
 * kernel/stub/A_ioabort_raw: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: A_ioabort_raw
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_ioabort_raw
	.globl	A_ioabort_raw
A_ioabort_raw:
	li	t2, 0xA0
	j	t2
	li	t1, 0xB2
	nop
	.end	A_ioabort_raw

