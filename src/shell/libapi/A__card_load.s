/*
 * shell/libapi/A__card_load: BIOS call stub, new in the v4.x shells (libmcrd's calls).
 * See malloc.s for how the stubs work.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* A__card_load: call BIOS A(ACh) _card_load() */
	.ent	A__card_load
	.globl	A__card_load
A__card_load:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0xAC		/* (delay slot) function A(ACh): _card_load */
	nop			/* pad the stub to 16 bytes */
	.end	A__card_load
