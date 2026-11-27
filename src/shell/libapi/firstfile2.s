/*
 * shell/libapi/firstfile2: libapi BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: func_8005AA70
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	func_8005AA70
	.globl	func_8005AA70
func_8005AA70:
	li	t2, 0xB0
	j	t2
	li	t1, 0x42
	nop
	.end	func_8005AA70

