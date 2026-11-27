/*
 * dtlh2000/rom/stub/A_6E: BIOS call stub (A_6E): jump to the A0 dispatcher with function A(6Eh)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_6E
	.globl	A_6E
A_6E:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x6E		/* (delay slot) function A(6Eh) */
	nop			/* pad the stub to 16 bytes */
	.end	A_6E
