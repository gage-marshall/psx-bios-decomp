/*
 * rom/reset: the R3000 reset vector, first code the CPU executes.
 *
 * The CPU starts at 0xBFC00000 (KSEG1, uncached) which is the first word of the
 * BIOS ROM.  This stub programs the two bus registers that decide how fast the
 * ROM and RAM can be accessed, waits a little for the writes to settle, and
 * jumps to boot_init (rom/boot.s), which does the full memory-controller, cache
 * and RAM setup and then enters the C boot code (boot_main in rom/main.c).
 *
 * Boot flow:  reset -> boot_init -> boot_main -> ... -> boot_system
 *             (copy_kernel, copy_a_table, init_a0_b0_c0_vectors, kernel setup,
 *             load SYSTEM.CNF / PSX.EXE from CD, Exec).
 */
#include "regdef.h"
#include "version.h"

	.set	noreorder
	.set	noat
	.text

/*
 * reset: entry at 0xBFC00000 (no arguments, never returns).
 * Runs with the ROM in its power-on (slow) timing; first thing is to switch the
 * BIOS-ROM bus timing to the fast setting.  Clobbers t0 only.
 */
	.ent	reset
	.globl	reset
reset:
	lui	t0, (0x13243F >> 16)		/* BIOS ROM delay/size value 0x0013243F */
	ori	t0, t0, (0x13243F & 0xFFFF)
	sw	t0, D_1F801010		/* BIOS_ROM (0x1F801010): ROM access timing */
	nop
#if defined(BIOS_DTLH2000) || defined(ROM_V1)
	nop		/* RAM_SIZE is set later, in boot_init (from v2.1 on, here as well) */
	nop
	nop
#else
	li	t0, 0xB88		/* RAM_SIZE value: 2MB RAM config (standard PSX value) */
	sw	t0, D_1F801060		/* RAM_SIZE (0x1F801060) */
#endif
	nop		/* nops from here on: let the bus-timing change take effect */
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
	j	boot_init		/* continue in rom/boot.s */
	nop
	nop
	nop
	.end	reset

