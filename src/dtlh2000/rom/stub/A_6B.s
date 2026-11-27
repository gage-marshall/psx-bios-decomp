/*
 * dtlh2000/rom/stub/A_6B: BIOS call stub (A_6B): jump to the A0 dispatcher with function A(6Bh)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_6B
	.globl	A_6B
A_6B:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x6B		/* (delay slot) function A(6Bh) */
	nop			/* pad the stub to 16 bytes */
	.end	A_6B
