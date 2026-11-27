/*
 * rom/stub/C_SysDeqIntRP: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: C_SysDeqIntRP
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	C_SysDeqIntRP
	.globl	C_SysDeqIntRP
C_SysDeqIntRP:
	li	t2, 0xC0
	j	t2
	li	t1, 0x3
	nop
	.end	C_SysDeqIntRP

