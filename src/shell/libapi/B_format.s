/*
 * shell/libapi/B_format: BIOS call stub, new in the v4.x shells (libmcrd's calls).
 * See malloc.s for how the stubs work.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* B_format: call BIOS B(41h) format() */
	.ent	B_format
	.globl	B_format
B_format:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x41		/* (delay slot) function B(41h): format */
	nop			/* pad the stub to 16 bytes */
	.end	B_format
