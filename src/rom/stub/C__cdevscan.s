/*
 * rom/stub/C__cdevscan: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: C__cdevscan
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	C__cdevscan
	.globl	C__cdevscan
C__cdevscan:
	li	t2, 0xC0
	j	t2
	li	t1, 0x16
	nop
	.end	C__cdevscan

