/*
 * dtlh2000/rom/stub/A_6D: BIOS call stub (A_6D): jump to the A0 dispatcher with function A(6Dh)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_6D
	.globl	A_6D
A_6D:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x6D		/* (delay slot) function A(6Dh) */
	nop			/* pad the stub to 16 bytes */
	.end	A_6D
