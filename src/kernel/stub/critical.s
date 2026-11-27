/*
 * kernel/stub/critical: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: k_EnterCriticalSection, k_ExitCriticalSection, C_0B
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	k_EnterCriticalSection
	.globl	k_EnterCriticalSection
k_EnterCriticalSection:
	li	a0, 0x1
	syscall
	j	ra
	nop
	.end	k_EnterCriticalSection

	.ent	k_ExitCriticalSection
	.globl	k_ExitCriticalSection
k_ExitCriticalSection:
	li	a0, 0x2
	syscall
	j	ra
	nop
	.end	k_ExitCriticalSection

	.ent	C_0B
	.globl	C_0B
C_0B:
	li	t2, 0xC0
	j	t2
	li	t1, 0xB
	nop
	li	t2, 0xB0
	j	t2
	li	t1, 0x1A
	nop
	li	t2, 0xB0
	j	t2
	li	t1, 0x1B
	nop
	li	t2, 0xB0
	j	t2
	li	t1, 0x1C
	nop
	li	t2, 0xB0
	j	t2
	li	t1, 0x1D
	nop
	li	t2, 0xB0
	j	t2
	li	t1, 0x1E
	nop
	li	t2, 0xB0
	j	t2
	li	t1, 0x1F
	nop
	li	t2, 0xB0
	j	t2
	li	t1, 0x21
	nop
	li	t2, 0xB0
	j	t2
	li	t1, 0x22
	nop
	li	t2, 0xB0
	j	t2
	li	t1, 0x23
	nop
	li	t2, 0xB0
	j	t2
	li	t1, 0x2A
	nop
	li	t2, 0xB0
	j	t2
	li	t1, 0x2B
	nop
	.end	C_0B

