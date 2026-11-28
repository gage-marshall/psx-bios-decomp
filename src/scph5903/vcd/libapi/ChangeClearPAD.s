/*
 * scph5903/vcd/libapi/ChangeClearPAD: BIOS call stub of the Video CD module (Sony libapi, 0x800187a0).
 * As in the shell's libapi: jump to the 0xB0 dispatcher with the function number in t1 (in the
 * delay slot); the BIOS function returns straight to the caller. 16 bytes with the nop padding.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* vcd_ChangeClearPAD: call BIOS B(5Bh) ChangeClearPAD(mode) */
	.ent	vcd_ChangeClearPAD
	.globl	vcd_ChangeClearPAD
vcd_ChangeClearPAD:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x5b		/* (delay slot) function B(5Bh): ChangeClearPAD */
	nop			/* pad the stub to 16 bytes */
	.end	vcd_ChangeClearPAD
