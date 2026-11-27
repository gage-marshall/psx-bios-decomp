/*
 * dtlh2000/rom/stub/B_PrintInstalledDevices: BIOS call stub (B_PrintInstalledDevices): jump to the B0 dispatcher with function B(49h)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_PrintInstalledDevices
	.globl	B_PrintInstalledDevices
B_PrintInstalledDevices:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x49		/* (delay slot) function B(49h) */
	nop			/* pad the stub to 16 bytes */
	.end	B_PrintInstalledDevices
