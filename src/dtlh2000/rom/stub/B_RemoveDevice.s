/*
 * dtlh2000/rom/stub/B_RemoveDevice: BIOS call stub (B_RemoveDevice): jump to the B0 dispatcher with function B(48h)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_RemoveDevice
	.globl	B_RemoveDevice
B_RemoveDevice:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x48		/* (delay slot) function B(48h) */
	nop			/* pad the stub to 16 bytes */
	.end	B_RemoveDevice
