/*
 * shell/libapi/strcat: libapi BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: func_8005AA90
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	func_8005AA90
	.globl	func_8005AA90
func_8005AA90:
	li	t2, 0xA0
	j	t2
	li	t1, 0x15
	nop
	.end	func_8005AA90

