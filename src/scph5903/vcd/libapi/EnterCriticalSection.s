/*
 * scph5903/vcd/libapi/EnterCriticalSection: kernel entry stub of the Video CD module (Sony libapi, 0x80018830).
 * Can't be written in C: a syscall with the function number in a0.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* vcd_EnterCriticalSection: syscall 0 with a0 = 1: EnterCriticalSection() */
	.ent	vcd_EnterCriticalSection
	.globl	vcd_EnterCriticalSection
vcd_EnterCriticalSection:
	li	a0, 0x1		/* syscall function 1: EnterCriticalSection */
	syscall			/* the kernel's exception handler dispatches on a0 */
	j	ra
	nop
	.end	vcd_EnterCriticalSection
