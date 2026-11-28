/*
 * scph5903/vcd/libapi/PAD_init: BIOS call stub of the Video CD module (Sony libapi, 0x800187b0).
 * As in the shell's libapi: jump to the 0xB0 dispatcher with the function number in t1 (in the
 * delay slot); the BIOS function returns straight to the caller. 16 bytes with the nop padding.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* vcd_PAD_init: call BIOS B(15h) PAD_init(type, buffer) */
	.ent	vcd_PAD_init
	.globl	vcd_PAD_init
vcd_PAD_init:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x15		/* (delay slot) function B(15h): PAD_init */
	nop			/* pad the stub to 16 bytes */
	.end	vcd_PAD_init
