/*
 * dtlh2000/rom/stub/A_6F: BIOS call stub (A_6F): jump to the A0 dispatcher with function A(6Fh)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_6F
	.globl	A_6F
A_6F:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x6F		/* (delay slot) function A(6Fh) */
	nop			/* pad the stub to 16 bytes */
	.end	A_6F
