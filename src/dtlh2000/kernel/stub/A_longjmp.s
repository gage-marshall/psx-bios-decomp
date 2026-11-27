/*
 * dtlh2000/kernel/stub/A_longjmp: BIOS call stub (A_longjmp): jump to the A0 dispatcher with function A(14h)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_longjmp
	.globl	A_longjmp
A_longjmp:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x14		/* (delay slot) function A(14h) */
	nop			/* pad the stub to 16 bytes */
	.end	A_longjmp
