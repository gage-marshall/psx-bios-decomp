/*
 * rom/stub/B_alloc_kernel_memory: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B_alloc_kernel_memory
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_alloc_kernel_memory
	.globl	B_alloc_kernel_memory
B_alloc_kernel_memory:
	li	t2, 0xB0
	j	t2
	li	t1, 0x0
	nop
	.end	B_alloc_kernel_memory

