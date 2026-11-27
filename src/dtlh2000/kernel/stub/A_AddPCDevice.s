/*
 * dtlh2000/kernel/stub/A_AddPCDevice: BIOS call stub (A_AddPCDevice): jump to the A0 dispatcher with function A(9Bh)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_AddPCDevice
	.globl	A_AddPCDevice
A_AddPCDevice:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x9B		/* (delay slot) function A(9Bh) */
	nop			/* pad the stub to 16 bytes */
	.end	A_AddPCDevice
