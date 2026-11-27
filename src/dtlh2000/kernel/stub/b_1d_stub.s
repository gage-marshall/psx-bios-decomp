/*
 * dtlh2000/kernel/stub/b_1d_stub: BIOS call stub (b_1d_stub): jump to the B0 dispatcher with function B(1Dh)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	b_1d_stub
	.globl	b_1d_stub
b_1d_stub:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x1D		/* (delay slot) function B(1Dh) */
	nop			/* pad the stub to 16 bytes */
	.end	b_1d_stub
