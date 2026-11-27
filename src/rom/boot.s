/*
 * rom/boot: Boot code: memory controller and cache setup after reset, kernel copy, then the C boot.
 * Functions: boot_init, copy_kernel
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	boot_init
	.globl	boot_init
boot_init:
	lui	t1, (0x1F801000 >> 16)
	ori	t1, t1, (0x1F801000 & 0xFFFF)
	lui	t0, (0x31125 >> 16)
	ori	t0, t0, (0x31125 & 0xFFFF)
	sw	t0, 0x20(t1)
	lui	t0, (0x1F000000 >> 16)
	sw	t0, 0x0(t1)
	lui	t0, (0x1F802000 >> 16)
	ori	t0, t0, (0x1F802000 & 0xFFFF)
	sw	t0, 0x4(t1)
	lui	t0, (0x13243F >> 16)
	ori	t0, t0, (0x13243F & 0xFFFF)
	sw	t0, 0x8(t1)
	lui	t0, (0x200931E1 >> 16)
	ori	t0, t0, (0x200931E1 & 0xFFFF)
	sw	t0, 0x14(t1)
	lui	t0, (0x20843 >> 16)
	ori	t0, t0, (0x20843 & 0xFFFF)
	sw	t0, 0x18(t1)
	li	t0, 0x3022
	sw	t0, 0xC(t1)
	lui	t0, (0x70777 >> 16)
	ori	t0, t0, (0x70777 & 0xFFFF)
	sw	t0, 0x1C(t1)
	or	$at, zero, zero
	or	v0, zero, zero
	or	v1, zero, zero
	or	a0, zero, zero
	or	a1, zero, zero
	or	a2, zero, zero
	or	a3, zero, zero
	or	t0, zero, zero
	or	t1, zero, zero
	or	t2, zero, zero
	or	t3, zero, zero
	or	t4, zero, zero
	or	t5, zero, zero
	or	t6, zero, zero
	or	t7, zero, zero
	or	s0, zero, zero
	or	s1, zero, zero
	or	s2, zero, zero
	or	s3, zero, zero
	or	s4, zero, zero
	or	s5, zero, zero
	or	s6, zero, zero
	or	s7, zero, zero
	or	t8, zero, zero
	or	t9, zero, zero
	or	k0, zero, zero
	or	k1, zero, zero
	or	gp, zero, zero
	or	sp, zero, zero
	or	fp, zero, zero
	or	ra, zero, zero
	li	t1, 0x804
	lui	$at, (0xFFFE0130 >> 16)
	sw	t1, (0xFFFE0130 & 0xFFFF)($at)
	lui	t4, (0x10000 >> 16)
	mtc0	t4, $12
	nop
	nop
	li	t2, 0x0
	li	t3, 0xF80
LBFC00250:
	sw	zero, 0x0(t2)
	sw	zero, 0x10(t2)
	sw	zero, 0x20(t2)
	sw	zero, 0x30(t2)
	sw	zero, 0x40(t2)
	sw	zero, 0x50(t2)
	sw	zero, 0x60(t2)
	sw	zero, 0x70(t2)
	bne	t2, t3, LBFC00250
	addi	t2, t2, 0x80
	mtc0	zero, $12
	nop
	li	t1, 0x800
	lui	$at, (0xFFFE0130 >> 16)
	sw	t1, (0xFFFE0130 & 0xFFFF)($at)
	mtc0	t4, $12
	nop
	nop
	li	t2, 0x0
	li	t3, 0xF80
LBFC002A0:
	sw	zero, 0x0(t2)
	sw	zero, 0x4(t2)
	sw	zero, 0x8(t2)
	sw	zero, 0xC(t2)
	sw	zero, 0x10(t2)
	sw	zero, 0x14(t2)
	sw	zero, 0x18(t2)
	sw	zero, 0x1C(t2)
	sw	zero, 0x20(t2)
	sw	zero, 0x24(t2)
	sw	zero, 0x28(t2)
	sw	zero, 0x2C(t2)
	sw	zero, 0x30(t2)
	sw	zero, 0x34(t2)
	sw	zero, 0x38(t2)
	sw	zero, 0x3C(t2)
	sw	zero, 0x40(t2)
	sw	zero, 0x44(t2)
	sw	zero, 0x48(t2)
	sw	zero, 0x4C(t2)
	sw	zero, 0x50(t2)
	sw	zero, 0x54(t2)
	sw	zero, 0x58(t2)
	sw	zero, 0x5C(t2)
	sw	zero, 0x60(t2)
	sw	zero, 0x64(t2)
	sw	zero, 0x68(t2)
	sw	zero, 0x6C(t2)
	sw	zero, 0x70(t2)
	sw	zero, 0x74(t2)
	sw	zero, 0x78(t2)
	sw	zero, 0x7C(t2)
	bne	t2, t3, LBFC002A0
	addi	t2, t2, 0x80
	mtc0	zero, $12
	nop
	.word	0x3C08A000		/* lui t0, %hi(D_A0000000); split pair */
	.word	0x8D090000		/* lw t1, %lo(D_A0000000)(t0); split pair */
	.word	0x8D090000		/* lw t1, %lo(D_A0000000)(t0) */
	.word	0x8D090000		/* lw t1, %lo(D_A0000000)(t0) */
	.word	0x8D090000		/* lw t1, %lo(D_A0000000)(t0) */
	.word	0x8D090000		/* lw t1, %lo(D_A0000000)(t0) */
	.word	0x8D090000		/* lw t1, %lo(D_A0000000)(t0) */
	.word	0x8D090000		/* lw t1, %lo(D_A0000000)(t0) */
	.word	0x8D090000		/* lw t1, %lo(D_A0000000)(t0) */
	nop
	lui	t1, (0x1E988 >> 16)
	ori	t1, t1, (0x1E988 & 0xFFFF)
	lui	$at, (0xFFFE0130 >> 16)
	sw	t1, (0xFFFE0130 & 0xFFFF)($at)
	mtc0	zero, $7
	nop
	mtc0	zero, $3
	nop
	mtc0	zero, $5
	nop
	mtc0	zero, $6
	nop
	mtc0	zero, $9
	nop
	mtc0	zero, $11
	nop
	mtc0	zero, $12
	nop
	mtc0	zero, $13
	nop
	la	v0, heap_top
	la	v1, D_A000C160
LBFC003B8:
	sw	zero, 0x0(v0)
	addi	v0, v0, 0x4
	sltu	$at, v0, v1
	bnez	$at, LBFC003B8
	nop
	lui	sp, (0x801FFF00 >> 16)
	ori	sp, sp, (0x801FFF00 & 0xFFFF)
	lui	gp, (0xA0010000 >> 16)
	addiu	gp, gp, 0xFF0
	move	fp, sp
	li	t0, 0xB88
	sw	t0, D_1F801060
	li	t0, 0x2
	sw	t0, 0x60(zero)
	li	v0, 0x0
	sw	v0, 0x64(zero)
	li	t0, 0xFF
	lui	t1, (0x1F801C00 >> 16)
	sw	t0, 0x68(zero)
	ori	t1, t1, (0x1F801C00 & 0xFFFF)
	sh	zero, 0x180(t1)
	sh	zero, 0x182(t1)
	sh	zero, 0x184(t1)
	j	boot_main
	sh	zero, 0x186(t1)
	.end	boot_init

	.ent	copy_kernel
	.set	reorder
	.set	at
	.globl	copy_kernel
copy_kernel:
	la	a0, D_BFC10000
	ori	a2, zero, 0x8BF0
	la	a1, D_A0000500
LBFC00434:
	lw	a3, 0x0(a0)
	addi	a2, a2, -0x4
	addi	a0, a0, 0x4
	addi	a1, a1, 0x4
	sw	a3, -0x4(a1)
	bnez	a2, LBFC00434
	la	a0, D_A0000500
	j	a0
	.set	noat
	.set	noreorder
	.end	copy_kernel

