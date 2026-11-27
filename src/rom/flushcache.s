/*
 * rom/flushcache: FlushCache: flush the instruction cache (with the cache isolated through cop0).
 * Functions: FlushCache
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	FlushCache
	.globl	FlushCache
FlushCache:
	mfc0	t0, $12
	nop
	la	k0, D_BFC0193C
	lui	$at, (0xA0000000 >> 16)
	or	k0, k0, $at
	j	k0
	.globl	D_BFC0193C
D_BFC0193C:
	li	t1, 0x804
	lui	$at, (0xFFFE0130 >> 16)
	sw	t1, (0xFFFE0130 & 0xFFFF)($at)
	lui	t4, (0x10000 >> 16)
	mtc0	t4, $12
	nop
	nop
	li	t2, 0x0
	li	t3, 0xF80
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
	addi	t2, t2, 0x80
	mtc0	zero, $12
	nop
	li	t1, 0x800
	lui	$at, (0xFFFE0130 >> 16)
	sw	t1, (0xFFFE0130 & 0xFFFF)($at)
	mtc0	t4, $12
	nop
	nop
	li	t2, 0x0
	li	t3, 0xF80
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
	addi	t2, t2, 0x80
	mtc0	zero, $12
	nop
	lui	t1, (0x1E988 >> 16)
	ori	t1, t1, (0x1E988 & 0xFFFF)
	lui	$at, (0xFFFE0130 >> 16)
	sw	t1, (0xFFFE0130 & 0xFFFF)($at)
	mtc0	t0, $12
	nop
	j	ra
	nop
	.end	FlushCache

