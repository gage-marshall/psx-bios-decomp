/*
 * dtlh2000/rom/stub/B_delete: BIOS call stub (B_delete): jump to the B0 dispatcher with function B(45h)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_delete
	.globl	B_delete
B_delete:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x45		/* (delay slot) function B(45h) */
	nop			/* pad the stub to 16 bytes */
	.end	B_delete
