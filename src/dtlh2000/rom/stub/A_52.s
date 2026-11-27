/*
 * dtlh2000/rom/stub/A_52: BIOS call stub (A_52): jump to the A0 dispatcher with function A(52h)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_52
	.globl	A_52
A_52:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x52		/* (delay slot) function A(52h) */
	nop			/* pad the stub to 16 bytes */
	.end	A_52
