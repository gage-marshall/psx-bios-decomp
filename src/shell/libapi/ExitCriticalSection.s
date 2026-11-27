/*
 * shell/libapi/ExitCriticalSection: libapi BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: SYS_ExitCriticalSection, A_strcpy
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	SYS_ExitCriticalSection
	.globl	SYS_ExitCriticalSection
SYS_ExitCriticalSection:
	li	a0, 0x2
	syscall
	j	ra
	nop
	.end	SYS_ExitCriticalSection

	.ent	A_strcpy
	.globl	A_strcpy
A_strcpy:
	li	t2, 0xA0
	j	t2
	li	t1, 0x19
	nop
	.end	A_strcpy

