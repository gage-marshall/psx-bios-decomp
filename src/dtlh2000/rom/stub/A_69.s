/*
 * dtlh2000/rom/stub/A_69: BIOS call stub (A_69): jump to the A0 dispatcher with function A(69h)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_69
	.globl	A_69
A_69:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x69		/* (delay slot) function A(69h) */
	nop			/* pad the stub to 16 bytes */
	.end	A_69
