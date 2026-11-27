/*
 * rom/stub/A_CdAsyncReadSector: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: A_CdAsyncReadSector
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_CdAsyncReadSector
	.globl	A_CdAsyncReadSector
A_CdAsyncReadSector:
	li	t2, 0xA0
	j	t2
	li	t1, 0x7E
	nop
	.end	A_CdAsyncReadSector

