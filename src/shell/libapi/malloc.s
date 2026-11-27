/*
 * shell/libapi/malloc: libapi BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: func_8005A970
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	func_8005A970
	.globl	func_8005A970
func_8005A970:
	li	t2, 0xA0
	j	t2
	li	t1, 0x33
	nop
	.end	func_8005A970

