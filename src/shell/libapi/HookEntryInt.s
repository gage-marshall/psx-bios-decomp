/*
 * shell/libapi/HookEntryInt: libapi BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: func_8005AC20
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	func_8005AC20
	.globl	func_8005AC20
func_8005AC20:
	li	t2, 0xB0
	j	t2
	li	t1, 0x19
	nop
	.end	func_8005AC20

