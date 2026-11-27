/*
 * dtlh2000/rom/stub/B_gets: BIOS call stub (B_gets): jump to the B0 dispatcher with function B(3Eh)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_gets
	.globl	B_gets
B_gets:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x3E		/* (delay slot) function B(3Eh) */
	nop			/* pad the stub to 16 bytes */
	.end	B_gets
