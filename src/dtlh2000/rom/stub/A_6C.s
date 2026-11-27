/*
 * dtlh2000/rom/stub/A_6C: BIOS call stub (A_6C): jump to the A0 dispatcher with function A(6Ch)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_6C
	.globl	A_6C
A_6C:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x6C		/* (delay slot) function A(6Ch) */
	nop			/* pad the stub to 16 bytes */
	.end	A_6C
