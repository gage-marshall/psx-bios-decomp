/*
 * scph5903/vcd/libapi/ReturnFromException: BIOS call stub of the Video CD module (Sony libapi, 0x80018810).
 * As in the shell's libapi: jump to the 0xB0 dispatcher with the function number in t1 (in the
 * delay slot); the BIOS function returns straight to the caller. 16 bytes with the nop padding.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* vcd_ReturnFromException: call BIOS B(17h) ReturnFromException() */
	.ent	vcd_ReturnFromException
	.globl	vcd_ReturnFromException
vcd_ReturnFromException:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x17		/* (delay slot) function B(17h): ReturnFromException */
	nop			/* pad the stub to 16 bytes */
	.end	vcd_ReturnFromException
