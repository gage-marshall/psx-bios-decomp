/*
 * rom/stub/ExitCriticalSection: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: ExitCriticalSection, _exit, SystemErrorUnresolvedException, GetSysSp
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	ExitCriticalSection
	.globl	ExitCriticalSection
ExitCriticalSection:
	li	a0, 0x2
	syscall
	j	ra
	nop
	.end	ExitCriticalSection

	.ent	_exit
	.globl	_exit
_exit:
	li	t2, 0xA0
	j	t2
	li	t1, 0x3A
	nop
	.end	_exit

	.ent	SystemErrorUnresolvedException
	.globl	SystemErrorUnresolvedException
SystemErrorUnresolvedException:
	li	t2, 0xA0
	j	t2
	li	t1, 0x40
	nop
	li	t2, 0xA0
	j	t2
	li	t1, 0x4F
	nop
	li	t2, 0xA0
	j	t2
	li	t1, 0x50
	nop
	.end	SystemErrorUnresolvedException

	.ent	GetSysSp
	.globl	GetSysSp
GetSysSp:
	li	t2, 0xA0
	j	t2
	li	t1, 0x52
	nop
	li	t2, 0xA0
	j	t2
	li	t1, 0x53
	nop
	li	t2, 0xA0
	j	t2
	li	t1, 0x9A
	nop
	li	t2, 0xA0
	j	t2
	li	t1, 0x9B
	nop
	.end	GetSysSp

