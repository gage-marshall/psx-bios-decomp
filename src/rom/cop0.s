/*
 * rom/cop0: Accessors for the stack pointer and the cop0 cause/status registers.
 * Functions: get_sp, get_cause, get_sr, set_sr, rfe_return, delay4_rom
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	get_sp
	.globl	get_sp
get_sp:
	j	ra
	move	v0, sp
	.end	get_sp

	.ent	get_cause
	.globl	get_cause
get_cause:
	mfc0	v0, $13
	nop
	j	ra
	nop
	.end	get_cause

	.ent	get_sr
	.globl	get_sr
get_sr:
	mfc0	v0, $12
	nop
	j	ra
	nop
	.end	get_sr

	.ent	set_sr
	.globl	set_sr
set_sr:
	mtc0	a0, $12
	nop
	j	ra
	nop
	.end	set_sr

	.ent	rfe_return
	.globl	rfe_return
rfe_return:
	j	ra
	rfe
	.end	rfe_return

	.ent	delay4_rom
	.globl	delay4_rom
delay4_rom:
	la	v0, D_A000B068
	sw	zero, 0x0(v0)
	sw	zero, 0x0(v0)
	sw	zero, 0x0(v0)
	j	ra
	sw	zero, 0x0(v0)
	nop
	.end	delay4_rom

