/*
 * dtlh2000/kernel/stub/b_21_stub: BIOS call stub (b_21_stub): jump to the B0 dispatcher with function B(21h)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	b_21_stub
	.globl	b_21_stub
b_21_stub:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x21		/* (delay slot) function B(21h) */
	nop			/* pad the stub to 16 bytes */
	.end	b_21_stub
