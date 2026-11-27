/*
 * dtlh2000/kernel/stub/k_ExitCriticalSection: ExitCriticalSection through the syscall exception (function number in a0; see
 * dtlh2000/rom/stub/EnterCriticalSection.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	k_ExitCriticalSection
	.globl	k_ExitCriticalSection
k_ExitCriticalSection:
	li	a0, 0x2		/* syscall function 2: ExitCriticalSection */
	syscall
	j	ra
	nop
	.end	k_ExitCriticalSection
