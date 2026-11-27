/*
 * dtlh2000/rom/stub/A_6A: BIOS call stub (A_6A): jump to the A0 dispatcher with function A(6Ah)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_6A
	.globl	A_6A
A_6A:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x6A		/* (delay slot) function A(6Ah) */
	nop			/* pad the stub to 16 bytes */
	.end	A_6A
