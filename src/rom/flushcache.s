/*
 * rom/flushcache: FlushCache, the BIOS call A(44h) that invalidates the I-cache.
 *
 * The R3000 in the PSX has a 4KB instruction cache and no hardware snooping,
 * so code written to RAM (loading an EXE, patching the kernel, installing the
 * exception vectors) must call this before it is executed.  The data cache is
 * the scratchpad and is not touched.  Invalidation uses the standard trick:
 * isolate the cache with cop0 SR.IsC (bit 16) so stores hit only the cache,
 * then write zeros across it, first in tag-test mode and then normally.
 * The caller sees it as a normal function with no arguments and no result.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/*
 * FlushCache(): no arguments, no return value.  Clobbers t0-t4, k0, $at.
 * The saved SR (t0) is restored at the end, so the caller's interrupt state
 * is preserved; interrupts are NOT masked during the sequence, but IsC makes
 * cached fetches meaningless, hence the code first jumps to an uncached
 * address (KSEG1) and runs from there.  See boot.s for the same loop inline.
 */
	.ent	FlushCache
	.globl	FlushCache
FlushCache:
	mfc0	t0, $12		/* save caller SR (restored at the end) */
	nop
	la	k0, flush_cache_body		/* address of the loop body */
	lui	$at, (0xA0000000 >> 16)		/* KSEG1 bit: force the uncached alias */
	or	k0, k0, $at
	/* continue at the uncached address (cache is about to be isolated) */
	j	k0
	.globl	flush_cache_body
flush_cache_body:
	/* cache ctl: 0x800 I-cache en, 0x4 tag test (unverified bit names) */
	li	t1, 0x804
	lui	$at, (0xFFFE0130 >> 16)
	sw	t1, (0xFFFE0130 & 0xFFFF)($at)		/* cache control register 0xFFFE0130 */
	lui	t4, (0x10000 >> 16)		/* SR.IsC = isolate cache */
	mtc0	t4, $12		/* isolate: stores only update the cache */
	nop
	nop
	li	t2, 0x0
	li	t3, 0xF80
/*
 * Pass 1: tag test mode, one store per 16-byte line (4KB / 16 = 256 lines)
 * writes a zero tag, invalidating the line.
 */
LBFC01960:
	sw	zero, 0x0(t2)
	sw	zero, 0x10(t2)
	sw	zero, 0x20(t2)
	sw	zero, 0x30(t2)
	sw	zero, 0x40(t2)
	sw	zero, 0x50(t2)
	sw	zero, 0x60(t2)
	sw	zero, 0x70(t2)
	bne	t2, t3, LBFC01960
	addi	t2, t2, 0x80		/* (delay slot) */
	mtc0	zero, $12		/* un-isolate */
	nop
	li	t1, 0x800		/* cache control: tag test off */
	lui	$at, (0xFFFE0130 >> 16)
	sw	t1, (0xFFFE0130 & 0xFFFF)($at)
	mtc0	t4, $12		/* isolate again */
	nop
	nop
	li	t2, 0x0
	li	t3, 0xF80
/*
 * Pass 2: every word of the 4KB cache written with zero.
 */
LBFC019B0:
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
	bne	t2, t3, LBFC019B0
	addi	t2, t2, 0x80		/* (delay slot) */
	mtc0	zero, $12		/* un-isolate */
	nop
	lui	t1, (0x1E988 >> 16)		/* run-time cache control value 0x0001E988 */
	ori	t1, t1, (0x1E988 & 0xFFFF)
	lui	$at, (0xFFFE0130 >> 16)
	sw	t1, (0xFFFE0130 & 0xFFFF)($at)		/* restore normal cache configuration */
	mtc0	t0, $12		/* restore caller SR */
	nop
	j	ra
	nop
	.end	FlushCache

