/*
 * rom/stub/C_EnqueueSyscallHandler: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: C_EnqueueSyscallHandler
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	C_EnqueueSyscallHandler
	.globl	C_EnqueueSyscallHandler
C_EnqueueSyscallHandler:
	li	t2, 0xC0
	j	t2
	li	t1, 0x1
	nop
	.end	C_EnqueueSyscallHandler

