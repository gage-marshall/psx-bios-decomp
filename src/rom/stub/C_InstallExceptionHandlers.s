/*
 * rom/stub/C_InstallExceptionHandlers: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: C_InstallExceptionHandlers
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	C_InstallExceptionHandlers
	.globl	C_InstallExceptionHandlers
C_InstallExceptionHandlers:
	li	t2, 0xC0
	j	t2
	li	t1, 0x7
	nop
	.end	C_InstallExceptionHandlers

