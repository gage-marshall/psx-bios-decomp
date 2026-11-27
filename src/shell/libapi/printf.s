/*
 * shell/libapi/printf: libapi BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: func_8005A950
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	func_8005A950
	.globl	func_8005A950
func_8005A950:
	li	t2, 0xA0
	j	t2
	li	t1, 0x3F
	nop
	.end	func_8005A950

