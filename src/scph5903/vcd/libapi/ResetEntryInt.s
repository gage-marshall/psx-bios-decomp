/*
 * scph5903/vcd/libapi/ResetEntryInt: BIOS call stub of the Video CD module (Sony libapi, 0x80018840).
 * As in the shell's libapi: jump to the 0xB0 dispatcher with the function number in t1 (in the
 * delay slot); the BIOS function returns straight to the caller. 16 bytes with the nop padding.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* vcd_ResetEntryInt: call BIOS B(18h) ResetEntryInt() */
	.ent	vcd_ResetEntryInt
	.globl	vcd_ResetEntryInt
vcd_ResetEntryInt:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x18		/* (delay slot) function B(18h): ResetEntryInt */
	nop			/* pad the stub to 16 bytes */
	.end	vcd_ResetEntryInt
