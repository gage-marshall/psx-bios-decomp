/*
 * dtlh2000/kernel/stub/C_0B: BIOS call stub (C_0B): jump to the C0 dispatcher with function C(0Bh)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	C_0B
	.globl	C_0B
C_0B:
	li	t2, 0xC0		/* the C0 dispatcher */
	j	t2
	li	t1, 0xB		/* (delay slot) function C(0Bh) */
	nop			/* pad the stub to 16 bytes */
	.end	C_0B
