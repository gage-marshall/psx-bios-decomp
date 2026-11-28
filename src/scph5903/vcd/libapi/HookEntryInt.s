/*
 * scph5903/vcd/libapi/HookEntryInt: BIOS call stub of the Video CD module (Sony libapi, 0x800187e0).
 * As in the shell's libapi: jump to the 0xB0 dispatcher with the function number in t1 (in the
 * delay slot); the BIOS function returns straight to the caller. 16 bytes with the nop padding.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* vcd_HookEntryInt: call BIOS B(19h) HookEntryInt(jmp_buf) */
	.ent	vcd_HookEntryInt
	.globl	vcd_HookEntryInt
vcd_HookEntryInt:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x19		/* (delay slot) function B(19h): HookEntryInt */
	nop			/* pad the stub to 16 bytes */
	.end	vcd_HookEntryInt
