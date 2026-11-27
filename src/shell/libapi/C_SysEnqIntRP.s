/*
 * shell/libapi/C_SysEnqIntRP: libapi BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: func_8005AA00
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	func_8005AA00
	.globl	func_8005AA00
func_8005AA00:
	li	t2, 0xC0
	j	t2
	li	t1, 0x2
	nop
	.end	func_8005AA00

