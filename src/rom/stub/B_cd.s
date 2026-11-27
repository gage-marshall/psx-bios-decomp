/*
 * rom/stub/B_cd: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: B_cd
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	B_cd
	.globl	B_cd
B_cd:
	li	t2, 0xB0
	j	t2
	li	t1, 0x40
	nop
	.end	B_cd

