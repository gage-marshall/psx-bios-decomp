/*
 * shell/libapi/A_memset: BIOS call stub, only in the v1.x Japanese shells (SCPH-1000/3000; later
 * shells have none). See A_28.s for how the stubs work.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* A_memset: call BIOS A(2Bh) memset() */
	.ent	A_memset
	.globl	A_memset
A_memset:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x2B		/* (delay slot) function A(2Bh): memset */
	nop			/* pad the stub to 16 bytes */
	.end	A_memset
