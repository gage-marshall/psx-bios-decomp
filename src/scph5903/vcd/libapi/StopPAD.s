/*
 * scph5903/vcd/libapi/StopPAD: BIOS call stub of the Video CD module (Sony libapi, 0x800187d0).
 * As in the shell's libapi: jump to the 0xB0 dispatcher with the function number in t1 (in the
 * delay slot); the BIOS function returns straight to the caller. 16 bytes with the nop padding.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* vcd_StopPAD: call BIOS B(14h) StopPAD() */
	.ent	vcd_StopPAD
	.globl	vcd_StopPAD
vcd_StopPAD:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x14		/* (delay slot) function B(14h): StopPAD */
	nop			/* pad the stub to 16 bytes */
	.end	vcd_StopPAD
