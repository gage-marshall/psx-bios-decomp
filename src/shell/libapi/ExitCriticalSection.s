/*
 * libapi: kernel entry stubs. Neither can be written in C.
 */
#include "regdef.h"
#include "version.h"

	.set	noreorder
	.set	noat
	.text

/* SYS_ExitCriticalSection: syscall 0 with a0 = 2 */
	.ent	SYS_ExitCriticalSection
	.globl	SYS_ExitCriticalSection
SYS_ExitCriticalSection:
	li	a0, 0x2		/* syscall function 2: ExitCriticalSection */
	syscall			/* the kernel's exception handler dispatches on a0 */
	j	ra
	nop
	.end	SYS_ExitCriticalSection

#ifndef SHELL_JP10	/* (v1.0J: A_strcpy is a separate object, A_strcpy.s) */
/* A_strcpy: BIOS A0 table jump stub, function 0x19: t2 = 0xA0, t1 = 0x19 */
	.ent	A_strcpy
	.globl	A_strcpy
A_strcpy:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x19		/* (delay slot) function A(19h): strcpy */
	nop			/* pad the stub to 16 bytes */
	.end	A_strcpy
#endif
