/*
 * dtlh2000/kernel/stub/c_14_stub: BIOS call stub (c_14_stub): jump to the C0 dispatcher with function C(14h)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	c_14_stub
	.globl	c_14_stub
c_14_stub:
	li	t2, 0xC0		/* the C0 dispatcher */
	j	t2
	li	t1, 0x14		/* (delay slot) function C(14h) */
	nop			/* pad the stub to 16 bytes */
	.end	c_14_stub
