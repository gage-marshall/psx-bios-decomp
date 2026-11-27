/*
 * shell/libapi/strcmp: libapi BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: func_8005A940
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	func_8005A940
	.globl	func_8005A940
func_8005A940:
	li	t2, 0xA0
	j	t2
	li	t1, 0x17
	nop
	.end	func_8005A940

