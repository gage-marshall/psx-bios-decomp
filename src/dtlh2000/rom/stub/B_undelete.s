/*
 * dtlh2000/rom/stub/B_undelete: BIOS call stub (B_undelete): jump to the B0 dispatcher with function B(46h)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_undelete
	.globl	B_undelete
B_undelete:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x46		/* (delay slot) function B(46h) */
	nop			/* pad the stub to 16 bytes */
	.end	B_undelete
