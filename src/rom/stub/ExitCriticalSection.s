/*
 * rom/stub/ExitCriticalSection: BIOS call stubs (ExitCriticalSection, _exit, SystemErrorUnresolvedException, GetSysSp).
 * All BIOS functions are reached through three dispatchers at fixed RAM addresses (0xA0,
 * 0xB0, 0xC0, copied there at boot): a caller jumps there with the function number in t1
 * and its arguments in a0-a3 as usual, and the dispatcher calls entry t1 of that table, which
 * returns straight to the caller. Each stub is 16 bytes (li t2; jr t2; li t1 in the delay slot;
 * nop padding).
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* ExitCriticalSection: ExitCriticalSection through syscall 2 */
	.ent	ExitCriticalSection
	.globl	ExitCriticalSection
ExitCriticalSection:
	li	a0, 0x2		/* syscall function 2: ExitCriticalSection */
	syscall			/* the kernel's exception handler dispatches on a0 */
	j	ra
	nop
	.end	ExitCriticalSection

/* _exit: call BIOS A(3Ah) _exit() */
	.ent	_exit
	.globl	_exit
_exit:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x3A		/* (delay slot) function A(3Ah): _exit */
	nop			/* pad the stub to 16 bytes */
	.end	_exit

/* SystemErrorUnresolvedException: call BIOS A(40h) SystemErrorUnresolvedException(), followed by 2 more stubs without names of their own */
	.ent	SystemErrorUnresolvedException
	.globl	SystemErrorUnresolvedException
SystemErrorUnresolvedException:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x40		/* (delay slot) function A(40h): SystemErrorUnresolvedException */
	nop			/* pad the stub to 16 bytes */
	.globl	A_4F		/* the A table's A(4Fh) slot points here (see rom/functable.s) */
A_4F:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x4F		/* (delay slot) function A(4Fh) */
	nop			/* pad the stub to 16 bytes */
	.globl	A_50		/* the A table's A(50h) slot points here (see rom/functable.s) */
A_50:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x50		/* (delay slot) function A(50h) */
	nop			/* pad the stub to 16 bytes */
	.end	SystemErrorUnresolvedException

/* GetSysSp: call BIOS A(52h) GetSysSp(), followed by 3 more stubs without names of their own */
	.ent	GetSysSp
	.globl	GetSysSp
GetSysSp:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x52		/* (delay slot) function A(52h): GetSysSp */
	nop			/* pad the stub to 16 bytes */
	.globl	A_53		/* the A table's A(53h) slot points here (see rom/functable.s) */
A_53:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x53		/* (delay slot) function A(53h) */
	nop			/* pad the stub to 16 bytes */
	.globl	A_9A		/* the A table's A(9Ah) slot points here (see rom/functable.s) */
A_9A:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x9A		/* (delay slot) function A(9Ah) */
	nop			/* pad the stub to 16 bytes */
	.globl	A_9B		/* the A table's A(9Bh) slot points here (see rom/functable.s) */
A_9B:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x9B		/* (delay slot) function A(9Bh) */
	nop			/* pad the stub to 16 bytes */
	.end	GetSysSp

