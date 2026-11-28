/*
 * scph5903/vcd/libapi/PAD_dr: BIOS call stub of the Video CD module (Sony libapi, 0x800187c0).
 * As in the shell's libapi: jump to the 0xB0 dispatcher with the function number in t1 (in the
 * delay slot); the BIOS function returns straight to the caller. 16 bytes with the nop padding.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* vcd_PAD_dr: call BIOS B(16h) PAD_dr() */
	.ent	vcd_PAD_dr
	.globl	vcd_PAD_dr
vcd_PAD_dr:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x16		/* (delay slot) function B(16h): PAD_dr */
	nop			/* pad the stub to 16 bytes */
	.end	vcd_PAD_dr
