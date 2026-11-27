/*
 * dtlh2000/kernel/stub/b_1b_stub: BIOS call stub (b_1b_stub): jump to the B0 dispatcher with function B(1Bh)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	b_1b_stub
	.globl	b_1b_stub
b_1b_stub:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x1B		/* (delay slot) function B(1Bh) */
	nop			/* pad the stub to 16 bytes */
	.end	b_1b_stub
