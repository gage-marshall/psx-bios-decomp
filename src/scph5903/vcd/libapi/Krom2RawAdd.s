/*
 * scph5903/vcd/libapi/Krom2RawAdd: BIOS call stub of the Video CD module (Sony libapi, 0x80018860).
 * As in the shell's libapi: jump to the 0xB0 dispatcher with the function number in t1 (in the
 * delay slot); the BIOS function returns straight to the caller. 16 bytes with the nop padding.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* vcd_Krom2RawAdd: call BIOS B(51h) Krom2RawAdd(sjis) */
	.ent	vcd_Krom2RawAdd
	.globl	vcd_Krom2RawAdd
vcd_Krom2RawAdd:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x51		/* (delay slot) function B(51h): Krom2RawAdd */
	nop			/* pad the stub to 16 bytes */
	.end	vcd_Krom2RawAdd
