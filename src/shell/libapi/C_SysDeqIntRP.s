/*
 * shell/libapi/C_SysDeqIntRP: libapi BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: func_8005AA30
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	func_8005AA30
	.globl	func_8005AA30
func_8005AA30:
	li	t2, 0xC0
	j	t2
	li	t1, 0x3
	nop
	.end	func_8005AA30

