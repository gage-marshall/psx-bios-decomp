/*
 * dtlh2000/rom/stub/A_50: BIOS call stub (A_50): jump to the A0 dispatcher with function A(50h)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_50
	.globl	A_50
A_50:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x50		/* (delay slot) function A(50h) */
	nop			/* pad the stub to 16 bytes */
	.end	A_50
