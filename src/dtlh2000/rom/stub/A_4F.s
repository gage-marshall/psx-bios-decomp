/*
 * dtlh2000/rom/stub/A_4F: BIOS call stub (A_4F): jump to the A0 dispatcher with function A(4Fh)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_4F
	.globl	A_4F
A_4F:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x4F		/* (delay slot) function A(4Fh) */
	nop			/* pad the stub to 16 bytes */
	.end	A_4F
