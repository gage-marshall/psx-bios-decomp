/*
 * Sony libgte: the GTE register wrappers (one- to few-instruction functions that load and
 * store vectors and set GTE data and control registers). The library's C part follows in
 * libgte/regmat.c.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/* gte_ldv0: lwc2: load vector V0 (SVECTOR) into GTE data regs 0,1 */
	.ent	gte_ldv0
	.globl	gte_ldv0
gte_ldv0:
	lwc2	$0, 0x0(a0)
	lwc2	$1, 0x4(a0)
	j	ra
	nop
	.end	gte_ldv0

/* gte_ldv1: lwc2: load vector V1 into GTE data regs 2,3 */
	.ent	gte_ldv1
	.globl	gte_ldv1
gte_ldv1:
	lwc2	$2, 0x0(a0)
	lwc2	$3, 0x4(a0)
	j	ra
	nop
	.end	gte_ldv1

/* gte_ldv2: lwc2: load vector V2 into GTE data regs 4,5 */
	.ent	gte_ldv2
	.globl	gte_ldv2
gte_ldv2:
	lwc2	$4, 0x0(a0)
	lwc2	$5, 0x4(a0)
	j	ra
	nop
	.end	gte_ldv2

/* gte_ldv3: lwc2: load vectors V0,V1,V2 into GTE data regs 0-5 */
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

/* gte_ldrgbc: lwc2: load GTE data reg 6 (RGBC) */
	.ent	gte_ldrgbc
	.globl	gte_ldrgbc
gte_ldrgbc:
	lwc2	$6, 0x0(a0)
	j	ra
	nop
	.end	gte_ldrgbc

/* gte_ldrgb3: lwc2: load GTE screen Z FIFO regs 20-22 */
	.ent	gte_ldrgb3
	.globl	gte_ldrgb3
gte_ldrgb3:
	lwc2	$20, 0x0(a0)
	lwc2	$21, 0x0(a1)
	lwc2	$22, 0x0(a2)
	j	ra
	nop
	.end	gte_ldrgb3

/* gte_ldir3: mtc2: write GTE IR1-IR3 */
	.ent	gte_ldir3
	.globl	gte_ldir3
gte_ldir3:
	mtc2	a0, $9
	mtc2	a1, $10
	mtc2	a2, $11
	j	ra
	nop
	.end	gte_ldir3

/* gte_ldir0: mtc2: write GTE IR0 */
	.ent	gte_ldir0
	.globl	gte_ldir0
gte_ldir0:
	mtc2	a0, $8
	j	ra
	nop
	.end	gte_ldir0

/* SetBackColor: ctc2: write GTE rotation-translation TR regs 13-15 (shifted) */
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

/* SetFarColor: ctc2: write GTE control regs 21-23 (shifted) */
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

/* gte_ldsz3: mtc2: write GTE MAC1-MAC3 */
	.ent	gte_ldsz3
	.globl	gte_ldsz3
gte_ldsz3:
	mtc2	a0, $17
	mtc2	a1, $18
	mtc2	a2, $19
	j	ra
	nop
	.end	gte_ldsz3

/* gte_ldsz4: mtc2: write GTE data regs 16-19 (SZ FIFO) */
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

/* gte_ldsxy3: mtc2: write GTE RGB FIFO regs 12-14 */
	.ent	gte_ldsxy3
	.globl	gte_ldsxy3
gte_ldsxy3:
	mtc2	a0, $12
	mtc2	a1, $13
	mtc2	a2, $14
	j	ra
	nop
	.end	gte_ldsxy3

/* gte_ldrtdiag: ctc2: write GTE control regs 0,2,4 */
	.ent	gte_ldrtdiag
	.globl	gte_ldrtdiag
gte_ldrtdiag:
	ctc2	a0, $0
	ctc2	a1, $2
	ctc2	a2, $4
	j	ra
	nop
	.end	gte_ldrtdiag

/* gte_ldmac3: mtc2: write GTE IR/MAC regs 25-27 */
	.ent	gte_ldmac3
	.globl	gte_ldmac3
gte_ldmac3:
	mtc2	a0, $25
	mtc2	a1, $26
	mtc2	a2, $27
	j	ra
	nop
	.end	gte_ldmac3

/* gte_ldlzcs: mtc2: write GTE LZCS (reg 30) */
	.ent	gte_ldlzcs
	.globl	gte_ldlzcs
gte_ldlzcs:
	mtc2	a0, $30
	j	ra
	nop
	.end	gte_ldlzcs

/* SetGeomOffset: ctc2: write GTE OFX/OFY (control 24,25) */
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

/* SetGeomScreen: ctc2: write GTE H (control 26) */
	.ent	SetGeomScreen
	.globl	SetGeomScreen
SetGeomScreen:
	ctc2	a0, $26
	j	ra
	nop
	.end	SetGeomScreen

/* gte_lddqa: ctc2: write GTE DQA (control 27) */
	.ent	gte_lddqa
	.globl	gte_lddqa
gte_lddqa:
	ctc2	a0, $27
	j	ra
	nop
	.end	gte_lddqa

/* gte_lddqb: ctc2: write GTE DQB (control 28) */
	.ent	gte_lddqb
	.globl	gte_lddqb
gte_lddqb:
	ctc2	a0, $28
	j	ra
	nop
	.end	gte_lddqb

/* gte_rdotz: mfc2: read GTE SZ (data reg 7) */
	.ent	gte_rdotz
	.globl	gte_rdotz
gte_rdotz:
	mfc2	v0, $7
	j	ra
	nop
	.end	gte_rdotz

/* gte_rdir0: mfc2: read GTE IR0 (data reg 8) */
	.ent	gte_rdir0
	.globl	gte_rdir0
gte_rdir0:
	mfc2	v0, $8
	j	ra
	nop
	.end	gte_rdir0

/* gte_stir3: swc2: store GTE IR1-IR3 */
	.ent	gte_stir3
	.globl	gte_stir3
gte_stir3:
	swc2	$9, 0x0(a0)
	swc2	$10, 0x0(a1)
	swc2	$11, 0x0(a2)
	j	ra
	nop
	.end	gte_stir3

/* gte_stsz: swc2: store GTE data reg 19 */
	.ent	gte_stsz
	.globl	gte_stsz
gte_stsz:
	swc2	$19, 0x0(a0)
	j	ra
	nop
	.end	gte_stsz

/* gte_stsz3: swc2: store GTE MAC regs 17-19 */
	.ent	gte_stsz3
	.globl	gte_stsz3
gte_stsz3:
	swc2	$17, 0x0(a0)
	swc2	$18, 0x0(a1)
	swc2	$19, 0x0(a2)
	j	ra
	nop
	.end	gte_stsz3

/* gte_stsz4: swc2: store GTE data regs 16-19 */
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

/* gte_stsxy3: swc2: store GTE RGB FIFO regs 12-14 */
	.ent	gte_stsxy3
	.globl	gte_stsxy3
gte_stsxy3:
	swc2	$12, 0x0(a0)
	swc2	$13, 0x0(a1)
	swc2	$14, 0x0(a2)
	j	ra
	nop
	.end	gte_stsxy3

/* gte_strgb3: swc2: store GTE regs 20-22 */
	.ent	gte_strgb3
	.globl	gte_strgb3
gte_strgb3:
	swc2	$20, 0x0(a0)
	swc2	$21, 0x0(a1)
	swc2	$22, 0x0(a2)
	j	ra
	nop
	.end	gte_strgb3

/* gte_rdmac0: mfc2: read GTE control/data reg 24 */
	.ent	gte_rdmac0
	.globl	gte_rdmac0
gte_rdmac0:
	mfc2	v0, $24
	j	ra
	nop
	.end	gte_rdmac0

/* gte_stmac3: swc2: store GTE regs 25-27 */
	.ent	gte_stmac3
	.globl	gte_stmac3
gte_stmac3:
	swc2	$25, 0x0(a0)
	swc2	$26, 0x0(a1)
	swc2	$27, 0x0(a2)
	j	ra
	nop
	.end	gte_stmac3

/* gte_storgb: mfc2: read GTE color reg, split 5:5:5 into three words */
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

/* gte_rdlzcr: mfc2: read GTE data reg 31 (LZCR) */
	.ent	gte_rdlzcr
	.globl	gte_rdlzcr
gte_rdlzcr:
	mfc2	v0, $31
	j	ra
	nop
	.end	gte_rdlzcr

/* gte_rdflag: cfc2: read GTE FLAG (control 31) */
	.ent	gte_rdflag
	.globl	gte_rdflag
gte_rdflag:
	cfc2	v0, $31
	j	ra
	nop
	.end	gte_rdflag

/* ReadGeomOffset: cfc2: read GTE OFX/OFY (control 24,25) */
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

/* ReadGeomScreen: cfc2: read GTE control reg */
	.ent	ReadGeomScreen
	.globl	ReadGeomScreen
ReadGeomScreen:
	cfc2	v0, $26
	j	ra
	nop
	.end	ReadGeomScreen

