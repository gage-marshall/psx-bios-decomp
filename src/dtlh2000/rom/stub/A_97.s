/*
 * dtlh2000/rom/stub/A_97: BIOS call stub (A_97): jump to the A0 dispatcher with function A(97h)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_97
	.globl	A_97
A_97:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x97		/* (delay slot) function A(97h) */
	nop			/* pad the stub to 16 bytes */
	.end	A_97
