/*
 * rom/stub/A_CdAsyncSeekL: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: A_CdAsyncSeekL
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_CdAsyncSeekL
	.globl	A_CdAsyncSeekL
A_CdAsyncSeekL:
	li	t2, 0xA0
	j	t2
	li	t1, 0x78
	nop
	.end	A_CdAsyncSeekL

