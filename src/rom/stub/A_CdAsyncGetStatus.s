/*
 * rom/stub/A_CdAsyncGetStatus: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: A_CdAsyncGetStatus
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_CdAsyncGetStatus
	.globl	A_CdAsyncGetStatus
A_CdAsyncGetStatus:
	li	t2, 0xA0
	j	t2
	li	t1, 0x7C
	nop
	.end	A_CdAsyncGetStatus

