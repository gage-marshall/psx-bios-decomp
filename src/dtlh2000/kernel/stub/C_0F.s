/*
 * dtlh2000/kernel/stub/C_0F: BIOS call stub (C_0F): jump to the C0 dispatcher with function C(0Fh)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	C_0F
	.globl	C_0F
C_0F:
	li	t2, 0xC0		/* the C0 dispatcher */
	j	t2
	li	t1, 0xF		/* (delay slot) function C(0Fh) */
	nop			/* pad the stub to 16 bytes */
	.end	C_0F
