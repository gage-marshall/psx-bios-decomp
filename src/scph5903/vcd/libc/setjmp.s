/*
 * scph5903/vcd/libc/setjmp: setjmp and longjmp of the Video CD module (Sony's libc, 0x80017E20).
 * Hand-written: they save and restore the callee-saved registers, sp and ra. The jmp_buf holds
 * ra, sp, fp, s0-s7, gp at word offsets 0-11 (the same layout as the BIOS's own setjmp, A(13h)).
 * libetc's interrupt layer (startIntr) uses them to give its dispatcher its own stack.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* int vcd_setjmp(jmp_buf buf): save the context, return 0 */
	.ent	vcd_setjmp
	.globl	vcd_setjmp
vcd_setjmp:
	sw	ra, 0(a0)
	sw	gp, 44(a0)
	sw	sp, 4(a0)
	sw	fp, 8(a0)
	sw	s0, 12(a0)
	sw	s1, 16(a0)
	sw	s2, 20(a0)
	sw	s3, 24(a0)
	sw	s4, 28(a0)
	sw	s5, 32(a0)
	sw	s6, 36(a0)
	sw	s7, 40(a0)
	move	v0, zero
	j	ra
	nop
	.end	vcd_setjmp

/* void vcd_longjmp(jmp_buf buf, int value): back into vcd_setjmp, which then returns value */
	.ent	vcd_longjmp
	.globl	vcd_longjmp
vcd_longjmp:
	lw	ra, 0(a0)
	lw	gp, 44(a0)
	lw	sp, 4(a0)
	lw	fp, 8(a0)
	lw	s0, 12(a0)
	lw	s1, 16(a0)
	lw	s2, 20(a0)
	lw	s3, 24(a0)
	lw	s4, 28(a0)
	lw	s5, 32(a0)
	lw	s6, 36(a0)
	lw	s7, 40(a0)
	move	v0, a1
	j	ra
	nop
	.end	vcd_longjmp
