/*
 * rom/exec: Exec: clear a program's .bss, set up its stack and jump to its entry point.
 * Functions: Exec
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	Exec
	.globl	Exec
Exec:
	sw	s0, 0x38(a0)
	lw	t0, 0x1C(a0)
	sw	ra, 0x34(a0)
	sw	sp, 0x28(a0)
	sw	fp, 0x2C(a0)
	sw	gp, 0x30(a0)
	beqz	t0, LBFC03D28
	move	s0, a0
	lw	t1, 0x18(a0)
	nop
LBFC03D18:
	addi	t0, t0, -0x4
	sw	zero, 0x0(t1)
	bgtz	t0, LBFC03D18
	addi	t1, t1, 0x4
LBFC03D28:
	lw	t0, 0x20(a0)
	nop
	beqz	t0, LBFC03D4C
	nop
	lw	t1, 0x24(a0)
	nop
	add	t0, t0, t1
	move	sp, t0
	move	fp, sp
LBFC03D4C:
	lw	t3, 0x0(a0)
	lw	gp, 0x4(a0)
	move	a0, a1
	jal	t3
	move	a1, a2
	lw	ra, 0x34(s0)
	lw	sp, 0x28(s0)
	lw	fp, 0x2C(s0)
	lw	gp, 0x30(s0)
	lw	s0, 0x38(s0)
	j	ra
	li	v0, 0x1
	nop
	.end	Exec

