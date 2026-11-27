/*
 * rom/stub/C_KernelRedirect: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: C_KernelRedirect
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	C_KernelRedirect
	.globl	C_KernelRedirect
C_KernelRedirect:
	li	t2, 0xC0
	j	t2
	li	t1, 0x1B
	nop
	.end	C_KernelRedirect

