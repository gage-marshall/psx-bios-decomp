/*
 * DTL-H2000 ROM monitor: the memory tests behind cmd_memtest1/2 (memtest.c), hand-written.
 * mem_test1(start, size) works on long words, mem_test2 on bytes: write 0 / -1 patterns to
 * every third word of the range, read them back, and return 0, or the number of the check that
 * failed (the messages are in memtest.c). The end is computed as start | size (sic), so only
 * aligned regions are tested as asked; the first four instructions are there twice.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	mem_test1
	.globl	mem_test1
mem_test1:
	move	v0, a1
	move	t5, a0
	or	t6, t5, v0
	addi	t6, t6, -0x8
	move	v0, a1
	move	t5, a0
	or	t6, t5, v0
	addi	t6, t6, -0x8
	move	t3, zero
	addiu	t4, t5, 0x4
LBFC08ED8:
	addiu	t4, t4, 0xC
	sltu	$at, t6, t4
	sw	t3, -0xC(t4)
	beqz	$at, LBFC08ED8
	sw	t3, -0x8(t4)
	li	t3, -0x1
	move	t4, t5
LBFC08EF4:
	addiu	t4, t4, 0xC
	sltu	$at, t6, t4
	beqz	$at, LBFC08EF4
	sw	t3, -0xC(t4)
	move	t3, zero
	addiu	t4, t5, 0x4
LBFC08F0C:
	lw	t2, 0x0(t4)
	nop
	beq	t2, t3, LBFC08F28
	addiu	t4, t4, 0xC
	b	LBFC09064
	li	v0, 0x2
	addiu	t4, t4, 0xC
LBFC08F28:
	sltu	$at, t6, t4
	beqz	$at, LBFC08F0C
	nop
	li	t3, -0x1
	addiu	t4, t5, 0x4
LBFC08F3C:
	addiu	t4, t4, 0xC
	sltu	$at, t6, t4
	beqz	$at, LBFC08F3C
	sw	t3, -0xC(t4)
	move	t3, zero
	addiu	t4, t5, 0x8
LBFC08F54:
	lw	t2, 0x0(t4)
	nop
	beq	t2, t3, LBFC08F70
	addiu	t4, t4, 0xC
	b	LBFC09064
	li	v0, 0x3
	addiu	t4, t4, 0xC
LBFC08F70:
	sltu	$at, t6, t4
	beqz	$at, LBFC08F54
	nop
	addiu	t4, t4, -0x4
	addiu	t6, t6, 0x4
	sltu	$at, t6, t4
	bnez	$at, LBFC08F94
	li	t3, -0x1
	sw	t3, 0x0(t4)
LBFC08F94:
	addiu	t6, t6, -0x4
	move	t4, t5
LBFC08F9C:
	lw	t2, 0x0(t4)
	nop
	bne	t2, t3, LBFC08FC0
	nop
	lw	t2, 0x4(t4)
	nop
	beq	t2, t3, LBFC08FC8
	nop
	addiu	t4, t4, 0x4
LBFC08FC0:
	b	LBFC09064
	li	v0, 0x4
LBFC08FC8:
	addiu	t4, t4, 0xC
	sltu	$at, t6, t4
	beqz	$at, LBFC08F9C
	nop
	move	t3, zero
	move	t4, t5
LBFC08FE0:
	addiu	t4, t4, 0xC
	sltu	$at, t6, t4
	beqz	$at, LBFC08FE0
	sw	t3, -0xC(t4)
	move	t4, t5
LBFC08FF4:
	lw	t2, 0x0(t4)
	nop
	beq	t2, t3, LBFC09010
	addiu	t4, t4, 0xC
	b	LBFC09064
	li	v0, 0x5
	addiu	t4, t4, 0xC
LBFC09010:
	sltu	$at, t6, t4
	beqz	$at, LBFC08FF4
	nop
	li	t3, -0x1
	addiu	t4, t5, 0x8
LBFC09024:
	addiu	t4, t4, 0xC
	sltu	$at, t6, t4
	beqz	$at, LBFC09024
	sw	t3, -0xC(t4)
	addiu	t4, t5, 0x8
LBFC09038:
	lw	t2, 0x0(t4)
	nop
	beq	t2, t3, LBFC09054
	addiu	t4, t4, 0xC
	b	LBFC09064
	li	v0, 0x6
	addiu	t4, t4, 0xC
LBFC09054:
	sltu	$at, t6, t4
	beqz	$at, LBFC09038
	nop
	li	v0, 0x0
LBFC09064:
	j	ra
	nop
	nop
	.end	mem_test1

	.ent	mem_test2
	.globl	mem_test2
mem_test2:
	move	v0, a1
	move	t5, a0
	add	t6, t5, v0
	addi	t6, t6, -0x1
	addiu	t6, t6, 0x1
LBFC09084:
	li	t3, 0x55
	sb	t3, 0x0(t6)
	lbu	t2, 0x0(t6)
	nop
	beq	t2, t3, LBFC090A8
	nop
LBFC0909C:
	li	v0, 0x1
	b	LBFC092A0
	nop
LBFC090A8:
	li	t3, 0xAA
	sb	t3, 0x0(t6)
	lbu	t2, 0x0(t6)
	nop
	bne	t2, t3, LBFC0909C
	nop
	addi	t6, t6, -0x1
	bne	t6, t5, LBFC09084
	nop
	move	v0, a1
	move	t5, a0
	or	t6, t5, v0
	addi	t6, t6, -0x2
	move	t3, zero
	addiu	t4, t5, 0x1
LBFC090E4:
	sb	t3, 0x0(t4)
	sb	t3, 0x1(t4)
	addiu	t4, t4, 0x3
	sltu	$at, t6, t4
	beqz	$at, LBFC090E4
	nop
	li	t3, 0xFF
	move	t4, t5
LBFC09104:
	sb	t3, 0x0(t4)
	addiu	t4, t4, 0x3
	sltu	$at, t6, t4
	beqz	$at, LBFC09104
	nop
	move	t3, zero
	addiu	t4, t5, 0x1
LBFC09120:
	lbu	t2, 0x0(t4)
	nop
	beq	t2, t3, LBFC0913C
	nop
	li	v0, 0x2
	b	LBFC092A0
	nop
LBFC0913C:
	addiu	t4, t4, 0x3
	sltu	$at, t6, t4
	beqz	$at, LBFC09120
	nop
	li	t3, 0xFF
	addiu	t4, t5, 0x1
LBFC09154:
	sb	t3, 0x0(t4)
	addiu	t4, t4, 0x3
	sltu	$at, t6, t4
	beqz	$at, LBFC09154
	nop
	move	t3, zero
	addiu	t4, t5, 0x2
LBFC09170:
	lbu	t2, 0x0(t4)
	nop
	beq	t2, t3, LBFC0918C
	nop
	li	v0, 0x3
	b	LBFC092A0
	nop
LBFC0918C:
	addiu	t4, t4, 0x3
	sltu	$at, t6, t4
	beqz	$at, LBFC09170
	nop
	li	t3, 0xFF
	addiu	t4, t4, -0x1
	addiu	t6, t6, 0x1
	sltu	$at, t6, t4
	bnez	$at, LBFC091B8
	nop
	sb	t3, 0x0(t4)
LBFC091B8:
	addiu	t6, t6, -0x1
	move	t4, t5
LBFC091C0:
	lbu	t2, 0x0(t4)
	nop
	andi	t2, t2, 0xFF
	bne	t2, t3, LBFC091E8
	nop
	lbu	t2, 0x1(t4)
	nop
	beq	t2, t3, LBFC091F4
	nop
	addiu	t4, t4, 0x1
LBFC091E8:
	li	v0, 0x4
	b	LBFC092A0
	nop
LBFC091F4:
	addiu	t4, t4, 0xC
	sltu	$at, t6, t4
	beqz	$at, LBFC091C0
	nop
	move	t3, zero
	move	t4, t5
LBFC0920C:
	sb	t3, 0x0(t4)
	addiu	t4, t4, 0x3
	sltu	$at, t6, t4
	beqz	$at, LBFC0920C
	nop
	move	t4, t5
LBFC09224:
	lbu	t2, 0x0(t4)
	nop
	beq	t2, t3, LBFC09240
	nop
	li	v0, 0x5
	b	LBFC092A0
	nop
LBFC09240:
	addiu	t4, t4, 0x3
	sltu	$at, t6, t4
	beqz	$at, LBFC09224
	nop
	li	t3, 0xFF
	addiu	t4, t5, 0x2
LBFC09258:
	sb	t3, 0x0(t4)
	addiu	t4, t4, 0x3
	sltu	$at, t6, t4
	beqz	$at, LBFC09258
	nop
	addiu	t4, t5, 0x2
LBFC09270:
	lbu	t2, 0x0(t4)
	nop
	beq	t2, t3, LBFC0928C
	nop
	li	v0, 0x6
	b	LBFC092A0
	nop
LBFC0928C:
	addiu	t4, t4, 0x3
	sltu	$at, t6, t4
	beqz	$at, LBFC09270
	nop
	li	v0, 0x0
LBFC092A0:
	j	ra
	nop
	nop
	nop
	.end	mem_test2

