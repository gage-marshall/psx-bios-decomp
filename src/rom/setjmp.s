/*
 * rom/setjmp: setjmp / longjmp for the BIOS.
 *
 * jmp_buf layout used here (12 words, 0x30 bytes):
 *   0x00 ra   0x04 sp   0x08 fp   0x0C..0x28 s0..s7   0x2C gp
 * Only the callee-saved registers are kept; ra is the resume address.  Note
 * that the layout is shared with other code: the kernel's exception handler
 * (kernel/entry.s) reloads registers from a jmp_buf in exactly this layout
 * (entry_int_hook), and the C boot uses setjmp(ioabort_jmpbuf) so that
 * _ioabort can unwind to boot_error.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/*
 * int setjmp(jmp_buf buf)   a0 = buf.  Saves ra, sp, fp, s0-s7, gp; returns 0.
 */
	.ent	setjmp
	.globl	setjmp
setjmp:
	sw	ra, 0x0(a0)
	sw	gp, 0x2C(a0)		/* gp is stored last in the buffer */
	sw	sp, 0x4(a0)
	sw	fp, 0x8(a0)
	sw	s0, 0xC(a0)
	sw	s1, 0x10(a0)
	sw	s2, 0x14(a0)
	sw	s3, 0x18(a0)
	sw	s4, 0x1C(a0)
	sw	s5, 0x20(a0)
	sw	s6, 0x24(a0)
	sw	s7, 0x28(a0)
	move	v0, zero
	j	ra
	nop
	.end	setjmp

/*
 * void longjmp(jmp_buf buf, int val)   a0 = buf, a1 = val.
 * Restores the registers saved by setjmp and "returns" val from setjmp (via the
 * saved ra).  Unlike ANSI C, val == 0 is not changed to 1.
 */
	.ent	longjmp
	.globl	longjmp
longjmp:
	lw	ra, 0x0(a0)
	lw	gp, 0x2C(a0)
	lw	sp, 0x4(a0)
	lw	fp, 0x8(a0)
	lw	s0, 0xC(a0)
	lw	s1, 0x10(a0)
	lw	s2, 0x14(a0)
	lw	s3, 0x18(a0)
	lw	s4, 0x1C(a0)
	lw	s5, 0x20(a0)
	lw	s6, 0x24(a0)
	lw	s7, 0x28(a0)
	move	v0, a1		/* setjmp appears to return val */
	j	ra
	nop
	nop
	nop
	.end	longjmp

