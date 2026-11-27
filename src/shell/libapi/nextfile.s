/*
 * shell/libapi/nextfile: libapi BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: func_8005AA80
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	func_8005AA80
	.globl	func_8005AA80
func_8005AA80:
	li	t2, 0xB0
	j	t2
	li	t1, 0x43
	nop
	.end	func_8005AA80

