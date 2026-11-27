/*
 * DTL-H2000: host file server calls. BREAK 0x101-0x107 trap to the SN target stub, which has the PC do the file operation (names as in Psy-Q libsn); PCread/PCwrite move at most 32 KB per call
 * Functions: PCinit, PCcreat, PCopen, PCclose, PCwrite, pc_write1, PCread, pc_read1, PClseek
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	PCinit
	.globl	PCinit
PCinit:
	break	0, 257
	j	ra
	nop
	.end	PCinit

	.ent	PCcreat
	.globl	PCcreat
PCcreat:
	move	a1, a0
	move	a2, zero
	break	0, 258
	beqz	v0, LBFC0ABB4
	move	v0, v1
	li	v0, -0x1
LBFC0ABB4:
	j	ra
	nop
	.end	PCcreat

	.ent	PCopen
	.globl	PCopen
PCopen:
	move	a2, a1
	move	a1, a0
	break	0, 259
	beqz	v0, LBFC0ABD4
	move	v0, v1
	li	v0, -0x1
LBFC0ABD4:
	j	ra
	nop
	.end	PCopen

	.ent	PCclose
	.globl	PCclose
PCclose:
	move	a1, a0
	break	0, 260
	j	ra
	nop
	.end	PCclose

	.ent	PCwrite
	.globl	PCwrite
PCwrite:
	addiu	sp, sp, -0x28
	sw	s4, 0x20(sp)
	sw	s3, 0x1C(sp)
	sw	s0, 0x10(sp)
	sw	ra, 0x24(sp)
	sw	s2, 0x18(sp)
	sw	s1, 0x14(sp)
	move	s4, a0
	move	s3, a1
	move	s0, a2
	beqz	s0, LBFC0AC6C
	move	s2, zero
	ori	v0, zero, 0x8000
LBFC0AC20:
	sltu	v0, v0, s0
	beqz	v0, LBFC0AC30
	move	s1, s0
	ori	s1, zero, 0x8000
LBFC0AC30:
	move	a0, zero
	move	a1, s4
	move	a2, s1
	jal	pc_write1
	move	a3, s3
	move	v1, v0
	li	v0, -0x1
	beq	v1, v0, LBFC0AC70
	add	s2, s2, v1
	add	s3, s3, v1
	slt	v0, v1, s1
	bnez	v0, LBFC0AC6C
	sub	s0, s0, v1
	bnez	s0, LBFC0AC20
	ori	v0, zero, 0x8000
LBFC0AC6C:
	move	v0, s2
LBFC0AC70:
	lw	ra, 0x24(sp)
	lw	s4, 0x20(sp)
	lw	s3, 0x1C(sp)
	lw	s2, 0x18(sp)
	lw	s1, 0x14(sp)
	lw	s0, 0x10(sp)
	j	ra
	addiu	sp, sp, 0x28
	.end	PCwrite

	.ent	pc_write1
	.globl	pc_write1
pc_write1:
	break	0, 262
	beqz	v0, LBFC0ACA0
	move	v0, v1
	li	v0, -0x1
LBFC0ACA0:
	j	ra
	nop
	.end	pc_write1

	.ent	PCread
	.globl	PCread
PCread:
	addiu	sp, sp, -0x28
	sw	s4, 0x20(sp)
	sw	s3, 0x1C(sp)
	sw	s0, 0x10(sp)
	sw	ra, 0x24(sp)
	sw	s2, 0x18(sp)
	sw	s1, 0x14(sp)
	move	s4, a0
	move	s3, a1
	move	s0, a2
	beqz	s0, LBFC0AD28
	move	s2, zero
	ori	v0, zero, 0x8000
LBFC0ACDC:
	sltu	v0, v0, s0
	beqz	v0, LBFC0ACEC
	move	s1, s0
	ori	s1, zero, 0x8000
LBFC0ACEC:
	move	a0, zero
	move	a1, s4
	move	a2, s1
	jal	pc_read1
	move	a3, s3
	move	v1, v0
	li	v0, -0x1
	beq	v1, v0, LBFC0AD2C
	add	s2, s2, v1
	add	s3, s3, v1
	slt	v0, v1, s1
	bnez	v0, LBFC0AD28
	sub	s0, s0, v1
	bnez	s0, LBFC0ACDC
	ori	v0, zero, 0x8000
LBFC0AD28:
	move	v0, s2
LBFC0AD2C:
	lw	ra, 0x24(sp)
	lw	s4, 0x20(sp)
	lw	s3, 0x1C(sp)
	lw	s2, 0x18(sp)
	lw	s1, 0x14(sp)
	lw	s0, 0x10(sp)
	j	ra
	addiu	sp, sp, 0x28
	.end	PCread

	.ent	pc_read1
	.globl	pc_read1
pc_read1:
	break	0, 261
	beqz	v0, LBFC0AD5C
	move	v0, v1
	li	v0, -0x1
LBFC0AD5C:
	j	ra
	nop
	.end	pc_read1

	.ent	PClseek
	.globl	PClseek
PClseek:
	move	a3, a2
	move	a2, a1
	move	a1, a0
	break	0, 263
	bnez	v0, LBFC0AD80
	move	v0, v1
	li	v0, -0x1
LBFC0AD80:
	j	ra
	nop
	nop
	nop
	.end	PClseek

