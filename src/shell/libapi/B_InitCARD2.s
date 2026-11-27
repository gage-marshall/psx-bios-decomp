/*
 * shell/libapi/B_InitCARD2: libapi BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: func_8005A9A0
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	func_8005A9A0
	.globl	func_8005A9A0
func_8005A9A0:
	li	t2, 0xB0
	j	t2
	li	t1, 0x4A
	nop
	.end	func_8005A9A0

