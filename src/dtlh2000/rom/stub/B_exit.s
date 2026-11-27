/*
 * dtlh2000/rom/stub/B_exit: BIOS call stub (B_exit): jump to the B0 dispatcher with function B(38h)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_exit
	.globl	B_exit
B_exit:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x38		/* (delay slot) function B(38h) */
	nop			/* pad the stub to 16 bytes */
	.end	B_exit
