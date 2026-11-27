/*
 * rom/reset: Reset entry at 0xBFC00000: jump to the boot code.
 * Functions: reset
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	reset
	.globl	reset
reset:
	lui	t0, (0x13243F >> 16)
	ori	t0, t0, (0x13243F & 0xFFFF)
	sw	t0, D_1F801010
	nop
	li	t0, 0xB88
	sw	t0, D_1F801060
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	j	boot_init
	nop
	nop
	nop
	.end	reset

