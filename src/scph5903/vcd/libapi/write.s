/*
 * scph5903/vcd/libapi/write: BIOS call stub of the Video CD module (Sony libapi, 0x80018870).
 * As in the shell's libapi: jump to the 0xB0 dispatcher with the function number in t1 (in the
 * delay slot); the BIOS function returns straight to the caller. 16 bytes with the nop padding.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* vcd_write: call BIOS B(35h) write(fd, buf, n) */
	.ent	vcd_write
	.globl	vcd_write
vcd_write:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x35		/* (delay slot) function B(35h): write */
	nop			/* pad the stub to 16 bytes */
	.end	vcd_write
