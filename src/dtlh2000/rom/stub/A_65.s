/*
 * dtlh2000/rom/stub/A_65: BIOS call stub (A_65): jump to the A0 dispatcher with function A(65h)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_65
	.globl	A_65
A_65:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x65		/* (delay slot) function A(65h) */
	nop			/* pad the stub to 16 bytes */
	.end	A_65
