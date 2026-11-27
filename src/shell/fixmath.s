/*
 * shell: fixed-point vector/matrix math helpers (GTE based: matrix setup, vector ops, square
 * root, normalise). Every function here uses cop2 registers or hand-scheduled integer code, so
 * none can be expressed in C.
 */
#include "regdef.h"
#include "gte.h"

	.set	noreorder
	.set	noat
	.text

/* fx_init_gte: GTE / hand-scheduled integer code */
	.ent	fx_init_gte
	.globl	fx_init_gte
fx_init_gte:
	nop
	mfc0	v0, $12
	lui	v1, (0x40000000 >> 16)
	or	v0, v0, v1
	mtc0	v0, $12
	nop
	li	t0, 0x155
	ctc2	t0, $29
	nop
	li	t0, 0x100
	ctc2	t0, $30
	nop
	li	t0, 0x3E8
	ctc2	t0, $26
	nop
	li	t0, -0x1062
	ctc2	t0, $27
	nop
	lui	t0, (0x1400000 >> 16)
	ctc2	t0, $28
	nop
	ctc2	zero, $24
	ctc2	zero, $25
	nop
	j	ra
	nop
	.end	fx_init_gte

/* fx_vec32_weighted_sum: GTE / hand-scheduled integer code */
	.ent	fx_vec32_weighted_sum
	.globl	fx_vec32_weighted_sum
fx_vec32_weighted_sum:
	mtc2	a2, $8
	lwc2	$9, 0x0(a0)
	lwc2	$10, 0x4(a0)
	lwc2	$11, 0x8(a0)
	nop
	GPF(1)
	mfc2	v0, $31
	mtc2	a3, $8
	lwc2	$9, 0x0(a1)
	lwc2	$10, 0x4(a1)
	lwc2	$11, 0x8(a1)
	nop
	GPL(1)
	lw	t0, 0x10(sp)
	nop
	swc2	$9, 0x0(t0)
	swc2	$9, 0x0(t0)
	swc2	$10, 0x4(t0)
	swc2	$11, 0x8(t0)
	j	ra
	nop
	.end	fx_vec32_weighted_sum

/* fx_vec32_weighted_sum_raw: GTE / hand-scheduled integer code */
	.ent	fx_vec32_weighted_sum_raw
	.globl	fx_vec32_weighted_sum_raw
fx_vec32_weighted_sum_raw:
	mtc2	a2, $8
	lwc2	$9, 0x0(a0)
	lwc2	$10, 0x4(a0)
	lwc2	$11, 0x8(a0)
	nop
	GPF(0)
	mfc2	v0, $31
	mtc2	a3, $8
	lwc2	$9, 0x0(a1)
	lwc2	$10, 0x4(a1)
	lwc2	$11, 0x8(a1)
	nop
	GPL(0)
	lw	t0, 0x10(sp)
	nop
	swc2	$9, 0x0(t0)
	swc2	$9, 0x0(t0)
	swc2	$10, 0x4(t0)
	swc2	$11, 0x8(t0)
	j	ra
	nop
	.end	fx_vec32_weighted_sum_raw

/* fx_vec16_weighted_sum: GTE / hand-scheduled integer code */
	.ent	fx_vec16_weighted_sum
	.globl	fx_vec16_weighted_sum
fx_vec16_weighted_sum:
	lw	t0, 0x0(a0)
	lw	t2, 0x4(a0)
	sra	t1, t0, 16
	andi	t0, t0, 0xFFFF
	andi	t2, t2, 0xFFFF
	mtc2	a2, $8
	mtc2	t0, $9
	mtc2	t1, $10
	mtc2	t2, $11
	nop
	GPF(1)
	lw	t0, 0x0(a1)
	lw	t2, 0x4(a1)
	sra	t1, t0, 16
	andi	t0, t0, 0xFFFF
	andi	t2, t2, 0xFFFF
	mfc2	v0, $31
	mtc2	a3, $8
	mtc2	t0, $9
	mtc2	t1, $10
	mtc2	t2, $11
	nop
	GPL(1)
	mfc2	t0, $9
	mfc2	t0, $9
	mfc2	t1, $10
	andi	t0, t0, 0xFFFF
	sll	t1, t1, 16
	or	t0, t0, t1
	lw	t5, 0x10(sp)
	mfc2	t2, $11
	sw	t0, 0x0(t5)
	sw	t2, 0x4(t5)
	j	ra
	nop
	.end	fx_vec16_weighted_sum

/* fx_vec16_weighted_sum_raw: GTE / hand-scheduled integer code */
	.ent	fx_vec16_weighted_sum_raw
	.globl	fx_vec16_weighted_sum_raw
fx_vec16_weighted_sum_raw:
	lw	t0, 0x0(a0)
	lw	t2, 0x4(a0)
	sra	t1, t0, 16
	andi	t0, t0, 0xFFFF
	andi	t2, t2, 0xFFFF
	mtc2	a2, $8
	mtc2	t0, $9
	mtc2	t1, $10
	mtc2	t2, $11
	nop
	GPF(0)
	lw	t0, 0x0(a1)
	lw	t2, 0x4(a1)
	sra	t1, t0, 16
	andi	t0, t0, 0xFFFF
	andi	t2, t2, 0xFFFF
	mfc2	v0, $31
	mtc2	a3, $8
	mtc2	t0, $9
	mtc2	t1, $10
	mtc2	t2, $11
	nop
	GPL(0)
	mfc2	t0, $9
	mfc2	t0, $9
	mfc2	t1, $10
	andi	t0, t0, 0xFFFF
	sll	t1, t1, 16
	or	t0, t0, t1
	lw	t5, 0x10(sp)
	mfc2	t2, $11
	sw	t0, 0x0(t5)
	sw	t2, 0x4(t5)
	j	ra
	nop
	.end	fx_vec16_weighted_sum_raw

/* fx_vec2_u8_weighted_sum: GTE / hand-scheduled integer code */
	.ent	fx_vec2_u8_weighted_sum
	.globl	fx_vec2_u8_weighted_sum
fx_vec2_u8_weighted_sum:
	lbu	t0, 0x0(a0)
	lbu	t1, 0x1(a0)
	mtc2	a2, $8
	mtc2	t0, $9
	mtc2	t1, $10
	nop
	GPF(1)
	lbu	t0, 0x0(a1)
	lbu	t1, 0x1(a1)
	mfc2	v0, $31
	mtc2	a3, $8
	mtc2	t0, $9
	mtc2	t1, $10
	nop
	GPL(1)
	mfc2	t0, $9
	mfc2	t0, $9
	mfc2	t1, $10
	lw	t5, 0x10(sp)
	nop
	sb	t0, 0x0(t5)
	sb	t1, 0x1(t5)
	j	ra
	nop
	.end	fx_vec2_u8_weighted_sum

/* fx_vec3_u8_weighted_sum: GTE / hand-scheduled integer code */
	.ent	fx_vec3_u8_weighted_sum
	.globl	fx_vec3_u8_weighted_sum
fx_vec3_u8_weighted_sum:
	lbu	t0, 0x0(a0)
	lbu	t1, 0x1(a0)
	lbu	t2, 0x2(a0)
	mtc2	a2, $8
	mtc2	t0, $9
	mtc2	t1, $10
	mtc2	t2, $11
	nop
	GPF(1)
	lbu	t0, 0x0(a1)
	lbu	t1, 0x1(a1)
	lbu	t2, 0x2(a1)
	mfc2	v0, $31
	mtc2	a3, $8
	mtc2	t0, $9
	mtc2	t1, $10
	mtc2	t2, $11
	nop
	GPL(1)
	mfc2	t0, $9
	mfc2	t0, $9
	mfc2	t1, $10
	mfc2	t2, $11
	lw	t5, 0x10(sp)
	nop
	sb	t0, 0x0(t5)
	sb	t1, 0x1(t5)
	sb	t2, 0x2(t5)
	j	ra
	nop
	.end	fx_vec3_u8_weighted_sum

/* fx_vec32_normalize: GTE / hand-scheduled integer code */
	.ent	fx_vec32_normalize
	.globl	fx_vec32_normalize
fx_vec32_normalize:
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	multu	t0, t0
	lw	t2, 0x8(a0)
	mflo	t3
	nop
	nop
	multu	t1, t1
	mflo	t4
	add	t3, t3, t4
	nop
	multu	t2, t2
	mflo	t5
	add	v1, t3, t5
	nop
	move	t7, a0
	move	t8, a1
	move	a0, v1
	la	a1, D_800783FC
	la	a2, D_80078400
	sw	ra, D_800783F4
	jal	fx_rsqrt_setup
	nop
	lw	ra, D_800783F4
	nop
	lw	t4, D_800783FC
	lw	t5, D_80078400
	lw	t0, 0x0(t7)
	lw	t1, 0x4(t7)
	multu	t0, t4
	lw	t2, 0x8(t7)
	move	v0, v1
	mflo	t0
	sra	t0, t0, t5
	sw	t0, 0x0(t8)
	multu	t1, t4
	mflo	t1
	sra	t1, t1, t5
	sw	t1, 0x4(t8)
	multu	t2, t4
	mflo	t2
	sra	t2, t2, t5
	j	ra
	sw	t2, 0x8(t8)
	.end	fx_vec32_normalize

/* fx_vec16_normalize: GTE / hand-scheduled integer code */
	.ent	fx_vec16_normalize
	.globl	fx_vec16_normalize
fx_vec16_normalize:
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	multu	t0, t0
	lw	t2, 0x8(a0)
	mflo	t3
	nop
	nop
	multu	t1, t1
	mflo	t4
	add	t3, t3, t4
	nop
	multu	t2, t2
	mflo	t5
	add	v1, t3, t5
	nop
	move	t7, a0
	move	t8, a1
	move	a0, v1
	la	a1, D_800783FC
	la	a2, D_80078400
	sw	ra, D_800783F4
	jal	fx_rsqrt_setup
	nop
	lw	ra, D_800783F4
	nop
	lw	t4, D_800783FC
	lw	t5, D_80078400
	lw	t0, 0x0(t7)
	lw	t1, 0x4(t7)
	multu	t0, t4
	lw	t2, 0x8(t7)
	move	v0, v1
	mflo	t0
	sra	t0, t0, t5
	sh	t0, 0x0(t8)
	multu	t1, t4
	mflo	t1
	sra	t1, t1, t5
	sh	t1, 0x2(t8)
	multu	t2, t4
	mflo	t2
	sra	t2, t2, t5
	j	ra
	sh	t2, 0x4(t8)
	.end	fx_vec16_normalize

/* fx_sqrt_int: GTE / hand-scheduled integer code */
	.ent	fx_sqrt_int
	.globl	fx_sqrt_int
fx_sqrt_int:
	mtc2	a0, $30
	nop
	nop
	mfc2	v0, $31
	li	$at, 0x20
	beq	v0, $at, L8004BC2C
	nop
	andi	t0, v0, 0x1
	li	t2, -0x2
	and	t2, v0, t2
	li	t1, 0x1F
	sub	t1, t1, t2
	sra	t1, t1, 1
	addi	t3, t2, -0x18
	bltz	t3, L8004BBF8
	nop
	sll	t4, a0, t3
	b	L8004BC04
L8004BBF8:
	li	t3, 0x18
	sub	t3, t3, t2
	sra	t4, a0, t3
L8004BC04:
	addi	t4, t4, -0x40
	sll	t4, t4, 1
	.word	0x3C0D8008		/* lui t5, %hi(D_80078404); split pair */
	addu	t5, t5, t4
	.word	0x85AD8404		/* lh t5, %lo(D_80078404)(t5); split pair */
	nop
	sll	t5, t5, t1
	srl	v0, t5, 12
	j	ra
	nop
L8004BC2C:
	j	ra
	li	v0, 0x0
	.end	fx_sqrt_int

/* fx_sqrt_fixed: GTE / hand-scheduled integer code */
	.ent	fx_sqrt_fixed
	.globl	fx_sqrt_fixed
fx_sqrt_fixed:
	mtc2	a0, $30
	nop
	nop
	mfc2	v0, $31
	li	$at, 0x20
	beq	v0, $at, L8004BCC0
	nop
	andi	t0, v0, 0x1
	li	t2, -0x2
	and	t2, v0, t2
	li	t1, 0x13
	sub	t1, t1, t2
	sra	t1, t1, 1
	addi	t3, t2, -0x18
	bltz	t3, L8004BC7C
	nop
	sll	t4, a0, t3
	b	L8004BC88
L8004BC7C:
	li	t3, 0x18
	sub	t3, t3, t2
	sra	t4, a0, t3
L8004BC88:
	addi	t4, t4, -0x40
	sll	t4, t4, 1
	.word	0x3C0D8008		/* lui t5, %hi(D_80078404); split pair */
	addu	t5, t5, t4
	.word	0x85AD8404		/* lh t5, %lo(D_80078404)(t5); split pair */
	nop
	bltz	t1, L8004BCB4
	nop
	sll	v0, t5, t1
	j	ra
	nop
L8004BCB4:
	neg	t1, t1
	j	ra
	srl	v0, t5, t1
L8004BCC0:
	j	ra
	li	v0, 0x0
	.end	fx_sqrt_fixed

/* fx_rsqrt_setup: GTE / hand-scheduled integer code */
	.ent	fx_rsqrt_setup
	.globl	fx_rsqrt_setup
fx_rsqrt_setup:
	mtc2	a0, $30
	nop
	nop
	mfc2	v0, $31
	li	$at, 0x20
	beq	v0, $at, L8004BD4C
	nop
	beqz	v0, L8004BD4C
	nop
	andi	t0, v0, 0x1
	li	t2, -0x2
	and	t2, v0, t2
	li	t1, 0x1F
	sub	t1, t1, t2
	sra	t1, t1, 1
	addi	t3, t2, -0x18
	bltz	t3, L8004BD18
	nop
	sll	t4, a0, t3
	b	L8004BD24
L8004BD18:
	li	t3, 0x18
	sub	t3, t3, t2
	sra	t4, a0, t3
L8004BD24:
	addi	t4, t4, -0x40
	sll	t4, t4, 1
	.word	0x3C0D8008		/* lui t5, %hi(D_80078584); split pair */
	addu	t5, t5, t4
	.word	0x85AD8584		/* lh t5, %lo(D_80078584)(t5); split pair */
	sw	t1, 0x0(a2)
	sw	t5, 0x0(a1)
	li	v0, 0x1
	j	ra
	nop
L8004BD4C:
	j	ra
	li	v0, -0x1
	.end	fx_rsqrt_setup

/* fx_vec16_add_scaled_array: GTE / hand-scheduled integer code */
	.ent	fx_vec16_add_scaled_array
	.globl	fx_vec16_add_scaled_array
fx_vec16_add_scaled_array:
	sll	a2, a2, 3
	add	a2, a2, a1
	mtc2	a3, $8
L8004BD60:
	lw	t0, 0x0(a1)
	lh	t2, 0x4(a1)
	sra	t1, t0, 16
	andi	t0, t0, 0xFFFF
	mtc2	t0, $9
	mtc2	t1, $10
	mtc2	t2, $11
	nop
	nop
	GPF(1)
	lw	v0, 0x0(a0)
	lh	a3, 0x4(a0)
	sra	v1, v0, 16
	andi	v0, v0, 0xFFFF
	addi	a1, a1, 0x8
	mfc2	t0, $9
	mfc2	t1, $10
	mfc2	t2, $11
	add	v0, v0, t0
	add	v1, v1, t1
	add	a3, a3, t2
	sh	v0, 0x0(a0)
	sh	v1, 0x2(a0)
	sh	a3, 0x4(a0)
	addi	a0, a0, 0x8
	bne	a1, a2, L8004BD60
	nop
	j	ra
	nop
	.end	fx_vec16_add_scaled_array

/* fx_vec16_lerp: GTE / hand-scheduled integer code */
	.ent	fx_vec16_lerp
	.globl	fx_vec16_lerp
fx_vec16_lerp:
	lw	t0, 0x0(a0)
	lh	t2, 0x4(a0)
	sra	t1, t0, 16
	sll	t0, t0, 16
	sra	t0, t0, 16
	mtc2	a2, $8
	ctc2	t0, $21
	ctc2	t1, $22
	ctc2	t2, $23
	lw	t0, 0x0(a1)
	lh	t2, 0x4(a1)
	sra	t1, t0, 16
	sll	t0, t0, 16
	sra	t0, t0, 16
	mtc2	t0, $9
	mtc2	t1, $10
	mtc2	t2, $11
	nop
	nop
	INTPL
	mfc2	t0, $9
	mfc2	t0, $9
	mfc2	t1, $10
	mfc2	t2, $11
	andi	t0, t0, 0xFFFF
	sll	t1, t1, 16
	or	t0, t0, t1
	sw	t0, 0x0(a3)
	sw	t2, 0x4(a3)
	j	ra
	nop
	.end	fx_vec16_lerp

/* fx_vec2_u8_lerp: GTE / hand-scheduled integer code */
	.ent	fx_vec2_u8_lerp
	.globl	fx_vec2_u8_lerp
fx_vec2_u8_lerp:
	lbu	t0, 0x0(a0)
	lbu	t1, 0x1(a0)
	mtc2	a2, $8
	ctc2	t0, $21
	ctc2	t1, $22
	lbu	t0, 0x0(a1)
	lbu	t1, 0x1(a1)
	mtc2	t0, $9
	mtc2	t1, $10
	nop
	nop
	INTPL
	mfc2	t0, $9
	mfc2	t0, $9
	mfc2	t1, $10
	sb	t0, 0x0(a3)
	sb	t1, 0x1(a3)
	j	ra
	nop
	nop
	.end	fx_vec2_u8_lerp

