/*
 * scph5903/vcd/libapi/ExitCriticalSection: kernel entry stub of the Video CD module (Sony libapi, 0x80018800).
 * Can't be written in C: a syscall with the function number in a0.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* vcd_ExitCriticalSection: syscall 0 with a0 = 2: ExitCriticalSection() */
	.ent	vcd_ExitCriticalSection
	.globl	vcd_ExitCriticalSection
vcd_ExitCriticalSection:
	li	a0, 0x2		/* syscall function 2: ExitCriticalSection */
	syscall			/* the kernel's exception handler dispatches on a0 */
	j	ra
	nop
	.end	vcd_ExitCriticalSection
