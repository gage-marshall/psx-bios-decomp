/*
 * dtlh2000/rom/stub/B_puts: BIOS call stub (B_puts): jump to the B0 dispatcher with function B(3Fh)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_puts
	.globl	B_puts
B_puts:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x3F		/* (delay slot) function B(3Fh) */
	nop			/* pad the stub to 16 bytes */
	.end	B_puts
