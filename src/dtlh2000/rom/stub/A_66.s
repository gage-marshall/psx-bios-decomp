/*
 * dtlh2000/rom/stub/A_66: BIOS call stub (A_66): jump to the A0 dispatcher with function A(66h)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_66
	.globl	A_66
A_66:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x66		/* (delay slot) function A(66h) */
	nop			/* pad the stub to 16 bytes */
	.end	A_66
