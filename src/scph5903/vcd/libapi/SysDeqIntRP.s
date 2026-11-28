/*
 * scph5903/vcd/libapi/SysDeqIntRP: BIOS call stub of the Video CD module (Sony libapi, 0x80018780).
 * As in the shell's libapi: jump to the 0xC0 dispatcher with the function number in t1 (in the
 * delay slot); the BIOS function returns straight to the caller. 16 bytes with the nop padding.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* vcd_SysDeqIntRP: call BIOS C(03h) SysDeqIntRP(priority, struct) */
	.ent	vcd_SysDeqIntRP
	.globl	vcd_SysDeqIntRP
vcd_SysDeqIntRP:
	li	t2, 0xC0		/* the C0 dispatcher */
	j	t2
	li	t1, 0x3		/* (delay slot) function C(03h): SysDeqIntRP */
	nop			/* pad the stub to 16 bytes */
	.end	vcd_SysDeqIntRP
