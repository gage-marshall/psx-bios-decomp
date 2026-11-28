/*
 * shell/libapi/A_card_write_test: BIOS call stub, new in the v4.x shells (libmcrd's calls).
 * See malloc.s for how the stubs work.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* A_card_write_test: call BIOS A(AFh) card_write_test() */
	.ent	A_card_write_test
	.globl	A_card_write_test
A_card_write_test:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0xAF		/* (delay slot) function A(AFh): card_write_test */
	nop			/* pad the stub to 16 bytes */
	.end	A_card_write_test
