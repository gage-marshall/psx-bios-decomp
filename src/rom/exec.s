/*
 * rom/exec: Exec(), BIOS call A(43h): start a loaded PS-X EXE.
 *
 * Takes the EXEC header (see struct EXEC in rom/loader.c) that Load filled in
 * from the PS-X EXE header and runs the program as a subroutine:  the caller's
 * ra/sp/fp/gp/s0 are saved in the structure, the program's .bss is cleared, the
 * stack is set up if the header gives one, and the entry point is called with
 * argc/argv.  If the program returns, the registers are restored and Exec
 * returns 1.
 *
 * struct EXEC offsets used:
 *   0x00 pc0 (entry)   0x04 gp0     0x18 b_addr (.bss)  0x1C b_size
 *   0x20 s_addr        0x24 s_size  0x28 saved sp       0x2C saved fp
 *   0x30 saved gp      0x34 saved ra                    0x38 saved s0
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/*
 * int Exec(struct EXEC *exec, int argc, char **argv)
 *   a0 = exec, a1 = argc, a2 = argv.  Returns 1 if the program returns.
 * Uses s0 (kept as the exec pointer across the call) and t0-t3.
 */
	.ent	Exec
	.globl	Exec
Exec:
	sw	s0, 0x38(a0)		/* save caller s0.. */
	lw	t0, 0x1C(a0)		/* b_size */
	sw	ra, 0x34(a0)		/* .. ra, sp, fp, gp in the EXEC record */
	sw	sp, 0x28(a0)
	sw	fp, 0x2C(a0)
	sw	gp, 0x30(a0)
	beqz	t0, LBFC03D28		/* no .bss: skip clearing */
	move	s0, a0		/* (delay slot) s0 = exec for after the call */
	lw	t1, 0x18(a0)		/* b_addr */
	nop
/*
 * Clear .bss word by word: b_size counts down by 4 per word.
 */
LBFC03D18:
	addi	t0, t0, -0x4
	sw	zero, 0x0(t1)
	bgtz	t0, LBFC03D18
	addi	t1, t1, 0x4		/* (delay slot) */
LBFC03D28:
	lw	t0, 0x20(a0)		/* s_addr: stack base (0 = keep current stack) */
	nop
	beqz	t0, LBFC03D4C
	nop
	lw	t1, 0x24(a0)		/* s_size */
	nop
	add	t0, t0, t1		/* stack top = s_addr + s_size */
	move	sp, t0		/* new sp (and fp) */
	move	fp, sp
LBFC03D4C:
	lw	t3, 0x0(a0)		/* pc0: program entry point */
	lw	gp, 0x4(a0)		/* gp0: program gp */
	move	a0, a1		/* a0 = argc */
	jal	t3		/* call the program */
	move	a1, a2		/* (delay slot) a1 = argv */
	lw	ra, 0x34(s0)		/* program returned: restore the caller context */
	lw	sp, 0x28(s0)
	lw	fp, 0x2C(s0)
	lw	gp, 0x30(s0)
	lw	s0, 0x38(s0)
	j	ra
	li	v0, 0x1		/* (delay slot) return value 1 */
	nop
	.end	Exec

