/*
 * shell/libapi/B_puts: BIOS call stub (B_puts), v1.0J.
 * See malloc.s for how the stubs work.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* B_puts: call BIOS B(3Fh) puts() */
	.ent	B_puts
	.globl	B_puts
B_puts:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x3F		/* (delay slot) function B(3Fh): puts */
	nop			/* pad the stub to 16 bytes */
	.end	B_puts
