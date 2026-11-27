/*
 * dtlh2000/rom/stub/EnterCriticalSection: BIOS call stubs (EnterCriticalSection,
 * ExitCriticalSection, B_putc), grouped differently from SCPH-5501's rom/stub files.
 * Critical sections go through the syscall exception (function number in a0); BIOS
 * functions through the B0 dispatcher with the function number in t1. 16 bytes each.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	EnterCriticalSection
	.globl	EnterCriticalSection
EnterCriticalSection:
	li	a0, 0x1		/* syscall function 1: EnterCriticalSection */
	syscall			/* the kernel's exception handler dispatches on a0 */
	j	ra
	nop
	.end	EnterCriticalSection

	.ent	ExitCriticalSection
	.globl	ExitCriticalSection
ExitCriticalSection:
	li	a0, 0x2		/* syscall function 2: ExitCriticalSection */
	syscall			/* the kernel's exception handler dispatches on a0 */
	j	ra
	nop
	.end	ExitCriticalSection

	.ent	B_putc
	.globl	B_putc
B_putc:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x3B		/* (delay slot) function B(3Bh): putc */
	nop			/* pad the stub to 16 bytes */
	.end	B_putc

