/*
 * shell/libapi/ChangeClearRCnt: libapi BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: func_8005AC30
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	func_8005AC30
	.globl	func_8005AC30
func_8005AC30:
	li	t2, 0xC0
	j	t2
	li	t1, 0xA
	nop
	.end	func_8005AC30

