/*
 * dtlh2000/kernel/stub/A_add_mwin_driver: BIOS call stub (A_add_mwin_driver): jump to the A0 dispatcher with function A(9Ah)
 * in t1 (see rom/stub/A_85.s). 16 bytes.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	A_add_mwin_driver
	.globl	A_add_mwin_driver
A_add_mwin_driver:
	li	t2, 0xA0		/* the A0 dispatcher */
	j	t2
	li	t1, 0x9A		/* (delay slot) function A(9Ah) */
	nop			/* pad the stub to 16 bytes */
	.end	A_add_mwin_driver
