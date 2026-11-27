/*
 * dtlh2000/rom/stub/B_firstfile: BIOS call stub (B_firstfile): jump to the B0 dispatcher with function B(42h)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_firstfile
	.globl	B_firstfile
B_firstfile:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x42		/* (delay slot) function B(42h) */
	nop			/* pad the stub to 16 bytes */
	.end	B_firstfile
