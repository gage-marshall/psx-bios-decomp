/*
 * delay4_rom: retail BIOSes assemble it as part of cop0.s (which includes this file); the
 * DTL-H2000 links it as an object of its own, after bootmode.c.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/*
 * void delay4_rom(void): short delay.  Performs four stores of zero to the
 * uncached RAM word at 0xA000B068; each uncached RAM write stalls the CPU for
 * several bus cycles, so this is a crude timing delay (no data of interest is
 * written; the value there is always 0).  Clobbers v0.
 */
	.ent	delay4_rom
	.globl	delay4_rom
delay4_rom:
	la	v0, delay_scratch		/* scratch word in uncached RAM */
	sw	zero, 0x0(v0)		/* (delay slot) 4th write */
	sw	zero, 0x0(v0)
	sw	zero, 0x0(v0)
	j	ra
	sw	zero, 0x0(v0)
	nop
	.end	delay4_rom
