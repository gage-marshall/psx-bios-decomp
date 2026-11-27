/*
 * shell: Sony libgte (geometry transformation engine library), second part: matrix and vector
 * routines written in assembly (hand-written asm, see the per-function comments): matrix
 * multiply / compose (MulMatrix, MulMatrix0, ApplyMatrix), scale and rotate, perspective
 * transformation (RotTransPers & friends), the matrix stack (PushMatrix/PopMatrix, "Can't pop
 * matrix"), and vector helpers (OuterProduct, SquareRoot, ...). All of it uses GTE (cop2)
 * instructions or is hand-scheduled, so none of it can be written as C for this compiler;
 * nothing here is compiled from C.
 */
#include "regdef.h"
#include "gte.h"

	.set	noreorder
	.set	noat
	.text

/* CompMatrix: GTE cop2: ctc2, mfc2, mtc2, mvmva, swc2 */
	.ent	CompMatrix
	.globl	CompMatrix
CompMatrix:
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0x8(a0)
	lw	t3, 0xC(a0)
	lw	t4, 0x10(a0)
	ctc2	t0, $0
	ctc2	t1, $1
	ctc2	t2, $2
	ctc2	t3, $3
	ctc2	t4, $4
	ctc2	zero, $5
	ctc2	zero, $6
	ctc2	zero, $7
	lhu	t0, 0x0(a1)
	lw	t1, 0x4(a1)
	lw	t2, 0xC(a1)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	mtc2	t0, $0
	mtc2	t2, $1
	nop
	MVMVA(1, 0, 0, 0, 0)
	lhu	t0, 0x2(a1)
	lw	t1, 0x8(a1)
	lh	t2, 0xE(a1)
	sll	t1, t1, 16
	or	t0, t0, t1
	mfc2	t3, $9
	mfc2	t3, $9
	mfc2	t4, $10
	mfc2	t5, $11
	mtc2	t0, $0
	mtc2	t2, $1
	nop
	MVMVA(1, 0, 0, 0, 0)
	lhu	t0, 0x4(a1)
	lw	t1, 0x8(a1)
	lw	t2, 0x10(a1)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	mfc2	t6, $9
	mfc2	t6, $9
	mfc2	t7, $10
	mfc2	t8, $11
	mtc2	t0, $0
	mtc2	t2, $1
	nop
	MVMVA(1, 0, 0, 0, 0)
	andi	t3, t3, 0xFFFF
	sll	t6, t6, 16
	or	t6, t6, t3
	sw	t6, 0x0(a2)
	andi	t5, t5, 0xFFFF
	sll	t8, t8, 16
	or	t8, t8, t5
	sw	t8, 0xC(a2)
	mfc2	t0, $9
	mfc2	t0, $9
	mfc2	t1, $10
	swc2	$11, 0x10(a2)
	ctc2	zero, $5
	ctc2	zero, $6
	ctc2	zero, $7
	lhu	t5, 0x14(a1)
	lw	t6, 0x18(a1)
	lw	t2, 0x1C(a1)
	sll	t6, t6, 16
	or	t5, t5, t6
	mtc2	t5, $0
	mtc2	t2, $1
	nop
	MVMVA(1, 0, 0, 0, 0)
	sll	t4, t4, 16
	andi	t0, t0, 0xFFFF
	or	t0, t0, t4
	sw	t0, 0x4(a2)
	andi	t7, t7, 0xFFFF
	sll	t1, t1, 16
	or	t1, t1, t7
	sw	t1, 0x8(a2)
	mfc2	t0, $9
	mfc2	t0, $9
	mfc2	t1, $10
	mfc2	t2, $11
	lw	t3, 0x14(a0)
	lw	t4, 0x18(a0)
	lw	t5, 0x1C(a0)
	add	t0, t0, t3
	add	t1, t1, t4
	add	t2, t2, t5
	sw	t0, 0x14(a2)
	sw	t1, 0x18(a2)
	sw	t2, 0x1C(a2)
	move	v0, a2
	j	ra
	nop
	.end	CompMatrix

/* MulMatrix0: GTE cop2: ctc2, mfc2, mtc2, mvmva, swc2 */
	.ent	MulMatrix0
	.globl	MulMatrix0
MulMatrix0:
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0x8(a0)
	lw	t3, 0xC(a0)
	lw	t4, 0x10(a0)
	ctc2	t0, $0
	ctc2	t1, $1
	ctc2	t2, $2
	ctc2	t3, $3
	ctc2	t4, $4
	ctc2	zero, $5
	ctc2	zero, $6
	ctc2	zero, $7
	lhu	t0, 0x0(a1)
	lw	t1, 0x4(a1)
	lw	t2, 0xC(a1)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	mtc2	t0, $0
	mtc2	t2, $1
	nop
	MVMVA(1, 0, 0, 0, 0)
	lhu	t0, 0x2(a1)
	lw	t1, 0x8(a1)
	lh	t2, 0xE(a1)
	sll	t1, t1, 16
	or	t0, t0, t1
	mfc2	t3, $9
	mfc2	t3, $9
	mfc2	t4, $10
	mfc2	t5, $11
	mtc2	t0, $0
	mtc2	t2, $1
	nop
	MVMVA(1, 0, 0, 0, 0)
	lhu	t0, 0x4(a1)
	lw	t1, 0x8(a1)
	lw	t2, 0x10(a1)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	mfc2	t6, $9
	mfc2	t6, $9
	mfc2	t7, $10
	mfc2	t8, $11
	mtc2	t0, $0
	mtc2	t2, $1
	nop
	MVMVA(1, 0, 0, 0, 0)
	andi	t3, t3, 0xFFFF
	sll	t6, t6, 16
	or	t6, t6, t3
	sw	t6, 0x0(a2)
	andi	t5, t5, 0xFFFF
	sll	t8, t8, 16
	or	t8, t8, t5
	sw	t8, 0xC(a2)
	mfc2	t0, $9
	mfc2	t0, $9
	mfc2	t1, $10
	andi	t0, t0, 0xFFFF
	sll	t4, t4, 16
	or	t0, t0, t4
	sw	t0, 0x4(a2)
	andi	t7, t7, 0xFFFF
	sll	t1, t1, 16
	or	t1, t1, t7
	sw	t1, 0x8(a2)
	swc2	$11, 0x10(a2)
	move	v0, a2
	j	ra
	nop
	.end	MulMatrix0

/* MulRotMatrix0: GTE cop2: ctc2, mfc2, mtc2, mvmva, swc2 */
	.ent	MulRotMatrix0
	.globl	MulRotMatrix0
MulRotMatrix0:
	ctc2	zero, $5
	ctc2	zero, $6
	ctc2	zero, $7
	lhu	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0xC(a0)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	mtc2	t0, $0
	mtc2	t2, $1
	nop
	MVMVA(1, 0, 0, 0, 0)
	lhu	t0, 0x2(a0)
	lw	t1, 0x8(a0)
	lh	t2, 0xE(a0)
	sll	t1, t1, 16
	or	t0, t0, t1
	mfc2	t3, $9
	mfc2	t3, $9
	mfc2	t4, $10
	mfc2	t5, $11
	mtc2	t0, $0
	mtc2	t2, $1
	nop
	MVMVA(1, 0, 0, 0, 0)
	lhu	t0, 0x4(a0)
	lw	t1, 0x8(a0)
	lw	t2, 0x10(a0)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	mfc2	t6, $9
	mfc2	t6, $9
	mfc2	t7, $10
	mfc2	t8, $11
	mtc2	t0, $0
	mtc2	t2, $1
	nop
	MVMVA(1, 0, 0, 0, 0)
	andi	t3, t3, 0xFFFF
	sll	t6, t6, 16
	or	t6, t6, t3
	sw	t6, 0x0(a1)
	andi	t5, t5, 0xFFFF
	sll	t8, t8, 16
	or	t8, t8, t5
	sw	t8, 0xC(a1)
	mfc2	t0, $9
	mfc2	t0, $9
	mfc2	t1, $10
	andi	t0, t0, 0xFFFF
	sll	t4, t4, 16
	or	t0, t0, t4
	sw	t0, 0x4(a1)
	andi	t7, t7, 0xFFFF
	sll	t1, t1, 16
	or	t1, t1, t7
	sw	t1, 0x8(a1)
	swc2	$11, 0x10(a1)
	move	v0, a1
	j	ra
	nop
	.end	MulRotMatrix0

/* MulMatrix: GTE cop2: ctc2, mfc2, mtc2, mvmva, swc2 */
	.ent	MulMatrix
	.globl	MulMatrix
MulMatrix:
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0x8(a0)
	lw	t3, 0xC(a0)
	lw	t4, 0x10(a0)
	ctc2	t0, $0
	ctc2	t1, $1
	ctc2	t2, $2
	ctc2	t3, $3
	ctc2	t4, $4
	ctc2	zero, $5
	ctc2	zero, $5
	ctc2	zero, $6
	ctc2	zero, $7
	lhu	t0, 0x0(a1)
	lw	t1, 0x4(a1)
	lw	t2, 0xC(a1)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	mtc2	t0, $0
	mtc2	t2, $1
	nop
	MVMVA(1, 0, 0, 0, 0)
	lhu	t0, 0x2(a1)
	lw	t1, 0x8(a1)
	lh	t2, 0xE(a1)
	sll	t1, t1, 16
	or	t0, t0, t1
	mfc2	t3, $9
	mfc2	t3, $9
	mfc2	t4, $10
	mfc2	t5, $11
	mtc2	t0, $0
	mtc2	t2, $1
	nop
	MVMVA(1, 0, 0, 0, 0)
	lhu	t0, 0x4(a1)
	lw	t1, 0x8(a1)
	lw	t2, 0x10(a1)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	mfc2	t6, $9
	mfc2	t6, $9
	mfc2	t7, $10
	mfc2	t8, $11
	mtc2	t0, $0
	mtc2	t2, $1
	nop
	MVMVA(1, 0, 0, 0, 0)
	andi	t3, t3, 0xFFFF
	sll	t6, t6, 16
	or	t6, t6, t3
	sw	t6, 0x0(a0)
	andi	t5, t5, 0xFFFF
	sll	t8, t8, 16
	or	t8, t8, t5
	sw	t8, 0xC(a0)
	mfc2	t0, $9
	mfc2	t0, $9
	mfc2	t1, $10
	andi	t0, t0, 0xFFFF
	sll	t4, t4, 16
	or	t0, t0, t4
	sw	t0, 0x4(a0)
	andi	t7, t7, 0xFFFF
	sll	t1, t1, 16
	or	t1, t1, t7
	sw	t1, 0x8(a0)
	swc2	$11, 0x10(a0)
	move	v0, a0
	j	ra
	nop
	.end	MulMatrix

/* MulMatrix2: GTE cop2: ctc2, mfc2, mtc2, mvmva, swc2 */
	.ent	MulMatrix2
	.globl	MulMatrix2
MulMatrix2:
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0x8(a0)
	lw	t3, 0xC(a0)
	lw	t4, 0x10(a0)
	ctc2	t0, $0
	ctc2	t1, $1
	ctc2	t2, $2
	ctc2	t3, $3
	ctc2	t4, $4
	ctc2	zero, $5
	ctc2	zero, $5
	ctc2	zero, $6
	ctc2	zero, $7
	lhu	t0, 0x0(a1)
	lw	t1, 0x4(a1)
	lw	t2, 0xC(a1)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	mtc2	t0, $0
	mtc2	t2, $1
	nop
	MVMVA(1, 0, 0, 0, 0)
	lhu	t0, 0x2(a1)
	lw	t1, 0x8(a1)
	lh	t2, 0xE(a1)
	sll	t1, t1, 16
	or	t0, t0, t1
	mfc2	t3, $9
	mfc2	t3, $9
	mfc2	t4, $10
	mfc2	t5, $11
	mtc2	t0, $0
	mtc2	t2, $1
	nop
	MVMVA(1, 0, 0, 0, 0)
	lhu	t0, 0x4(a1)
	lw	t1, 0x8(a1)
	lw	t2, 0x10(a1)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	mfc2	t6, $9
	mfc2	t6, $9
	mfc2	t7, $10
	mfc2	t8, $11
	mtc2	t0, $0
	mtc2	t2, $1
	nop
	MVMVA(1, 0, 0, 0, 0)
	andi	t3, t3, 0xFFFF
	sll	t6, t6, 16
	or	t6, t6, t3
	sw	t6, 0x0(a1)
	andi	t5, t5, 0xFFFF
	sll	t8, t8, 16
	or	t8, t8, t5
	sw	t8, 0xC(a1)
	mfc2	t0, $9
	mfc2	t0, $9
	mfc2	t1, $10
	andi	t0, t0, 0xFFFF
	sll	t4, t4, 16
	or	t0, t0, t4
	sw	t0, 0x4(a1)
	andi	t7, t7, 0xFFFF
	sll	t1, t1, 16
	or	t1, t1, t7
	sw	t1, 0x8(a1)
	swc2	$11, 0x10(a1)
	move	v0, a1
	j	ra
	nop
	.end	MulMatrix2

/* MulRotMatrix: GTE cop2: ctc2, mfc2, mtc2, mvmva, swc2 */
	.ent	MulRotMatrix
	.globl	MulRotMatrix
MulRotMatrix:
	ctc2	zero, $5
	ctc2	zero, $6
	ctc2	zero, $7
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0xC(a0)
	andi	t0, t0, 0xFFFF
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	mtc2	t0, $0
	mtc2	t2, $1
	nop
	MVMVA(1, 0, 0, 0, 0)
	lhu	t0, 0x2(a0)
	lw	t1, 0x8(a0)
	lh	t2, 0xE(a0)
	sll	t1, t1, 16
	or	t0, t0, t1
	mfc2	t3, $9
	mfc2	t3, $9
	mfc2	t4, $10
	mfc2	t5, $11
	mtc2	t0, $0
	mtc2	t2, $1
	nop
	MVMVA(1, 0, 0, 0, 0)
	lhu	t0, 0x4(a0)
	lw	t1, 0x8(a0)
	lw	t2, 0x10(a0)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	mfc2	t6, $9
	mfc2	t6, $9
	mfc2	t7, $10
	mfc2	t8, $11
	mtc2	t0, $0
	mtc2	t2, $1
	nop
	MVMVA(1, 0, 0, 0, 0)
	andi	t3, t3, 0xFFFF
	sll	t6, t6, 16
	or	t6, t6, t3
	sw	t6, 0x0(a0)
	andi	t5, t5, 0xFFFF
	sll	t8, t8, 16
	or	t8, t8, t5
	sw	t8, 0xC(a0)
	mfc2	t0, $9
	mfc2	t0, $9
	mfc2	t1, $10
	andi	t0, t0, 0xFFFF
	sll	t4, t4, 16
	or	t0, t0, t4
	sw	t0, 0x4(a0)
	andi	t7, t7, 0xFFFF
	sll	t1, t1, 16
	or	t1, t1, t7
	sw	t1, 0x8(a0)
	swc2	$11, 0x10(a0)
	move	v0, a0
	j	ra
	nop
	.end	MulRotMatrix

/* gte_MulMatrixToRot: GTE cop2: ctc2, mfc2, mtc2, mvmva */
	.ent	gte_MulMatrixToRot
	.globl	gte_MulMatrixToRot
gte_MulMatrixToRot:
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0x8(a0)
	lw	t3, 0xC(a0)
	lw	t4, 0x10(a0)
	ctc2	t0, $0
	ctc2	t1, $1
	ctc2	t2, $2
	ctc2	t3, $3
	ctc2	t4, $4
	ctc2	zero, $5
	ctc2	zero, $5
	ctc2	zero, $6
	ctc2	zero, $7
	lhu	t0, 0x0(a1)
	lw	t1, 0x4(a1)
	lw	t2, 0xC(a1)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	mtc2	t0, $0
	mtc2	t2, $1
	nop
	MVMVA(1, 0, 0, 0, 0)
	lhu	t0, 0x2(a1)
	lw	t1, 0x8(a1)
	lh	t2, 0xE(a1)
	sll	t1, t1, 16
	or	t0, t0, t1
	mfc2	t3, $9
	mfc2	t3, $9
	mfc2	t4, $10
	mfc2	t5, $11
	mtc2	t0, $0
	mtc2	t2, $1
	nop
	MVMVA(1, 0, 0, 0, 0)
	lhu	t0, 0x4(a1)
	lw	t1, 0x8(a1)
	lw	t2, 0x10(a1)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	mfc2	t6, $9
	mfc2	t6, $9
	mfc2	t7, $10
	mfc2	t8, $11
	mtc2	t0, $0
	mtc2	t2, $1
	nop
	MVMVA(1, 0, 0, 0, 0)
	andi	t3, t3, 0xFFFF
	sll	t6, t6, 16
	or	t6, t6, t3
	andi	t5, t5, 0xFFFF
	sll	t8, t8, 16
	or	t8, t8, t5
	mfc2	t0, $9
	mfc2	t0, $9
	mfc2	t1, $10
	mfc2	t2, $11
	andi	t0, t0, 0xFFFF
	sll	t4, t4, 16
	or	t0, t0, t4
	andi	t7, t7, 0xFFFF
	sll	t1, t1, 16
	or	t1, t1, t7
	ctc2	t6, $0
	ctc2	t0, $1
	ctc2	t1, $2
	ctc2	t8, $3
	ctc2	t2, $4
	move	v0, a0
	j	ra
	nop
	.end	gte_MulMatrixToRot

/* ApplyMatrix: GTE cop2: ctc2, mtc2, mvmva, swc2 */
	.ent	ApplyMatrix
	.globl	ApplyMatrix
ApplyMatrix:
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0x8(a0)
	lw	t3, 0xC(a0)
	lw	t4, 0x10(a0)
	ctc2	t0, $0
	ctc2	t1, $1
	ctc2	t2, $2
	ctc2	t3, $3
	ctc2	t4, $4
	ctc2	zero, $5
	ctc2	zero, $6
	ctc2	zero, $7
	lw	t0, 0x0(a1)
	lw	t1, 0x4(a1)
	mtc2	t0, $0
	mtc2	t1, $1
	nop
	MVMVA(1, 0, 0, 0, 0)
	swc2	$9, 0x0(a2)
	swc2	$9, 0x0(a2)
	swc2	$10, 0x4(a2)
	swc2	$11, 0x8(a2)
	move	v0, a2
	j	ra
	nop
	.end	ApplyMatrix

/* ApplyRotMatrix: GTE cop2: ctc2, mtc2, mvmva, swc2 */
	.ent	ApplyRotMatrix
	.globl	ApplyRotMatrix
ApplyRotMatrix:
	ctc2	zero, $5
	ctc2	zero, $6
	ctc2	zero, $7
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	mtc2	t0, $0
	mtc2	t1, $1
	nop
	MVMVA(1, 0, 0, 0, 0)
	swc2	$9, 0x0(a1)
	swc2	$9, 0x0(a1)
	swc2	$10, 0x4(a1)
	swc2	$11, 0x8(a1)
	move	v0, a2
	j	ra
	nop
	.end	ApplyRotMatrix

/* TransMatrix: hand-scheduled */
	.ent	TransMatrix
	.globl	TransMatrix
TransMatrix:
	lw	t0, 0x0(a1)
	lw	t1, 0x4(a1)
	lw	t2, 0x8(a1)
	sw	t0, 0x14(a0)
	sw	t1, 0x18(a0)
	sw	t2, 0x1C(a0)
	move	v0, a0
	j	ra
	nop
	.end	TransMatrix

/* ScaleMatrixL: hand-scheduled */
	.ent	ScaleMatrixL
	.globl	ScaleMatrixL
ScaleMatrixL:
	lw	t0, 0x0(a0)
	lw	t3, 0x0(a1)
	andi	t1, t0, 0xFFFF
	sll	t1, t1, 16
	sra	t1, t1, 16
	multu	t1, t3
	lw	t4, 0x4(a1)
	sra	t2, t0, 16
	lw	t5, 0x8(a1)
	lw	t0, 0x4(a0)
	move	v0, a0
	mflo	t1
	sra	t1, t1, 12
	andi	t1, t1, 0xFFFF
	multu	t2, t4
	mflo	t2
	sra	t2, t2, 12
	sll	t2, t2, 16
	or	t1, t1, t2
	sw	t1, 0x0(a0)
	andi	t1, t0, 0xFFFF
	sll	t1, t1, 16
	sra	t1, t1, 16
	multu	t1, t5
	sra	t2, t0, 16
	lw	t0, 0x8(a0)
	mflo	t1
	sra	t1, t1, 12
	andi	t1, t1, 0xFFFF
	multu	t2, t3
	mflo	t2
	sra	t2, t2, 12
	sll	t2, t2, 16
	or	t1, t1, t2
	sw	t1, 0x4(a0)
	andi	t1, t0, 0xFFFF
	sll	t1, t1, 16
	sra	t1, t1, 16
	multu	t1, t4
	sra	t2, t0, 16
	lw	t0, 0xC(a0)
	mflo	t1
	sra	t1, t1, 12
	andi	t1, t1, 0xFFFF
	multu	t2, t5
	mflo	t2
	sra	t2, t2, 12
	sll	t2, t2, 16
	or	t1, t1, t2
	sw	t1, 0x8(a0)
	andi	t1, t0, 0xFFFF
	sll	t1, t1, 16
	sra	t1, t1, 16
	multu	t1, t3
	sra	t2, t0, 16
	lw	t0, 0x10(a0)
	mflo	t1
	sra	t1, t1, 12
	andi	t1, t1, 0xFFFF
	multu	t2, t4
	mflo	t2
	sra	t2, t2, 12
	sll	t2, t2, 16
	or	t1, t1, t2
	sw	t1, 0xC(a0)
	andi	t1, t0, 0xFFFF
	sll	t1, t1, 16
	sra	t1, t1, 16
	multu	t1, t5
	mflo	t1
	sra	t1, t1, 12
	j	ra
	sw	t1, 0x10(a0)
	.end	ScaleMatrixL

/* ScaleMatrix: hand-scheduled */
	.ent	ScaleMatrix
	.globl	ScaleMatrix
ScaleMatrix:
	lw	t0, 0x0(a0)
	lw	t3, 0x0(a1)
	andi	t1, t0, 0xFFFF
	sll	t1, t1, 16
	sra	t1, t1, 16
	multu	t1, t3
	sra	t2, t0, 16
	lw	t4, 0x4(a1)
	lw	t5, 0x8(a1)
	lw	t0, 0x4(a0)
	move	v0, a0
	mflo	t1
	sra	t1, t1, 12
	andi	t1, t1, 0xFFFF
	multu	t2, t3
	mflo	t2
	sra	t2, t2, 12
	sll	t2, t2, 16
	or	t1, t1, t2
	sw	t1, 0x0(a0)
	andi	t1, t0, 0xFFFF
	sll	t1, t1, 16
	sra	t1, t1, 16
	multu	t1, t3
	sra	t2, t0, 16
	lw	t0, 0x8(a0)
	mflo	t1
	sra	t1, t1, 12
	andi	t1, t1, 0xFFFF
	multu	t2, t4
	mflo	t2
	sra	t2, t2, 12
	sll	t2, t2, 16
	or	t1, t1, t2
	sw	t1, 0x4(a0)
	andi	t1, t0, 0xFFFF
	sll	t1, t1, 16
	sra	t1, t1, 16
	multu	t1, t4
	sra	t2, t0, 16
	lw	t0, 0xC(a0)
	mflo	t1
	sra	t1, t1, 12
	andi	t1, t1, 0xFFFF
	multu	t2, t4
	mflo	t2
	sra	t2, t2, 12
	sll	t2, t2, 16
	or	t1, t1, t2
	sw	t1, 0x8(a0)
	andi	t1, t0, 0xFFFF
	sll	t1, t1, 16
	sra	t1, t1, 16
	multu	t1, t5
	sra	t2, t0, 16
	lw	t0, 0x10(a0)
	mflo	t1
	sra	t1, t1, 12
	andi	t1, t1, 0xFFFF
	multu	t2, t5
	mflo	t2
	sra	t2, t2, 12
	sll	t2, t2, 16
	or	t1, t1, t2
	sw	t1, 0xC(a0)
	andi	t1, t0, 0xFFFF
	sll	t1, t1, 16
	sra	t1, t1, 16
	multu	t1, t5
	mflo	t1
	sra	t1, t1, 12
	j	ra
	sw	t1, 0x10(a0)
	.end	ScaleMatrix

/* SetRotMatrix: GTE cop2: ctc2 */
	.ent	SetRotMatrix
	.globl	SetRotMatrix
SetRotMatrix:
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0x8(a0)
	lw	t3, 0xC(a0)
	lw	t4, 0x10(a0)
	ctc2	t0, $0
	ctc2	t1, $1
	ctc2	t2, $2
	ctc2	t3, $3
	ctc2	t4, $4
	j	ra
	nop
	.end	SetRotMatrix

/* SetLightMatrix: GTE cop2: ctc2 */
	.ent	SetLightMatrix
	.globl	SetLightMatrix
SetLightMatrix:
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0x8(a0)
	lw	t3, 0xC(a0)
	lw	t4, 0x10(a0)
	ctc2	t0, $8
	ctc2	t1, $9
	ctc2	t2, $10
	ctc2	t3, $11
	ctc2	t4, $12
	j	ra
	nop
	.end	SetLightMatrix

/* SetColorMatrix: GTE cop2: ctc2 */
	.ent	SetColorMatrix
	.globl	SetColorMatrix
SetColorMatrix:
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0x8(a0)
	lw	t3, 0xC(a0)
	lw	t4, 0x10(a0)
	ctc2	t0, $16
	ctc2	t1, $17
	ctc2	t2, $18
	ctc2	t3, $19
	ctc2	t4, $20
	j	ra
	nop
	.end	SetColorMatrix

/* SetTransMatrix: GTE cop2: ctc2 */
	.ent	SetTransMatrix
	.globl	SetTransMatrix
SetTransMatrix:
	lw	t0, 0x14(a0)
	lw	t1, 0x18(a0)
	lw	t2, 0x1C(a0)
	ctc2	t0, $5
	ctc2	t1, $6
	ctc2	t2, $7
	j	ra
	nop
	.end	SetTransMatrix

/* PushMatrix: GTE cop2: cfc2; calls func_8005A950 */
	.ent	PushMatrix
	.globl	PushMatrix
PushMatrix:
	lw	t6, D_80078F1C
	nop
	slti	$at, t6, 0x280
	bnez	$at, L8004DBF4
	sw	ra, D_80078F10
	.word	0x3C048008		/* lui a0, %hi(D_800791A0); split pair */
	jal	func_8005A950
	.word	0x248491A0		/* addiu a0, a0, %lo(D_800791A0); split pair */
	lw	ra, D_80078F10
	nop
	j	ra
	nop
L8004DBF4:
	.word	0x3C0F8008		/* lui t7, %hi(D_80078F20); split pair */
	addu	t7, t7, t6
	.word	0x25EF8F20		/* addiu t7, t7, %lo(D_80078F20); split pair */
	cfc2	t0, $0
	cfc2	t1, $1
	sw	t0, 0x0(t7)
	sw	t1, 0x4(t7)
	cfc2	t0, $2
	cfc2	t1, $3
	sw	t0, 0x8(t7)
	sw	t1, 0xC(t7)
	cfc2	t0, $4
	nop
	sw	t0, 0x10(t7)
	cfc2	t0, $5
	cfc2	t1, $6
	cfc2	t2, $7
	sw	t0, 0x14(t7)
	sw	t1, 0x18(t7)
	sw	t2, 0x1C(t7)
	addi	t6, t6, 0x20
	sw	t6, D_80078F1C
	j	ra
	nop
	.end	PushMatrix

/* PopMatrix: GTE cop2: ctc2; calls func_8005A950 */
	.ent	PopMatrix
	.globl	PopMatrix
PopMatrix:
	lw	t6, D_80078F1C
	nop
	bgtz	t6, L8004DC90
	sw	ra, D_80078F10
	.word	0x3C048008		/* lui a0, %hi(D_800791D1); split pair */
	jal	func_8005A950
	.word	0x248491D1		/* addiu a0, a0, %lo(D_800791D1); split pair */
	lw	ra, D_80078F10
	nop
	j	ra
	nop
L8004DC90:
	addi	t6, t6, -0x20
	sw	t6, D_80078F1C
	.word	0x3C0F8008		/* lui t7, %hi(D_80078F20); split pair */
	addu	t7, t7, t6
	.word	0x25EF8F20		/* addiu t7, t7, %lo(D_80078F20); split pair */
	lw	t0, 0x0(t7)
	lw	t1, 0x4(t7)
	ctc2	t0, $0
	ctc2	t1, $1
	lw	t0, 0x8(t7)
	lw	t1, 0xC(t7)
	ctc2	t0, $2
	ctc2	t1, $3
	lw	t0, 0x10(t7)
	nop
	ctc2	t0, $4
	nop
	lw	t0, 0x14(t7)
	lw	t1, 0x18(t7)
	lw	t2, 0x1C(t7)
	ctc2	t0, $5
	ctc2	t1, $6
	ctc2	t2, $7
	j	ra
	nop
	.end	PopMatrix

/* ReadRotMatrix: GTE cop2: cfc2 */
	.ent	ReadRotMatrix
	.globl	ReadRotMatrix
ReadRotMatrix:
	cfc2	t0, $0
	cfc2	t1, $1
	cfc2	t2, $2
	cfc2	t3, $3
	cfc2	t4, $4
	sw	t0, 0x0(a0)
	sw	t1, 0x4(a0)
	sw	t2, 0x8(a0)
	sw	t3, 0xC(a0)
	sw	t4, 0x10(a0)
	cfc2	t0, $5
	cfc2	t1, $6
	cfc2	t2, $7
	sw	t0, 0x14(a0)
	sw	t1, 0x18(a0)
	sw	t2, 0x1C(a0)
	j	ra
	nop
	.end	ReadRotMatrix

/* ReadLightMatrix: GTE cop2: cfc2 */
	.ent	ReadLightMatrix
	.globl	ReadLightMatrix
ReadLightMatrix:
	cfc2	t0, $8
	cfc2	t1, $9
	cfc2	t2, $10
	cfc2	t3, $11
	cfc2	t4, $12
	sw	t0, 0x0(a0)
	sw	t1, 0x4(a0)
	sw	t2, 0x8(a0)
	sw	t3, 0xC(a0)
	sw	t4, 0x10(a0)
	cfc2	t0, $13
	cfc2	t1, $14
	cfc2	t2, $15
	sw	t0, 0x14(a0)
	sw	t1, 0x18(a0)
	sw	t2, 0x1C(a0)
	j	ra
	nop
	.end	ReadLightMatrix

/* ReadColorMatrix: GTE cop2: cfc2 */
	.ent	ReadColorMatrix
	.globl	ReadColorMatrix
ReadColorMatrix:
	cfc2	t0, $16
	cfc2	t1, $17
	cfc2	t2, $18
	cfc2	t3, $19
	cfc2	t4, $20
	sw	t0, 0x0(a0)
	sw	t1, 0x4(a0)
	sw	t2, 0x8(a0)
	sw	t3, 0xC(a0)
	sw	t4, 0x10(a0)
	cfc2	t0, $21
	cfc2	t1, $22
	cfc2	t2, $23
	sw	t0, 0x14(a0)
	sw	t1, 0x18(a0)
	sw	t2, 0x1C(a0)
	j	ra
	nop
	.end	ReadColorMatrix

/* RotTransPers: GTE cop2: cfc2, lwc2, mfc2, swc2 */
	.ent	RotTransPers
	.globl	RotTransPers
RotTransPers:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	nop
	RTPS
	swc2	$14, 0x0(a1)
	swc2	$14, 0x0(a1)
	swc2	$8, 0x0(a2)
	cfc2	v1, $31
	mfc2	v0, $19
	sw	v1, 0x0(a3)
	sra	v0, v0, 2
	j	ra
	nop
	.end	RotTransPers

/* RotTransPers3: GTE cop2: cfc2, lwc2, mfc2, swc2 */
	.ent	RotTransPers3
	.globl	RotTransPers3
RotTransPers3:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	lwc2	$2, 0x0(a1)
	lwc2	$3, 0x4(a1)
	lwc2	$4, 0x0(a2)
	lwc2	$5, 0x4(a2)
	nop
	RTPT
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	lw	t3, 0x1C(sp)
	swc2	$12, 0x0(a3)
	swc2	$12, 0x0(a3)
	swc2	$13, 0x0(t0)
	swc2	$14, 0x0(t1)
	swc2	$8, 0x0(t2)
	cfc2	v1, $31
	mfc2	v0, $19
	sw	v1, 0x0(t3)
	sra	v0, v0, 2
	j	ra
	nop
	.end	RotTransPers3

/* RotTrans: GTE cop2: cfc2, lwc2, mvmva, swc2 */
	.ent	RotTrans
	.globl	RotTrans
RotTrans:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	nop
	MVMVA(1, 0, 0, 0, 0)
	swc2	$25, 0x0(a1)
	swc2	$25, 0x0(a1)
	swc2	$26, 0x4(a1)
	swc2	$27, 0x8(a1)
	cfc2	v0, $31
	nop
	sw	v0, 0x0(a2)
	j	ra
	nop
	.end	RotTrans

/* gte_RotTransRaw: GTE cop2: cfc2, lwc2, mvmva, swc2 */
	.ent	gte_RotTransRaw
	.globl	gte_RotTransRaw
gte_RotTransRaw:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	nop
	MVMVA(0, 0, 0, 0, 0)
	swc2	$25, 0x0(a1)
	swc2	$25, 0x0(a1)
	swc2	$26, 0x4(a1)
	swc2	$27, 0x8(a1)
	cfc2	v0, $31
	nop
	sw	v0, 0x0(a2)
	j	ra
	nop
	.end	gte_RotTransRaw

/* LocalLight: GTE cop2: lwc2, mvmva, swc2 */
	.ent	LocalLight
	.globl	LocalLight
LocalLight:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	nop
	MVMVA(1, 1, 0, 3, 1)
	swc2	$9, 0x0(a1)
	swc2	$9, 0x0(a1)
	swc2	$10, 0x4(a1)
	swc2	$11, 0x8(a1)
	j	ra
	nop
	.end	LocalLight

/* LightColor: GTE cop2: lwc2, mvmva, swc2 */
	.ent	LightColor
	.globl	LightColor
LightColor:
	lwc2	$9, 0x0(a0)
	lwc2	$10, 0x4(a0)
	lwc2	$11, 0x8(a0)
	nop
	MVMVA(1, 2, 3, 1, 1)
	swc2	$9, 0x0(a1)
	swc2	$9, 0x0(a1)
	swc2	$10, 0x4(a1)
	swc2	$11, 0x8(a1)
	j	ra
	nop
	.end	LightColor

/* DpqColorLight: GTE cop2: lwc2, mtc2, swc2 */
	.ent	DpqColorLight
	.globl	DpqColorLight
DpqColorLight:
	lwc2	$9, 0x0(a0)
	lwc2	$10, 0x4(a0)
	lwc2	$11, 0x8(a0)
	lwc2	$6, 0x0(a1)
	mtc2	a2, $8
	nop
	DPCL
	swc2	$22, 0x0(a3)
	swc2	$22, 0x0(a3)
	j	ra
	nop
	.end	DpqColorLight

/* DpqColor: GTE cop2: lwc2, mtc2, swc2 */
	.ent	DpqColor
	.globl	DpqColor
DpqColor:
	lwc2	$6, 0x0(a0)
	mtc2	a1, $8
	nop
	DPCS
	swc2	$22, 0x0(a2)
	swc2	$22, 0x0(a2)
	j	ra
	nop
	.end	DpqColor

/* DpqColor3: GTE cop2: lwc2, mtc2, swc2 */
	.ent	DpqColor3
	.globl	DpqColor3
DpqColor3:
	lwc2	$20, 0x0(a0)
	lwc2	$21, 0x0(a1)
	lwc2	$22, 0x0(a2)
	lwc2	$6, 0x0(a2)
	mtc2	a3, $8
	nop
	DPCT
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	swc2	$20, 0x0(t0)
	swc2	$20, 0x0(t0)
	swc2	$21, 0x0(t1)
	swc2	$22, 0x0(t2)
	j	ra
	nop
	.end	DpqColor3

/* Intpl: GTE cop2: lwc2, mtc2, swc2 */
	.ent	Intpl
	.globl	Intpl
Intpl:
	lwc2	$9, 0x0(a0)
	lwc2	$10, 0x4(a0)
	lwc2	$11, 0x8(a0)
	mtc2	a1, $8
	nop
	INTPL
	swc2	$22, 0x0(a2)
	swc2	$22, 0x0(a2)
	j	ra
	nop
	.end	Intpl

/* Square12: GTE cop2: lwc2, swc2 */
	.ent	Square12
	.globl	Square12
Square12:
	lwc2	$9, 0x0(a0)
	lwc2	$10, 0x4(a0)
	lwc2	$11, 0x8(a0)
	nop
	SQR(1)
	swc2	$9, 0x0(a1)
	swc2	$9, 0x0(a1)
	swc2	$10, 0x4(a1)
	swc2	$11, 0x8(a1)
	move	v0, a1
	j	ra
	nop
	.end	Square12

/* Square0: GTE cop2: lwc2, swc2 */
	.ent	Square0
	.globl	Square0
Square0:
	lwc2	$9, 0x0(a0)
	lwc2	$10, 0x4(a0)
	lwc2	$11, 0x8(a0)
	nop
	SQR(0)
	swc2	$25, 0x0(a1)
	swc2	$25, 0x0(a1)
	swc2	$26, 0x4(a1)
	swc2	$27, 0x8(a1)
	move	v0, a1
	j	ra
	nop
	.end	Square0

/* NormalColor: GTE cop2: lwc2, swc2 */
	.ent	NormalColor
	.globl	NormalColor
NormalColor:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	nop
	NCS
	swc2	$22, 0x0(a1)
	swc2	$22, 0x0(a1)
	nop
	j	ra
	nop
	.end	NormalColor

/* NormalColor3: GTE cop2: lwc2, swc2 */
	.ent	NormalColor3
	.globl	NormalColor3
NormalColor3:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	lwc2	$2, 0x0(a1)
	lwc2	$3, 0x4(a1)
	lwc2	$4, 0x0(a2)
	lwc2	$5, 0x4(a2)
	nop
	NCT
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	swc2	$20, 0x0(a3)
	swc2	$20, 0x0(a3)
	swc2	$21, 0x0(t0)
	swc2	$22, 0x0(t1)
	nop
	j	ra
	nop
	.end	NormalColor3

/* NormalColorDpq: GTE cop2: lwc2, mtc2, swc2 */
	.ent	NormalColorDpq
	.globl	NormalColorDpq
NormalColorDpq:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	lwc2	$6, 0x0(a1)
	mtc2	a2, $8
	nop
	NCDS
	swc2	$22, 0x0(a3)
	swc2	$22, 0x0(a3)
	nop
	j	ra
	nop
	.end	NormalColorDpq

/* NormalColorDpq3: GTE cop2: lwc2, swc2 */
	.ent	NormalColorDpq3
	.globl	NormalColorDpq3
NormalColorDpq3:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	lwc2	$2, 0x0(a1)
	lwc2	$3, 0x4(a1)
	lwc2	$4, 0x0(a2)
	lwc2	$5, 0x4(a2)
	lwc2	$6, 0x0(a3)
	lwc2	$8, 0x10(sp)
	nop
	NCDT
	lw	t0, 0x14(sp)
	lw	t1, 0x18(sp)
	lw	t2, 0x1C(sp)
	swc2	$20, 0x0(t0)
	swc2	$20, 0x0(t0)
	swc2	$21, 0x0(t1)
	swc2	$22, 0x0(t2)
	j	ra
	nop
	.end	NormalColorDpq3

/* NormalColorCol: GTE cop2: lwc2, swc2 */
	.ent	NormalColorCol
	.globl	NormalColorCol
NormalColorCol:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	lwc2	$6, 0x0(a1)
	nop
	NCCS
	swc2	$22, 0x0(a2)
	swc2	$22, 0x0(a2)
	j	ra
	nop
	.end	NormalColorCol

/* NormalColorCol3: GTE cop2: lwc2, swc2 */
	.ent	NormalColorCol3
	.globl	NormalColorCol3
NormalColorCol3:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	lwc2	$2, 0x0(a1)
	lwc2	$3, 0x4(a1)
	lwc2	$4, 0x0(a2)
	lwc2	$5, 0x4(a2)
	lwc2	$6, 0x0(a3)
	nop
	NCCT
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	swc2	$20, 0x0(t0)
	swc2	$20, 0x0(t0)
	swc2	$21, 0x0(t1)
	swc2	$22, 0x0(t2)
	j	ra
	nop
	.end	NormalColorCol3

/* ColorDpq: GTE cop2: lwc2, mtc2, swc2 */
	.ent	ColorDpq
	.globl	ColorDpq
ColorDpq:
	lwc2	$9, 0x0(a0)
	lwc2	$10, 0x4(a0)
	lwc2	$11, 0x8(a0)
	lwc2	$6, 0x0(a1)
	mtc2	a2, $8
	nop
	CDP
	swc2	$22, 0x0(a3)
	swc2	$22, 0x0(a3)
	j	ra
	nop
	.end	ColorDpq

/* ColorCol: GTE cop2: lwc2, swc2 */
	.ent	ColorCol
	.globl	ColorCol
ColorCol:
	lwc2	$9, 0x0(a0)
	lwc2	$10, 0x4(a0)
	lwc2	$11, 0x8(a0)
	lwc2	$6, 0x0(a1)
	nop
	CC
	swc2	$22, 0x0(a2)
	swc2	$22, 0x0(a2)
	j	ra
	nop
	.end	ColorCol

/* NormalClip: GTE cop2: mfc2, mtc2 */
	.ent	NormalClip
	.globl	NormalClip
NormalClip:
	mtc2	a0, $12
	mtc2	a2, $14
	mtc2	a1, $13
	nop
	nop
	NCLIP
	mfc2	v0, $24
	mfc2	v0, $24
	nop
	j	ra
	nop
	.end	NormalClip

/* gte_nclip_packed4: GTE cop2: lwc2, mfc2 */
	.ent	gte_nclip_packed4
	.globl	gte_nclip_packed4
gte_nclip_packed4:
	lwc2	$12, 0x0(a0)
	lwc2	$14, 0x8(a0)
	lwc2	$13, 0x4(a0)
	nop
	NCLIP
	mfc2	v0, $24
	mfc2	v0, $24
	nop
	j	ra
	nop
	.end	gte_nclip_packed4

/* gte_nclip_packed8: GTE cop2: lwc2, mfc2 */
	.ent	gte_nclip_packed8
	.globl	gte_nclip_packed8
gte_nclip_packed8:
	lwc2	$12, 0x0(a0)
	lwc2	$14, 0x10(a0)
	lwc2	$13, 0x8(a0)
	nop
	NCLIP
	mfc2	v0, $24
	mfc2	v0, $24
	nop
	j	ra
	nop
	.end	gte_nclip_packed8

/* gte_nclip_packed12: GTE cop2: lwc2, mfc2 */
	.ent	gte_nclip_packed12
	.globl	gte_nclip_packed12
gte_nclip_packed12:
	lwc2	$12, 0x0(a0)
	lwc2	$14, 0x18(a0)
	lwc2	$13, 0xC(a0)
	nop
	NCLIP
	mfc2	v0, $24
	mfc2	v0, $24
	nop
	j	ra
	nop
	.end	gte_nclip_packed12

/* gte_nclip: GTE cop2: mfc2 */
	.ent	gte_nclip
	.globl	gte_nclip
gte_nclip:
	NCLIP
	mfc2	v0, $24
	mfc2	v0, $24
	nop
	j	ra
	nop
	.end	gte_nclip

/* AverageSZ3: GTE cop2: mfc2, mtc2 */
	.ent	AverageSZ3
	.globl	AverageSZ3
AverageSZ3:
	mtc2	a0, $17
	mtc2	a1, $18
	mtc2	a2, $19
	nop
	AVSZ3
	mfc2	v0, $7
	mfc2	v0, $7
	j	ra
	nop
	.end	AverageSZ3

/* gte_avsz3: GTE cop2: mfc2 */
	.ent	gte_avsz3
	.globl	gte_avsz3
gte_avsz3:
	AVSZ3
	mfc2	v0, $7
	mfc2	v0, $7
	j	ra
	nop
	.end	gte_avsz3

/* AverageSZ4: GTE cop2: mfc2, mtc2 */
	.ent	AverageSZ4
	.globl	AverageSZ4
AverageSZ4:
	mtc2	a0, $16
	mtc2	a1, $17
	mtc2	a2, $18
	mtc2	a3, $19
	nop
	AVSZ4
	mfc2	v0, $7
	mfc2	v0, $7
	j	ra
	nop
	.end	AverageSZ4

/* gte_avsz4: GTE cop2: mfc2 */
	.ent	gte_avsz4
	.globl	gte_avsz4
gte_avsz4:
	AVSZ4
	mfc2	v0, $7
	mfc2	v0, $7
	j	ra
	nop
	.end	gte_avsz4

/* OuterProduct12: GTE cop2: cfc2, ctc2, lwc2, swc2 */
	.ent	OuterProduct12
	.globl	OuterProduct12
OuterProduct12:
	cfc2	t5, $0
	cfc2	t6, $2
	cfc2	t7, $4
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0x8(a0)
	ctc2	t0, $0
	ctc2	t1, $2
	ctc2	t2, $4
	lwc2	$11, 0x8(a1)
	lwc2	$9, 0x0(a1)
	lwc2	$10, 0x4(a1)
	nop
	OP(1)
	swc2	$25, 0x0(a2)
	swc2	$25, 0x0(a2)
	swc2	$26, 0x4(a2)
	swc2	$27, 0x8(a2)
	ctc2	t5, $0
	ctc2	t6, $2
	ctc2	t7, $4
	j	ra
	nop
	.end	OuterProduct12

/* OuterProduct0: GTE cop2: cfc2, ctc2, lwc2, swc2 */
	.ent	OuterProduct0
	.globl	OuterProduct0
OuterProduct0:
	cfc2	t5, $0
	cfc2	t6, $2
	cfc2	t7, $4
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0x8(a0)
	ctc2	t0, $0
	ctc2	t1, $2
	ctc2	t2, $4
	lwc2	$11, 0x8(a1)
	lwc2	$9, 0x0(a1)
	lwc2	$10, 0x4(a1)
	nop
	OP(0)
	swc2	$25, 0x0(a2)
	swc2	$25, 0x0(a2)
	swc2	$26, 0x4(a2)
	swc2	$27, 0x8(a2)
	ctc2	t5, $0
	ctc2	t6, $2
	ctc2	t7, $4
	j	ra
	nop
	.end	OuterProduct0

/* gte_lzc: GTE cop2: mfc2, mtc2 */
	.ent	gte_lzc
	.globl	gte_lzc
gte_lzc:
	mtc2	a0, $30
	nop
	nop
	mfc2	v0, $31
	j	ra
	nop
	.end	gte_lzc

/* RotTransPersN: GTE cop2: cfc2, lwc2, swc2 */
	.ent	RotTransPersN
	.globl	RotTransPersN
RotTransPersN:
	lw	t0, 0x10(sp)
	nop
L8004E3D8:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	nop
	RTPS
	addi	a0, a0, 0x8
	cfc2	v1, $31
	swc2	$12, 0x0(a1)
	swc2	$8, 0x0(a2)
	cfc2	t1, $31
	addi	a1, a1, 0x4
	sw	t1, 0x0(a3)
	addi	a2, a2, 0x4
	addi	a3, a3, 0x4
	addi	t0, t0, -0x1
	bgtz	t0, L8004E3D8
	nop
	j	ra
	nop
	.end	RotTransPersN

/* RotTransPers3N: GTE cop2: cfc2, lwc2, swc2 */
	.ent	RotTransPers3N
	.globl	RotTransPers3N
RotTransPers3N:
	lw	t0, 0x10(sp)
	nop
L8004E428:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	lwc2	$2, 0x8(a0)
	lwc2	$3, 0xC(a0)
	lwc2	$2, 0x10(a0)
	lwc2	$3, 0x14(a0)
	nop
	RTPT
	addi	a0, a0, 0x18
	cfc2	v1, $31
	swc2	$12, 0x0(a1)
	swc2	$13, 0x4(a1)
	swc2	$14, 0x8(a1)
	swc2	$8, 0x0(a2)
	cfc2	t1, $31
	addi	a1, a1, 0xC
	sw	t1, 0x0(a3)
	addi	a2, a2, 0x4
	addi	a3, a3, 0x4
	addi	t0, t0, -0x1
	bgtz	t0, L8004E428
	nop
	j	ra
	nop
	.end	RotTransPers3N

/* RotTransPers4: GTE cop2: cfc2, lwc2, mfc2, swc2 */
	.ent	RotTransPers4
	.globl	RotTransPers4
RotTransPers4:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	lwc2	$2, 0x0(a1)
	lwc2	$3, 0x4(a1)
	lwc2	$4, 0x0(a2)
	lwc2	$5, 0x4(a2)
	nop
	RTPT
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	swc2	$12, 0x0(t0)
	swc2	$12, 0x0(t0)
	swc2	$13, 0x0(t1)
	swc2	$14, 0x0(t2)
	cfc2	v1, $31
	lwc2	$0, 0x0(a3)
	lwc2	$1, 0x4(a3)
	nop
	RTPS
	lw	t0, 0x1C(sp)
	lw	t1, 0x20(sp)
	lw	t2, 0x24(sp)
	swc2	$14, 0x0(t0)
	swc2	$14, 0x0(t0)
	swc2	$8, 0x0(t1)
	cfc2	t0, $31
	mfc2	v0, $19
	or	t0, t0, v1
	sw	t0, 0x0(t2)
	sra	v0, v0, 2
	j	ra
	nop
	.end	RotTransPers4

/* RotAverage3: GTE cop2: cfc2, lwc2, mfc2, swc2 */
	.ent	RotAverage3
	.globl	RotAverage3
RotAverage3:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	lwc2	$2, 0x0(a1)
	lwc2	$3, 0x4(a1)
	lwc2	$4, 0x0(a2)
	lwc2	$5, 0x4(a2)
	nop
	RTPT
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	lw	t3, 0x1C(sp)
	swc2	$12, 0x0(a3)
	swc2	$12, 0x0(a3)
	swc2	$13, 0x0(t0)
	swc2	$14, 0x0(t1)
	cfc2	t0, $31
	swc2	$8, 0x0(t2)
	sw	t0, 0x0(t3)
	AVSZ3
	mfc2	v0, $7
	mfc2	v0, $7
	j	ra
	nop
	.end	RotAverage3

/* RotAverage4: GTE cop2: cfc2, lwc2, mfc2, swc2 */
	.ent	RotAverage4
	.globl	RotAverage4
RotAverage4:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	lwc2	$2, 0x0(a1)
	lwc2	$3, 0x4(a1)
	lwc2	$4, 0x0(a2)
	lwc2	$5, 0x4(a2)
	nop
	RTPT
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	swc2	$12, 0x0(t0)
	swc2	$12, 0x0(t0)
	swc2	$13, 0x0(t1)
	swc2	$14, 0x0(t2)
	cfc2	v1, $31
	lwc2	$0, 0x0(a3)
	lwc2	$1, 0x4(a3)
	nop
	RTPS
	lw	t0, 0x1C(sp)
	lw	t1, 0x20(sp)
	lw	t2, 0x24(sp)
	swc2	$14, 0x0(t0)
	swc2	$14, 0x0(t0)
	cfc2	t0, $31
	swc2	$8, 0x0(t1)
	or	t0, t0, v1
	sw	t0, 0x0(t2)
	AVSZ4
	mfc2	v0, $7
	mfc2	v0, $7
	j	ra
	nop
	.end	RotAverage4

/* gte_RotTransPersNclip: GTE cop2: cfc2, lwc2, mfc2 */
	.ent	gte_RotTransPersNclip
	.globl	gte_RotTransPersNclip
gte_RotTransPersNclip:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	nop
	RTPS
	cfc2	v0, $31
	cfc2	v0, $31
	nop
	sw	v0, 0x0(a1)
	NCLIP
	mfc2	v0, $24
	mfc2	v0, $24
	j	ra
	nop
	.end	gte_RotTransPersNclip

/* gte_RotNclip3: GTE cop2: cfc2, lwc2, mfc2, swc2 */
	.ent	gte_RotNclip3
	.globl	gte_RotNclip3
gte_RotNclip3:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	lwc2	$2, 0x0(a1)
	lwc2	$3, 0x4(a1)
	lwc2	$4, 0x0(a2)
	lwc2	$5, 0x4(a2)
	nop
	RTPT
	lw	t0, 0x20(sp)
	cfc2	v0, $31
	cfc2	v0, $31
	nop
	NCLIP
	sw	v0, 0x0(t0)
	nop
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	mfc2	v0, $24
	mfc2	v0, $24
	nop
	bgtz	v0, L8004E68C
	nop
	b	L8004E6AC
	nop
L8004E68C:
	swc2	$12, 0x0(a3)
	swc2	$13, 0x0(t0)
	swc2	$14, 0x0(t1)
	swc2	$8, 0x0(t2)
	mfc2	t0, $19
	lw	t1, 0x1C(sp)
	sra	t0, t0, 2
	sw	t0, 0x0(t1)
L8004E6AC:
	j	ra
	nop
	.end	gte_RotNclip3

/* gte_RotNclip4: GTE cop2: cfc2, lwc2, mfc2, swc2 */
	.ent	gte_RotNclip4
	.globl	gte_RotNclip4
gte_RotNclip4:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	lwc2	$2, 0x0(a1)
	lwc2	$3, 0x4(a1)
	lwc2	$4, 0x0(a2)
	lwc2	$5, 0x4(a2)
	nop
	RTPT
	lw	t0, 0x28(sp)
	cfc2	v1, $31
	cfc2	v1, $31
	nop
	NCLIP
	sw	v1, 0x0(t0)
	nop
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	mfc2	v0, $24
	mfc2	v0, $24
	nop
	bgtz	v0, L8004E718
	nop
	b	L8004E768
	nop
L8004E718:
	swc2	$12, 0x0(t0)
	swc2	$13, 0x0(t1)
	swc2	$14, 0x0(t2)
	lwc2	$0, 0x0(a3)
	lwc2	$1, 0x4(a3)
	nop
	RTPS
	lw	t0, 0x1C(sp)
	lw	t1, 0x20(sp)
	lw	t2, 0x24(sp)
	lw	t3, 0x28(sp)
	swc2	$14, 0x0(t0)
	swc2	$14, 0x0(t0)
	mfc2	t4, $19
	swc2	$8, 0x0(t1)
	cfc2	v0, $31
	sra	t4, t4, 2
	sw	t4, 0x0(t2)
	or	v0, v0, v1
	sw	v0, 0x0(t3)
L8004E768:
	j	ra
	nop
	.end	gte_RotNclip4

/* RotAverageNclip3: GTE cop2: cfc2, lwc2, mfc2, swc2 */
	.ent	RotAverageNclip3
	.globl	RotAverageNclip3
RotAverageNclip3:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	lwc2	$2, 0x0(a1)
	lwc2	$3, 0x4(a1)
	lwc2	$4, 0x0(a2)
	lwc2	$5, 0x4(a2)
	nop
	RTPT
	lw	t0, 0x20(sp)
	cfc2	t1, $31
	cfc2	t1, $31
	nop
	sw	t1, 0x0(t0)
	NCLIP
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	mfc2	v0, $24
	mfc2	v0, $24
	nop
	bgtz	v0, L8004E7D0
	nop
	b	L8004E7FC
	nop
L8004E7D0:
	swc2	$12, 0x0(a3)
	swc2	$13, 0x0(t0)
	swc2	$14, 0x0(t1)
	swc2	$8, 0x0(t2)
	nop
	AVSZ3
	lw	t1, 0x1C(sp)
	mfc2	t0, $7
	mfc2	t0, $7
	nop
	sw	t0, 0x0(t1)
L8004E7FC:
	j	ra
	nop
	.end	RotAverageNclip3

/* gte_RotAverageNclip3Cull: GTE cop2: cfc2, lwc2, mfc2, swc2 */
	.ent	gte_RotAverageNclip3Cull
	.globl	gte_RotAverageNclip3Cull
gte_RotAverageNclip3Cull:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	lwc2	$2, 0x0(a1)
	lwc2	$3, 0x4(a1)
	lwc2	$4, 0x0(a2)
	lwc2	$5, 0x4(a2)
	nop
	RTPT
	lw	t0, 0x24(sp)
	cfc2	v0, $31
	cfc2	v0, $31
	nop
	sw	v0, 0x0(t0)
	NCLIP
	mfc2	t1, $24
	mfc2	t1, $24
	lw	t0, 0x1C(sp)
	nop
	sw	t1, 0x0(t0)
	bltz	t1, L8004E860
	nop
	li	v0, -0x1
	b	L8004E8A8
L8004E860:
	swc2	$12, 0x0(a3)
	lw	t0, 0x10(sp)
	nop
	swc2	$13, 0x0(t0)
	lw	t0, 0x14(sp)
	nop
	swc2	$14, 0x0(t0)
	lw	t0, 0x18(sp)
	nop
	swc2	$8, 0x0(t0)
	nop
	AVSZ3
	mfc2	t0, $7
	mfc2	t0, $7
	lw	t1, 0x20(sp)
	nop
	sw	t0, 0x0(t1)
	li	v0, 0x0
L8004E8A8:
	j	ra
	nop
	.end	gte_RotAverageNclip3Cull

/* RotAverageNclip4: GTE cop2: cfc2, lwc2, mfc2, swc2 */
	.ent	RotAverageNclip4
	.globl	RotAverageNclip4
RotAverageNclip4:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	lwc2	$2, 0x0(a1)
	lwc2	$3, 0x4(a1)
	lwc2	$4, 0x0(a2)
	lwc2	$5, 0x4(a2)
	nop
	RTPT
	lw	t0, 0x28(sp)
	cfc2	v1, $31
	cfc2	v1, $31
	nop
	sw	v1, 0x0(t0)
	NCLIP
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	mfc2	v0, $24
	mfc2	v0, $24
	nop
	bgtz	v0, L8004E910
	nop
	b	L8004E968
	nop
L8004E910:
	swc2	$12, 0x0(t0)
	swc2	$13, 0x0(t1)
	swc2	$14, 0x0(t2)
	lwc2	$0, 0x0(a3)
	lwc2	$1, 0x4(a3)
	nop
	RTPS
	lw	t0, 0x1C(sp)
	lw	t1, 0x20(sp)
	lw	t2, 0x28(sp)
	swc2	$14, 0x0(t0)
	swc2	$14, 0x0(t0)
	cfc2	t3, $31
	swc2	$8, 0x0(t1)
	or	t3, t3, v1
	sw	t3, 0x0(t2)
	AVSZ4
	lw	t1, 0x24(sp)
	mfc2	t0, $7
	mfc2	t0, $7
	nop
	sw	t0, 0x0(t1)
L8004E968:
	j	ra
	nop
	.end	RotAverageNclip4

/* RotColorDpq: GTE cop2: cfc2, lwc2, mfc2, swc2 */
	.ent	RotColorDpq
	.globl	RotColorDpq
RotColorDpq:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	nop
	RTPS
	lw	t0, 0x14(sp)
	swc2	$14, 0x0(a3)
	cfc2	v0, $31
	swc2	$14, 0x0(a3)
	sw	v0, 0x0(t0)
	lwc2	$0, 0x0(a1)
	lwc2	$1, 0x4(a1)
	lwc2	$6, 0x0(a2)
	nop
	NCDS
	lw	t0, 0x10(sp)
	nop
	swc2	$22, 0x0(t0)
	mfc2	v0, $19
	swc2	$22, 0x0(t0)
	sra	v0, v0, 2
	j	ra
	nop
	.end	RotColorDpq

/* RotColorDpq3: GTE cop2: cfc2, lwc2, mfc2, swc2 */
	.ent	RotColorDpq3
	.globl	RotColorDpq3
RotColorDpq3:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	lwc2	$2, 0x0(a1)
	lwc2	$3, 0x4(a1)
	lwc2	$4, 0x0(a2)
	lwc2	$5, 0x4(a2)
	nop
	RTPT
	lw	t3, 0x10(sp)
	lw	t4, 0x14(sp)
	lw	t5, 0x18(sp)
	lw	t0, 0x1C(sp)
	lw	t1, 0x20(sp)
	lw	t2, 0x24(sp)
	lw	t6, 0x34(sp)
	swc2	$12, 0x0(t0)
	swc2	$12, 0x0(t0)
	swc2	$13, 0x0(t1)
	cfc2	v0, $31
	swc2	$14, 0x0(t2)
	sw	v0, 0x0(t6)
	lwc2	$0, 0x0(a3)
	lwc2	$1, 0x4(a3)
	lwc2	$2, 0x0(t3)
	lwc2	$3, 0x4(t3)
	lwc2	$4, 0x0(t4)
	lwc2	$5, 0x4(t4)
	lwc2	$6, 0x0(t5)
	nop
	NCDT
	lw	t0, 0x28(sp)
	lw	t1, 0x2C(sp)
	lw	t2, 0x30(sp)
	swc2	$20, 0x0(t0)
	swc2	$20, 0x0(t0)
	swc2	$21, 0x0(t1)
	mfc2	v0, $19
	swc2	$22, 0x0(t2)
	sra	v0, v0, 2
	j	ra
	nop
	.end	RotColorDpq3

/* RotAverageNclipColorDpq3: GTE cop2: cfc2, lwc2, mfc2, swc2 */
	.ent	RotAverageNclipColorDpq3
	.globl	RotAverageNclipColorDpq3
RotAverageNclipColorDpq3:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	lwc2	$2, 0x0(a1)
	lwc2	$3, 0x4(a1)
	lwc2	$4, 0x0(a2)
	lwc2	$5, 0x4(a2)
	nop
	RTPT
	lw	t0, 0x38(sp)
	cfc2	t1, $31
	cfc2	t1, $31
	nop
	sw	t1, 0x0(t0)
	NCLIP
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	mfc2	v0, $24
	mfc2	v0, $24
	nop
	bgtz	v0, L8004EAC8
	nop
	b	L8004EB3C
L8004EAC8:
	lwc2	$0, 0x0(a3)
	lwc2	$1, 0x4(a3)
	lwc2	$2, 0x0(t0)
	lwc2	$3, 0x4(t0)
	lwc2	$4, 0x0(t1)
	lwc2	$5, 0x4(t1)
	lwc2	$6, 0x0(t2)
	nop
	NCDT
	lw	t0, 0x1C(sp)
	lw	t1, 0x20(sp)
	lw	t2, 0x24(sp)
	lw	t3, 0x28(sp)
	lw	t4, 0x2C(sp)
	lw	t5, 0x30(sp)
	swc2	$12, 0x0(t0)
	swc2	$12, 0x0(t0)
	swc2	$13, 0x0(t1)
	swc2	$14, 0x0(t2)
	swc2	$20, 0x0(t3)
	swc2	$21, 0x0(t4)
	swc2	$22, 0x0(t5)
	nop
	AVSZ3
	lw	t1, 0x34(sp)
	mfc2	t0, $7
	mfc2	t0, $7
	nop
	sw	t0, 0x0(t1)
L8004EB3C:
	j	ra
	nop
	.end	RotAverageNclipColorDpq3

/* RotAverageNclipColorCol3: GTE cop2: cfc2, lwc2, mfc2, swc2 */
	.ent	RotAverageNclipColorCol3
	.globl	RotAverageNclipColorCol3
RotAverageNclipColorCol3:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	lwc2	$2, 0x0(a1)
	lwc2	$3, 0x4(a1)
	lwc2	$4, 0x0(a2)
	lwc2	$5, 0x4(a2)
	nop
	RTPT
	lw	t0, 0x38(sp)
	cfc2	t1, $31
	cfc2	t1, $31
	nop
	sw	t1, 0x0(t0)
	NCLIP
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	mfc2	v0, $24
	mfc2	v0, $24
	nop
	bgtz	v0, L8004EBA0
	nop
	b	L8004EC14
L8004EBA0:
	lwc2	$0, 0x0(a3)
	lwc2	$1, 0x4(a3)
	lwc2	$2, 0x0(t0)
	lwc2	$3, 0x4(t0)
	lwc2	$4, 0x0(t1)
	lwc2	$5, 0x4(t1)
	lwc2	$6, 0x0(t2)
	nop
	NCCT
	lw	t0, 0x1C(sp)
	lw	t1, 0x20(sp)
	lw	t2, 0x24(sp)
	lw	t3, 0x28(sp)
	lw	t4, 0x2C(sp)
	lw	t5, 0x30(sp)
	swc2	$12, 0x0(t0)
	swc2	$12, 0x0(t0)
	swc2	$13, 0x0(t1)
	swc2	$14, 0x0(t2)
	swc2	$20, 0x0(t3)
	swc2	$21, 0x0(t4)
	swc2	$22, 0x0(t5)
	nop
	AVSZ3
	lw	t1, 0x34(sp)
	mfc2	t0, $7
	mfc2	t0, $7
	nop
	sw	t0, 0x0(t1)
L8004EC14:
	j	ra
	nop
	.end	RotAverageNclipColorCol3

/* RotColorMatDpq: GTE cop2: cfc2, lwc2, mfc2, mvmva, swc2 */
	.ent	RotColorMatDpq
	.globl	RotColorMatDpq
RotColorMatDpq:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	nop
	RTPS
	lw	t0, 0x18(sp)
	cfc2	v0, $31
	cfc2	v0, $31
	nop
	sw	v0, 0x0(t0)
	lwc2	$0, 0x0(a1)
	lwc2	$1, 0x4(a1)
	nop
	MVMVA(1, 1, 0, 3, 1)
	lw	t0, 0x14(sp)
L8004EC54:
	SQR(1)
	addi	t0, t0, -0x1
	bgtz	t0, L8004EC54
	nop
	lwc2	$6, 0x0(a2)
	nop
	CDP
	lw	t0, 0x10(sp)
	swc2	$14, 0x0(a3)
	swc2	$14, 0x0(a3)
	mfc2	v0, $19
	swc2	$22, 0x0(t0)
	sra	v0, v0, 2
	j	ra
	nop
	.end	RotColorMatDpq

/* ColorMatDpq: GTE cop2: lwc2, mtc2, mvmva, swc2 */
	.ent	ColorMatDpq
	.globl	ColorMatDpq
ColorMatDpq:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	nop
	MVMVA(1, 1, 0, 3, 1)
	lw	t0, 0x10(sp)
L8004ECA4:
	SQR(1)
	addi	t0, t0, -0x1
	bgtz	t0, L8004ECA4
	nop
	lwc2	$6, 0x0(a1)
	mtc2	a2, $8
	nop
	CDP
	swc2	$22, 0x0(a3)
	swc2	$22, 0x0(a3)
	j	ra
	nop
	.end	ColorMatDpq

/* ColorMatCol: GTE cop2: lwc2, mvmva, swc2 */
	.ent	ColorMatCol
	.globl	ColorMatCol
ColorMatCol:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	nop
	MVMVA(1, 1, 0, 3, 1)
	move	t0, a3
L8004ECE8:
	SQR(1)
	addi	t0, t0, -0x1
	bgtz	t0, L8004ECE8
	nop
	lwc2	$6, 0x0(a1)
	nop
	CC
	swc2	$22, 0x0(a2)
	swc2	$22, 0x0(a2)
	j	ra
	nop
	nop
	nop
	nop
	.end	ColorMatCol

