/*
 * dtlh2000/rom/stub/A_70: BIOS call stub (A_70): jump to the A0 dispatcher with function A(70h)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_70
	.globl	A_70
A_70:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x70		/* (delay slot) function A(70h) */
	nop			/* pad the stub to 16 bytes */
	.end	A_70
