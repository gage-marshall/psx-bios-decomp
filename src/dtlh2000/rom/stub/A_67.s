/*
 * dtlh2000/rom/stub/A_67: BIOS call stub (A_67): jump to the A0 dispatcher with function A(67h)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_67
	.globl	A_67
A_67:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x67		/* (delay slot) function A(67h) */
	nop			/* pad the stub to 16 bytes */
	.end	A_67
