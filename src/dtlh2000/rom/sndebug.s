/*
 * dtlh2000/rom/sndebug: hand-written assembly
 * Functions: sn_debug_init, sn_debug_halt
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	sn_debug_init
	.globl	sn_debug_init
sn_debug_init:
	sb	zero, hw_exp2_post_led
	.word	0x3C01A001		/* lui $at, %hi(sn_debug_ra); split pair */
	lui	a0, (0x1FA00008 >> 16)
	.word	0xAC3FA1B0		/* sw ra, %lo(sn_debug_ra)($at); split pair */
	ori	a0, a0, (0x1FA00008 & 0xFFFF)
	jal	a0
	nop
	jal	B_alloc_kernel_memory
	move	a0, v0
	lui	a0, (0x1FA00020 >> 16)
	ori	a0, a0, (0x1FA00020 & 0xFFFF)
	jal	a0
	sw	v0, 0x70(zero)
	lui	a0, (0x1FA00028 >> 16)
	ori	a0, a0, (0x1FA00028 & 0xFFFF)
	jal	a0
	nop
	jal	FlushCache
	nop
	break	0, 257
	li	a0, 0x1EFE
	break	1, 6
	li	a0, 0xF0
	sb	a0, hw_exp2_post_led
	lw	ra, sn_debug_ra
	nop
	j	ra
	nop
	.end	sn_debug_init

	.ent	sn_debug_halt
	.globl	sn_debug_halt
sn_debug_halt:
	break	0, 1
	.globl	sn_debug_hang
sn_debug_hang:
	j	sn_debug_hang
	nop
	nop
	nop
	.end	sn_debug_halt

