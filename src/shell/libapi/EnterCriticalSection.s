/*
 * libapi: kernel entry stubs. Neither can be written in C.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* SYS_EnterCriticalSection: syscall 0 with a0 = 1 */
	.ent	SYS_EnterCriticalSection
	.globl	SYS_EnterCriticalSection
SYS_EnterCriticalSection:
	li	a0, 0x1		/* syscall function 1: EnterCriticalSection */
	syscall			/* the kernel's exception handler dispatches on a0 */
	j	ra
	nop
	.end	SYS_EnterCriticalSection

/* B_erase: BIOS B0 table jump stub, function 0x45: t2 = 0xB0, t1 = 0x45 */
	.ent	B_erase
	.globl	B_erase
B_erase:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x45		/* (delay slot) function B(45h): erase */
	nop			/* pad the stub to 16 bytes */
	.end	B_erase

