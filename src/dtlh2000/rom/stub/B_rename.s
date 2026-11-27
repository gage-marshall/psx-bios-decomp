/*
 * dtlh2000/rom/stub/B_rename: BIOS call stub (B_rename): jump to the B0 dispatcher with function B(44h)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_rename
	.globl	B_rename
B_rename:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x44		/* (delay slot) function B(44h) */
	nop			/* pad the stub to 16 bytes */
	.end	B_rename
