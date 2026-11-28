/*
 * shell/libapi/A_strcpy: BIOS call stub (A_strcpy), v1.0J (later shells: in ExitCriticalSection.s).
 * See malloc.s for how the stubs work.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* A_strcpy: call BIOS A(19h) strcpy() */
	.ent	A_strcpy
	.globl	A_strcpy
A_strcpy:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x19		/* (delay slot) function A(19h): strcpy */
	nop			/* pad the stub to 16 bytes */
	.end	A_strcpy
