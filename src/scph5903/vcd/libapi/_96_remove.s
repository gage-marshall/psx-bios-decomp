/*
 * scph5903/vcd/libapi/_96_remove: BIOS call stub of the Video CD module (Sony libapi, 0x800187f0).
 * As in the shell's libapi: jump to the 0xA0 dispatcher with the function number in t1 (in the
 * delay slot); the BIOS function returns straight to the caller. 16 bytes with the nop padding.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* vcd__96_remove: call BIOS A(72h) _96_remove() */
	.ent	vcd__96_remove
	.globl	vcd__96_remove
vcd__96_remove:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x72		/* (delay slot) function A(72h): _96_remove */
	nop			/* pad the stub to 16 bytes */
	.end	vcd__96_remove
