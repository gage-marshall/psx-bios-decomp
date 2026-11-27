/*
 * kernel/sio_fast: Memory-card byte transfer done from the exception path (installed into the exception vector at 0xCF0).
 * Functions: sio_fast_xfer_start, sio_fast_xfer_setup, sio_fast_xfer_install, sio_fast_xfer_active, sio_fast_xfer_hook, sio_fast_xfer_return
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	sio_fast_xfer_start
	.set	reorder
	.set	at
	.globl	sio_fast_xfer_start
sio_fast_xfer_start:
	li	t6, 0x1
	sw	t6, sio_fast_active
	j	ra
	.set	noat
	.set	noreorder
	.end	sio_fast_xfer_start

	.ent	sio_fast_xfer_setup
	.set	reorder
	.set	at
	.globl	sio_fast_xfer_setup
sio_fast_xfer_setup:
	sw	zero, sio_fast_count
	sw	zero, sio_fast_active
	sw	a0, sio_fast_buf
	sw	a1, sio_fast_status
	sw	a2, sio_fast_sum
	j	ra
	.set	noat
	.set	noreorder
	.end	sio_fast_xfer_setup

	.ent	sio_fast_xfer_install
	.set	reorder
	.set	at
	.globl	sio_fast_xfer_install
sio_fast_xfer_install:
	sw	zero, sio_fast_active
	la	v0, D_00000CF0
	la	k0, sio_fast_xfer_hook
	la	k1, D_00006418
L000063DC:
	lw	v1, 0x0(k0)
	addiu	k0, k0, 0x4
	addiu	v0, v0, 0x4
	sw	v1, -0x4(v0)
	bne	k0, k1, L000063DC
	j	A_FlushCache
	.set	noat
	.set	noreorder
	.end	sio_fast_xfer_install

	.ent	sio_fast_xfer_active
	.globl	sio_fast_xfer_active
sio_fast_xfer_active:
	lw	v0, sio_fast_active
	j	ra
	nop
	.end	sio_fast_xfer_active

	.ent	sio_fast_xfer_hook
	.globl	sio_fast_xfer_hook
sio_fast_xfer_hook:
	la	v0, D_0000641C
	jal	v0
	nop
	.globl	D_00006418
D_00006418:
	nop
	.globl	D_0000641C
D_0000641C:
	lw	v0, sio_fast_active
	.word	0x3C031F80		/* lui v1, %hi(D_1F801070); split pair */
	beqz	v0, L00006594
	nop
	.word	0x8C621070		/* lw v0, %lo(D_1F801070)(v1); split pair */
	nop
	andi	v0, v0, 0x80
	beqz	v0, L00006594
	nop
	.word	0x8C621074		/* lw v0, %lo(D_1F801074)(v1) */
	nop
	andi	v0, v0, 0x80
	beqz	v0, L00006594
	nop
	lw	v0, sio_fast_status
	li	$at, 0x4
	lbu	v0, 0x0(v0)
	nop
	bne	v0, $at, L0000650C
	li	$at, 0x2
	lw	k0, sio_fast_buf
	.word	0x90601040		/* lbu zero, %lo(D_1F801040)(v1) */
	lbu	v0, 0x0(k0)
	.word	0x3C010000		/* lui $at, %hi(sio_fast_buf); split pair */
	addiu	k0, k0, 0x1
	.word	0xA0621040		/* sb v0, %lo(D_1F801040)(v1) */
	.word	0xAC3A75C4		/* sw k0, %lo(sio_fast_buf)($at); split pair */
	.word	0x947A104A		/* lhu k0, %lo(D_1F80104A)(v1) */
	.word	0x3C010000		/* lui $at, %hi(sio_fast_count); split pair */
	ori	k0, k0, 0x10
	.word	0xA47A104A		/* sh k0, %lo(D_1F80104A)(v1) */
	li	k0, -0x81
	.word	0xAC7A1070		/* sw k0, %lo(D_1F801070)(v1) */
	lw	v1, sio_fast_sum
	nop
	lw	k0, 0x0(v1)
	nop
	xor	k0, k0, v0
	sw	k0, 0x0(v1)
	lhu	k0, sio_fast_count
	nop
	addiu	k0, k0, 0x1
	.word	0xA43A72F0		/* sh k0, %lo(sio_fast_count)($at); split pair */
	sltiu	$at, k0, 0x80
	bnez	$at, L000064EC
	sh	zero, sio_fast_active
L000064EC:
	j	sio_fast_xfer_return
	nop
	lw	k0, sio_fast_status
	nop
	lbu	k0, 0x0(k0)
	nop
	li	$at, 0x2
L0000650C:
	bne	v0, $at, L00006594
	nop
	lw	k0, sio_fast_buf
	.word	0x90621040		/* lbu v0, %lo(D_1F801040)(v1) */
	.word	0x3C010000		/* lui $at, %hi(sio_fast_buf); split pair */
	sb	v0, 0x0(k0)
	.word	0xA0601040		/* sb zero, %lo(D_1F801040)(v1) */
	addiu	k0, k0, 0x1
	.word	0xAC3A75C4		/* sw k0, %lo(sio_fast_buf)($at); split pair */
	.word	0x947A104A		/* lhu k0, %lo(D_1F80104A)(v1) */
	nop
	ori	k0, k0, 0x10
	.word	0xA47A104A		/* sh k0, %lo(D_1F80104A)(v1) */
	li	k0, -0x81
	.word	0xAC7A1070		/* sw k0, %lo(D_1F801070)(v1) */
	lw	v1, sio_fast_sum
	.word	0x3C010000		/* lui $at, %hi(sio_fast_count); split pair */
	lw	k0, 0x0(v1)
	nop
	xor	k0, k0, v0
	sw	k0, 0x0(v1)
	lhu	k0, sio_fast_count
	nop
	addiu	k0, k0, 0x1
	.word	0xA43A72F0		/* sh k0, %lo(sio_fast_count)($at); split pair */
	sltiu	$at, k0, 0x7F
	bnez	$at, L0000658C
	sh	zero, sio_fast_active
L0000658C:
	j	sio_fast_xfer_return
	nop
L00006594:
	j	ra
	nop
	.end	sio_fast_xfer_hook

	.ent	sio_fast_xfer_return
	.globl	sio_fast_xfer_return
sio_fast_xfer_return:
	li	k0, 0x100
	lw	k0, 0x8(k0)
	nop
	lw	k0, 0x0(k0)
	nop
	lw	v0, 0x10(k0)
	lw	v1, 0x14(k0)
	lw	ra, 0x84(k0)
	addi	k0, k0, 0x8
	lw	$at, 0x4(k0)
	lw	k0, 0x80(k0)
	nop
	j	k0
	rfe
	nop
	nop
	nop
	.end	sio_fast_xfer_return

