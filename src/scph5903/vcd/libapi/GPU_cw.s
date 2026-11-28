/*
 * scph5903/vcd/libapi/GPU_cw: BIOS call stub of the Video CD module (Sony libapi, 0x80018850).
 * As in the shell's libapi: jump to the 0xA0 dispatcher with the function number in t1 (in the
 * delay slot); the BIOS function returns straight to the caller. 16 bytes with the nop padding.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* vcd_GPU_cw: call BIOS A(49h) GPU_cw(command) */
	.ent	vcd_GPU_cw
	.globl	vcd_GPU_cw
vcd_GPU_cw:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x49		/* (delay slot) function A(49h): GPU_cw */
	nop			/* pad the stub to 16 bytes */
	.end	vcd_GPU_cw
