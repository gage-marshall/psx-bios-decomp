/*
 * shell/libapi/EnterCriticalSection: libapi BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: SYS_EnterCriticalSection, B_erase
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	SYS_EnterCriticalSection
	.globl	SYS_EnterCriticalSection
SYS_EnterCriticalSection:
	li	a0, 0x1
	syscall
	j	ra
	nop
	.end	SYS_EnterCriticalSection

	.ent	B_erase
	.globl	B_erase
B_erase:
	li	t2, 0xB0
	j	t2
	li	t1, 0x45
	nop
	.end	B_erase

