/*
 * shell/libgte/regs: Sony libgte: GTE register wrappers (load/store vectors, set matrices and control registers).
 * Functions: gte_ldv0, gte_ldv1, gte_ldv2, gte_ldv3, gte_ldrgbc, gte_ldrgb3, gte_ldir3, gte_ldir0, SetBackColor, SetFarColor, gte_ldsz3, gte_ldsz4, gte_ldsxy3, gte_ldrtdiag, gte_ldmac3, gte_ldlzcs, SetGeomOffset, SetGeomScreen, gte_lddqa, gte_lddqb, gte_rdotz, gte_rdir0, gte_stir3, gte_stsz, gte_stsz3, gte_stsz4, gte_stsxy3, gte_strgb3, gte_rdmac0, gte_stmac3, gte_storgb, gte_rdlzcr, gte_rdflag, ReadGeomOffset, ReadGeomScreen
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	gte_ldv0
	.globl	gte_ldv0
gte_ldv0:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	j	ra
	nop
	.end	gte_ldv0

	.ent	gte_ldv1
	.globl	gte_ldv1
gte_ldv1:
	lwc2	$2, 0x0(a0)
	lwc2	$3, 0x4(a0)
	j	ra
	nop
	.end	gte_ldv1

	.ent	gte_ldv2
	.globl	gte_ldv2
gte_ldv2:
	lwc2	$4, 0x0(a0)
	lwc2	$5, 0x4(a0)
	j	ra
	nop
	.end	gte_ldv2

	.ent	gte_ldv3
	.globl	gte_ldv3
gte_ldv3:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	lwc2	$2, 0x0(a1)
	lwc2	$3, 0x4(a1)
	lwc2	$4, 0x0(a2)
	lwc2	$5, 0x4(a2)
	j	ra
	nop
	.end	gte_ldv3

	.ent	gte_ldrgbc
	.globl	gte_ldrgbc
gte_ldrgbc:
	lwc2	$6, 0x0(a0)
	j	ra
	nop
	.end	gte_ldrgbc

	.ent	gte_ldrgb3
	.globl	gte_ldrgb3
gte_ldrgb3:
	lwc2	$20, 0x0(a0)
	lwc2	$21, 0x0(a1)
	lwc2	$22, 0x0(a2)
	j	ra
	nop
	.end	gte_ldrgb3

	.ent	gte_ldir3
	.globl	gte_ldir3
gte_ldir3:
	mtc2	a0, $9
	mtc2	a1, $10
	mtc2	a2, $11
	j	ra
	nop
	.end	gte_ldir3

	.ent	gte_ldir0
	.globl	gte_ldir0
gte_ldir0:
	mtc2	a0, $8
	j	ra
	nop
	.end	gte_ldir0

	.ent	SetBackColor
	.globl	SetBackColor
SetBackColor:
	sll	a0, a0, 4
	sll	a1, a1, 4
	sll	a2, a2, 4
	ctc2	a0, $13
	ctc2	a1, $14
	ctc2	a2, $15
	j	ra
	nop
	.end	SetBackColor

	.ent	SetFarColor
	.globl	SetFarColor
SetFarColor:
	sll	a0, a0, 4
	sll	a1, a1, 4
	sll	a2, a2, 4
	ctc2	a0, $21
	ctc2	a1, $22
	ctc2	a2, $23
	j	ra
	nop
	.end	SetFarColor

	.ent	gte_ldsz3
	.globl	gte_ldsz3
gte_ldsz3:
	mtc2	a0, $17
	mtc2	a1, $18
	mtc2	a2, $19
	j	ra
	nop
	.end	gte_ldsz3

	.ent	gte_ldsz4
	.globl	gte_ldsz4
gte_ldsz4:
	mtc2	a0, $16
	mtc2	a1, $17
	mtc2	a2, $18
	mtc2	a3, $19
	j	ra
	nop
	.end	gte_ldsz4

	.ent	gte_ldsxy3
	.globl	gte_ldsxy3
gte_ldsxy3:
	mtc2	a0, $12
	mtc2	a1, $13
	mtc2	a2, $14
	j	ra
	nop
	.end	gte_ldsxy3

	.ent	gte_ldrtdiag
	.globl	gte_ldrtdiag
gte_ldrtdiag:
	ctc2	a0, $0
	ctc2	a1, $2
	ctc2	a2, $4
	j	ra
	nop
	.end	gte_ldrtdiag

	.ent	gte_ldmac3
	.globl	gte_ldmac3
gte_ldmac3:
	mtc2	a0, $25
	mtc2	a1, $26
	mtc2	a2, $27
	j	ra
	nop
	.end	gte_ldmac3

	.ent	gte_ldlzcs
	.globl	gte_ldlzcs
gte_ldlzcs:
	mtc2	a0, $30
	j	ra
	nop
	.end	gte_ldlzcs

	.ent	SetGeomOffset
	.globl	SetGeomOffset
SetGeomOffset:
	sll	a0, a0, 16
	sll	a1, a1, 16
	ctc2	a0, $24
	ctc2	a1, $25
	j	ra
	nop
	.end	SetGeomOffset

	.ent	SetGeomScreen
	.globl	SetGeomScreen
SetGeomScreen:
	ctc2	a0, $26
	j	ra
	nop
	.end	SetGeomScreen

	.ent	gte_lddqa
	.globl	gte_lddqa
gte_lddqa:
	ctc2	a0, $27
	j	ra
	nop
	.end	gte_lddqa

	.ent	gte_lddqb
	.globl	gte_lddqb
gte_lddqb:
	ctc2	a0, $28
	j	ra
	nop
	.end	gte_lddqb

	.ent	gte_rdotz
	.globl	gte_rdotz
gte_rdotz:
	mfc2	v0, $7
	j	ra
	nop
	.end	gte_rdotz

	.ent	gte_rdir0
	.globl	gte_rdir0
gte_rdir0:
	mfc2	v0, $8
	j	ra
	nop
	.end	gte_rdir0

	.ent	gte_stir3
	.globl	gte_stir3
gte_stir3:
	swc2	$9, 0x0(a0)
	swc2	$10, 0x0(a1)
	swc2	$11, 0x0(a2)
	j	ra
	nop
	.end	gte_stir3

	.ent	gte_stsz
	.globl	gte_stsz
gte_stsz:
	swc2	$19, 0x0(a0)
	j	ra
	nop
	.end	gte_stsz

	.ent	gte_stsz3
	.globl	gte_stsz3
gte_stsz3:
	swc2	$17, 0x0(a0)
	swc2	$18, 0x0(a1)
	swc2	$19, 0x0(a2)
	j	ra
	nop
	.end	gte_stsz3

	.ent	gte_stsz4
	.globl	gte_stsz4
gte_stsz4:
	swc2	$16, 0x0(a0)
	swc2	$17, 0x0(a1)
	swc2	$18, 0x0(a2)
	swc2	$19, 0x0(a3)
	j	ra
	nop
	.end	gte_stsz4

	.ent	gte_stsxy3
	.globl	gte_stsxy3
gte_stsxy3:
	swc2	$12, 0x0(a0)
	swc2	$13, 0x0(a1)
	swc2	$14, 0x0(a2)
	j	ra
	nop
	.end	gte_stsxy3

	.ent	gte_strgb3
	.globl	gte_strgb3
gte_strgb3:
	swc2	$20, 0x0(a0)
	swc2	$21, 0x0(a1)
	swc2	$22, 0x0(a2)
	j	ra
	nop
	.end	gte_strgb3

	.ent	gte_rdmac0
	.globl	gte_rdmac0
gte_rdmac0:
	mfc2	v0, $24
	j	ra
	nop
	.end	gte_rdmac0

	.ent	gte_stmac3
	.globl	gte_stmac3
gte_stmac3:
	swc2	$25, 0x0(a0)
	swc2	$26, 0x0(a1)
	swc2	$27, 0x0(a2)
	j	ra
	nop
	.end	gte_stmac3

	.ent	gte_storgb
	.globl	gte_storgb
gte_storgb:
	mfc2	t0, $29
	nop
	andi	t1, t0, 0x1F
	sw	t1, 0x0(a0)
	andi	t1, t0, 0x3E0
	srl	t1, t1, 5
	sw	t1, 0x4(a0)
	andi	t1, t0, 0x7C00
	srl	t1, t1, 10
	sw	t1, 0x8(a0)
	j	ra
	nop
	.end	gte_storgb

	.ent	gte_rdlzcr
	.globl	gte_rdlzcr
gte_rdlzcr:
	mfc2	v0, $31
	j	ra
	nop
	.end	gte_rdlzcr

	.ent	gte_rdflag
	.globl	gte_rdflag
gte_rdflag:
	cfc2	v0, $31
	j	ra
	nop
	.end	gte_rdflag

	.ent	ReadGeomOffset
	.globl	ReadGeomOffset
ReadGeomOffset:
	cfc2	t0, $24
	cfc2	t1, $25
	sra	t0, t0, 16
	sra	t1, t1, 16
	sw	t0, 0x0(a0)
	sw	t1, 0x0(a1)
	j	ra
	nop
	.end	ReadGeomOffset

	.ent	ReadGeomScreen
	.globl	ReadGeomScreen
ReadGeomScreen:
	cfc2	v0, $26
	j	ra
	nop
	.end	ReadGeomScreen

