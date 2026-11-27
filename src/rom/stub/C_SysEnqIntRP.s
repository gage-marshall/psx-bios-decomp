/*
 * rom/stub/C_SysEnqIntRP: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: C_SysEnqIntRP
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	C_SysEnqIntRP
	.globl	C_SysEnqIntRP
C_SysEnqIntRP:
	li	t2, 0xC0
	j	t2
	li	t1, 0x2
	nop
	.end	C_SysEnqIntRP

