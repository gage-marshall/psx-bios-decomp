/*
 * dtlh2000/kernel/stub/k_EnterCriticalSection: EnterCriticalSection through the syscall exception (function number in a0; see
 * dtlh2000/rom/stub/EnterCriticalSection.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	k_EnterCriticalSection
	.globl	k_EnterCriticalSection
k_EnterCriticalSection:
	li	a0, 0x1		/* syscall function 1: EnterCriticalSection */
	syscall
	j	ra
	nop
	.end	k_EnterCriticalSection
