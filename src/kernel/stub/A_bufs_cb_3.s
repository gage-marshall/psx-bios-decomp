/*
 * kernel/stub/A_bufs_cb_3: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: A_bufs_cb_3
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_bufs_cb_3
	.globl	A_bufs_cb_3
A_bufs_cb_3:
	li	t2, 0xA0
	j	t2
	li	t1, 0xAA
	nop
	.end	A_bufs_cb_3

