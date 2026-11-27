/*
 * rom/stub/EnterCriticalSection: BIOS call stubs (EnterCriticalSection, B_DeliverEvent).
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

/* EnterCriticalSection: EnterCriticalSection through syscall 1 */
	.ent	EnterCriticalSection
	.globl	EnterCriticalSection
EnterCriticalSection:
	li	a0, 0x1		/* syscall function 1: EnterCriticalSection */
	syscall			/* the kernel's exception handler dispatches on a0 */
	j	ra
	nop
	.end	EnterCriticalSection

/* B_DeliverEvent: call BIOS B(07h) DeliverEvent() */
	.ent	B_DeliverEvent
	.globl	B_DeliverEvent
B_DeliverEvent:
	li	t2, 0xB0		/* the B0 dispatcher */
	j	t2
	li	t1, 0x7		/* (delay slot) function B(07h): DeliverEvent */
	nop			/* pad the stub to 16 bytes */
	.end	B_DeliverEvent

