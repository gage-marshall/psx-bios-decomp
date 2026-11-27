/*
 * dtlh2000/rom/stub/A_68: BIOS call stub (A_68): jump to the A0 dispatcher with function A(68h)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_68
	.globl	A_68
A_68:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x68		/* (delay slot) function A(68h) */
	nop			/* pad the stub to 16 bytes */
	.end	A_68
