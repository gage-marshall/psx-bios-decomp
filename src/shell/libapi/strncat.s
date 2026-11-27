/*
 * shell/libapi/strncat: libapi BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: func_8005AAA0
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	func_8005AAA0
	.globl	func_8005AAA0
func_8005AAA0:
	li	t2, 0xA0
	j	t2
	li	t1, 0x16
	nop
	.end	func_8005AAA0

