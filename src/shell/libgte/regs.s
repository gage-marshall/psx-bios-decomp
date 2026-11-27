/*
 * Sony libgte, register-access layer: tiny leaf functions, each one a Psy-Q gte_xxx() macro or a
 * SetXxx()/ReadXxx() setter turned into a real function (arguments in a0-a3, result in v0, no
 * stack frame). Each moves data between memory / CPU registers and one or a few GTE (cop2)
 * registers: lwc2/swc2 load/store a data register from/to memory, mtc2/mfc2 move a data register
 * from/to a CPU register, ctc2/cfc2 do the same for the control registers.
 *
 * GTE data registers (numbers as used here): 0 VXY0, 1 VZ0, 2 VXY1, 3 VZ1, 4 VXY2, 5 VZ2, 6 RGBC,
 * 7 OTZ, 8 IR0, 9-11 IR1-IR3, 12-14 SXY0-SXY2, 15 SXYP, 16-19 SZ0-SZ3, 20-22 RGB0-RGB2, 24 MAC0,
 * 25-27 MAC1-MAC3, 28 IRGB, 29 ORGB, 30 LZCS, 31 LZCR. Control registers: 0-4 rotation matrix RT
 * (R11R12 R13R21 R22R23 R31R32 R33), 5-7 TRX/TRY/TRZ, 8-12 light matrix LLM, 13-15 background
 * colour RBK/GBK/BBK, 16-20 colour matrix LCM, 21-23 far colour RFC/GFC/BFC, 24 OFX, 25 OFY,
 * 26 H, 27 DQA, 28 DQB, 29 ZSF3, 30 ZSF4, 31 FLAG.
 *
 * An SVECTOR is 8 bytes: vx,vy in the first word (loaded into VXYn) and vz,pad in the second (VZn).
 *
 * Callers in the shell: intro.c (intro_run_scene) and menu.c call SetGeomOffset, SetGeomScreen,
 * SetBackColor and SetFarColor; regmat.c's SetFogNear/SetFogFar call gte_lddqa/gte_lddqb. The
 * other wrappers have no direct caller in this ROM's decompiled C (they are part of the linked
 * library; transform.s inlines the same cop2 accesses instead of calling them).
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/*
 * void gte_ldv0(SVECTOR *v0)
 * Load vertex V0 for RTPS / NCS / MVMVA: VXY0 = (vx,vy) at v0+0, VZ0 = vz at v0+4.
 */
	.ent	gte_ldv0
	.globl	gte_ldv0
gte_ldv0:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	j	ra
	nop
	.end	gte_ldv0

/*
 * void gte_ldv1(SVECTOR *v1)
 * Load vertex V1: VXY1 = v1+0 (vx,vy), VZ1 = v1+4 (vz).
 */
	.ent	gte_ldv1
	.globl	gte_ldv1
gte_ldv1:
	lwc2	$2, 0x0(a0)	/* VXY1 (vx,vy) <- 0x0(a0) */
	lwc2	$3, 0x4(a0)	/* VZ1 (vz) <- 0x4(a0) */
	j	ra
	nop
	.end	gte_ldv1

/*
 * void gte_ldv2(SVECTOR *v2)
 * Load vertex V2: VXY2 = v2+0 (vx,vy), VZ2 = v2+4 (vz).
 */
	.ent	gte_ldv2
	.globl	gte_ldv2
gte_ldv2:
	lwc2	$4, 0x0(a0)	/* VXY2 (vx,vy) <- 0x0(a0) */
	lwc2	$5, 0x4(a0)	/* VZ2 (vz) <- 0x4(a0) */
	j	ra
	nop
	.end	gte_ldv2

/*
 * void gte_ldv3(SVECTOR *v0, SVECTOR *v1, SVECTOR *v2)
 * Load all three vertices for RTPT / NCT / NCDT / NCCT:
 * V0 = *a0, V1 = *a1, V2 = *a2 (VXY0..VZ2 = data regs 0-5).
 */
	.ent	gte_ldv3
	.globl	gte_ldv3
gte_ldv3:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	lwc2	$2, 0x0(a1)	/* VXY1 (vx,vy) <- 0x0(a1) */
	lwc2	$3, 0x4(a1)	/* VZ1 (vz) <- 0x4(a1) */
	lwc2	$4, 0x0(a2)	/* VXY2 (vx,vy) <- 0x0(a2) */
	lwc2	$5, 0x4(a2)	/* VZ2 (vz) <- 0x4(a2) */
	j	ra
	nop
	.end	gte_ldv3

/*
 * void gte_ldrgbc(CVECTOR *c)
 * Load RGBC (data reg 6) with the 4-byte colour + code word at c; used by DPCS, NCDS, NCCS,
 * CDP, CC as the base colour.
 */
	.ent	gte_ldrgbc
	.globl	gte_ldrgbc
gte_ldrgbc:
	lwc2	$6, 0x0(a0)	/* RGBC <- 0x0(a0) */
	j	ra
	nop
	.end	gte_ldrgbc

/*
 * void gte_ldrgb3(CVECTOR *c0, CVECTOR *c1, CVECTOR *c2)
 * Load the colour FIFO: RGB0 = *a0, RGB1 = *a1, RGB2 = *a2 (data regs 20-22), the input of DPCT.
 */
	.ent	gte_ldrgb3
	.globl	gte_ldrgb3
gte_ldrgb3:
	lwc2	$20, 0x0(a0)	/* RGB0 <- 0x0(a0) */
	lwc2	$21, 0x0(a1)	/* RGB1 <- 0x0(a1) */
	lwc2	$22, 0x0(a2)	/* RGB2 <- 0x0(a2) */
	j	ra
	nop
	.end	gte_ldrgb3

/*
 * void gte_ldir3(long ir1, long ir2, long ir3)
 * Write the intermediate vector IR1,IR2,IR3 (data regs 9-11) from three CPU registers.
 */
	.ent	gte_ldir3
	.globl	gte_ldir3
gte_ldir3:
	mtc2	a0, $9	/* IR1 = a0 */
	mtc2	a1, $10	/* IR2 = a1 */
	mtc2	a2, $11	/* IR3 = a2 */
	j	ra
	nop
	.end	gte_ldir3

/*
 * void gte_ldir0(long ir0)
 * Write IR0 (data reg 8), the interpolation factor used by DPCS/INTPL/GPF/NCDS etc.
 */
	.ent	gte_ldir0
	.globl	gte_ldir0
gte_ldir0:
	mtc2	a0, $8	/* IR0 = a0 */
	j	ra
	nop
	.end	gte_ldir0

/*
 * void SetBackColor(long rbk, long gbk, long bbk)
 * Set the background (ambient) colour BK added by the lighting commands. The 0..255 arguments
 * are shifted left by 4 into the GTE's 12-bit fraction scale (256 -> 0x1000 = 1.0) and written to
 * control regs 13-15 (RBK, GBK, BBK).
 */
	.ent	SetBackColor
	.globl	SetBackColor
SetBackColor:
	sll	a0, a0, 4
	sll	a1, a1, 4
	sll	a2, a2, 4
	ctc2	a0, $13	/* RBK = a0 */
	ctc2	a1, $14	/* GBK = a1 */
	ctc2	a2, $15	/* BBK = a2 */
	j	ra
	nop
	.end	SetBackColor

/*
 * void SetFarColor(long rfc, long gfc, long bfc)
 * Set the far (fog) colour FC that depth cueing blends toward: args << 4 written to control
 * regs 21-23 (RFC, GFC, BFC).
 */
	.ent	SetFarColor
	.globl	SetFarColor
SetFarColor:
	sll	a0, a0, 4
	sll	a1, a1, 4
	sll	a2, a2, 4
	ctc2	a0, $21	/* RFC = a0 */
	ctc2	a1, $22	/* GFC = a1 */
	ctc2	a2, $23	/* BFC = a2 */
	j	ra
	nop
	.end	SetFarColor

/*
 * void gte_ldsz3(long sz1, long sz2, long sz3)
 * Write the screen-Z FIFO entries SZ1,SZ2,SZ3 (data regs 17-19), the input of AVSZ3.
 */
	.ent	gte_ldsz3
	.globl	gte_ldsz3
gte_ldsz3:
	mtc2	a0, $17	/* SZ1 = a0 */
	mtc2	a1, $18	/* SZ2 = a1 */
	mtc2	a2, $19	/* SZ3 = a2 */
	j	ra
	nop
	.end	gte_ldsz3

/*
 * void gte_ldsz4(long sz0, long sz1, long sz2, long sz3)
 * Write SZ0-SZ3 (data regs 16-19), the input of AVSZ4.
 */
	.ent	gte_ldsz4
	.globl	gte_ldsz4
gte_ldsz4:
	mtc2	a0, $16	/* SZ0 = a0 */
	mtc2	a1, $17	/* SZ1 = a1 */
	mtc2	a2, $18	/* SZ2 = a2 */
	mtc2	a3, $19	/* SZ3 = a3 */
	j	ra
	nop
	.end	gte_ldsz4

/*
 * void gte_ldsxy3(long sxy0, long sxy1, long sxy2)
 * Write the screen XY FIFO SXY0,SXY1,SXY2 (data regs 12-14; each is x in the low half, y in
 * the high half), the input of NCLIP.
 */
	.ent	gte_ldsxy3
	.globl	gte_ldsxy3
gte_ldsxy3:
	mtc2	a0, $12	/* SXY0 = a0 */
	mtc2	a1, $13	/* SXY1 = a1 */
	mtc2	a2, $14	/* SXY2 = a2 */
	j	ra
	nop
	.end	gte_ldsxy3

/*
 * void gte_ldrtdiag(long r11r12, long r22r23, long r33)
 * Write the rotation matrix words that hold the diagonal: control regs 0 (R11R12), 2 (R22R23)
 * and 4 (R33). Used with OP (outer product), which takes its first operand from the RT
 * diagonal R11,R22,R33. Name is ours (descriptive); there is no Psy-Q macro of this name.
 */
	.ent	gte_ldrtdiag
	.globl	gte_ldrtdiag
gte_ldrtdiag:
	ctc2	a0, $0	/* R11R12 = a0 */
	ctc2	a1, $2	/* R22R23 = a1 */
	ctc2	a2, $4	/* R33 = a2 */
	j	ra
	nop
	.end	gte_ldrtdiag

/*
 * void gte_ldmac3(long mac1, long mac2, long mac3)
 * Write MAC1-MAC3 (data regs 25-27), the accumulator that GPL adds to.
 */
	.ent	gte_ldmac3
	.globl	gte_ldmac3
gte_ldmac3:
	mtc2	a0, $25	/* MAC1 = a0 */
	mtc2	a1, $26	/* MAC2 = a1 */
	mtc2	a2, $27	/* MAC3 = a2 */
	j	ra
	nop
	.end	gte_ldmac3

/*
 * void gte_ldlzcs(long v)
 * Write LZCS (data reg 30); the GTE then counts the leading zeros (or ones, if negative) of
 * v into LZCR (data reg 31), read back with gte_rdlzcr.
 */
	.ent	gte_ldlzcs
	.globl	gte_ldlzcs
gte_ldlzcs:
	mtc2	a0, $30	/* LZCS = a0 */
	j	ra
	nop
	.end	gte_ldlzcs

/*
 * void SetGeomOffset(long ofx, long ofy)
 * Screen centre of the projection: OFX/OFY (control regs 24, 25) are 16.16 fixed point, so
 * the integer pixel arguments are shifted left by 16. The shell uses (0x140, 0xF0), the middle
 * of a 640x480 screen.
 */
	.ent	SetGeomOffset
	.globl	SetGeomOffset
SetGeomOffset:
	sll	a0, a0, 16
	sll	a1, a1, 16
	ctc2	a0, $24	/* OFX = a0 */
	ctc2	a1, $25	/* OFY = a1 */
	j	ra
	nop
	.end	SetGeomOffset

/*
 * void SetGeomScreen(long h)
 * Projection plane distance H (control reg 26): screen X = OFX + X * H / Z. intro.c uses
 * 0x400, menu.c 0x200.
 */
	.ent	SetGeomScreen
	.globl	SetGeomScreen
SetGeomScreen:
	ctc2	a0, $26	/* H = a0 */
	j	ra
	nop
	.end	SetGeomScreen

/*
 * void gte_lddqa(long dqa)
 * Depth-cue coefficient DQA (control reg 27); the depth cue factor is DQB + DQA*(H/SZ3).
 */
	.ent	gte_lddqa
	.globl	gte_lddqa
gte_lddqa:
	ctc2	a0, $27	/* DQA = a0 */
	j	ra
	nop
	.end	gte_lddqa

/*
 * void gte_lddqb(long dqb)
 * Depth-cue offset DQB (control reg 28).
 */
	.ent	gte_lddqb
	.globl	gte_lddqb
gte_lddqb:
	ctc2	a0, $28	/* DQB = a0 */
	j	ra
	nop
	.end	gte_lddqb

/*
 * long gte_rdotz(void)
 * Return OTZ (data reg 7), the ordering-table depth produced by AVSZ3/AVSZ4.
 */
	.ent	gte_rdotz
	.globl	gte_rdotz
gte_rdotz:
	mfc2	v0, $7	/* v0 = OTZ */
	j	ra
	nop
	.end	gte_rdotz

/*
 * long gte_rdir0(void)
 * Return IR0 (data reg 8): the depth-cue interpolation factor RTPS/RTPT leave behind.
 */
	.ent	gte_rdir0
	.globl	gte_rdir0
gte_rdir0:
	mfc2	v0, $8	/* v0 = IR0 */
	j	ra
	nop
	.end	gte_rdir0

/*
 * void gte_stir3(long *ir1, long *ir2, long *ir3)
 * Store IR1, IR2, IR3 (data regs 9-11) as three words, one through each pointer.
 */
	.ent	gte_stir3
	.globl	gte_stir3
gte_stir3:
	swc2	$9, 0x0(a0)	/* IR1 -> 0x0(a0) */
	swc2	$10, 0x0(a1)	/* IR2 -> 0x0(a1) */
	swc2	$11, 0x0(a2)	/* IR3 -> 0x0(a2) */
	j	ra
	nop
	.end	gte_stir3

/*
 * void gte_stsz(long *sz)
 * Store SZ3 (data reg 19), the newest screen Z, i.e. the depth of the last transformed vertex.
 */
	.ent	gte_stsz
	.globl	gte_stsz
gte_stsz:
	swc2	$19, 0x0(a0)	/* SZ3 -> 0x0(a0) */
	j	ra
	nop
	.end	gte_stsz

/*
 * void gte_stsz3(long *sz1, long *sz2, long *sz3)
 * Store SZ1, SZ2, SZ3 (data regs 17-19), the depths of the last three RTPT vertices.
 */
	.ent	gte_stsz3
	.globl	gte_stsz3
gte_stsz3:
	swc2	$17, 0x0(a0)	/* SZ1 -> 0x0(a0) */
	swc2	$18, 0x0(a1)	/* SZ2 -> 0x0(a1) */
	swc2	$19, 0x0(a2)	/* SZ3 -> 0x0(a2) */
	j	ra
	nop
	.end	gte_stsz3

/*
 * void gte_stsz4(long *sz0, long *sz1, long *sz2, long *sz3)
 * Store SZ0-SZ3 (data regs 16-19).
 */
	.ent	gte_stsz4
	.globl	gte_stsz4
gte_stsz4:
	swc2	$16, 0x0(a0)	/* SZ0 -> 0x0(a0) */
	swc2	$17, 0x0(a1)	/* SZ1 -> 0x0(a1) */
	swc2	$18, 0x0(a2)	/* SZ2 -> 0x0(a2) */
	swc2	$19, 0x0(a3)	/* SZ3 -> 0x0(a3) */
	j	ra
	nop
	.end	gte_stsz4

/*
 * void gte_stsxy3(long *sxy0, long *sxy1, long *sxy2)
 * Store SXY0, SXY1, SXY2 (data regs 12-14): the projected screen points of the last RTPT.
 */
	.ent	gte_stsxy3
	.globl	gte_stsxy3
gte_stsxy3:
	swc2	$12, 0x0(a0)	/* SXY0 -> 0x0(a0) */
	swc2	$13, 0x0(a1)	/* SXY1 -> 0x0(a1) */
	swc2	$14, 0x0(a2)	/* SXY2 -> 0x0(a2) */
	j	ra
	nop
	.end	gte_stsxy3

/*
 * void gte_strgb3(CVECTOR *c0, CVECTOR *c1, CVECTOR *c2)
 * Store the colour FIFO RGB0, RGB1, RGB2 (data regs 20-22) to three colour words: the
 * results of NCT / NCDT / NCCT / DPCT.
 */
	.ent	gte_strgb3
	.globl	gte_strgb3
gte_strgb3:
	swc2	$20, 0x0(a0)	/* RGB0 -> 0x0(a0) */
	swc2	$21, 0x0(a1)	/* RGB1 -> 0x0(a1) */
	swc2	$22, 0x0(a2)	/* RGB2 -> 0x0(a2) */
	j	ra
	nop
	.end	gte_strgb3

/*
 * long gte_rdmac0(void)
 * Return MAC0 (data reg 24): the NCLIP area / GPF scalar accumulator.
 */
	.ent	gte_rdmac0
	.globl	gte_rdmac0
gte_rdmac0:
	mfc2	v0, $24	/* v0 = MAC0 */
	j	ra
	nop
	.end	gte_rdmac0

/*
 * void gte_stmac3(long *mac1, long *mac2, long *mac3)
 * Store MAC1-MAC3 (data regs 25-27): the unclamped 32-bit results of MVMVA, OP, SQR etc.
 */
	.ent	gte_stmac3
	.globl	gte_stmac3
gte_stmac3:
	swc2	$25, 0x0(a0)	/* MAC1 -> 0x0(a0) */
	swc2	$26, 0x0(a1)	/* MAC2 -> 0x0(a1) */
	swc2	$27, 0x0(a2)	/* MAC3 -> 0x0(a2) */
	j	ra
	nop
	.end	gte_stmac3

/*
 * void gte_storgb(long *rgb)
 * Read ORGB (data reg 29), the IR1-IR3 values converted to 5-bit colour components
 * (IRGB/ORGB 5:5:5 conversion), and split them: rgb[0] = bits 0-4 (from IR1), rgb[1] = bits
 * 5-9 (IR2), rgb[2] = bits 10-14 (IR3), each as a word. The nop covers the mfc2 load delay.
 */
	.ent	gte_storgb
	.globl	gte_storgb
gte_storgb:
	mfc2	t0, $29	/* t0 = ORGB */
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

/*
 * long gte_rdlzcr(void)
 * Return LZCR (data reg 31): leading-zero count (leading ones for negative values) of the
 * last value written to LZCS (gte_ldlzcs).
 */
	.ent	gte_rdlzcr
	.globl	gte_rdlzcr
gte_rdlzcr:
	mfc2	v0, $31	/* v0 = LZCR */
	j	ra
	nop
	.end	gte_rdlzcr

/*
 * long gte_rdflag(void)
 * Return FLAG (control reg 31): overflow/saturation bits of the last GTE command. Read
 * with cfc2 because FLAG is a control register (mfc2 $31 would be LZCR).
 */
	.ent	gte_rdflag
	.globl	gte_rdflag
gte_rdflag:
	cfc2	v0, $31	/* v0 = FLAG */
	j	ra
	nop
	.end	gte_rdflag

/*
 * void ReadGeomOffset(long *ofx, long *ofy)
 * Inverse of SetGeomOffset: read OFX/OFY (control regs 24, 25), shift right by 16 (arithmetic)
 * to get pixel units and store them through a0 and a1.
 */
	.ent	ReadGeomOffset
	.globl	ReadGeomOffset
ReadGeomOffset:
	cfc2	t0, $24	/* t0 = OFX */
	cfc2	t1, $25	/* t1 = OFY */
	sra	t0, t0, 16
	sra	t1, t1, 16
	sw	t0, 0x0(a0)
	sw	t1, 0x0(a1)
	j	ra
	nop
	.end	ReadGeomOffset

/*
 * long ReadGeomScreen(void)
 * Return H (control reg 26), the projection plane distance set by SetGeomScreen.
 */
	.ent	ReadGeomScreen
	.globl	ReadGeomScreen
ReadGeomScreen:
	cfc2	v0, $26	/* v0 = H */
	j	ra
	nop
	.end	ReadGeomScreen

