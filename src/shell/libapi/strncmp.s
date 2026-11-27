/*
 * shell/libapi/strncmp: libapi BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: func_8005AAB0
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	func_8005AAB0
	.globl	func_8005AAB0
func_8005AAB0:
	li	t2, 0xA0
	j	t2
	li	t1, 0x18
	nop
	.end	func_8005AAB0

