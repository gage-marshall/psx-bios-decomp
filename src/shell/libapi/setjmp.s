/*
 * shell/libapi/setjmp: libapi BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: func_8005AC10
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	func_8005AC10
	.globl	func_8005AC10
func_8005AC10:
	li	t2, 0xA0
	j	t2
	li	t1, 0x13
	nop
	.end	func_8005AC10

