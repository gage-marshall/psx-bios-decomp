/*
 * Sony libgte, assembly part (see transform.s for the data layouts, the calling convention and
 * how the GTE is used): one-vertex perspective transformation, lighting and depth cueing,
 * normal clipping, Z averaging, outer products and the leading-zero count. Its own object: the
 * v1.x shells link it after rotnclip.s, the later ones after transform.s.
 */
#include "regdef.h"
#include "version.h"
#include "gte.h"

	.set	noreorder
	.set	noat
	.text

/*
 * long RotTransPers(SVECTOR *v0, long *sxy, long *p, long *flag)
 * Rotate, translate and perspective-project one vertex: V0 = *v0, RTPS computes
 * screen x,y = (OFX + X'*H/Z', OFY + Y'*H/Z') with (X',Y',Z') = RT*V0 + TR. Stores SXY2
 * (packed x|y<<16) to *sxy, IR0 (the depth-cue factor DQB + DQA*H/Z) to *p, and FLAG to *flag.
 * Returns SZ3 >> 2.
 */
	.ent	RotTransPers
	.globl	RotTransPers
RotTransPers:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	nop
	RTPS	/* RTPS: V0 -> SXY2, SZ3, IR0 (depth cue), MAC0 */
	swc2	$14, 0x0(a1)	/* SXY2 -> 0x0(a1) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$14, 0x0(a1)	/* SXY2 -> 0x0(a1) (repeat of previous insn) */
#endif
	swc2	$8, 0x0(a2)	/* IR0 (depth-cue factor) -> *p */
	cfc2	v1, $31	/* v1 = FLAG */
	mfc2	v0, $19	/* v0 = SZ3 */
	sw	v1, 0x0(a3)
	sra	v0, v0, 2	/* return SZ3 >> 2 */
	j	ra
	nop
	.end	RotTransPers

/*
 * long RotTransPers3(SVECTOR *v0, SVECTOR *v1, SVECTOR *v2,
 *                    long *sxy0, long *sxy1, long *sxy2, long *p, long *flag)
 * RTPT: transform and project three vertices at once. sxy0 is in a3, the remaining pointers
 * at 0x10-0x1C(sp). Stores SXY0, SXY1, SXY2, IR0 (depth cue of the last vertex) and FLAG.
 * Returns SZ3 >> 2 (depth of v2).
 */
	.ent	RotTransPers3
	.globl	RotTransPers3
RotTransPers3:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	lwc2	$2, 0x0(a1)	/* VXY1 (vx,vy) <- 0x0(a1) */
	lwc2	$3, 0x4(a1)	/* VZ1 (vz) <- 0x4(a1) */
	lwc2	$4, 0x0(a2)	/* VXY2 (vx,vy) <- 0x0(a2) */
	lwc2	$5, 0x4(a2)	/* VZ2 (vz) <- 0x4(a2) */
	nop
	RTPT	/* RTPT: V0-V2 -> SXY0-2, SZ1-3, IR0 (last vertex) */
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	lw	t3, 0x1C(sp)
	swc2	$12, 0x0(a3)	/* SXY0 -> 0x0(a3) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$12, 0x0(a3)	/* SXY0 -> 0x0(a3) (repeat of previous insn) */
#endif
	swc2	$13, 0x0(t0)	/* SXY1 -> 0x0(t0) */
	swc2	$14, 0x0(t1)	/* SXY2 -> 0x0(t1) */
	swc2	$8, 0x0(t2)	/* IR0 -> *p */
	cfc2	v1, $31	/* v1 = FLAG */
	mfc2	v0, $19	/* v0 = SZ3 */
	sw	v1, 0x0(t3)
	sra	v0, v0, 2	/* return SZ3 >> 2 */
	j	ra
	nop
	.end	RotTransPers3

/*
 * long RotTrans(SVECTOR *v0, VECTOR *v1, long *flag)
 * v1 = RT * v0 + TR, no projection: MVMVA(sf=1, RT, V0, TR). Stores MAC1-MAC3 (full 32-bit
 * results, not the clamped IR) as three words, and FLAG to *flag. No return value is set
 * (v0 holds the FLAG that was also stored).
 */
	.ent	RotTrans
	.globl	RotTrans
RotTrans:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: RT*V0 + TR -> MAC1-3, IR1-3 >>12 */
	swc2	$25, 0x0(a1)	/* MAC1 -> 0x0(a1) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$25, 0x0(a1)	/* MAC1 -> 0x0(a1) (repeat of previous insn) */
#endif
	swc2	$26, 0x4(a1)	/* MAC2 -> 0x4(a1) */
	swc2	$27, 0x8(a1)	/* MAC3 -> 0x8(a1) */
	cfc2	v0, $31	/* v0 = FLAG */
	nop
	sw	v0, 0x0(a2)
	j	ra
	nop
	.end	RotTrans

/*
 * long gte_RotTransRaw(SVECTOR *v0, VECTOR *v1, long *flag)    (name is ours)
 * Same as RotTrans but MVMVA with sf = 0: no >> 12, so v1 = RT*v0 + (TR << 12) in 20.12 style
 * units (the unscaled sum of products). Stores MAC1-MAC3 and FLAG.
 */
	.ent	gte_RotTransRaw
	.globl	gte_RotTransRaw
gte_RotTransRaw:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	nop
	MVMVA(0, 0, 0, 0, 0)	/* MVMVA: RT*V0 + TR -> MAC1-3, IR1-3 (no shift) */
	swc2	$25, 0x0(a1)	/* MAC1 -> 0x0(a1) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$25, 0x0(a1)	/* MAC1 -> 0x0(a1) (repeat of previous insn) */
#endif
	swc2	$26, 0x4(a1)	/* MAC2 -> 0x4(a1) */
	swc2	$27, 0x8(a1)	/* MAC3 -> 0x8(a1) */
	cfc2	v0, $31	/* v0 = FLAG */
	nop
	sw	v0, 0x0(a2)
	j	ra
	nop
	.end	gte_RotTransRaw

/*
 * void LocalLight(SVECTOR *v0, VECTOR *v1)
 * Light intensities for a normal: v1 = LLM * v0 >> 12, clamped to >= 0 (lm = 1), no translation
 * (cv = none): MVMVA(sf=1, LLM, V0, none). Stores IR1-IR3 (one component per light) as words.
 */
	.ent	LocalLight
	.globl	LocalLight
LocalLight:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	nop
	MVMVA(1, 1, 0, 3, 1)	/* MVMVA: LLM*V0 -> MAC1-3, IR1-3 >>12, IR >= 0 */
	swc2	$9, 0x0(a1)	/* IR1 -> 0x0(a1) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$9, 0x0(a1)	/* IR1 -> 0x0(a1) (repeat of previous insn) */
#endif
	swc2	$10, 0x4(a1)	/* IR2 -> 0x4(a1) */
	swc2	$11, 0x8(a1)	/* IR3 -> 0x8(a1) */
	j	ra
	nop
	.end	LocalLight

/*
 * void LightColor(VECTOR *v0, VECTOR *v1)
 * Colour from light intensities: IR1-IR3 = v0 (loaded straight into the IR registers), then
 * MVMVA(sf=1, LCM, IR, BK, lm=1): v1 = clamp0(LCM * v0 + BK) >> 12. Stores IR1-IR3. This is the
 * second stage of NCS (LocalLight is the first).
 */
	.ent	LightColor
	.globl	LightColor
LightColor:
	lwc2	$9, 0x0(a0)	/* IR1 <- 0x0(a0) */
	lwc2	$10, 0x4(a0)	/* IR2 <- 0x4(a0) */
	lwc2	$11, 0x8(a0)	/* IR3 <- 0x8(a0) */
	nop
	MVMVA(1, 2, 3, 1, 1)	/* MVMVA: LCM*IR + BK -> MAC1-3, IR1-3 >>12, IR >= 0 */
	swc2	$9, 0x0(a1)	/* IR1 -> 0x0(a1) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$9, 0x0(a1)	/* IR1 -> 0x0(a1) (repeat of previous insn) */
#endif
	swc2	$10, 0x4(a1)	/* IR2 -> 0x4(a1) */
	swc2	$11, 0x8(a1)	/* IR3 -> 0x8(a1) */
	j	ra
	nop
	.end	LightColor

/*
 * void DpqColorLight(VECTOR *v0, CVECTOR *v1, long p, CVECTOR *v2)
 * Depth-cue a lit colour: IR1-IR3 = *v0 (light colour), RGBC = *v1, IR0 = p, DPCL:
 * colour = (RGBC * IR) blended toward the far colour FC by p. The result RGB2 goes to *v2.
 */
	.ent	DpqColorLight
	.globl	DpqColorLight
DpqColorLight:
	lwc2	$9, 0x0(a0)	/* IR1 <- 0x0(a0) */
	lwc2	$10, 0x4(a0)	/* IR2 <- 0x4(a0) */
	lwc2	$11, 0x8(a0)	/* IR3 <- 0x8(a0) */
	lwc2	$6, 0x0(a1)	/* RGBC <- 0x0(a1) */
	mtc2	a2, $8	/* IR0 = a2 */
	nop
	DPCL	/* DPCL: depth cue of RGBC*IR light colour by IR0 -> RGB2 */
	swc2	$22, 0x0(a3)	/* RGB2 -> 0x0(a3) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$22, 0x0(a3)	/* RGB2 -> 0x0(a3) (repeat of previous insn) */
#endif
	j	ra
	nop
	.end	DpqColorLight

/*
 * void DpqColor(CVECTOR *v0, long p, CVECTOR *v1)
 * Depth-cue a colour: RGBC = *v0, IR0 = p, DPCS: RGB = RGBC + (FC - RGBC)*p/4096 (clamped
 * 0..255, written into the RGB FIFO). Stores RGB2 to *v1.
 */
	.ent	DpqColor
	.globl	DpqColor
DpqColor:
	lwc2	$6, 0x0(a0)	/* RGBC <- 0x0(a0) */
	mtc2	a1, $8	/* IR0 = a1 */
	nop
	DPCS	/* DPCS: RGBC blended to far colour by IR0 -> RGB2 */
	swc2	$22, 0x0(a2)	/* RGB2 -> 0x0(a2) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$22, 0x0(a2)	/* RGB2 -> 0x0(a2) (repeat of previous insn) */
#endif
	j	ra
	nop
	.end	DpqColor

/*
 * void DpqColor3(CVECTOR *v0, CVECTOR *v1, CVECTOR *v2, long p,
 *                CVECTOR *v3, CVECTOR *v4, CVECTOR *v5)
 * Depth-cue three colours at once (DPCT): RGB0-2 = *v0..*v2, IR0 = p; the results are stored from
 * RGB0, RGB1, RGB2 to v3 (0x10(sp)), v4 (0x14), v5 (0x18). RGBC is also loaded from *v2 (not
 * needed by DPCT, harmless).
 */
	.ent	DpqColor3
	.globl	DpqColor3
DpqColor3:
	lwc2	$20, 0x0(a0)	/* RGB0 <- 0x0(a0) */
	lwc2	$21, 0x0(a1)	/* RGB1 <- 0x0(a1) */
	lwc2	$22, 0x0(a2)	/* RGB2 <- 0x0(a2) */
	lwc2	$6, 0x0(a2)	/* RGBC <- 0x0(a2) */
	mtc2	a3, $8	/* IR0 = a3 */
	nop
	DPCT	/* DPCT: same, for RGB0-2 -> RGB FIFO */
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	swc2	$20, 0x0(t0)	/* RGB0 -> 0x0(t0) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$20, 0x0(t0)	/* RGB0 -> 0x0(t0) (repeat of previous insn) */
#endif
	swc2	$21, 0x0(t1)	/* RGB1 -> 0x0(t1) */
	swc2	$22, 0x0(t2)	/* RGB2 -> 0x0(t2) */
	j	ra
	nop
	.end	DpqColor3

/*
 * void Intpl(VECTOR *v0, long p, CVECTOR *v1)
 * Interpolate a vector toward the far colour: IR1-IR3 = *v0, IR0 = p, INTPL:
 * IR + (FC - IR)*p/4096, converted into RGB2 (0..255 clamp). Stores RGB2 to *v1.
 */
	.ent	Intpl
	.globl	Intpl
Intpl:
	lwc2	$9, 0x0(a0)	/* IR1 <- 0x0(a0) */
	lwc2	$10, 0x4(a0)	/* IR2 <- 0x4(a0) */
	lwc2	$11, 0x8(a0)	/* IR3 <- 0x8(a0) */
	mtc2	a1, $8	/* IR0 = a1 */
	nop
	INTPL	/* INTPL: IR + (FC - IR)*IR0 -> IR1-3, RGB2 */
	swc2	$22, 0x0(a2)	/* RGB2 -> 0x0(a2) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$22, 0x0(a2)	/* RGB2 -> 0x0(a2) (repeat of previous insn) */
#endif
	j	ra
	nop
	.end	Intpl

/*
 * VECTOR *Square12(VECTOR *v0, VECTOR *v1)
 * v1 = v0*v0 component-wise, SQR(sf=1): (v*v) >> 12. IR1-IR3 loaded from v0, results stored
 * from IR1-IR3. Returns v1.
 */
	.ent	Square12
	.globl	Square12
Square12:
	lwc2	$9, 0x0(a0)	/* IR1 <- 0x0(a0) */
	lwc2	$10, 0x4(a0)	/* IR2 <- 0x4(a0) */
	lwc2	$11, 0x8(a0)	/* IR3 <- 0x8(a0) */
	nop
	SQR(1)	/* SQR: IR1-3 = IR1-3 squared (>>12) */
	swc2	$9, 0x0(a1)	/* IR1 -> 0x0(a1) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$9, 0x0(a1)	/* IR1 -> 0x0(a1) (repeat of previous insn) */
#endif
	swc2	$10, 0x4(a1)	/* IR2 -> 0x4(a1) */
	swc2	$11, 0x8(a1)	/* IR3 -> 0x8(a1) */
	move	v0, a1
	j	ra
	nop
	.end	Square12

/*
 * VECTOR *Square0(VECTOR *v0, VECTOR *v1)
 * v1 = v0*v0 component-wise with no shift (SQR(sf=0)); stores the 32-bit MAC1-MAC3. Returns v1.
 */
	.ent	Square0
	.globl	Square0
Square0:
	lwc2	$9, 0x0(a0)	/* IR1 <- 0x0(a0) */
	lwc2	$10, 0x4(a0)	/* IR2 <- 0x4(a0) */
	lwc2	$11, 0x8(a0)	/* IR3 <- 0x8(a0) */
	nop
	SQR(0)	/* SQR: IR1-3 = IR1-3 squared (no shift) */
	swc2	$25, 0x0(a1)	/* MAC1 -> 0x0(a1) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$25, 0x0(a1)	/* MAC1 -> 0x0(a1) (repeat of previous insn) */
#endif
	swc2	$26, 0x4(a1)	/* MAC2 -> 0x4(a1) */
	swc2	$27, 0x8(a1)	/* MAC3 -> 0x8(a1) */
	move	v0, a1
	j	ra
	nop
	.end	Square0

/*
 * void NormalColor(SVECTOR *v0, CVECTOR *v1)
 * Lighting of one normal: V0 = *v0, NCS: IR = clamp(LLM*V0), colour = clamp(BK + LCM*IR),
 * multiplied by RGBC; result in RGB2, stored to *v1. RGBC is not loaded here: the caller has
 * to have set the base colour (ldrgbc) beforehand, or the previous RGBC is used.
 */
	.ent	NormalColor
	.globl	NormalColor
NormalColor:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	nop
	NCS	/* NCS: lit colour of normal V0 (LLM, LCM, BK, RGBC) -> RGB2 */
	swc2	$22, 0x0(a1)	/* RGB2 -> 0x0(a1) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$22, 0x0(a1)	/* RGB2 -> 0x0(a1) (repeat of previous insn) */
#endif
	nop
	j	ra
	nop
	.end	NormalColor

/*
 * void NormalColor3(SVECTOR *v0, SVECTOR *v1, SVECTOR *v2,
 *                   CVECTOR *v3, CVECTOR *v4, CVECTOR *v5)
 * NCT: lighting of three normals V0-V2 (RGBC not loaded). Results RGB0-RGB2 are stored to
 * v3 (a3), v4 (0x10(sp)) and v5 (0x14(sp)).
 */
	.ent	NormalColor3
	.globl	NormalColor3
NormalColor3:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	lwc2	$2, 0x0(a1)	/* VXY1 (vx,vy) <- 0x0(a1) */
	lwc2	$3, 0x4(a1)	/* VZ1 (vz) <- 0x4(a1) */
	lwc2	$4, 0x0(a2)	/* VXY2 (vx,vy) <- 0x0(a2) */
	lwc2	$5, 0x4(a2)	/* VZ2 (vz) <- 0x4(a2) */
	nop
	NCT	/* NCT: NCS for V0-V2 -> RGB0-2 */
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	swc2	$20, 0x0(a3)	/* RGB0 -> 0x0(a3) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$20, 0x0(a3)	/* RGB0 -> 0x0(a3) (repeat of previous insn) */
#endif
	swc2	$21, 0x0(t0)	/* RGB1 -> 0x0(t0) */
	swc2	$22, 0x0(t1)	/* RGB2 -> 0x0(t1) */
	nop
	j	ra
	nop
	.end	NormalColor3

/*
 * void NormalColorDpq(SVECTOR *v0, CVECTOR *v1, long p, CVECTOR *v2)
 * Lighting with depth cue: V0 = *v0 (normal), RGBC = *v1 (base colour), IR0 = p, NCDS: lit
 * colour blended toward the far colour FC by p. Result RGB2 stored to *v2. intro.c passes the p
 * that RotAverageNclip3 returned, giving distance fog.
 */
	.ent	NormalColorDpq
	.globl	NormalColorDpq
NormalColorDpq:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	lwc2	$6, 0x0(a1)	/* RGBC <- 0x0(a1) */
	mtc2	a2, $8	/* IR0 = a2 */
	nop
	NCDS	/* NCDS: NCS + depth cue toward FC by IR0 -> RGB2 */
	swc2	$22, 0x0(a3)	/* RGB2 -> 0x0(a3) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$22, 0x0(a3)	/* RGB2 -> 0x0(a3) (repeat of previous insn) */
#endif
	nop
	j	ra
	nop
	.end	NormalColorDpq

/*
 * void NormalColorDpq3(SVECTOR *v0, SVECTOR *v1, SVECTOR *v2, CVECTOR *v3, long p,
 *                      CVECTOR *v4, CVECTOR *v5, CVECTOR *v6)
 * NCDT: three normals V0-V2, base colour RGBC = *v3, IR0 = p (read from 0x10(sp) directly into
 * IR0 with lwc2). Results RGB0-2 are stored to v4, v5, v6 (0x14, 0x18, 0x1C(sp)).
 */
	.ent	NormalColorDpq3
	.globl	NormalColorDpq3
NormalColorDpq3:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	lwc2	$2, 0x0(a1)	/* VXY1 (vx,vy) <- 0x0(a1) */
	lwc2	$3, 0x4(a1)	/* VZ1 (vz) <- 0x4(a1) */
	lwc2	$4, 0x0(a2)	/* VXY2 (vx,vy) <- 0x0(a2) */
	lwc2	$5, 0x4(a2)	/* VZ2 (vz) <- 0x4(a2) */
	lwc2	$6, 0x0(a3)	/* RGBC <- 0x0(a3) */
	lwc2	$8, 0x10(sp)	/* IR0 <- 0x10(sp) */
	nop
	NCDT	/* NCDT: NCDS for V0-V2 -> RGB0-2 */
	lw	t0, 0x14(sp)
	lw	t1, 0x18(sp)
	lw	t2, 0x1C(sp)
	swc2	$20, 0x0(t0)	/* RGB0 -> 0x0(t0) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$20, 0x0(t0)	/* RGB0 -> 0x0(t0) (repeat of previous insn) */
#endif
	swc2	$21, 0x0(t1)	/* RGB1 -> 0x0(t1) */
	swc2	$22, 0x0(t2)	/* RGB2 -> 0x0(t2) */
	j	ra
	nop
	.end	NormalColorDpq3

/*
 * void NormalColorCol(SVECTOR *v0, CVECTOR *v1, CVECTOR *v2)
 * NCCS: lighting of V0 = *v0 with base colour RGBC = *v1, no depth cue. Result RGB2 -> *v2.
 */
	.ent	NormalColorCol
	.globl	NormalColorCol
NormalColorCol:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	lwc2	$6, 0x0(a1)	/* RGBC <- 0x0(a1) */
	nop
	NCCS	/* NCCS: lit normal colour, no depth cue -> RGB2 */
	swc2	$22, 0x0(a2)	/* RGB2 -> 0x0(a2) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$22, 0x0(a2)	/* RGB2 -> 0x0(a2) (repeat of previous insn) */
#endif
	j	ra
	nop
	.end	NormalColorCol

/*
 * void NormalColorCol3(SVECTOR *v0, SVECTOR *v1, SVECTOR *v2, CVECTOR *v3,
 *                      CVECTOR *v4, CVECTOR *v5, CVECTOR *v6)
 * NCCT: three normals, base colour RGBC = *v3. Results RGB0-2 -> v4, v5, v6 (0x10-0x18(sp)).
 */
	.ent	NormalColorCol3
	.globl	NormalColorCol3
NormalColorCol3:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	lwc2	$2, 0x0(a1)	/* VXY1 (vx,vy) <- 0x0(a1) */
	lwc2	$3, 0x4(a1)	/* VZ1 (vz) <- 0x4(a1) */
	lwc2	$4, 0x0(a2)	/* VXY2 (vx,vy) <- 0x0(a2) */
	lwc2	$5, 0x4(a2)	/* VZ2 (vz) <- 0x4(a2) */
	lwc2	$6, 0x0(a3)	/* RGBC <- 0x0(a3) */
	nop
	NCCT	/* NCCT: NCCS for V0-V2 -> RGB0-2 */
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	swc2	$20, 0x0(t0)	/* RGB0 -> 0x0(t0) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$20, 0x0(t0)	/* RGB0 -> 0x0(t0) (repeat of previous insn) */
#endif
	swc2	$21, 0x0(t1)	/* RGB1 -> 0x0(t1) */
	swc2	$22, 0x0(t2)	/* RGB2 -> 0x0(t2) */
	j	ra
	nop
	.end	NormalColorCol3

/*
 * void ColorDpq(VECTOR *v0, CVECTOR *v1, long p, CVECTOR *v2)
 * CDP: IR1-IR3 = *v0 (light intensities), RGBC = *v1, IR0 = p. Colour = RGBC * (BK + LCM*IR),
 * then depth-cued toward FC by p. Result RGB2 -> *v2.
 */
	.ent	ColorDpq
	.globl	ColorDpq
ColorDpq:
	lwc2	$9, 0x0(a0)	/* IR1 <- 0x0(a0) */
	lwc2	$10, 0x4(a0)	/* IR2 <- 0x4(a0) */
	lwc2	$11, 0x8(a0)	/* IR3 <- 0x8(a0) */
	lwc2	$6, 0x0(a1)	/* RGBC <- 0x0(a1) */
	mtc2	a2, $8	/* IR0 = a2 */
	nop
	CDP	/* CDP: colour (RGBC*IR, BK, LCM) with depth cue (IR0) -> RGB2 */
	swc2	$22, 0x0(a3)	/* RGB2 -> 0x0(a3) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$22, 0x0(a3)	/* RGB2 -> 0x0(a3) (repeat of previous insn) */
#endif
	j	ra
	nop
	.end	ColorDpq

/*
 * void ColorCol(VECTOR *v0, CVECTOR *v1, CVECTOR *v2)
 * CC: IR1-IR3 = *v0, RGBC = *v1; colour = RGBC * (BK + LCM*IR), no depth cue. RGB2 -> *v2.
 */
	.ent	ColorCol
	.globl	ColorCol
ColorCol:
	lwc2	$9, 0x0(a0)	/* IR1 <- 0x0(a0) */
	lwc2	$10, 0x4(a0)	/* IR2 <- 0x4(a0) */
	lwc2	$11, 0x8(a0)	/* IR3 <- 0x8(a0) */
	lwc2	$6, 0x0(a1)	/* RGBC <- 0x0(a1) */
	nop
	CC	/* CC: BK + LCM*IR, times RGBC -> RGB2 */
	swc2	$22, 0x0(a2)	/* RGB2 -> 0x0(a2) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$22, 0x0(a2)	/* RGB2 -> 0x0(a2) (repeat of previous insn) */
#endif
	j	ra
	nop
	.end	ColorCol

/*
 * long NormalClip(long sxy0, long sxy1, long sxy2)
 * Backface test for a projected triangle: SXY0, SXY1, SXY2 = the three arguments (packed x|y<<16;
 * note the mtc2 order 12, 14, 13), NCLIP computes MAC0 = x0*y1 + x1*y2 + x2*y0 - x0*y2 - x1*y0
 * - x2*y1 (twice the signed area). Returns MAC0; its sign gives the winding order, positive
 * meaning the face is visible in this library's convention (see the RotNclip routines).
 */
	.ent	NormalClip
	.globl	NormalClip
NormalClip:
	mtc2	a0, $12	/* SXY0 = sxy0 */
	mtc2	a2, $14	/* SXY2 = sxy2 */
	mtc2	a1, $13	/* SXY1 = sxy1 */
	nop
	nop
	NCLIP	/* NCLIP: MAC0 = signed area of SXY0,SXY1,SXY2 */
	mfc2	v0, $24	/* v0 = MAC0 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	v0, $24	/* v0 = MAC0 (repeat of previous insn) */
#endif
	nop
	j	ra
	nop
	.end	NormalClip

/*
 * long gte_nclip_packed4(long *sxy)    (name is ours)
 * NCLIP on three packed screen points taken from an array with 4-byte stride (e.g. a polygon's
 * x0y0, x1y1, x2y2 words): SXY0 = sxy[0], SXY1 = sxy[1], SXY2 = sxy[2] (lwc2). Returns MAC0.
 */
	.ent	gte_nclip_packed4
	.globl	gte_nclip_packed4
gte_nclip_packed4:
	lwc2	$12, 0x0(a0)	/* SXY0 <- 0x0(a0) */
	lwc2	$14, 0x8(a0)	/* SXY2 <- 0x8(a0) */
	lwc2	$13, 0x4(a0)	/* SXY1 <- 0x4(a0) */
	nop
	NCLIP	/* NCLIP: MAC0 = signed area of SXY0,SXY1,SXY2 */
	mfc2	v0, $24	/* v0 = MAC0 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	v0, $24	/* v0 = MAC0 (repeat of previous insn) */
#endif
	nop
	j	ra
	nop
	.end	gte_nclip_packed4

/*
 * long gte_nclip_packed8(long *sxy)    (name is ours)
 * Same with an 8-byte stride between points (offsets 0, 8, 0x10): e.g. the vertices of a
 * primitive where each vertex is followed by another word (colour or UV).
 */
	.ent	gte_nclip_packed8
	.globl	gte_nclip_packed8
gte_nclip_packed8:
	lwc2	$12, 0x0(a0)	/* SXY0 <- 0x0(a0) */
	lwc2	$14, 0x10(a0)	/* SXY2 <- 0x10(a0) */
	lwc2	$13, 0x8(a0)	/* SXY1 <- 0x8(a0) */
	nop
	NCLIP	/* NCLIP: MAC0 = signed area of SXY0,SXY1,SXY2 */
	mfc2	v0, $24	/* v0 = MAC0 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	v0, $24	/* v0 = MAC0 (repeat of previous insn) */
#endif
	nop
	j	ra
	nop
	.end	gte_nclip_packed8

/*
 * long gte_nclip_packed12(long *sxy)    (name is ours)
 * Same with a 12-byte stride (offsets 0, 0xC, 0x18), e.g. gouraud-shaded primitive vertices.
 */
	.ent	gte_nclip_packed12
	.globl	gte_nclip_packed12
gte_nclip_packed12:
	lwc2	$12, 0x0(a0)	/* SXY0 <- 0x0(a0) */
	lwc2	$14, 0x18(a0)	/* SXY2 <- 0x18(a0) */
	lwc2	$13, 0xC(a0)	/* SXY1 <- 0xC(a0) */
	nop
	NCLIP	/* NCLIP: MAC0 = signed area of SXY0,SXY1,SXY2 */
	mfc2	v0, $24	/* v0 = MAC0 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	v0, $24	/* v0 = MAC0 (repeat of previous insn) */
#endif
	nop
	j	ra
	nop
	.end	gte_nclip_packed12

/*
 * long gte_nclip(void)    (name is ours; Psy-Q gte_nclip macro)
 * NCLIP on whatever is already in SXY0-SXY2. Returns MAC0.
 */
	.ent	gte_nclip
	.globl	gte_nclip
gte_nclip:
	NCLIP	/* NCLIP: MAC0 = signed area of SXY0,SXY1,SXY2 */
	mfc2	v0, $24	/* v0 = MAC0 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	v0, $24	/* v0 = MAC0 (repeat of previous insn) */
#endif
	nop
	j	ra
	nop
	.end	gte_nclip

/*
 * long AverageSZ3(long sz1, long sz2, long sz3)
 * SZ1-SZ3 = the arguments, AVSZ3: OTZ = (ZSF3 * (SZ1 + SZ2 + SZ3)) >> 12 (with fx_init_gte's
 * ZSF3 = 0x155 that is about sum/12). Returns OTZ. (Psy-Q names the args sz0..sz2.)
 */
	.ent	AverageSZ3
	.globl	AverageSZ3
AverageSZ3:
	mtc2	a0, $17	/* SZ1 = a0 */
	mtc2	a1, $18	/* SZ2 = a1 */
	mtc2	a2, $19	/* SZ3 = a2 */
	nop
	AVSZ3	/* AVSZ3: OTZ = (ZSF3*(SZ1+SZ2+SZ3)) >> 12 */
	mfc2	v0, $7	/* v0 = OTZ */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	v0, $7	/* v0 = OTZ (repeat of previous insn) */
#endif
	j	ra
	nop
	.end	AverageSZ3

/*
 * long gte_avsz3(void)    (name is ours; Psy-Q gte_avsz3)
 * AVSZ3 on the SZ FIFO contents; returns OTZ.
 */
	.ent	gte_avsz3
	.globl	gte_avsz3
gte_avsz3:
	AVSZ3	/* AVSZ3: OTZ = (ZSF3*(SZ1+SZ2+SZ3)) >> 12 */
	mfc2	v0, $7	/* v0 = OTZ */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	v0, $7	/* v0 = OTZ (repeat of previous insn) */
#endif
	j	ra
	nop
	.end	gte_avsz3

/*
 * long AverageSZ4(long sz0, long sz1, long sz2, long sz3)
 * SZ0-SZ3 = the arguments, AVSZ4: OTZ = (ZSF4 * (SZ0 + SZ1 + SZ2 + SZ3)) >> 12. Returns OTZ.
 */
	.ent	AverageSZ4
	.globl	AverageSZ4
AverageSZ4:
	mtc2	a0, $16	/* SZ0 = a0 */
	mtc2	a1, $17	/* SZ1 = a1 */
	mtc2	a2, $18	/* SZ2 = a2 */
	mtc2	a3, $19	/* SZ3 = a3 */
	nop
	AVSZ4	/* AVSZ4: OTZ = (ZSF4*(SZ0+SZ1+SZ2+SZ3)) >> 12 */
	mfc2	v0, $7	/* v0 = OTZ */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	v0, $7	/* v0 = OTZ (repeat of previous insn) */
#endif
	j	ra
	nop
	.end	AverageSZ4

/*
 * long gte_avsz4(void)    (name is ours; Psy-Q gte_avsz4)
 * AVSZ4 on the current SZ0-SZ3; returns OTZ.
 */
	.ent	gte_avsz4
	.globl	gte_avsz4
gte_avsz4:
	AVSZ4	/* AVSZ4: OTZ = (ZSF4*(SZ0+SZ1+SZ2+SZ3)) >> 12 */
	mfc2	v0, $7	/* v0 = OTZ */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	v0, $7	/* v0 = OTZ (repeat of previous insn) */
#endif
	j	ra
	nop
	.end	gte_avsz4

/*
 * void OuterProduct12(VECTOR *v0, VECTOR *v1, VECTOR *v2)
 * Cross product with the GTE's OP command, shifted: v2 = (v0 x v1) >> 12. OP takes its first
 * operand from the diagonal of RT (R11, R22, R33) and the second from IR1-IR3, so the function
 * saves RT's diagonal words (R11R12, R22R23, R33) in t5-t7, loads v0's three words in their
 * place, IR = v1, OP(sf=1): MAC1 = (D2*IR3 - D3*IR2) >> 12, MAC2 = (D3*IR1 - D1*IR3) >> 12,
 * MAC3 = (D1*IR2 - D2*IR1) >> 12; stores MAC1-3 to v2 and restores RT. Components beyond 16 bits
 * are truncated. Used by regmat.c's orthonormalise.
 */
	.ent	OuterProduct12
	.globl	OuterProduct12
OuterProduct12:
	cfc2	t5, $0	/* save R11R12 */
	cfc2	t6, $2	/* save R22R23 */
	cfc2	t7, $4	/* save R33 */
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0x8(a0)
	ctc2	t0, $0	/* R11 = v0.x (diagonal operand D1) */
	ctc2	t1, $2	/* R22 = v0.y (D2) */
	ctc2	t2, $4	/* R33 = v0.z (D3) */
	lwc2	$11, 0x8(a1)	/* IR3 <- v1.z */
	lwc2	$9, 0x0(a1)	/* IR1 <- 0x0(a1) */
	lwc2	$10, 0x4(a1)	/* IR2 <- 0x4(a1) */
	nop
	OP(1)	/* OP: outer product (R11,R22,R33) x IR -> MAC, IR (>>12) */
	swc2	$25, 0x0(a2)	/* MAC1 -> 0x0(a2) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$25, 0x0(a2)	/* MAC1 -> 0x0(a2) (repeat of previous insn) */
#endif
	swc2	$26, 0x4(a2)	/* MAC2 -> 0x4(a2) */
	swc2	$27, 0x8(a2)	/* MAC3 -> 0x8(a2) */
	ctc2	t5, $0	/* restore R11R12 */
	ctc2	t6, $2	/* restore R22R23 */
	ctc2	t7, $4	/* restore R33 */
	j	ra
	nop
	.end	OuterProduct12

/*
 * void OuterProduct0(VECTOR *v0, VECTOR *v1, VECTOR *v2)
 * OuterProduct12 with sf = 0: v2 = v0 x v1 with no >> 12.
 */
	.ent	OuterProduct0
	.globl	OuterProduct0
OuterProduct0:
	cfc2	t5, $0	/* save R11R12 */
	cfc2	t6, $2	/* save R22R23 */
	cfc2	t7, $4	/* save R33 */
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0x8(a0)
	ctc2	t0, $0	/* R11 = v0.x (diagonal operand D1) */
	ctc2	t1, $2	/* R22 = v0.y (D2) */
	ctc2	t2, $4	/* R33 = v0.z (D3) */
	lwc2	$11, 0x8(a1)	/* IR3 <- v1.z */
	lwc2	$9, 0x0(a1)	/* IR1 <- 0x0(a1) */
	lwc2	$10, 0x4(a1)	/* IR2 <- 0x4(a1) */
	nop
	OP(0)	/* OP: outer product (R11,R22,R33) x IR -> MAC, IR (no shift) */
	swc2	$25, 0x0(a2)	/* MAC1 -> 0x0(a2) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$25, 0x0(a2)	/* MAC1 -> 0x0(a2) (repeat of previous insn) */
#endif
	swc2	$26, 0x4(a2)	/* MAC2 -> 0x4(a2) */
	swc2	$27, 0x8(a2)	/* MAC3 -> 0x8(a2) */
	ctc2	t5, $0	/* restore R11R12 */
	ctc2	t6, $2	/* restore R22R23 */
	ctc2	t7, $4	/* restore R33 */
	j	ra
	nop
	.end	OuterProduct0

/*
 * long gte_lzc(long v)    (name is ours)
 * Leading-bit count via the GTE: LZCS = v, return LZCR (leading zeros for v >= 0, leading ones
 * for negative v; 32 for 0 or -1).
 */
	.ent	gte_lzc
	.globl	gte_lzc
gte_lzc:
	mtc2	a0, $30	/* LZCS = a0 */
	nop
	nop
	mfc2	v0, $31	/* v0 = LZCR */
	j	ra
	nop
	.end	gte_lzc
