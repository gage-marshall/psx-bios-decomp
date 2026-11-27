/*
 * dtlh2000/kernel/stub/b_23_stub: BIOS call stub (b_23_stub): jump to the B0 dispatcher with function B(23h)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	b_23_stub
	.globl	b_23_stub
b_23_stub:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x23		/* (delay slot) function B(23h) */
	nop			/* pad the stub to 16 bytes */
	.end	b_23_stub
