/*
 * rom/stub/C_SysInitMemory: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: C_SysInitMemory
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	C_SysInitMemory
	.globl	C_SysInitMemory
C_SysInitMemory:
	li	t2, 0xC0
	j	t2
	li	t1, 0x8
	nop
	.end	C_SysInitMemory

