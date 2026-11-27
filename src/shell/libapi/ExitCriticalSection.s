/*
 * libapi: kernel entry stubs. Neither can be written in C.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* SYS_ExitCriticalSection: syscall 0 with a0 = 2 */
	.ent	SYS_ExitCriticalSection
	.globl	SYS_ExitCriticalSection
SYS_ExitCriticalSection:
	li	a0, 0x2
	syscall
	j	ra
	nop
	.end	SYS_ExitCriticalSection

/* A_strcpy: BIOS A0 table jump stub, function 0x19: t2 = 0xA0, t1 = 0x19 */
	.ent	A_strcpy
	.globl	A_strcpy
A_strcpy:
	li	t2, 0xA0
	j	t2
	li	t1, 0x19
	nop
	.end	A_strcpy

