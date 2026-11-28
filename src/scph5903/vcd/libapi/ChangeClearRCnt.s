/*
 * scph5903/vcd/libapi/ChangeClearRCnt: BIOS call stub of the Video CD module (Sony libapi, 0x80018820).
 * As in the shell's libapi: jump to the 0xC0 dispatcher with the function number in t1 (in the
 * delay slot); the BIOS function returns straight to the caller. 16 bytes with the nop padding.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* vcd_ChangeClearRCnt: call BIOS C(0Ah) ChangeClearRCnt(timer, mode) */
	.ent	vcd_ChangeClearRCnt
	.globl	vcd_ChangeClearRCnt
vcd_ChangeClearRCnt:
	li	t2, 0xC0		/* the C0 dispatcher */
	j	t2
	li	t1, 0xa		/* (delay slot) function C(0Ah): ChangeClearRCnt */
	nop			/* pad the stub to 16 bytes */
	.end	vcd_ChangeClearRCnt
