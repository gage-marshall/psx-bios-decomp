/*
 * rom/clearram: clear_user_ram: zero the user part of RAM.
 * Functions: clear_user_ram
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	clear_user_ram
	.globl	clear_user_ram
clear_user_ram:
	la	t1, D_A0010000
	move	t2, sp
	lui	$at, (0xA0000000 >> 16)
	or	t2, t2, $at
LBFC0D864:
	sw	zero, 0x0(t1)
	addi	t1, t1, 0x4
	bne	t1, t2, LBFC0D864
	nop
	j	ra
	nop
	nop
	.end	clear_user_ram

