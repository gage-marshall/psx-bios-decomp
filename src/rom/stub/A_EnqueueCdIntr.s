/*
 * rom/stub/A_EnqueueCdIntr: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: A_EnqueueCdIntr
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_EnqueueCdIntr
	.globl	A_EnqueueCdIntr
A_EnqueueCdIntr:
	li	t2, 0xA0
	j	t2
	li	t1, 0xA2
	nop
	.end	A_EnqueueCdIntr

