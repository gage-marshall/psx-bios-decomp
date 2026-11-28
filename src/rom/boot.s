/*
 * rom/boot: second stage of the boot, before any C code runs.
 *
 * boot_init is reached from `reset` with nothing initialised.  It
 *   1. programs the memory-control registers 0x1F801000..0x1F80101C
 *      (expansion region bases, per-device access delays, COM_DELAY),
 *   2. clears all general registers,
 *   3. invalidates the instruction cache (same sequence as FlushCache in
 *      rom/flushcache.s, but inlined because no stack or ra is usable yet),
 *   4. clears the cop0 debug/break registers, SR and Cause,
 *   5. zeroes the BIOS data area in RAM from heap_top (0xA0009000) up to
 *      0xA000C160, sets sp = 0x801FFF00 and gp = 0xA0010FF0,
 *   6. writes a few low-RAM words (0x60, 0x64, 0x68), silences the SPU main
 *      volumes and jumps to boot_main (rom/main.c).
 *
 * copy_kernel is called later from C (boot_system): it copies the kernel image
 * stored in ROM at 0xBFC10000 to RAM at 0x500 (uncached alias 0xA0000500) and
 * then tail-jumps into the first trampoline there.
 *
 * Hardware reference: cache control 0xFFFE0130, memory control 0x1F801000..,
 * cop0 SR = $12, Cause = $13; see psx-spx.
 */
#include "regdef.h"
#include "version.h"

	.set	noreorder
	.set	noat
	.text

/*
 * boot_init: PSX memory/cache/RAM bring-up.  Entered by `j` from reset; never
 * returns (ends in `j boot_main`).  No stack exists until sp is set near the end,
 * so everything is straight-line code using t0-t9 and v0/v1.
 *
 * Memory control registers (base 0x1F801000), values written below:
 *   +0x00 EXP1 base   = 0x1F000000    +0x04 EXP2 base = 0x1F802000
 *   +0x08 EXP1 delay  = 0x0013243F    +0x0C EXP3 delay = 0x00003022
 *   +0x14 SPU delay   = 0x200931E1    +0x18 CDROM delay = 0x00020843
 *   +0x1C EXP2 delay  = 0x00070777    +0x20 COM_DELAY   = 0x00031125
 * (+0x10 BIOS ROM delay was already set in reset.)
 */
	.ent	boot_init
	.globl	boot_init
boot_init:
	lui	t1, (0x1F801000 >> 16)		/* memory control register block */
	ori	t1, t1, (0x1F801000 & 0xFFFF)
	lui	t0, (0x31125 >> 16)
	ori	t0, t0, (0x31125 & 0xFFFF)
	sw	t0, 0x20(t1)		/* COM_DELAY */
	lui	t0, (0x1F000000 >> 16)
	sw	t0, 0x0(t1)		/* EXP1 base address */
	lui	t0, (0x1F802000 >> 16)
	ori	t0, t0, (0x1F802000 & 0xFFFF)
	sw	t0, 0x4(t1)		/* EXP2 base address */
#ifdef BIOS_DTLH2000
	lui	t0, (0x132777 >> 16)
	ori	t0, t0, (0x132777 & 0xFFFF)
#else
	lui	t0, (0x13243F >> 16)
	ori	t0, t0, (0x13243F & 0xFFFF)
#endif
	sw	t0, 0x8(t1)		/* EXP1 delay/size */
	lui	t0, (0x200931E1 >> 16)
	ori	t0, t0, (0x200931E1 & 0xFFFF)
	sw	t0, 0x14(t1)		/* SPU delay/size */
	lui	t0, (0x20843 >> 16)
	ori	t0, t0, (0x20843 & 0xFFFF)
	sw	t0, 0x18(t1)		/* CDROM delay/size */
#ifdef BIOS_DTLH2000
	lui	t0, (0x143433 >> 16)
	ori	t0, t0, (0x143433 & 0xFFFF)
	sw	t0, 0xC(t1)		/* EXP3 delay/size */
	lui	t0, (0x71011 >> 16)
	ori	t0, t0, (0x71011 & 0xFFFF)
	sw	t0, 0x1C(t1)		/* EXP2 delay/size (the dev board's expansion hardware) */
	lui	t1, (0x1F801C00 >> 16)		/* SPU register base: mute it now */
	ori	t1, t1, (0x1F801C00 & 0xFFFF)
	sh	zero, 0x180(t1)
	sh	zero, 0x182(t1)
	sh	zero, 0x184(t1)
	sh	zero, 0x186(t1)
#else
	li	t0, 0x3022
	sw	t0, 0xC(t1)		/* EXP3 delay/size */
	lui	t0, (0x70777 >> 16)
	ori	t0, t0, (0x70777 & 0xFFFF)
	sw	t0, 0x1C(t1)		/* EXP2 delay/size */
#endif
	or	$at, zero, zero		/* clear every general register (this is a cold start) */
	or	v0, zero, zero
	or	v1, zero, zero
	or	a0, zero, zero
	or	a1, zero, zero
	or	a2, zero, zero
	or	a3, zero, zero
	or	t0, zero, zero
	or	t1, zero, zero
	or	t2, zero, zero
	or	t3, zero, zero
	or	t4, zero, zero
	or	t5, zero, zero
	or	t6, zero, zero
	or	t7, zero, zero
	or	s0, zero, zero
	or	s1, zero, zero
	or	s2, zero, zero
	or	s3, zero, zero
	or	s4, zero, zero
	or	s5, zero, zero
	or	s6, zero, zero
	or	s7, zero, zero
	or	t8, zero, zero
	or	t9, zero, zero
	or	k0, zero, zero
	or	k1, zero, zero
	or	gp, zero, zero
	or	sp, zero, zero
	or	fp, zero, zero
	or	ra, zero, zero
	/* cache ctl: 0x800 I-cache en, 0x4 tag test (per psx-spx, unverified) */
	li	t1, 0x804
	lui	$at, (0xFFFE0130 >> 16)
	sw	t1, (0xFFFE0130 & 0xFFFF)($at)		/* cache control register 0xFFFE0130 */
	/* SR.IsC (bit 16): isolate cache, stores go to the cache only */
	lui	t4, (0x10000 >> 16)
	mtc0	t4, $12		/* SR = IsC; also (nops) wait for it to take effect */
	nop
	nop
	li	t2, 0x0
	li	t3, 0xF80		/* last 0x80-byte block of the 4KB cache */
/*
 * Pass 1 (tag test mode + IsC): one store per 16-byte cache line, 8 lines per
 * iteration, over offsets 0..0xFFF.  Storing zero writes a cleared tag, which
 * invalidates the line.
 */
LBFC00250:
	sw	zero, 0x0(t2)
	sw	zero, 0x10(t2)
	sw	zero, 0x20(t2)
	sw	zero, 0x30(t2)
	sw	zero, 0x40(t2)
	sw	zero, 0x50(t2)
	sw	zero, 0x60(t2)
	sw	zero, 0x70(t2)
	bne	t2, t3, LBFC00250
	addi	t2, t2, 0x80		/* (delay slot) next 0x80 bytes */
	mtc0	zero, $12		/* SR = 0: un-isolate the cache */
	nop
	li	t1, 0x800		/* cache control: I-cache enabled, tag test off */
	lui	$at, (0xFFFE0130 >> 16)
	sw	t1, (0xFFFE0130 & 0xFFFF)($at)
	mtc0	t4, $12		/* isolate again */
	nop
	nop
	li	t2, 0x0
	li	t3, 0xF80
/*
 * Pass 2 (IsC, normal mode): store zero to every word of the 4KB range, which
 * clears the cached instruction words themselves.
 */
LBFC002A0:
	sw	zero, 0x0(t2)
	sw	zero, 0x4(t2)
	sw	zero, 0x8(t2)
	sw	zero, 0xC(t2)
	sw	zero, 0x10(t2)
	sw	zero, 0x14(t2)
	sw	zero, 0x18(t2)
	sw	zero, 0x1C(t2)
	sw	zero, 0x20(t2)
	sw	zero, 0x24(t2)
	sw	zero, 0x28(t2)
	sw	zero, 0x2C(t2)
	sw	zero, 0x30(t2)
	sw	zero, 0x34(t2)
	sw	zero, 0x38(t2)
	sw	zero, 0x3C(t2)
	sw	zero, 0x40(t2)
	sw	zero, 0x44(t2)
	sw	zero, 0x48(t2)
	sw	zero, 0x4C(t2)
	sw	zero, 0x50(t2)
	sw	zero, 0x54(t2)
	sw	zero, 0x58(t2)
	sw	zero, 0x5C(t2)
	sw	zero, 0x60(t2)
	sw	zero, 0x64(t2)
	sw	zero, 0x68(t2)
	sw	zero, 0x6C(t2)
	sw	zero, 0x70(t2)
	sw	zero, 0x74(t2)
	sw	zero, 0x78(t2)
	sw	zero, 0x7C(t2)
	bne	t2, t3, LBFC002A0
	addi	t2, t2, 0x80		/* (delay slot) next 0x80 bytes */
	mtc0	zero, $12		/* SR = 0: cache un-isolated */
	nop
/*
 * The following .word group (lui t0,0xA000 followed by eight `lw t1,0(t0)`)
 * reads from uncached RAM address 0xA0000000 repeatedly.  It looks like a
 * deliberate delay (each uncached RAM read costs several bus cycles) before
 * the cache is switched on.  (Left as raw words by the assembler listing.)
 */
	.word	0x3C08A000		/* lui t0, %hi(ram_uncached); split pair */
	.word	0x8D090000		/* lw t1, %lo(ram_uncached)(t0); split pair */
	.word	0x8D090000		/* lw t1, %lo(ram_uncached)(t0) */
	.word	0x8D090000		/* lw t1, %lo(ram_uncached)(t0) */
	.word	0x8D090000		/* lw t1, %lo(ram_uncached)(t0) */
	.word	0x8D090000		/* lw t1, %lo(ram_uncached)(t0) */
	.word	0x8D090000		/* lw t1, %lo(ram_uncached)(t0) */
	.word	0x8D090000		/* lw t1, %lo(ram_uncached)(t0) */
	.word	0x8D090000		/* lw t1, %lo(ram_uncached)(t0) */
	nop
	/* normal run-time cache control value 0x0001E988 */
	lui	t1, (0x1E988 >> 16)
	ori	t1, t1, (0x1E988 & 0xFFFF)
	lui	$at, (0xFFFE0130 >> 16)
	/* cache control: I-cache + scratchpad on */
	sw	t1, (0xFFFE0130 & 0xFFFF)($at)
	mtc0	zero, $7		/* DCIC (debug/break control) = 0 */
	nop
	mtc0	zero, $3		/* BPC (breakpoint on execute) = 0 */
	nop
	mtc0	zero, $5		/* BDA (breakpoint on data access) = 0 */
	nop
	mtc0	zero, $6		/* JUMPDEST = 0 */
	nop
	mtc0	zero, $9		/* BDAM (data-access breakpoint mask) = 0 */
	nop
	mtc0	zero, $11		/* BPCM (execute breakpoint mask) = 0 */
	nop
	mtc0	zero, $12		/* SR = 0: interrupts off, kernel mode, BEV clear */
	nop
	mtc0	zero, $13		/* Cause = 0 */
	nop
#ifdef BIOS_DTLH2000
	la	v0, rom_bss_start		/* start of the area to clear */
	la	v1, rom_bss_end		/* end of the cleared area */
#else
	la	v0, heap_top		/* start of the area to clear (0xA0009000) */
	la	v1, rom_bss_end		/* end of the cleared area */
#endif
LBFC003B8:
	sw	zero, 0x0(v0)
	addi	v0, v0, 0x4
	sltu	$at, v0, v1
	bnez	$at, LBFC003B8		/* zero the BIOS data/bss words */
	nop
#ifdef BIOS_DTLH2000
	lw	sp, boot_stack		/* initial stack: from the ROM word below (0xA000B280) */
#else
	lui	sp, (0x801FFF00 >> 16)		/* initial stack: top of 2MB RAM minus 0x100 */
	ori	sp, sp, (0x801FFF00 & 0xFFFF)
#endif
	/* gp for the ROM C code (uncached RAM, 0xA0010FF0) */
	lui	gp, (0xA0010000 >> 16)
	addiu	gp, gp, 0xFF0
	move	fp, sp
#ifdef BIOS_DTLH2000
	li	t0, 0xB80		/* RAM_SIZE value: 8MB */
	sw	t0, hw_ram_size		/* RAM_SIZE (0x1F801060) */
	li	t0, 0x8
	sw	t0, 0x60(zero)		/* word at 0x60 = 8 (RAM size in MB) */
	li	v0, 0x0
	li	t0, 0xFF
	sw	v0, 0x64(zero)
	j	boot_main		/* C boot (rom/main.c); the SPU was muted above */
	sw	t0, 0x68(zero)
#else
#if defined(ROM_V1) || defined(ROM_V21)
	li	t0, 0xB80		/* RAM_SIZE value (0xB88 from v2.2 on, as in reset) */
#else
	li	t0, 0xB88		/* RAM_SIZE value (as in reset) */
#endif
	sw	t0, hw_ram_size		/* RAM_SIZE (0x1F801060) */
	li	t0, 0x2
	/* word at 0x60 = 2 (RAM size in MB, as kernel variable) */
	sw	t0, 0x60(zero)
	li	v0, 0x0
	sw	v0, 0x64(zero)		/* word at 0x64 = 0 */
	li	t0, 0xFF
	lui	t1, (0x1F801C00 >> 16)		/* SPU register base */
	sw	t0, 0x68(zero)		/* word at 0x68 = 0xFF (meaning not known) */
	ori	t1, t1, (0x1F801C00 & 0xFFFF)
	sh	zero, 0x180(t1)		/* SPU main volume left (0x1F801D80) = 0 */
	sh	zero, 0x182(t1)		/* SPU main volume right (0x1F801D82) = 0 */
	sh	zero, 0x184(t1)		/* SPU reverb output volume left = 0 */
	j	boot_main		/* C boot (rom/main.c) */
	sh	zero, 0x186(t1)		/* (delay slot) SPU reverb output volume right = 0 */
#endif
	.end	boot_init

/*
 * copy_kernel(): copy the kernel image from ROM to RAM and run its first
 * trampoline.  Called from boot_system in rom/main.c.
 *   Source 0xBFC10000 (ROM), destination 0xA0000500, length 0x8BF0 bytes.
 * The final `j a0` goes to 0xA0000500, the first of four 16-byte trampolines
 * (SysInitKernelVariables in kernel/entry.s); the first one jumps to
 * clear_kernel_bss, which returns through the unmodified ra, so this function
 * behaves like an ordinary call from the C code's point of view.
 * Clobbers a0-a3.  Assembled with .set reorder/at (la is a macro).
 */
	.ent	copy_kernel
	.set	reorder
	.set	at
	.globl	copy_kernel
copy_kernel:
#ifdef BIOS_DTLH2000
	la	a0, sn_stub_rom_image		/* first the SN target stub, to 0x1FA00000 (expansion RAM) */
	la	a1, sn_stub_ram
	li	a2, 0x1D00
LBFC00428:
	lw	a3, 0x0(a0)
	addi	a2, a2, -0x4
	addi	a0, a0, 0x4
	addi	a1, a1, 0x4
	sw	a3, -0x4(a1)
	bnez	a2, LBFC00428
	la	a0, kernel_rom_image
	la	a1, kernel_ram_base
	ori	a2, zero, 0x8B00		/* byte count */
#else
	la	a0, kernel_rom_image
	ori	a2, zero, 0x8BF0		/* byte count */
	la	a1, kernel_ram_base
#endif
LBFC00434:
	lw	a3, 0x0(a0)
	addi	a2, a2, -0x4
	addi	a0, a0, 0x4
	addi	a1, a1, 0x4
	sw	a3, -0x4(a1)
	bnez	a2, LBFC00434		/* copy loop, 1 word per iteration */
	la	a0, kernel_ram_base
	j	a0		/* run kernel trampoline at 0x500 (returns to our caller) */
	.set	noat
	.set	noreorder
	.end	copy_kernel

#ifdef BIOS_DTLH2000
	.data
boot_stack:			/* boot_init's initial stack pointer */
	.word	0xA000B280, 0, 0, 0
#endif

