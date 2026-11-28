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
#if defined(BIOS_SCPH7000) || defined(BIOS_SCPH5903)
#define BIOS_ROM_TIMING	0x14243F	/* size field (bits 16-20) 2^20: a 1 MB ROM window */
#else
#define BIOS_ROM_TIMING	0x13243F	/* size field (bits 16-20) 2^19: 512 KB */
#endif
	lui	t0, (BIOS_ROM_TIMING >> 16)		/* BIOS ROM delay/size value */
	ori	t0, t0, (BIOS_ROM_TIMING & 0xFFFF)
	sw	t0, hw_bios_rom_delay		/* BIOS_ROM (0x1F801010): ROM access timing */
	nop
#if defined(BIOS_DTLH2000) || defined(ROM_V1) || defined(ROM_V21)
	nop		/* RAM_SIZE is set later, in boot_init (from v2.2 on, here as well) */
	nop
	nop
#else
	li	t0, 0xB88		/* RAM_SIZE value: 2MB RAM config (standard PSX value) */
	sw	t0, hw_ram_size		/* RAM_SIZE (0x1F801060) */
#endif
	nop		/* nops from here on: let the bus-timing change take effect */
#ifdef BIOS_SCPH5500
	li	a0, 0		/* v3.0J only: a short delay loop, then clear the word at 0x86A24 */
	li	a1, 0xFF
reset_delay:
	addi	a0, a0, 1
	slt	$at, a0, a1
	bnez	$at, reset_delay
	nop
	li	t0, 0
	sw	t0, 0x86A24
#else
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
#endif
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

