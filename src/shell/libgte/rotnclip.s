/*
 * Sony libgte, assembly part (see transform.s for the data layouts, the calling convention and
 * how the GTE is used): vertex arrays and triangles/quads in one call - RotTransPersN/3N/4,
 * the RotAverage and RotNclip families, RotColorDpq, ColorMatDpq/Col. Its own object (the
 * v1.x shells link it right after transform.s, before rottrans.s; the zero words after
 * ColorMatCol are the object's padding).
 */
#include "regdef.h"
#include "version.h"
#include "gte.h"

	.set	noreorder
	.set	noat
	.text

/*
 * void RotTransPersN(SVECTOR *v0, DVECTOR *sxy, u_short *sz, u_short *flag, long n)
 * Project an array of n vertices (8 bytes each) with RTPS, n at 0x10(sp). Per vertex: store a
 * screen point to sxy[i] (4 bytes), IR0 (depth cue) to sz[i] (4 bytes) and FLAG to flag[i]
 * (4 bytes). Caution: the point stored is SXY0 (data reg 12), not SXY2 (reg 14) where RTPS puts
 * the result, so it is the vertex from two transforms earlier; this looks like a bug in the
 * original library (RotTransPers3N stores 12,13,14 correctly), reproduced here byte-exact.
 * The first cfc2 v1 is dead. The loop is do-while: n <= 0 still transforms one vertex.
 */
	.ent	RotTransPersN
	.globl	RotTransPersN
RotTransPersN:
	lw	t0, 0x10(sp)
	nop
RotTransPersN_loop:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	nop
	RTPS	/* RTPS: V0 -> SXY2, SZ3, IR0 (depth cue), MAC0 */
	addi	a0, a0, 0x8
#ifndef SHELL_JP10	/* (v1.0: not there) */
	cfc2	v1, $31	/* v1 = FLAG */
#endif
	swc2	$12, 0x0(a1)	/* SXY0 (older vertex; SXY2 would be reg 14) */
	swc2	$8, 0x0(a2)	/* IR0 (depth cue) -> sz[i] */
	cfc2	t1, $31	/* t1 = FLAG */
	addi	a1, a1, 0x4
	sw	t1, 0x0(a3)
	addi	a2, a2, 0x4
	addi	a3, a3, 0x4
	addi	t0, t0, -0x1
	bgtz	t0, RotTransPersN_loop	/* loop while --n > 0 */
	nop
	j	ra
	nop
	.end	RotTransPersN

/*
 * void RotTransPers3N(SVECTOR *v0, DVECTOR *sxy, u_short *sz, u_short *flag, long n)
 * Project n triples of vertices (24 bytes per triple) with RTPT, n at 0x10(sp): three screen
 * points (SXY0-2, 12 bytes) to sxy, IR0 to sz[i], FLAG to flag[i]. Caution: the vertex loads
 * below fill VXY0/VZ0, VXY1/VZ1 and then VXY1/VZ1 AGAIN (regs 2,3, from offsets 0x10/0x14),
 * so V2 (regs 4,5) is never loaded and V1 ends up being the third vertex. Probably a typo in
 * the original library (should be regs 4,5), reproduced byte-exact.
 */
	.ent	RotTransPers3N
	.globl	RotTransPers3N
RotTransPers3N:
	lw	t0, 0x10(sp)
	nop
RotTransPers3N_loop:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	lwc2	$2, 0x8(a0)	/* VXY1 (vx,vy) <- 0x8(a0) */
	lwc2	$3, 0xC(a0)	/* VZ1 (vz) <- 0xC(a0) */
	lwc2	$2, 0x10(a0)	/* VXY1 again (V2 = regs 4,5 never loaded) */
	lwc2	$3, 0x14(a0)	/* VZ1 again (see header) */
	nop
	RTPT	/* RTPT: V0-V2 -> SXY0-2, SZ1-3, IR0 (last vertex) */
	addi	a0, a0, 0x18
#ifndef SHELL_JP10	/* (v1.0: not there) */
	cfc2	v1, $31	/* v1 = FLAG */
#endif
	swc2	$12, 0x0(a1)	/* SXY0 -> 0x0(a1) */
	swc2	$13, 0x4(a1)	/* SXY1 -> 0x4(a1) */
	swc2	$14, 0x8(a1)	/* SXY2 -> 0x8(a1) */
	swc2	$8, 0x0(a2)	/* IR0 -> 0x0(a2) */
	cfc2	t1, $31	/* t1 = FLAG */
	addi	a1, a1, 0xC
	sw	t1, 0x0(a3)
	addi	a2, a2, 0x4
	addi	a3, a3, 0x4
	addi	t0, t0, -0x1
	bgtz	t0, RotTransPers3N_loop	/* loop while --n > 0 */
	nop
	j	ra
	nop
	.end	RotTransPers3N

/*
 * long RotTransPers4(SVECTOR *v0, SVECTOR *v1, SVECTOR *v2, SVECTOR *v3,
 *                    long *sxy0, long *sxy1, long *sxy2, long *sxy3, long *p, long *flag)
 * Four-vertex version for quads: RTPT on v0-v2, store SXY0-2 (0x10-0x18(sp)), then RTPS on v3,
 * store SXY2 to sxy3 (0x1C(sp)), IR0 to *p (0x20) and the OR of both FLAG values to *flag
 * (0x24). Returns SZ3 >> 2 of v3.
 */
	.ent	RotTransPers4
	.globl	RotTransPers4
RotTransPers4:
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
	swc2	$12, 0x0(t0)	/* SXY0 -> 0x0(t0) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$12, 0x0(t0)	/* SXY0 -> 0x0(t0) (repeat of previous insn) */
#endif
	swc2	$13, 0x0(t1)	/* SXY1 -> 0x0(t1) */
	swc2	$14, 0x0(t2)	/* SXY2 -> 0x0(t2) */
	cfc2	v1, $31	/* v1 = FLAG */
	lwc2	$0, 0x0(a3)	/* VXY0 (vx,vy) <- 0x0(a3) */
	lwc2	$1, 0x4(a3)	/* VZ0 (vz) <- 0x4(a3) */
	nop
	RTPS	/* RTPS: V0 -> SXY2, SZ3, IR0 (depth cue), MAC0 */
	lw	t0, 0x1C(sp)
	lw	t1, 0x20(sp)
	lw	t2, 0x24(sp)
	swc2	$14, 0x0(t0)	/* SXY2 -> 0x0(t0) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$14, 0x0(t0)	/* SXY2 -> 0x0(t0) (repeat of previous insn) */
#endif
	swc2	$8, 0x0(t1)	/* IR0 -> 0x0(t1) */
	cfc2	t0, $31	/* t0 = FLAG */
	mfc2	v0, $19	/* v0 = SZ3 */
	or	t0, t0, v1	/* combined FLAG of RTPT and RTPS */
	sw	t0, 0x0(t2)
	sra	v0, v0, 2	/* return SZ3 >> 2 (of v3) */
	j	ra
	nop
	.end	RotTransPers4

/*
 * long RotAverage3(SVECTOR *v0, SVECTOR *v1, SVECTOR *v2, long *sxy0, long *sxy1,
 *                  long *sxy2, long *p, long *flag)
 * RTPT then AVSZ3: stores SXY0-2 (sxy0 in a3, others 0x10/0x14(sp)), IR0 to *p (0x18) and
 * FLAG (0x1C), and returns OTZ = average of the three depths.
 */
	.ent	RotAverage3
	.globl	RotAverage3
RotAverage3:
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
	cfc2	t0, $31	/* t0 = FLAG */
	swc2	$8, 0x0(t2)	/* IR0 -> 0x0(t2) */
	sw	t0, 0x0(t3)
	AVSZ3	/* AVSZ3: OTZ = (ZSF3*(SZ1+SZ2+SZ3)) >> 12 */
	mfc2	v0, $7	/* v0 = OTZ */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	v0, $7	/* v0 = OTZ (repeat of previous insn) */
#endif
	j	ra
	nop
	.end	RotAverage3

/*
 * long RotAverage4(SVECTOR *v0, SVECTOR *v1, SVECTOR *v2, SVECTOR *v3,
 *                  long *sxy0, long *sxy1, long *sxy2, long *sxy3, long *p, long *flag)
 * RTPT on v0-v2, RTPS on v3, then AVSZ4 on SZ0-SZ3 (the four depths, now in the FIFO). Stores
 * the four screen points (0x10-0x1C(sp)), IR0 (0x20), the OR of the flags (0x24); returns OTZ.
 */
	.ent	RotAverage4
	.globl	RotAverage4
RotAverage4:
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
	swc2	$12, 0x0(t0)	/* SXY0 -> 0x0(t0) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$12, 0x0(t0)	/* SXY0 -> 0x0(t0) (repeat of previous insn) */
#endif
	swc2	$13, 0x0(t1)	/* SXY1 -> 0x0(t1) */
	swc2	$14, 0x0(t2)	/* SXY2 -> 0x0(t2) */
	cfc2	v1, $31	/* v1 = FLAG */
	lwc2	$0, 0x0(a3)	/* VXY0 (vx,vy) <- 0x0(a3) */
	lwc2	$1, 0x4(a3)	/* VZ0 (vz) <- 0x4(a3) */
	nop
	RTPS	/* RTPS: V0 -> SXY2, SZ3, IR0 (depth cue), MAC0 */
	lw	t0, 0x1C(sp)
	lw	t1, 0x20(sp)
	lw	t2, 0x24(sp)
	swc2	$14, 0x0(t0)	/* SXY2 -> 0x0(t0) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$14, 0x0(t0)	/* SXY2 -> 0x0(t0) (repeat of previous insn) */
#endif
	cfc2	t0, $31	/* t0 = FLAG */
	swc2	$8, 0x0(t1)	/* IR0 -> 0x0(t1) */
	or	t0, t0, v1	/* combined FLAG of RTPT and RTPS */
	sw	t0, 0x0(t2)
	AVSZ4	/* AVSZ4: OTZ = (ZSF4*(SZ0+SZ1+SZ2+SZ3)) >> 12 */
	mfc2	v0, $7	/* v0 = OTZ */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	v0, $7	/* v0 = OTZ (repeat of previous insn) */
#endif
	j	ra
	nop
	.end	RotAverage4

/*
 * long gte_RotTransPersNclip(SVECTOR *v0, long *flag)    (name is ours)
 * RTPS for one vertex, store FLAG to *flag, then NCLIP; returns MAC0. NCLIP uses the SXY FIFO,
 * so SXY0/SXY1 must hold the two previous vertices (this is the "fourth point" step of a
 * strip).
 */
	.ent	gte_RotTransPersNclip
	.globl	gte_RotTransPersNclip
gte_RotTransPersNclip:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	nop
	RTPS	/* RTPS: V0 -> SXY2, SZ3, IR0 (depth cue), MAC0 */
	cfc2	v0, $31	/* v0 = FLAG */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	cfc2	v0, $31	/* v0 = FLAG (repeat of previous insn) */
#endif
	nop
	sw	v0, 0x0(a1)
	NCLIP	/* NCLIP: MAC0 = signed area of SXY0,SXY1,SXY2 */
	mfc2	v0, $24	/* v0 = MAC0 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	v0, $24	/* v0 = MAC0 (repeat of previous insn) */
#endif
	j	ra
	nop
	.end	gte_RotTransPersNclip

/*
 * long gte_RotNclip3(SVECTOR *v0, SVECTOR *v1, SVECTOR *v2, long *sxy0, long *sxy1,
 *                    long *sxy2, long *p, long *otz, long *flag)    (Psy-Q RotNclip3)
 * RTPT and NCLIP. FLAG is always stored (0x20(sp)). If MAC0 > 0 (face towards the viewer) it
 * stores SXY0-2, IR0 to *p and SZ3 >> 2 to *otz (0x1C(sp)); otherwise the outputs are left
 * alone. Returns MAC0 (>0 visible).
 */
	.ent	gte_RotNclip3
	.globl	gte_RotNclip3
gte_RotNclip3:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	lwc2	$2, 0x0(a1)	/* VXY1 (vx,vy) <- 0x0(a1) */
	lwc2	$3, 0x4(a1)	/* VZ1 (vz) <- 0x4(a1) */
	lwc2	$4, 0x0(a2)	/* VXY2 (vx,vy) <- 0x0(a2) */
	lwc2	$5, 0x4(a2)	/* VZ2 (vz) <- 0x4(a2) */
	nop
	RTPT	/* RTPT: V0-V2 -> SXY0-2, SZ1-3, IR0 (last vertex) */
	lw	t0, 0x20(sp)
	cfc2	v0, $31	/* v0 = FLAG */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	cfc2	v0, $31	/* v0 = FLAG (repeat of previous insn) */
#endif
	nop
	NCLIP	/* NCLIP: MAC0 = signed area of SXY0,SXY1,SXY2 */
	sw	v0, 0x0(t0)
	nop
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	mfc2	v0, $24	/* v0 = MAC0 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	v0, $24	/* v0 = MAC0 (repeat of previous insn) */
#endif
	nop
	bgtz	v0, gte_RotNclip3_visible	/* MAC0 > 0: visible, store results */
	nop
	b	gte_RotNclip3_return
	nop
gte_RotNclip3_visible:
	swc2	$12, 0x0(a3)	/* SXY0 -> 0x0(a3) */
	swc2	$13, 0x0(t0)	/* SXY1 -> 0x0(t0) */
	swc2	$14, 0x0(t1)	/* SXY2 -> 0x0(t1) */
	swc2	$8, 0x0(t2)	/* IR0 -> 0x0(t2) */
	mfc2	t0, $19	/* t0 = SZ3 */
	lw	t1, 0x1C(sp)
	sra	t0, t0, 2	/* otz = SZ3 >> 2 */
	sw	t0, 0x0(t1)
gte_RotNclip3_return:
	j	ra
	nop
	.end	gte_RotNclip3

/*
 * long gte_RotNclip4(SVECTOR *v0, SVECTOR *v1, SVECTOR *v2, SVECTOR *v3, long *sxy0,
 *                    long *sxy1, long *sxy2, long *sxy3, long *p, long *otz, long *flag)
 * (Psy-Q RotNclip4.) RTPT + NCLIP on the first three; FLAG1 saved in v1. If MAC0 > 0: store
 * SXY0-2 (0x10-0x18(sp)), then RTPS on v3 and store sxy3 (0x1C), p (0x20), SZ3 >> 2 to otz
 * (0x24) and the OR of both flags (0x28). Returns MAC0 in the culled case, but in the visible
 * case v0 is overwritten with the combined FLAG, so the return value is unreliable.
 */
	.ent	gte_RotNclip4
	.globl	gte_RotNclip4
gte_RotNclip4:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	lwc2	$2, 0x0(a1)	/* VXY1 (vx,vy) <- 0x0(a1) */
	lwc2	$3, 0x4(a1)	/* VZ1 (vz) <- 0x4(a1) */
	lwc2	$4, 0x0(a2)	/* VXY2 (vx,vy) <- 0x0(a2) */
	lwc2	$5, 0x4(a2)	/* VZ2 (vz) <- 0x4(a2) */
	nop
	RTPT	/* RTPT: V0-V2 -> SXY0-2, SZ1-3, IR0 (last vertex) */
	lw	t0, 0x28(sp)
	cfc2	v1, $31	/* v1 = FLAG */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	cfc2	v1, $31	/* v1 = FLAG (repeat of previous insn) */
#endif
	nop
	NCLIP	/* NCLIP: MAC0 = signed area of SXY0,SXY1,SXY2 */
	sw	v1, 0x0(t0)
	nop
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	mfc2	v0, $24	/* v0 = MAC0 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	v0, $24	/* v0 = MAC0 (repeat of previous insn) */
#endif
	nop
	bgtz	v0, gte_RotNclip4_visible	/* MAC0 > 0: visible, continue with v3 */
	nop
	b	gte_RotNclip4_return
	nop
gte_RotNclip4_visible:
	swc2	$12, 0x0(t0)	/* SXY0 -> 0x0(t0) */
	swc2	$13, 0x0(t1)	/* SXY1 -> 0x0(t1) */
	swc2	$14, 0x0(t2)	/* SXY2 -> 0x0(t2) */
	lwc2	$0, 0x0(a3)	/* VXY0 (vx,vy) <- 0x0(a3) */
	lwc2	$1, 0x4(a3)	/* VZ0 (vz) <- 0x4(a3) */
	nop
	RTPS	/* RTPS: V0 -> SXY2, SZ3, IR0 (depth cue), MAC0 */
	lw	t0, 0x1C(sp)
	lw	t1, 0x20(sp)
	lw	t2, 0x24(sp)
	lw	t3, 0x28(sp)
	swc2	$14, 0x0(t0)	/* SXY2 -> 0x0(t0) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$14, 0x0(t0)	/* SXY2 -> 0x0(t0) (repeat of previous insn) */
#endif
	mfc2	t4, $19	/* t4 = SZ3 */
	swc2	$8, 0x0(t1)	/* IR0 -> 0x0(t1) */
	cfc2	v0, $31	/* v0 = FLAG */
	sra	t4, t4, 2	/* otz = SZ3 >> 2 */
	sw	t4, 0x0(t2)
	or	v0, v0, v1	/* combined FLAG (also left in v0 as return) */
	sw	v0, 0x0(t3)
gte_RotNclip4_return:
	j	ra
	nop
	.end	gte_RotNclip4

/*
 * long RotAverageNclip3(SVECTOR *v0, SVECTOR *v1, SVECTOR *v2, long *sxy0, long *sxy1,
 *                       long *sxy2, long *p, long *otz, long *flag)
 * RTPT, store FLAG (0x20(sp)), NCLIP. If MAC0 > 0 stores SXY0-2, IR0 to *p (0x18) and
 * AVSZ3's OTZ (average depth) to *otz (0x1C). Returns MAC0, positive = face visible.
 * intro.c calls this per face and then NormalColorDpq with the p stored here.
 */
	.ent	RotAverageNclip3
	.globl	RotAverageNclip3
RotAverageNclip3:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	lwc2	$2, 0x0(a1)	/* VXY1 (vx,vy) <- 0x0(a1) */
	lwc2	$3, 0x4(a1)	/* VZ1 (vz) <- 0x4(a1) */
	lwc2	$4, 0x0(a2)	/* VXY2 (vx,vy) <- 0x0(a2) */
	lwc2	$5, 0x4(a2)	/* VZ2 (vz) <- 0x4(a2) */
	nop
	RTPT	/* RTPT: V0-V2 -> SXY0-2, SZ1-3, IR0 (last vertex) */
	lw	t0, 0x20(sp)
	cfc2	t1, $31	/* t1 = FLAG */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	cfc2	t1, $31	/* t1 = FLAG (repeat of previous insn) */
#endif
	nop
	sw	t1, 0x0(t0)
	NCLIP	/* NCLIP: MAC0 = signed area of SXY0,SXY1,SXY2 */
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	mfc2	v0, $24	/* v0 = MAC0 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	v0, $24	/* v0 = MAC0 (repeat of previous insn) */
#endif
	nop
	bgtz	v0, RotAverageNclip3_visible	/* MAC0 > 0: visible */
	nop
	b	RotAverageNclip3_return
	nop
RotAverageNclip3_visible:
	swc2	$12, 0x0(a3)	/* SXY0 -> 0x0(a3) */
	swc2	$13, 0x0(t0)	/* SXY1 -> 0x0(t0) */
	swc2	$14, 0x0(t1)	/* SXY2 -> 0x0(t1) */
	swc2	$8, 0x0(t2)	/* IR0 -> 0x0(t2) */
	nop
	AVSZ3	/* AVSZ3: OTZ = (ZSF3*(SZ1+SZ2+SZ3)) >> 12 */
	lw	t1, 0x1C(sp)
	mfc2	t0, $7	/* t0 = OTZ */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t0, $7	/* t0 = OTZ (repeat of previous insn) */
#endif
	nop
	sw	t0, 0x0(t1)
RotAverageNclip3_return:
	j	ra
	nop
	.end	RotAverageNclip3

/*
 * long gte_RotAverageNclip3Cull(SVECTOR *v0, SVECTOR *v1, SVECTOR *v2, long *sxy0,
 *         long *sxy1, long *sxy2, long *p, long *nclip, long *otz, long *flag)    (name is ours)
 * Variant of RotAverageNclip3 with an extra output: stores FLAG (0x24(sp)) and the NCLIP result
 * to *nclip (0x1C). The culling sense is the opposite one: the face is drawn when MAC0 < 0
 * (bltz). Visible: stores SXY0-2, p (0x18), otz (0x20), returns 0. Culled: returns -1 and
 * stores nothing else. Check the sign test against the callers if it is ever decompiled.
 */
	.ent	gte_RotAverageNclip3Cull
	.globl	gte_RotAverageNclip3Cull
gte_RotAverageNclip3Cull:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	lwc2	$2, 0x0(a1)	/* VXY1 (vx,vy) <- 0x0(a1) */
	lwc2	$3, 0x4(a1)	/* VZ1 (vz) <- 0x4(a1) */
	lwc2	$4, 0x0(a2)	/* VXY2 (vx,vy) <- 0x0(a2) */
	lwc2	$5, 0x4(a2)	/* VZ2 (vz) <- 0x4(a2) */
	nop
	RTPT	/* RTPT: V0-V2 -> SXY0-2, SZ1-3, IR0 (last vertex) */
	lw	t0, 0x24(sp)
	cfc2	v0, $31	/* v0 = FLAG */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	cfc2	v0, $31	/* v0 = FLAG (repeat of previous insn) */
#endif
	nop
	sw	v0, 0x0(t0)
	NCLIP	/* NCLIP: MAC0 = signed area of SXY0,SXY1,SXY2 */
	mfc2	t1, $24	/* t1 = MAC0 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t1, $24	/* t1 = MAC0 (repeat of previous insn) */
#endif
	lw	t0, 0x1C(sp)
	nop
	sw	t1, 0x0(t0)
	bltz	t1, gte_RotAverageNclip3Cull_drawn	/* MAC0 < 0: drawn (opposite sense to the others) */
	nop
	li	v0, -0x1	/* culled: return -1 */
	b	gte_RotAverageNclip3Cull_return
gte_RotAverageNclip3Cull_drawn:
	swc2	$12, 0x0(a3)	/* SXY0 -> 0x0(a3) */
	lw	t0, 0x10(sp)
	nop
	swc2	$13, 0x0(t0)	/* SXY1 -> 0x0(t0) */
	lw	t0, 0x14(sp)
	nop
	swc2	$14, 0x0(t0)	/* SXY2 -> 0x0(t0) */
	lw	t0, 0x18(sp)
	nop
	swc2	$8, 0x0(t0)	/* IR0 -> 0x0(t0) */
	nop
	AVSZ3	/* AVSZ3: OTZ = (ZSF3*(SZ1+SZ2+SZ3)) >> 12 */
	mfc2	t0, $7	/* t0 = OTZ */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t0, $7	/* t0 = OTZ (repeat of previous insn) */
#endif
	lw	t1, 0x20(sp)
	nop
	sw	t0, 0x0(t1)
	li	v0, 0x0	/* drawn: return 0 */
gte_RotAverageNclip3Cull_return:
	j	ra
	nop
	.end	gte_RotAverageNclip3Cull

/*
 * long RotAverageNclip4(SVECTOR *v0, SVECTOR *v1, SVECTOR *v2, SVECTOR *v3,
 *                       long *sxy0, long *sxy1, long *sxy2, long *sxy3, long *p, long *otz,
 *                       long *flag)
 * RTPT + NCLIP; if MAC0 > 0 also RTPS on v3 and AVSZ4 (four-depth average). Stores SXY0-2
 * (0x10-0x18(sp)), sxy3 (0x1C), p (0x20), otz (0x24) and the OR of both flags (0x28, the first
 * flag is stored there early too). Returns MAC0.
 */
	.ent	RotAverageNclip4
	.globl	RotAverageNclip4
RotAverageNclip4:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	lwc2	$2, 0x0(a1)	/* VXY1 (vx,vy) <- 0x0(a1) */
	lwc2	$3, 0x4(a1)	/* VZ1 (vz) <- 0x4(a1) */
	lwc2	$4, 0x0(a2)	/* VXY2 (vx,vy) <- 0x0(a2) */
	lwc2	$5, 0x4(a2)	/* VZ2 (vz) <- 0x4(a2) */
	nop
	RTPT	/* RTPT: V0-V2 -> SXY0-2, SZ1-3, IR0 (last vertex) */
	lw	t0, 0x28(sp)
	cfc2	v1, $31	/* v1 = FLAG */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	cfc2	v1, $31	/* v1 = FLAG (repeat of previous insn) */
#endif
	nop
	sw	v1, 0x0(t0)
	NCLIP	/* NCLIP: MAC0 = signed area of SXY0,SXY1,SXY2 */
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	mfc2	v0, $24	/* v0 = MAC0 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	v0, $24	/* v0 = MAC0 (repeat of previous insn) */
#endif
	nop
	bgtz	v0, RotAverageNclip4_visible	/* MAC0 > 0: visible */
	nop
	b	RotAverageNclip4_return
	nop
RotAverageNclip4_visible:
	swc2	$12, 0x0(t0)	/* SXY0 -> 0x0(t0) */
	swc2	$13, 0x0(t1)	/* SXY1 -> 0x0(t1) */
	swc2	$14, 0x0(t2)	/* SXY2 -> 0x0(t2) */
	lwc2	$0, 0x0(a3)	/* VXY0 (vx,vy) <- 0x0(a3) */
	lwc2	$1, 0x4(a3)	/* VZ0 (vz) <- 0x4(a3) */
	nop
	RTPS	/* RTPS: V0 -> SXY2, SZ3, IR0 (depth cue), MAC0 */
	lw	t0, 0x1C(sp)
	lw	t1, 0x20(sp)
	lw	t2, 0x28(sp)
	swc2	$14, 0x0(t0)	/* SXY2 -> 0x0(t0) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$14, 0x0(t0)	/* SXY2 -> 0x0(t0) (repeat of previous insn) */
#endif
	cfc2	t3, $31	/* t3 = FLAG */
	swc2	$8, 0x0(t1)	/* IR0 -> 0x0(t1) */
	or	t3, t3, v1	/* combined FLAG of RTPT and RTPS */
	sw	t3, 0x0(t2)
	AVSZ4	/* AVSZ4: OTZ = (ZSF4*(SZ0+SZ1+SZ2+SZ3)) >> 12 */
	lw	t1, 0x24(sp)
	mfc2	t0, $7	/* t0 = OTZ */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t0, $7	/* t0 = OTZ (repeat of previous insn) */
#endif
	nop
	sw	t0, 0x0(t1)
RotAverageNclip4_return:
	j	ra
	nop
	.end	RotAverageNclip4

/*
 * long RotColorDpq(SVECTOR *v0, SVECTOR *v1, CVECTOR *v2, long *sxy, CVECTOR *rgb,
 *                  long *flag)
 * Transform one vertex and light/fog it in one go: RTPS on v0 (SXY2 -> *sxy, FLAG ->
 * 0x14(sp)), then NCDS with normal V0 = *v1, RGBC = *v2 and IR0 left over from RTPS, so the
 * depth-cue factor of the vertex is used for the fog. Result RGB2 -> *rgb (0x10(sp)). Returns
 * SZ3 >> 2. (Argument roles inferred from the code.)
 */
	.ent	RotColorDpq
	.globl	RotColorDpq
RotColorDpq:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	nop
	RTPS	/* RTPS: V0 -> SXY2, SZ3, IR0 (depth cue), MAC0 */
	lw	t0, 0x14(sp)
#ifndef SHELL_JP10	/* (v1.0: not there) */
	swc2	$14, 0x0(a3)	/* SXY2 -> 0x0(a3) */
#endif
	cfc2	v0, $31	/* v0 = FLAG */
	swc2	$14, 0x0(a3)	/* SXY2 -> 0x0(a3) */
	sw	v0, 0x0(t0)
	lwc2	$0, 0x0(a1)	/* VXY0 (vx,vy) <- 0x0(a1) */
	lwc2	$1, 0x4(a1)	/* VZ0 (vz) <- 0x4(a1) */
	lwc2	$6, 0x0(a2)	/* RGBC <- 0x0(a2) */
	nop
	NCDS	/* NCDS: NCS + depth cue toward FC by IR0 -> RGB2 */
	lw	t0, 0x10(sp)
	nop
#ifndef SHELL_JP10	/* (v1.0: not there) */
	swc2	$22, 0x0(t0)	/* RGB2 -> 0x0(t0) */
#endif
	mfc2	v0, $19	/* v0 = SZ3 */
	swc2	$22, 0x0(t0)	/* RGB2 -> 0x0(t0) */
	sra	v0, v0, 2	/* return SZ3 >> 2 */
	j	ra
	nop
	.end	RotColorDpq

/*
 * long RotColorDpq3(SVECTOR *v0, SVECTOR *v1, SVECTOR *v2, SVECTOR *n0, SVECTOR *n1,
 *         SVECTOR *n2, CVECTOR *c, DVECTOR *sxy0, DVECTOR *sxy1, DVECTOR *sxy2, CVECTOR *rgb0,
 *         CVECTOR *rgb1, CVECTOR *rgb2, long *flag)
 * RTPT on v0-v2 (screen points -> sxy0-2 at 0x1C-0x24(sp), FLAG -> 0x34), then NCDT with the
 * three normals n0 (a3), n1 (0x10), n2 (0x14), base colour *c (0x18) and IR0 from the RTPT.
 * Results RGB0-2 -> rgb0-2 (0x28-0x30). Returns SZ3 >> 2. (Roles inferred from the code.)
 */
	.ent	RotColorDpq3
	.globl	RotColorDpq3
RotColorDpq3:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	lwc2	$2, 0x0(a1)	/* VXY1 (vx,vy) <- 0x0(a1) */
	lwc2	$3, 0x4(a1)	/* VZ1 (vz) <- 0x4(a1) */
	lwc2	$4, 0x0(a2)	/* VXY2 (vx,vy) <- 0x0(a2) */
	lwc2	$5, 0x4(a2)	/* VZ2 (vz) <- 0x4(a2) */
	nop
	RTPT	/* RTPT: V0-V2 -> SXY0-2, SZ1-3, IR0 (last vertex) */
	lw	t3, 0x10(sp)
	lw	t4, 0x14(sp)
	lw	t5, 0x18(sp)
	lw	t0, 0x1C(sp)
	lw	t1, 0x20(sp)
	lw	t2, 0x24(sp)
	lw	t6, 0x34(sp)
	swc2	$12, 0x0(t0)	/* SXY0 -> 0x0(t0) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$12, 0x0(t0)	/* SXY0 -> 0x0(t0) (repeat of previous insn) */
#endif
	swc2	$13, 0x0(t1)	/* SXY1 -> 0x0(t1) */
	cfc2	v0, $31	/* v0 = FLAG */
	swc2	$14, 0x0(t2)	/* SXY2 -> 0x0(t2) */
	sw	v0, 0x0(t6)
	lwc2	$0, 0x0(a3)	/* VXY0 (vx,vy) <- 0x0(a3) */
	lwc2	$1, 0x4(a3)	/* VZ0 (vz) <- 0x4(a3) */
	lwc2	$2, 0x0(t3)	/* VXY1 (vx,vy) <- 0x0(t3) */
	lwc2	$3, 0x4(t3)	/* VZ1 (vz) <- 0x4(t3) */
	lwc2	$4, 0x0(t4)	/* VXY2 (vx,vy) <- 0x0(t4) */
	lwc2	$5, 0x4(t4)	/* VZ2 (vz) <- 0x4(t4) */
	lwc2	$6, 0x0(t5)	/* RGBC <- 0x0(t5) */
	nop
	NCDT	/* NCDT: NCDS for V0-V2 -> RGB0-2 */
	lw	t0, 0x28(sp)
	lw	t1, 0x2C(sp)
	lw	t2, 0x30(sp)
	swc2	$20, 0x0(t0)	/* RGB0 -> 0x0(t0) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$20, 0x0(t0)	/* RGB0 -> 0x0(t0) (repeat of previous insn) */
#endif
	swc2	$21, 0x0(t1)	/* RGB1 -> 0x0(t1) */
	mfc2	v0, $19	/* v0 = SZ3 */
	swc2	$22, 0x0(t2)	/* RGB2 -> 0x0(t2) */
	sra	v0, v0, 2	/* return SZ3 >> 2 */
	j	ra
	nop
	.end	RotColorDpq3

/*
 * long RotAverageNclipColorDpq3(SVECTOR *v0, SVECTOR *v1, SVECTOR *v2, SVECTOR *n0,
 *         SVECTOR *n1, SVECTOR *n2, CVECTOR *c, DVECTOR *sxy0, DVECTOR *sxy1, DVECTOR *sxy2,
 *         CVECTOR *rgb0, CVECTOR *rgb1, CVECTOR *rgb2, long *otz, long *flag)
 * Whole polygon pipeline for a lit, fogged triangle: RTPT, store FLAG (0x38(sp)), NCLIP; when
 * MAC0 > 0: NCDT on normals n0 (a3), n1 (0x10), n2 (0x14) with base colour *c (0x18), then store
 * SXY0-2 (0x1C-0x24), RGB0-2 (0x28-0x30) and AVSZ3's OTZ to *otz (0x34). Returns MAC0.
 */
	.ent	RotAverageNclipColorDpq3
	.globl	RotAverageNclipColorDpq3
RotAverageNclipColorDpq3:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	lwc2	$2, 0x0(a1)	/* VXY1 (vx,vy) <- 0x0(a1) */
	lwc2	$3, 0x4(a1)	/* VZ1 (vz) <- 0x4(a1) */
	lwc2	$4, 0x0(a2)	/* VXY2 (vx,vy) <- 0x0(a2) */
	lwc2	$5, 0x4(a2)	/* VZ2 (vz) <- 0x4(a2) */
	nop
	RTPT	/* RTPT: V0-V2 -> SXY0-2, SZ1-3, IR0 (last vertex) */
	lw	t0, 0x38(sp)
	cfc2	t1, $31	/* t1 = FLAG */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	cfc2	t1, $31	/* t1 = FLAG (repeat of previous insn) */
#endif
	nop
	sw	t1, 0x0(t0)
	NCLIP	/* NCLIP: MAC0 = signed area of SXY0,SXY1,SXY2 */
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	mfc2	v0, $24	/* v0 = MAC0 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	v0, $24	/* v0 = MAC0 (repeat of previous insn) */
#endif
	nop
	bgtz	v0, RotAverageNclipColorDpq3_visible	/* MAC0 > 0: visible */
	nop
	b	RotAverageNclipColorDpq3_return
RotAverageNclipColorDpq3_visible:
	lwc2	$0, 0x0(a3)	/* VXY0 (vx,vy) <- 0x0(a3) */
	lwc2	$1, 0x4(a3)	/* VZ0 (vz) <- 0x4(a3) */
	lwc2	$2, 0x0(t0)	/* VXY1 (vx,vy) <- 0x0(t0) */
	lwc2	$3, 0x4(t0)	/* VZ1 (vz) <- 0x4(t0) */
	lwc2	$4, 0x0(t1)	/* VXY2 (vx,vy) <- 0x0(t1) */
	lwc2	$5, 0x4(t1)	/* VZ2 (vz) <- 0x4(t1) */
	lwc2	$6, 0x0(t2)	/* RGBC <- 0x0(t2) */
	nop
	NCDT	/* NCDT: NCDS for V0-V2 -> RGB0-2 */
	lw	t0, 0x1C(sp)
	lw	t1, 0x20(sp)
	lw	t2, 0x24(sp)
	lw	t3, 0x28(sp)
	lw	t4, 0x2C(sp)
	lw	t5, 0x30(sp)
	swc2	$12, 0x0(t0)	/* SXY0 -> 0x0(t0) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$12, 0x0(t0)	/* SXY0 -> 0x0(t0) (repeat of previous insn) */
#endif
	swc2	$13, 0x0(t1)	/* SXY1 -> 0x0(t1) */
	swc2	$14, 0x0(t2)	/* SXY2 -> 0x0(t2) */
	swc2	$20, 0x0(t3)	/* RGB0 -> 0x0(t3) */
	swc2	$21, 0x0(t4)	/* RGB1 -> 0x0(t4) */
	swc2	$22, 0x0(t5)	/* RGB2 -> 0x0(t5) */
	nop
	AVSZ3	/* AVSZ3: OTZ = (ZSF3*(SZ1+SZ2+SZ3)) >> 12 */
	lw	t1, 0x34(sp)
	mfc2	t0, $7	/* t0 = OTZ */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t0, $7	/* t0 = OTZ (repeat of previous insn) */
#endif
	nop
	sw	t0, 0x0(t1)
RotAverageNclipColorDpq3_return:
	j	ra
	nop
	.end	RotAverageNclipColorDpq3

/*
 * long RotAverageNclipColorCol3(SVECTOR *v0, SVECTOR *v1, SVECTOR *v2, SVECTOR *n0,
 *         SVECTOR *n1, SVECTOR *n2, CVECTOR *c, DVECTOR *sxy0, DVECTOR *sxy1, DVECTOR *sxy2,
 *         CVECTOR *rgb0, CVECTOR *rgb1, CVECTOR *rgb2, long *otz, long *flag)
 * RotAverageNclipColorDpq3 with NCCT (lighting without depth cue).
 */
	.ent	RotAverageNclipColorCol3
	.globl	RotAverageNclipColorCol3
RotAverageNclipColorCol3:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	lwc2	$2, 0x0(a1)	/* VXY1 (vx,vy) <- 0x0(a1) */
	lwc2	$3, 0x4(a1)	/* VZ1 (vz) <- 0x4(a1) */
	lwc2	$4, 0x0(a2)	/* VXY2 (vx,vy) <- 0x0(a2) */
	lwc2	$5, 0x4(a2)	/* VZ2 (vz) <- 0x4(a2) */
	nop
	RTPT	/* RTPT: V0-V2 -> SXY0-2, SZ1-3, IR0 (last vertex) */
	lw	t0, 0x38(sp)
	cfc2	t1, $31	/* t1 = FLAG */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	cfc2	t1, $31	/* t1 = FLAG (repeat of previous insn) */
#endif
	nop
	sw	t1, 0x0(t0)
	NCLIP	/* NCLIP: MAC0 = signed area of SXY0,SXY1,SXY2 */
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	mfc2	v0, $24	/* v0 = MAC0 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	v0, $24	/* v0 = MAC0 (repeat of previous insn) */
#endif
	nop
	bgtz	v0, RotAverageNclipColorCol3_visible	/* MAC0 > 0: visible */
	nop
	b	RotAverageNclipColorCol3_return
RotAverageNclipColorCol3_visible:
	lwc2	$0, 0x0(a3)	/* VXY0 (vx,vy) <- 0x0(a3) */
	lwc2	$1, 0x4(a3)	/* VZ0 (vz) <- 0x4(a3) */
	lwc2	$2, 0x0(t0)	/* VXY1 (vx,vy) <- 0x0(t0) */
	lwc2	$3, 0x4(t0)	/* VZ1 (vz) <- 0x4(t0) */
	lwc2	$4, 0x0(t1)	/* VXY2 (vx,vy) <- 0x0(t1) */
	lwc2	$5, 0x4(t1)	/* VZ2 (vz) <- 0x4(t1) */
	lwc2	$6, 0x0(t2)	/* RGBC <- 0x0(t2) */
	nop
	NCCT	/* NCCT: NCCS for V0-V2 -> RGB0-2 */
	lw	t0, 0x1C(sp)
	lw	t1, 0x20(sp)
	lw	t2, 0x24(sp)
	lw	t3, 0x28(sp)
	lw	t4, 0x2C(sp)
	lw	t5, 0x30(sp)
	swc2	$12, 0x0(t0)	/* SXY0 -> 0x0(t0) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$12, 0x0(t0)	/* SXY0 -> 0x0(t0) (repeat of previous insn) */
#endif
	swc2	$13, 0x0(t1)	/* SXY1 -> 0x0(t1) */
	swc2	$14, 0x0(t2)	/* SXY2 -> 0x0(t2) */
	swc2	$20, 0x0(t3)	/* RGB0 -> 0x0(t3) */
	swc2	$21, 0x0(t4)	/* RGB1 -> 0x0(t4) */
	swc2	$22, 0x0(t5)	/* RGB2 -> 0x0(t5) */
	nop
	AVSZ3	/* AVSZ3: OTZ = (ZSF3*(SZ1+SZ2+SZ3)) >> 12 */
	lw	t1, 0x34(sp)
	mfc2	t0, $7	/* t0 = OTZ */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t0, $7	/* t0 = OTZ (repeat of previous insn) */
#endif
	nop
	sw	t0, 0x0(t1)
RotAverageNclipColorCol3_return:
	j	ra
	nop
	.end	RotAverageNclipColorCol3

/*
 * long RotColorMatDpq(SVECTOR *v0, SVECTOR *v1, CVECTOR *v2, long *sxy, CVECTOR *rgb,
 *                     long n, long *flag)
 * Transform + glossy lighting: RTPS on v0 (SXY2 -> *sxy, FLAG -> 0x18(sp)); MVMVA(sf=1, LLM,
 * V0 = *v1, none, lm=1) computes the light intensities of normal v1; SQR(sf=1) is then run
 * n (0x14(sp)) times, squaring the intensities repeatedly (a cheap specular/gloss exponent;
 * the loop is do-while, so at least once); RGBC = *v2, CDP combines colour and depth cue with the
 * IR0 from RTPS. RGB2 -> *rgb (0x10). Returns SZ3 >> 2. (Roles inferred.)
 */
	.ent	RotColorMatDpq
	.globl	RotColorMatDpq
RotColorMatDpq:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	nop
	RTPS	/* RTPS: V0 -> SXY2, SZ3, IR0 (depth cue), MAC0 */
	lw	t0, 0x18(sp)
	cfc2	v0, $31	/* v0 = FLAG */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	cfc2	v0, $31	/* v0 = FLAG (repeat of previous insn) */
#endif
	nop
	sw	v0, 0x0(t0)
	lwc2	$0, 0x0(a1)	/* VXY0 (vx,vy) <- 0x0(a1) */
	lwc2	$1, 0x4(a1)	/* VZ0 (vz) <- 0x4(a1) */
	nop
	MVMVA(1, 1, 0, 3, 1)	/* MVMVA: LLM*V0 -> MAC1-3, IR1-3 >>12, IR >= 0 */
	lw	t0, 0x14(sp)
RotColorMatDpq_loop:
	SQR(1)	/* SQR: IR1-3 = IR1-3 squared (>>12) */
	addi	t0, t0, -0x1
	bgtz	t0, RotColorMatDpq_loop	/* do-while: SQR n times (at least once) */
	nop
	lwc2	$6, 0x0(a2)	/* RGBC <- 0x0(a2) */
	nop
	CDP	/* CDP: colour (RGBC*IR, BK, LCM) with depth cue (IR0) -> RGB2 */
	lw	t0, 0x10(sp)
	swc2	$14, 0x0(a3)	/* SXY2 -> 0x0(a3) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$14, 0x0(a3)	/* SXY2 -> 0x0(a3) (repeat of previous insn) */
#endif
	mfc2	v0, $19	/* v0 = SZ3 */
	swc2	$22, 0x0(t0)	/* RGB2 -> 0x0(t0) */
	sra	v0, v0, 2	/* return SZ3 >> 2 */
	j	ra
	nop
	.end	RotColorMatDpq

/*
 * void ColorMatDpq(SVECTOR *v0, CVECTOR *v1, long p, CVECTOR *v2, long n)
 * Like RotColorMatDpq without the transform: MVMVA(LLM * V0 = *v0), SQR n times (n at
 * 0x10(sp), at least once), RGBC = *v1, IR0 = p, CDP, RGB2 -> *v2. (Roles inferred.)
 */
	.ent	ColorMatDpq
	.globl	ColorMatDpq
ColorMatDpq:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	nop
	MVMVA(1, 1, 0, 3, 1)	/* MVMVA: LLM*V0 -> MAC1-3, IR1-3 >>12, IR >= 0 */
	lw	t0, 0x10(sp)
ColorMatDpq_loop:
	SQR(1)	/* SQR: IR1-3 = IR1-3 squared (>>12) */
	addi	t0, t0, -0x1
	bgtz	t0, ColorMatDpq_loop	/* do-while: SQR n times (at least once) */
	nop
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
	.end	ColorMatDpq

/*
 * void ColorMatCol(SVECTOR *v0, CVECTOR *v1, CVECTOR *v2, long n)
 * MVMVA(LLM * V0 = *v0), SQR n times (n in a3, at least once), RGBC = *v1, CC (no depth cue),
 * RGB2 -> *v2. Trailing nops are padding. (Roles inferred.)
 */
	.ent	ColorMatCol
	.globl	ColorMatCol
ColorMatCol:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	nop
	MVMVA(1, 1, 0, 3, 1)	/* MVMVA: LLM*V0 -> MAC1-3, IR1-3 >>12, IR >= 0 */
	move	t0, a3
ColorMatCol_loop:
	SQR(1)	/* SQR: IR1-3 = IR1-3 squared (>>12) */
	addi	t0, t0, -0x1
	bgtz	t0, ColorMatCol_loop	/* do-while: SQR n times (at least once) */
	nop
	lwc2	$6, 0x0(a1)	/* RGBC <- 0x0(a1) */
	nop
	CC	/* CC: BK + LCM*IR, times RGBC -> RGB2 */
	swc2	$22, 0x0(a2)	/* RGB2 -> 0x0(a2) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$22, 0x0(a2)	/* RGB2 -> 0x0(a2) (repeat of previous insn) */
#endif
	j	ra
	nop
	nop
#ifndef SHELL_JP10	/* (padding to the next object) */
	nop
	nop
#endif
	.end	ColorMatCol
