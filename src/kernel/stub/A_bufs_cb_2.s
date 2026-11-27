/*
 * kernel/stub/A_bufs_cb_2: BIOS call stub (load the function number and jump through the A0/B0/C0 vector).
 * Functions: A_bufs_cb_2
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_bufs_cb_2
	.globl	A_bufs_cb_2
A_bufs_cb_2:
	li	t2, 0xA0
	j	t2
	li	t1, 0xA9
	nop
	.end	A_bufs_cb_2

