/*
 * scph5903/vcd/libapi/SysEnqIntRP: BIOS call stub of the Video CD module (Sony libapi, 0x80018790).
 * As in the shell's libapi: jump to the 0xC0 dispatcher with the function number in t1 (in the
 * delay slot); the BIOS function returns straight to the caller. 16 bytes with the nop padding.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* vcd_SysEnqIntRP: call BIOS C(02h) SysEnqIntRP(priority, struct) */
	.ent	vcd_SysEnqIntRP
	.globl	vcd_SysEnqIntRP
vcd_SysEnqIntRP:
	li	t2, 0xC0		/* the C0 dispatcher */
	j	t2
	li	t1, 0x2		/* (delay slot) function C(02h): SysEnqIntRP */
	nop			/* pad the stub to 16 bytes */
	.end	vcd_SysEnqIntRP
