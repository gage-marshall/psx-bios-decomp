/*
 * dtlh2000/rom/stub/C_FlushStdInOutPut: BIOS call stub (C_FlushStdInOutPut): jump to the C0 dispatcher with function C(13h)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	C_FlushStdInOutPut
	.globl	C_FlushStdInOutPut
C_FlushStdInOutPut:
	li	t2, 0xC0		/* the C0 dispatcher */
	j	t2
	li	t1, 0x13		/* (delay slot) function C(13h) */
	nop			/* pad the stub to 16 bytes */
	.end	C_FlushStdInOutPut
