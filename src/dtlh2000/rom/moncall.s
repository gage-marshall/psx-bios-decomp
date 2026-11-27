/*
 * DTL-H2000 ROM monitor, hand-written: the "break" command (BREAK 241 with marker values in
 * v0/v1), a bare SYSCALL for the "syscall" command, mon_call (the "call" command: loads the
 * stored registers, calls their epc and stores the registers the program returns with, then
 * longjmps back) and mon_resume (loads a register set and returns from the exception to its epc)
 * Functions: cmd_break, mon_syscall, mon_call, mon_resume
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	cmd_break
	.globl	cmd_break
cmd_break:
	break	241
	lui	v0, (0x89ABCDEF >> 16)
	lui	v1, (0x12345678 >> 16)
	ori	v0, v0, (0x89ABCDEF & 0xFFFF)
	j	ra
	ori	v1, v1, (0x12345678 & 0xFFFF)
	.end	cmd_break

	.ent	mon_syscall
	.globl	mon_syscall
mon_syscall:
	syscall
	j	ra
	nop
	.end	mon_syscall

	.ent	mon_call
	.globl	mon_call
mon_call:
	sw	ra, mon_call_ra
	sw	a0, mon_call_regs
	sw	a1, mon_call_jmpbuf
	jal	setjmp
	move	a0, a1
	beqz	v0, LBFC03A50
	nop
	lw	ra, mon_call_ra
	move	v0, zero
	j	ra
	nop
LBFC03A50:
	lw	k1, mon_call_regs
	nop
	lw	t9, 0x64(k1)
	lw	v0, 0x8(k1)
	lw	v1, 0xC(k1)
	lw	a0, 0x10(k1)
	lw	a1, 0x14(k1)
	lw	a2, 0x18(k1)
	lw	a3, 0x1C(k1)
	lw	t0, 0x20(k1)
	lw	t1, 0x24(k1)
	lw	t2, 0x28(k1)
	lw	t3, 0x2C(k1)
	lw	t4, 0x30(k1)
	lw	t5, 0x34(k1)
	lw	t6, 0x38(k1)
	lw	t7, 0x3C(k1)
	lw	s0, 0x40(k1)
	lw	s1, 0x44(k1)
	lw	s2, 0x48(k1)
	lw	s3, 0x4C(k1)
	lw	s4, 0x50(k1)
	lw	s5, 0x54(k1)
	lw	s6, 0x58(k1)
	lw	s7, 0x5C(k1)
	lw	t8, 0x60(k1)
	lw	t9, 0x68(k1)
	lw	gp, 0x70(k1)
	lw	sp, 0x74(k1)
	lw	fp, 0x78(k1)
	lw	ra, 0x7C(k1)
	nop
	move	$at, k1
	lw	k1, 0x6C($at)
	nop
	lw	$at, 0x80($at)
	nop
	jal	$at
	nop
	move	$at, k1
	lw	k1, mon_call_regs
	nop
	sw	$at, 0x68(k1)
	sw	k0, 0x6C(k1)
	mfc0	k0, $12
	nop
	sw	k0, 0x8C(k1)
	mfc0	k0, $13
	nop
	sw	k0, 0x90(k1)
	sw	a0, 0x10(k1)
	sw	v0, 0x8(k1)
	sw	v1, 0xC(k1)
	sw	a1, 0x14(k1)
	sw	a2, 0x18(k1)
	sw	a3, 0x1C(k1)
	sw	t0, 0x20(k1)
	sw	t1, 0x24(k1)
	sw	t2, 0x28(k1)
	sw	t3, 0x2C(k1)
	sw	t4, 0x30(k1)
	sw	t5, 0x34(k1)
	sw	t6, 0x38(k1)
	sw	t7, 0x3C(k1)
	sw	s0, 0x40(k1)
	sw	s1, 0x44(k1)
	sw	s2, 0x48(k1)
	sw	s3, 0x4C(k1)
	sw	s4, 0x50(k1)
	sw	s5, 0x54(k1)
	sw	s6, 0x58(k1)
	sw	s7, 0x5C(k1)
	sw	t8, 0x60(k1)
	sw	t9, 0x64(k1)
	mfhi	k0
	sw	k0, 0x84(k1)
	mflo	k0
	sw	k0, 0x88(k1)
	sw	gp, 0x70(k1)
	sw	sp, 0x74(k1)
	sw	fp, 0x78(k1)
	sw	ra, 0x7C(k1)
	lw	a0, mon_call_jmpbuf
	j	longjmp
	li	a1, 0x1
	.end	mon_call

	.ent	mon_resume
	.globl	mon_resume
mon_resume:
	lw	v0, 0x88(a0)
	nop
	mtlo	v0
	nop
	lw	v0, 0x84(a0)
	nop
	mthi	v0
	nop
	lw	v0, 0x8C(a0)
	nop
	mtc0	v0, $12
	nop
	lw	v0, 0x8(a0)
	lw	v1, 0xC(a0)
	lw	a1, 0x14(a0)
	lw	a2, 0x18(a0)
	lw	a3, 0x1C(a0)
	lw	t0, 0x20(a0)
	lw	t1, 0x24(a0)
	lw	t2, 0x28(a0)
	lw	t3, 0x2C(a0)
	lw	t4, 0x30(a0)
	lw	t5, 0x34(a0)
	lw	t6, 0x38(a0)
	lw	t7, 0x3C(a0)
	lw	s0, 0x40(a0)
	lw	s1, 0x44(a0)
	lw	s2, 0x48(a0)
	lw	s3, 0x4C(a0)
	lw	s4, 0x50(a0)
	lw	s5, 0x54(a0)
	lw	s6, 0x58(a0)
	lw	s7, 0x5C(a0)
	lw	t8, 0x60(a0)
	lw	t9, 0x64(a0)
	lw	k1, 0x6C(a0)
	lw	gp, 0x70(a0)
	lw	sp, 0x74(a0)
	lw	fp, 0x78(a0)
	lw	ra, 0x7C(a0)
	nop
	lw	$at, 0x4(a0)
	lw	k0, 0x80(a0)
	nop
	lw	a0, 0x10(a0)
	nop
	j	k0
	rfe
	.end	mon_resume

