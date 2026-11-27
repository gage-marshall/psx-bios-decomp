/*
 * rom/stub/EnterCriticalSection: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: EnterCriticalSection, B_DeliverEvent
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	EnterCriticalSection
	.globl	EnterCriticalSection
EnterCriticalSection:
	li	a0, 0x1
	syscall
	j	ra
	nop
	.end	EnterCriticalSection

	.ent	B_DeliverEvent
	.globl	B_DeliverEvent
B_DeliverEvent:
	li	t2, 0xB0
	j	t2
	li	t1, 0x7
	nop
	.end	B_DeliverEvent

