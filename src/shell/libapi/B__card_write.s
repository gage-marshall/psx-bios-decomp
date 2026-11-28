/*
 * shell/libapi/B__card_write: BIOS call stub, new in the v4.x shells (libmcrd's calls).
 * See malloc.s for how the stubs work.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* B__card_write: call BIOS B(4Eh) _card_write() */
	.ent	B__card_write
	.globl	B__card_write
B__card_write:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x4E		/* (delay slot) function B(4Eh): _card_write */
	nop			/* pad the stub to 16 bytes */
	.end	B__card_write
