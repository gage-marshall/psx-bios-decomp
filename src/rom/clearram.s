/*
 * rom/clearram: clear_user_ram.
 *
 * Used by the boot code (boot_system in rom/main.c) before a boot executable is
 * loaded so the program starts with zeroed RAM.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/*
 * void clear_user_ram(void): zero RAM from 0xA0010000 (the start of user
 * memory; everything below is kernel/BIOS data) up to the current stack
 * pointer (sp OR 0xA0000000, i.e. the uncached alias).  Stops at the stack in
 * use so the caller's own frame survives.  Clobbers t1, t2, $at.
 */
	.ent	clear_user_ram
	.globl	clear_user_ram
clear_user_ram:
	la	t1, user_ram_start		/* first user RAM address (uncached) */
	move	t2, sp		/* end = current sp */
	lui	$at, (0xA0000000 >> 16)		/* make it a KSEG1 address to match t1 */
	or	t2, t2, $at
LBFC0D864:
	sw	zero, 0x0(t1)
	addi	t1, t1, 0x4
	bne	t1, t2, LBFC0D864
	nop
	j	ra
	nop
	nop
	.end	clear_user_ram

