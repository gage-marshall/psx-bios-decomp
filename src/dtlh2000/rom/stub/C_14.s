/*
 * dtlh2000/rom/stub/C_14: BIOS call stub (C_14): jump to the C0 dispatcher with function C(14h)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	C_14
	.globl	C_14
C_14:
	li	t2, 0xC0		/* the C0 dispatcher */
	j	t2
	li	t1, 0x14		/* (delay slot) function C(14h) */
	nop			/* pad the stub to 16 bytes */
	.end	C_14
