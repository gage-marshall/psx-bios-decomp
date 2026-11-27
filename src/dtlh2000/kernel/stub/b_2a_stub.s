/*
 * dtlh2000/kernel/stub/b_2a_stub: BIOS call stub (b_2a_stub): jump to the B0 dispatcher with function B(2Ah)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	b_2a_stub
	.globl	b_2a_stub
b_2a_stub:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x2A		/* (delay slot) function B(2Ah) */
	nop			/* pad the stub to 16 bytes */
	.end	b_2a_stub
