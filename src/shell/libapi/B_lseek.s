/*
 * shell/libapi/B_lseek: BIOS call stub, new in the v4.x shells (libmcrd's calls).
 * See malloc.s for how the stubs work.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* B_lseek: call BIOS B(33h) lseek() */
	.ent	B_lseek
	.globl	B_lseek
B_lseek:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x33		/* (delay slot) function B(33h): lseek */
	nop			/* pad the stub to 16 bytes */
	.end	B_lseek
