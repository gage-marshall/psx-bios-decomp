/*
 * rom/cop0: tiny ROM-side accessors used by the C boot code (rom/main.c).
 *
 * The ROM code cannot use the kernel's own k_get_sr/k_set_sr (kernel/entry.s)
 * before the kernel has been copied to RAM, so it has its own copies.
 * cop0 registers: SR = $12 (status), Cause = $13.  SR bit 0 = IEc (interrupt
 * enable), bit 10 = IM2 (hardware interrupt line from the interrupt controller),
 * bit 16 = IsC (isolate cache).
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/*
 * unsigned long get_sp(void): return the current stack pointer.
 */
	.ent	get_sp
	.globl	get_sp
get_sp:
	j	ra
	move	v0, sp		/* (delay slot) return value */
	.end	get_sp

/*
 * unsigned long get_cause(void): read cop0 Cause ($13).
 */
	.ent	get_cause
	.globl	get_cause
get_cause:
	mfc0	v0, $13		/* Cause */
	nop
	j	ra
	nop
	.end	get_cause

/*
 * unsigned long get_sr(void): read cop0 Status ($12).
 */
	.ent	get_sr
	.globl	get_sr
get_sr:
	mfc0	v0, $12		/* SR */
	nop
	j	ra
	nop
	.end	get_sr

/*
 * void set_sr(unsigned long sr): write cop0 Status ($12) from a0.
 */
	.ent	set_sr
	.globl	set_sr
set_sr:
	mtc0	a0, $12		/* SR = a0 (nop after it covers the cop0 write latency) */
	nop
	j	ra
	nop
	.end	set_sr

/*
 * void rfe_return(void): return to the caller and execute `rfe` in the delay
 * slot, i.e. pop the SR mode/interrupt-enable stack (KUp/IEp -> KUc/IEc).
 * Presumably used where a ROM routine must leave an exception-like context.
 */
	.ent	rfe_return
	.globl	rfe_return
rfe_return:
	j	ra
	rfe		/* (delay slot) restore SR mode bits */
	.end	rfe_return

#ifndef BIOS_DTLH2000
#include "delay.s"		/* retail: delay4_rom is part of this object */
#endif

