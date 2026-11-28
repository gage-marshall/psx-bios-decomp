/*
 * Sony libgte, assembly part: matrix algebra (the composition, multiplication, scaling, load/store
 * and push/pop of matrices) built on the GTE (cop2). The one-vertex transformation and lighting
 * routines are rottrans.s, the vertex-array / triangle ones rotnclip.s (separate objects: the v1.x
 * shells link them in the other order); the notes below hold for all three. Prototypes below are the Psy-Q ones where the function is a
 * documented libgte routine; names marked "ours" are descriptive names for routines that are not
 * in the documented API. The register wrappers (SetGeomScreen etc.) are in regs.s, the C part
 * (RotMatrix, rsin/rcos, SetFogFar, orthonormalise) in regmat.c.
 *
 * Data layouts. MATRIX = short m[3][3] (row major, 18 bytes, 2 bytes padding) followed by
 * long t[3] at +0x14: 32 bytes, which is exactly the 8 control registers R11R12 R13R21 R22R23
 * R31R32 R33 TRX TRY TRZ (control 0-7), so a MATRIX can be moved to/from the GTE as 8 words.
 * The light matrix LLM (control 8-12) and colour matrix LCM (16-20) use the same word layout,
 * followed by BK (13-15) and FC (21-23) in the "translation" slots. SVECTOR = short vx,vy,vz,pad
 * (8 bytes: vx,vy -> VXYn, vz,pad -> VZn). VECTOR = long vx,vy,vz,pad. CVECTOR = r,g,b,code
 * bytes (one word). DVECTOR = short x,y (one word, same layout as an SXY register). Fixed
 * point: 0x1000 = 1.0. Angles (RotMatrix etc.) use 4096 = 360 degrees.
 *
 * Calling convention: MIPS o32. The first four arguments are in a0-a3, the rest at 0x10(sp),
 * 0x14(sp), ...; the result is in v0. All functions are leaf code (except PushMatrix/PopMatrix,
 * which call the printf hook on error) using only temporaries t0-t8, v0, v1, $at and the
 * argument registers.
 *
 * How the GTE is used:
 *   - Perspective: RTPS/RTPT transform and project V0 / V0-V2 by RT and TR, giving screen XY
 *     in SXY2 (and SXY0-1 for RTPT), depth in SZ3 (SZ1-3), the depth-cue factor in IR0, and
 *     flags. Return values "SZ3 >> 2" are the OTZ-style depth for a 1024-entry ordering table.
 *   - Backface culling: NCLIP gives the signed area of SXY0,SXY1,SXY2 in MAC0.
 *   - Matrix product: the GTE only multiplies RT by a vector, so a 3x3 product is done one
 *     column of the right matrix at a time (V0 = column, MVMVA, IR1-IR3 = result column),
 *     after clearing TR. This also means that every MulMatrix / ApplyMatrix style routine
 *     leaves RT = left matrix and TR = 0 in the GTE.
 *   - Lighting: LLM (light directions) and LCM (light colours) with BK/FC, via NCS/NCDS/...
 *     or MVMVA with mx = 1 (LLM) / 2 (LCM).
 *   - MVMVA(sf, mx, v, cv, lm): sf = 1 shifts results >> 12, mx 0/1/2 = RT/LLM/LCM,
 *     v 0-2 = V0-V2, 3 = IR, cv 0/1/2/3 = TR/BK/FC/none, lm = 1 clamps IR to 0 and above.
 *   - Many sequences issue the first cop2 read after a GTE command twice (two identical
 *     swc2/mfc2/cfc2 lines in a row, or an extra mtc2/ctc2); this is harmless filler, probably
 *     to cover the GTE result latency, and is marked "repeat of previous insn" below.
 *     The older library in the v1.0J shell has none of them (SHELL_JP10) except the doubled
 *     TRX clears of MulMatrix, MulMatrix2 and MulRotMatrix, and links regs.s and regmat.c
 *     between rottrans.s and rotnclip.s.
 *
 * Users in the shell: intro.c's 3D logo uses ScaleMatrix, TransMatrix, SetRotMatrix,
 * SetTransMatrix, SetLightMatrix, SetColorMatrix, RotAverageNclip3 and NormalColorDpq (each
 * face: transform three vertices, cull, light the face and depth-cue it by the IR0 that
 * RotAverageNclip3 returns through p); regmat.c's gte_matrix_orthonormalize uses
 * OuterProduct12. Most of the other routines have no caller in the decompiled shell C.
 */
#include "regdef.h"
#include "version.h"

/*
 * Split %hi/%lo pairs are spelled out as words (the assembler has no %lo): their low halves are
 * this shell's data addresses (the US v2.1/v2.2 shell's data sits 0x40 lower, SCPH-5903's 0x110
 * higher, the US v2.0 shell's 0x690 lower).
 */
#define LUI_A0_GTE_ERROR_MSG	0x3C048008
#define LUI_T7_MATRIX_STACK	0x3C0F8008
#ifdef SHELL_US21
#define ADDIU_A0_PUSH_ERROR_MSG	0x24849160
#define ADDIU_T7_MATRIX_STACK	0x25EF8EE0
#define ADDIU_A0_POP_ERROR_MSG	0x24849191
#elif defined(SHELL_EU21)	/* (the European v2.1/v2.2 shell: 0x80076B40...) */
#undef LUI_A0_GTE_ERROR_MSG
#undef LUI_T7_MATRIX_STACK
#define LUI_A0_GTE_ERROR_MSG	0x3C048007
#define LUI_T7_MATRIX_STACK	0x3C0F8007
#define ADDIU_A0_PUSH_ERROR_MSG	0x24846B40
#define ADDIU_T7_MATRIX_STACK	0x25EF68C0
#define ADDIU_A0_POP_ERROR_MSG	0x24846B71
#elif defined(SHELL_EU30)	/* (European v3.0: 0x80076CF0...) */
#undef LUI_A0_GTE_ERROR_MSG
#undef LUI_T7_MATRIX_STACK
#define LUI_A0_GTE_ERROR_MSG	0x3C048007
#define LUI_T7_MATRIX_STACK	0x3C0F8007
#define ADDIU_A0_PUSH_ERROR_MSG	0x24846CF0
#define ADDIU_T7_MATRIX_STACK	0x25EF6A70
#define ADDIU_A0_POP_ERROR_MSG	0x24846D21
#elif defined(SHELL_EU20)	/* (European v2.0: 0x80076810...) */
#undef LUI_A0_GTE_ERROR_MSG
#undef LUI_T7_MATRIX_STACK
#define LUI_A0_GTE_ERROR_MSG	0x3C048007
#define LUI_T7_MATRIX_STACK	0x3C0F8007
#define ADDIU_A0_PUSH_ERROR_MSG	0x24846810
#define ADDIU_T7_MATRIX_STACK	0x25EF6590
#define ADDIU_A0_POP_ERROR_MSG	0x24846841
#elif defined(SHELL_VCD22)	/* (0x110 higher) */
#define ADDIU_A0_PUSH_ERROR_MSG	0x248492B0
#define ADDIU_T7_MATRIX_STACK	0x25EF9030
#define ADDIU_A0_POP_ERROR_MSG	0x248492E1
#elif defined(SHELL_US20)	/* (0x690 lower) */
#define ADDIU_A0_PUSH_ERROR_MSG	0x24848B10
#define ADDIU_T7_MATRIX_STACK	0x25EF8890
#define ADDIU_A0_POP_ERROR_MSG	0x24848B41
#elif defined(SHELL_JP21) || defined(SHELL_DTLH1100)
#define ADDIU_A0_PUSH_ERROR_MSG	0x2484BF70	/* (the Japanese v2.1/v2.2 shell's data: 0x2DD0 higher) */
#define ADDIU_T7_MATRIX_STACK	0x25EFBCF0
#define ADDIU_A0_POP_ERROR_MSG	0x2484BFA1
#elif defined(SHELL_JP30)
#define ADDIU_A0_PUSH_ERROR_MSG	0x2484BF40	/* (the Japanese v3.0 shell's: 0x2DA0 higher) */
#define ADDIU_T7_MATRIX_STACK	0x25EFBCC0
#define ADDIU_A0_POP_ERROR_MSG	0x2484BF71
#elif defined(SHELL_V40)	/* (v4.0J: 0x8008B120; the atan table before it) */
#undef LUI_A0_GTE_ERROR_MSG
#undef LUI_T7_MATRIX_STACK
#define LUI_A0_GTE_ERROR_MSG	0x3C048009
#define LUI_T7_MATRIX_STACK	0x3C0F8009
#define ADDIU_A0_PUSH_ERROR_MSG	0x2484B120
#define ADDIU_T7_MATRIX_STACK	0x25EFAEA0
#define ADDIU_A0_POP_ERROR_MSG	0x2484B151
#elif defined(SHELL_V43)	/* (v4.3: 0x8008FCE0) */
#undef LUI_A0_GTE_ERROR_MSG
#undef LUI_T7_MATRIX_STACK
#define LUI_A0_GTE_ERROR_MSG	0x3C048009
#define LUI_T7_MATRIX_STACK	0x3C0F8009
#define ADDIU_A0_PUSH_ERROR_MSG	0x2484FCE0
#define ADDIU_T7_MATRIX_STACK	0x25EFFA60
#define ADDIU_A0_POP_ERROR_MSG	0x2484FD11
#elif defined(SHELL_V44)	/* (v4.4: 0x8008FD00) */
#undef LUI_A0_GTE_ERROR_MSG
#undef LUI_T7_MATRIX_STACK
#define LUI_A0_GTE_ERROR_MSG	0x3C048009
#define LUI_T7_MATRIX_STACK	0x3C0F8009
#define ADDIU_A0_PUSH_ERROR_MSG	0x2484FD00
#define ADDIU_T7_MATRIX_STACK	0x25EFFA80
#define ADDIU_A0_POP_ERROR_MSG	0x2484FD31
#elif defined(SHELL_V45)	/* (v4.5: 0x8008FD10) */
#undef LUI_A0_GTE_ERROR_MSG
#undef LUI_T7_MATRIX_STACK
#define LUI_A0_GTE_ERROR_MSG	0x3C048009
#define LUI_T7_MATRIX_STACK	0x3C0F8009
#define ADDIU_A0_PUSH_ERROR_MSG	0x2484FD10
#define ADDIU_T7_MATRIX_STACK	0x25EFFA90
#define ADDIU_A0_POP_ERROR_MSG	0x2484FD41
#elif defined(SHELL_V41)	/* (v4.1: 0x8008A0C0; the atan table before it) */
#undef LUI_A0_GTE_ERROR_MSG
#undef LUI_T7_MATRIX_STACK
#define LUI_A0_GTE_ERROR_MSG	0x3C048009
#define LUI_T7_MATRIX_STACK	0x3C0F8009
#define ADDIU_A0_PUSH_ERROR_MSG	0x2484A0C0
#define ADDIU_T7_MATRIX_STACK	0x25EF9E40
#define ADDIU_A0_POP_ERROR_MSG	0x2484A0F1
#elif defined(SHELL_JP10)	/* (Japanese v1.0: 0x8007B870) */
#define ADDIU_A0_PUSH_ERROR_MSG	0x2484B870
#define ADDIU_T7_MATRIX_STACK	0x25EFB5F0
#define ADDIU_A0_POP_ERROR_MSG	0x2484B8A1
#elif defined(SHELL_JP11)	/* (Japanese v1.1: 0x8007AD70) */
#define ADDIU_A0_PUSH_ERROR_MSG	0x2484AD70
#define ADDIU_T7_MATRIX_STACK	0x25EFAAF0
#define ADDIU_A0_POP_ERROR_MSG	0x2484ADA1
#else
#define ADDIU_A0_PUSH_ERROR_MSG	0x248491A0
#define ADDIU_T7_MATRIX_STACK	0x25EF8F20
#define ADDIU_A0_POP_ERROR_MSG	0x248491D1
#endif
#include "gte.h"

	.set	noreorder
	.set	noat
	.text

/*
 * MATRIX *CompMatrix(MATRIX *m0, MATRIX *m1, MATRIX *m2)
 * Compose two coordinate transforms: m2.m = m0.m * m1.m and m2.t = m0.m * m1.t + m0.t (apply m1
 * first, then m0). m0's rotation goes into RT, TR is cleared, then MVMVA(sf=1) multiplies RT by
 * each column of m1 in turn (V0 = column, results = columns of m2). A fourth MVMVA turns the
 * translation m1.t into m0.m * m1.t (only the low 16 bits of each component of m1.t are used:
 * V0 is 16-bit), and the integer code adds m0.t. The 16-bit pieces are loaded with lhu/lw/mask
 * to build VXY0 (x low, y high) and VZ0. Returns m2.
 */
	.ent	CompMatrix
	.globl	CompMatrix
CompMatrix:
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0x8(a0)
	lw	t3, 0xC(a0)
	lw	t4, 0x10(a0)
	ctc2	t0, $0	/* R11R12 = t0 */
	ctc2	t1, $1	/* R13R21 = t1 */
	ctc2	t2, $2	/* R22R23 = t2 */
	ctc2	t3, $3	/* R31R32 = t3 */
	ctc2	t4, $4	/* R33 = t4 */
	/* clear TR so MVMVA is a pure rotation */
	ctc2	zero, $5	/* TRX = zero */
	ctc2	zero, $6	/* TRY = zero */
	ctc2	zero, $7	/* TRZ = zero */
	lhu	t0, 0x0(a1)
	lw	t1, 0x4(a1)
	lw	t2, 0xC(a1)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	/* V0 = column 0 of the right matrix: (m10:m00, m20) packed from halfwords */
	mtc2	t0, $0	/* VXY0 = t0 */
	mtc2	t2, $1	/* VZ0 = t2 */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: IR1-3 = RT * V0 >> 12 (result column 0) */
	lhu	t0, 0x2(a1)
	lw	t1, 0x8(a1)
	lh	t2, 0xE(a1)
	sll	t1, t1, 16
	or	t0, t0, t1
	mfc2	t3, $9	/* t3 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t3, $9	/* t3 = IR1 (repeat of previous insn) */
#endif
	mfc2	t4, $10	/* t4 = IR2 */
	mfc2	t5, $11	/* t5 = IR3 */
	/* V0 = column 1 of the right matrix: (m11:m01, m21) */
	mtc2	t0, $0	/* VXY0 = t0 */
	mtc2	t2, $1	/* VZ0 = t2 */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: IR1-3 = RT * V0 >> 12 (result column 1) */
	lhu	t0, 0x4(a1)
	lw	t1, 0x8(a1)
	lw	t2, 0x10(a1)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	mfc2	t6, $9	/* t6 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t6, $9	/* t6 = IR1 (repeat of previous insn) */
#endif
	mfc2	t7, $10	/* t7 = IR2 */
	mfc2	t8, $11	/* t8 = IR3 */
	/* V0 = column 2 of the right matrix: (m12:m02, m22) */
	mtc2	t0, $0	/* VXY0 = t0 */
	mtc2	t2, $1	/* VZ0 = t2 */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: IR1-3 = RT * V0 >> 12 (result column 2) */
	andi	t3, t3, 0xFFFF
	sll	t6, t6, 16
	or	t6, t6, t3
	sw	t6, 0x0(a2)
	andi	t5, t5, 0xFFFF
	sll	t8, t8, 16
	or	t8, t8, t5
	sw	t8, 0xC(a2)
	mfc2	t0, $9	/* t0 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
#endif
	mfc2	t1, $10	/* t1 = IR2 */
	swc2	$11, 0x10(a2)	/* IR3 -> 0x10(a2) */
	ctc2	zero, $5	/* TRX = zero */
	ctc2	zero, $6	/* TRY = zero */
	ctc2	zero, $7	/* TRZ = zero */
	lhu	t5, 0x14(a1)
	lw	t6, 0x18(a1)
	lw	t2, 0x1C(a1)
	sll	t6, t6, 16
	or	t5, t5, t6
	mtc2	t5, $0	/* VXY0 = t5 */
	mtc2	t2, $1	/* VZ0 = t2 */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: IR1-3 = RT * V0 >> 12 (m0.m * m1.t) */
	sll	t4, t4, 16
	andi	t0, t0, 0xFFFF
	or	t0, t0, t4
	sw	t0, 0x4(a2)
	andi	t7, t7, 0xFFFF
	sll	t1, t1, 16
	or	t1, t1, t7
	sw	t1, 0x8(a2)
	mfc2	t0, $9	/* t0 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
#endif
	mfc2	t1, $10	/* t1 = IR2 */
	mfc2	t2, $11	/* t2 = IR3 */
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

/*
 * MATRIX *MulMatrix0(MATRIX *m0, MATRIX *m1, MATRIX *m2)
 * m2.m = m0.m * m1.m (3x3 rotation product only; m2.t is not written). RT = m0 (R11R12..R33),
 * TR cleared, then one MVMVA per column of m1 (see the file header). Result columns are packed
 * back into the shorts of m2. Returns m2. Leaves RT = m0 and TR = 0 in the GTE.
 */
	.ent	MulMatrix0
	.globl	MulMatrix0
MulMatrix0:
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0x8(a0)
	lw	t3, 0xC(a0)
	lw	t4, 0x10(a0)
	ctc2	t0, $0	/* R11R12 = t0 */
	ctc2	t1, $1	/* R13R21 = t1 */
	ctc2	t2, $2	/* R22R23 = t2 */
	ctc2	t3, $3	/* R31R32 = t3 */
	ctc2	t4, $4	/* R33 = t4 */
	/* clear TR so MVMVA is a pure rotation */
	ctc2	zero, $5	/* TRX = zero */
	ctc2	zero, $6	/* TRY = zero */
	ctc2	zero, $7	/* TRZ = zero */
	lhu	t0, 0x0(a1)
	lw	t1, 0x4(a1)
	lw	t2, 0xC(a1)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	/* V0 = column 0 of the right matrix: (m10:m00, m20) packed from halfwords */
	mtc2	t0, $0	/* VXY0 = t0 */
	mtc2	t2, $1	/* VZ0 = t2 */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: IR1-3 = RT * V0 >> 12 (result column 0) */
	lhu	t0, 0x2(a1)
	lw	t1, 0x8(a1)
	lh	t2, 0xE(a1)
	sll	t1, t1, 16
	or	t0, t0, t1
	mfc2	t3, $9	/* t3 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t3, $9	/* t3 = IR1 (repeat of previous insn) */
#endif
	mfc2	t4, $10	/* t4 = IR2 */
	mfc2	t5, $11	/* t5 = IR3 */
	/* V0 = column 1 of the right matrix: (m11:m01, m21) */
	mtc2	t0, $0	/* VXY0 = t0 */
	mtc2	t2, $1	/* VZ0 = t2 */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: IR1-3 = RT * V0 >> 12 (result column 1) */
	lhu	t0, 0x4(a1)
	lw	t1, 0x8(a1)
	lw	t2, 0x10(a1)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	mfc2	t6, $9	/* t6 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t6, $9	/* t6 = IR1 (repeat of previous insn) */
#endif
	mfc2	t7, $10	/* t7 = IR2 */
	mfc2	t8, $11	/* t8 = IR3 */
	/* V0 = column 2 of the right matrix: (m12:m02, m22) */
	mtc2	t0, $0	/* VXY0 = t0 */
	mtc2	t2, $1	/* VZ0 = t2 */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: IR1-3 = RT * V0 >> 12 (result column 2) */
	andi	t3, t3, 0xFFFF
	sll	t6, t6, 16
	or	t6, t6, t3
	sw	t6, 0x0(a2)
	andi	t5, t5, 0xFFFF
	sll	t8, t8, 16
	or	t8, t8, t5
	sw	t8, 0xC(a2)
	mfc2	t0, $9	/* t0 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
#endif
	mfc2	t1, $10	/* t1 = IR2 */
	andi	t0, t0, 0xFFFF
	sll	t4, t4, 16
	or	t0, t0, t4
	sw	t0, 0x4(a2)
	andi	t7, t7, 0xFFFF
	sll	t1, t1, 16
	or	t1, t1, t7
	sw	t1, 0x8(a2)
	swc2	$11, 0x10(a2)	/* IR3 -> 0x10(a2) */
	move	v0, a2
	j	ra
	nop
	.end	MulMatrix0

/*
 * MATRIX *MulRotMatrix0(MATRIX *m0, MATRIX *m1)
 * m1.m = RT * m0.m, i.e. the matrix currently in the GTE multiplied by m0 (RT is not loaded
 * here). TR is cleared, so call SetTransMatrix afterwards if a translation is needed. Returns m1.
 */
	.ent	MulRotMatrix0
	.globl	MulRotMatrix0
MulRotMatrix0:
	/* clear TR so MVMVA is a pure rotation */
	ctc2	zero, $5	/* TRX = zero */
	ctc2	zero, $6	/* TRY = zero */
	ctc2	zero, $7	/* TRZ = zero */
	lhu	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0xC(a0)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	/* V0 = column 0 of the right matrix: (m10:m00, m20) packed from halfwords */
	mtc2	t0, $0	/* VXY0 = t0 */
	mtc2	t2, $1	/* VZ0 = t2 */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: IR1-3 = RT * V0 >> 12 (result column 0) */
	lhu	t0, 0x2(a0)
	lw	t1, 0x8(a0)
	lh	t2, 0xE(a0)
	sll	t1, t1, 16
	or	t0, t0, t1
	mfc2	t3, $9	/* t3 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t3, $9	/* t3 = IR1 (repeat of previous insn) */
#endif
	mfc2	t4, $10	/* t4 = IR2 */
	mfc2	t5, $11	/* t5 = IR3 */
	/* V0 = column 1 of the right matrix: (m11:m01, m21) */
	mtc2	t0, $0	/* VXY0 = t0 */
	mtc2	t2, $1	/* VZ0 = t2 */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: IR1-3 = RT * V0 >> 12 (result column 1) */
	lhu	t0, 0x4(a0)
	lw	t1, 0x8(a0)
	lw	t2, 0x10(a0)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	mfc2	t6, $9	/* t6 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t6, $9	/* t6 = IR1 (repeat of previous insn) */
#endif
	mfc2	t7, $10	/* t7 = IR2 */
	mfc2	t8, $11	/* t8 = IR3 */
	/* V0 = column 2 of the right matrix: (m12:m02, m22) */
	mtc2	t0, $0	/* VXY0 = t0 */
	mtc2	t2, $1	/* VZ0 = t2 */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: IR1-3 = RT * V0 >> 12 (result column 2) */
	andi	t3, t3, 0xFFFF
	sll	t6, t6, 16
	or	t6, t6, t3
	sw	t6, 0x0(a1)
	andi	t5, t5, 0xFFFF
	sll	t8, t8, 16
	or	t8, t8, t5
	sw	t8, 0xC(a1)
	mfc2	t0, $9	/* t0 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
#endif
	mfc2	t1, $10	/* t1 = IR2 */
	andi	t0, t0, 0xFFFF
	sll	t4, t4, 16
	or	t0, t0, t4
	sw	t0, 0x4(a1)
	andi	t7, t7, 0xFFFF
	sll	t1, t1, 16
	or	t1, t1, t7
	sw	t1, 0x8(a1)
	swc2	$11, 0x10(a1)	/* IR3 -> 0x10(a1) */
	move	v0, a1
	j	ra
	nop
	.end	MulRotMatrix0

/*
 * MATRIX *MulMatrix(MATRIX *m0, MATRIX *m1)
 * m0.m = m0.m * m1.m, in place (result stored back into m0, translation untouched). Like
 * MulMatrix0 with m2 = m0. Returns m0. RT = old m0 and TR = 0 afterwards.
 */
	.ent	MulMatrix
	.globl	MulMatrix
MulMatrix:
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0x8(a0)
	lw	t3, 0xC(a0)
	lw	t4, 0x10(a0)
	ctc2	t0, $0	/* R11R12 = t0 */
	ctc2	t1, $1	/* R13R21 = t1 */
	ctc2	t2, $2	/* R22R23 = t2 */
	ctc2	t3, $3	/* R31R32 = t3 */
	ctc2	t4, $4	/* R33 = t4 */
	/* clear TR so MVMVA is a pure rotation */
	ctc2	zero, $5	/* TRX = zero */
	ctc2	zero, $5	/* TRX = zero (repeat of previous insn; v1.0 too) */
	ctc2	zero, $6	/* TRY = zero */
	ctc2	zero, $7	/* TRZ = zero */
	lhu	t0, 0x0(a1)
	lw	t1, 0x4(a1)
	lw	t2, 0xC(a1)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	/* V0 = column 0 of the right matrix: (m10:m00, m20) packed from halfwords */
	mtc2	t0, $0	/* VXY0 = t0 */
	mtc2	t2, $1	/* VZ0 = t2 */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: IR1-3 = RT * V0 >> 12 (result column 0) */
	lhu	t0, 0x2(a1)
	lw	t1, 0x8(a1)
	lh	t2, 0xE(a1)
	sll	t1, t1, 16
	or	t0, t0, t1
	mfc2	t3, $9	/* t3 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t3, $9	/* t3 = IR1 (repeat of previous insn) */
#endif
	mfc2	t4, $10	/* t4 = IR2 */
	mfc2	t5, $11	/* t5 = IR3 */
	/* V0 = column 1 of the right matrix: (m11:m01, m21) */
	mtc2	t0, $0	/* VXY0 = t0 */
	mtc2	t2, $1	/* VZ0 = t2 */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: IR1-3 = RT * V0 >> 12 (result column 1) */
	lhu	t0, 0x4(a1)
	lw	t1, 0x8(a1)
	lw	t2, 0x10(a1)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	mfc2	t6, $9	/* t6 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t6, $9	/* t6 = IR1 (repeat of previous insn) */
#endif
	mfc2	t7, $10	/* t7 = IR2 */
	mfc2	t8, $11	/* t8 = IR3 */
	/* V0 = column 2 of the right matrix: (m12:m02, m22) */
	mtc2	t0, $0	/* VXY0 = t0 */
	mtc2	t2, $1	/* VZ0 = t2 */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: IR1-3 = RT * V0 >> 12 (result column 2) */
	andi	t3, t3, 0xFFFF
	sll	t6, t6, 16
	or	t6, t6, t3
	sw	t6, 0x0(a0)
	andi	t5, t5, 0xFFFF
	sll	t8, t8, 16
	or	t8, t8, t5
	sw	t8, 0xC(a0)
	mfc2	t0, $9	/* t0 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
#endif
	mfc2	t1, $10	/* t1 = IR2 */
	andi	t0, t0, 0xFFFF
	sll	t4, t4, 16
	or	t0, t0, t4
	sw	t0, 0x4(a0)
	andi	t7, t7, 0xFFFF
	sll	t1, t1, 16
	or	t1, t1, t7
	sw	t1, 0x8(a0)
	swc2	$11, 0x10(a0)	/* IR3 -> 0x10(a0) */
	move	v0, a0
	j	ra
	nop
	.end	MulMatrix

/*
 * MATRIX *MulMatrix2(MATRIX *m0, MATRIX *m1)
 * m1.m = m0.m * m1.m (result stored into m1; m1.t untouched). Returns m1.
 */
	.ent	MulMatrix2
	.globl	MulMatrix2
MulMatrix2:
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0x8(a0)
	lw	t3, 0xC(a0)
	lw	t4, 0x10(a0)
	ctc2	t0, $0	/* R11R12 = t0 */
	ctc2	t1, $1	/* R13R21 = t1 */
	ctc2	t2, $2	/* R22R23 = t2 */
	ctc2	t3, $3	/* R31R32 = t3 */
	ctc2	t4, $4	/* R33 = t4 */
	/* clear TR so MVMVA is a pure rotation */
	ctc2	zero, $5	/* TRX = zero */
	ctc2	zero, $5	/* TRX = zero (repeat of previous insn; v1.0 too) */
	ctc2	zero, $6	/* TRY = zero */
	ctc2	zero, $7	/* TRZ = zero */
	lhu	t0, 0x0(a1)
	lw	t1, 0x4(a1)
	lw	t2, 0xC(a1)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	/* V0 = column 0 of the right matrix: (m10:m00, m20) packed from halfwords */
	mtc2	t0, $0	/* VXY0 = t0 */
	mtc2	t2, $1	/* VZ0 = t2 */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: IR1-3 = RT * V0 >> 12 (result column 0) */
	lhu	t0, 0x2(a1)
	lw	t1, 0x8(a1)
	lh	t2, 0xE(a1)
	sll	t1, t1, 16
	or	t0, t0, t1
	mfc2	t3, $9	/* t3 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t3, $9	/* t3 = IR1 (repeat of previous insn) */
#endif
	mfc2	t4, $10	/* t4 = IR2 */
	mfc2	t5, $11	/* t5 = IR3 */
	/* V0 = column 1 of the right matrix: (m11:m01, m21) */
	mtc2	t0, $0	/* VXY0 = t0 */
	mtc2	t2, $1	/* VZ0 = t2 */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: IR1-3 = RT * V0 >> 12 (result column 1) */
	lhu	t0, 0x4(a1)
	lw	t1, 0x8(a1)
	lw	t2, 0x10(a1)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	mfc2	t6, $9	/* t6 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t6, $9	/* t6 = IR1 (repeat of previous insn) */
#endif
	mfc2	t7, $10	/* t7 = IR2 */
	mfc2	t8, $11	/* t8 = IR3 */
	/* V0 = column 2 of the right matrix: (m12:m02, m22) */
	mtc2	t0, $0	/* VXY0 = t0 */
	mtc2	t2, $1	/* VZ0 = t2 */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: IR1-3 = RT * V0 >> 12 (result column 2) */
	andi	t3, t3, 0xFFFF
	sll	t6, t6, 16
	or	t6, t6, t3
	sw	t6, 0x0(a1)
	andi	t5, t5, 0xFFFF
	sll	t8, t8, 16
	or	t8, t8, t5
	sw	t8, 0xC(a1)
	mfc2	t0, $9	/* t0 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
#endif
	mfc2	t1, $10	/* t1 = IR2 */
	andi	t0, t0, 0xFFFF
	sll	t4, t4, 16
	or	t0, t0, t4
	sw	t0, 0x4(a1)
	andi	t7, t7, 0xFFFF
	sll	t1, t1, 16
	or	t1, t1, t7
	sw	t1, 0x8(a1)
	swc2	$11, 0x10(a1)	/* IR3 -> 0x10(a1) */
	move	v0, a1
	j	ra
	nop
	.end	MulMatrix2

/*
 * MATRIX *MulRotMatrix(MATRIX *m0)
 * m0.m = RT * m0.m, in place, where RT is the GTE's current rotation matrix (not loaded here).
 * Clears TR. Returns m0.
 */
	.ent	MulRotMatrix
	.globl	MulRotMatrix
MulRotMatrix:
	/* clear TR so MVMVA is a pure rotation */
	ctc2	zero, $5	/* TRX = zero */
	ctc2	zero, $6	/* TRY = zero */
	ctc2	zero, $7	/* TRZ = zero */
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0xC(a0)
	andi	t0, t0, 0xFFFF
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	/* V0 = column 0 of the right matrix: (m10:m00, m20) packed from halfwords */
	mtc2	t0, $0	/* VXY0 = t0 */
	mtc2	t2, $1	/* VZ0 = t2 */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: IR1-3 = RT * V0 >> 12 (result column 0) */
	lhu	t0, 0x2(a0)
	lw	t1, 0x8(a0)
	lh	t2, 0xE(a0)
	sll	t1, t1, 16
	or	t0, t0, t1
	mfc2	t3, $9	/* t3 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t3, $9	/* t3 = IR1 (repeat of previous insn) */
#endif
	mfc2	t4, $10	/* t4 = IR2 */
	mfc2	t5, $11	/* t5 = IR3 */
	/* V0 = column 1 of the right matrix: (m11:m01, m21) */
	mtc2	t0, $0	/* VXY0 = t0 */
	mtc2	t2, $1	/* VZ0 = t2 */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: IR1-3 = RT * V0 >> 12 (result column 1) */
	lhu	t0, 0x4(a0)
	lw	t1, 0x8(a0)
	lw	t2, 0x10(a0)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	mfc2	t6, $9	/* t6 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t6, $9	/* t6 = IR1 (repeat of previous insn) */
#endif
	mfc2	t7, $10	/* t7 = IR2 */
	mfc2	t8, $11	/* t8 = IR3 */
	/* V0 = column 2 of the right matrix: (m12:m02, m22) */
	mtc2	t0, $0	/* VXY0 = t0 */
	mtc2	t2, $1	/* VZ0 = t2 */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: IR1-3 = RT * V0 >> 12 (result column 2) */
	andi	t3, t3, 0xFFFF
	sll	t6, t6, 16
	or	t6, t6, t3
	sw	t6, 0x0(a0)
	andi	t5, t5, 0xFFFF
	sll	t8, t8, 16
	or	t8, t8, t5
	sw	t8, 0xC(a0)
	mfc2	t0, $9	/* t0 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
#endif
	mfc2	t1, $10	/* t1 = IR2 */
	andi	t0, t0, 0xFFFF
	sll	t4, t4, 16
	or	t0, t0, t4
	sw	t0, 0x4(a0)
	andi	t7, t7, 0xFFFF
	sll	t1, t1, 16
	or	t1, t1, t7
	sw	t1, 0x8(a0)
	swc2	$11, 0x10(a0)	/* IR3 -> 0x10(a0) */
	move	v0, a0
	j	ra
	nop
	.end	MulRotMatrix

/*
 * MATRIX *gte_MulMatrixToRot(MATRIX *m0, MATRIX *m1)    (name is ours)
 * Compute m0.m * m1.m exactly like MulMatrix but, instead of storing the product, write it
 * straight into the GTE rotation registers (ctc2 R11R12..R33 at the end), i.e.
 * RT = m0.m * m1.m, nothing written to memory. Returns m0. TR is left cleared.
 */
	.ent	gte_MulMatrixToRot
	.globl	gte_MulMatrixToRot
gte_MulMatrixToRot:
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0x8(a0)
	lw	t3, 0xC(a0)
	lw	t4, 0x10(a0)
	ctc2	t0, $0	/* R11R12 = t0 */
	ctc2	t1, $1	/* R13R21 = t1 */
	ctc2	t2, $2	/* R22R23 = t2 */
	ctc2	t3, $3	/* R31R32 = t3 */
	ctc2	t4, $4	/* R33 = t4 */
	/* clear TR so MVMVA is a pure rotation */
	ctc2	zero, $5	/* TRX = zero */
	ctc2	zero, $5	/* TRX = zero (repeat of previous insn; v1.0 too) */
	ctc2	zero, $6	/* TRY = zero */
	ctc2	zero, $7	/* TRZ = zero */
	lhu	t0, 0x0(a1)
	lw	t1, 0x4(a1)
	lw	t2, 0xC(a1)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	/* V0 = column 0 of the right matrix: (m10:m00, m20) packed from halfwords */
	mtc2	t0, $0	/* VXY0 = t0 */
	mtc2	t2, $1	/* VZ0 = t2 */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: IR1-3 = RT * V0 >> 12 (result column 0) */
	lhu	t0, 0x2(a1)
	lw	t1, 0x8(a1)
	lh	t2, 0xE(a1)
	sll	t1, t1, 16
	or	t0, t0, t1
	mfc2	t3, $9	/* t3 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t3, $9	/* t3 = IR1 (repeat of previous insn) */
#endif
	mfc2	t4, $10	/* t4 = IR2 */
	mfc2	t5, $11	/* t5 = IR3 */
	/* V0 = column 1 of the right matrix: (m11:m01, m21) */
	mtc2	t0, $0	/* VXY0 = t0 */
	mtc2	t2, $1	/* VZ0 = t2 */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: IR1-3 = RT * V0 >> 12 (result column 1) */
	lhu	t0, 0x4(a1)
	lw	t1, 0x8(a1)
	lw	t2, 0x10(a1)
	lui	$at, (0xFFFF0000 >> 16)
	and	t1, t1, $at
	or	t0, t0, t1
	mfc2	t6, $9	/* t6 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t6, $9	/* t6 = IR1 (repeat of previous insn) */
#endif
	mfc2	t7, $10	/* t7 = IR2 */
	mfc2	t8, $11	/* t8 = IR3 */
	/* V0 = column 2 of the right matrix: (m12:m02, m22) */
	mtc2	t0, $0	/* VXY0 = t0 */
	mtc2	t2, $1	/* VZ0 = t2 */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: IR1-3 = RT * V0 >> 12 (result column 2) */
	andi	t3, t3, 0xFFFF
	sll	t6, t6, 16
	or	t6, t6, t3
	andi	t5, t5, 0xFFFF
	sll	t8, t8, 16
	or	t8, t8, t5
	mfc2	t0, $9	/* t0 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
#endif
	mfc2	t1, $10	/* t1 = IR2 */
	mfc2	t2, $11	/* t2 = IR3 */
	andi	t0, t0, 0xFFFF
	sll	t4, t4, 16
	or	t0, t0, t4
	andi	t7, t7, 0xFFFF
	sll	t1, t1, 16
	or	t1, t1, t7
	ctc2	t6, $0	/* R11R12 = t6 */
	ctc2	t0, $1	/* R13R21 = t0 */
	ctc2	t1, $2	/* R22R23 = t1 */
	ctc2	t8, $3	/* R31R32 = t8 */
	ctc2	t2, $4	/* R33 = t2 */
	move	v0, a0
	j	ra
	nop
	.end	gte_MulMatrixToRot

/*
 * VECTOR *ApplyMatrix(MATRIX *m, SVECTOR *v0, VECTOR *v1)
 * v1 = m.m * v0 (rotation only, result >> 12). Loads RT from m (translation is not used and TR
 * is cleared), V0 = *v0, MVMVA(1,0,0,0,0) and stores IR1-IR3 as three words. Returns v1.
 */
	.ent	ApplyMatrix
	.globl	ApplyMatrix
ApplyMatrix:
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0x8(a0)
	lw	t3, 0xC(a0)
	lw	t4, 0x10(a0)
	ctc2	t0, $0	/* R11R12 = t0 */
	ctc2	t1, $1	/* R13R21 = t1 */
	ctc2	t2, $2	/* R22R23 = t2 */
	ctc2	t3, $3	/* R31R32 = t3 */
	ctc2	t4, $4	/* R33 = t4 */
	ctc2	zero, $5	/* TRX = zero */
	ctc2	zero, $6	/* TRY = zero */
	ctc2	zero, $7	/* TRZ = zero */
	lw	t0, 0x0(a1)
	lw	t1, 0x4(a1)
	mtc2	t0, $0	/* VXY0 = t0 */
	mtc2	t1, $1	/* VZ0 = t1 */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: RT*V0 + TR -> MAC1-3, IR1-3 >>12 */
	swc2	$9, 0x0(a2)	/* IR1 -> 0x0(a2) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$9, 0x0(a2)	/* IR1 -> 0x0(a2) (repeat of previous insn) */
#endif
	swc2	$10, 0x4(a2)	/* IR2 -> 0x4(a2) */
	swc2	$11, 0x8(a2)	/* IR3 -> 0x8(a2) */
	move	v0, a2
	j	ra
	nop
	.end	ApplyMatrix

/*
 * VECTOR *ApplyRotMatrix(SVECTOR *v0, VECTOR *v1)
 * v1 = RT * v0 using the matrix already in the GTE (TR is cleared first). Stores IR1-IR3.
 * NOTE: returns a2, which is never set in this function (stale argument register); Psy-Q
 * declares this as returning v1, so callers must not rely on the return value.
 */
	.ent	ApplyRotMatrix
	.globl	ApplyRotMatrix
ApplyRotMatrix:
	ctc2	zero, $5	/* TRX = zero */
	ctc2	zero, $6	/* TRY = zero */
	ctc2	zero, $7	/* TRZ = zero */
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	mtc2	t0, $0	/* VXY0 = t0 */
	mtc2	t1, $1	/* VZ0 = t1 */
	nop
	MVMVA(1, 0, 0, 0, 0)	/* MVMVA: RT*V0 + TR -> MAC1-3, IR1-3 >>12 */
	swc2	$9, 0x0(a1)	/* IR1 -> 0x0(a1) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$9, 0x0(a1)	/* IR1 -> 0x0(a1) (repeat of previous insn) */
#endif
	swc2	$10, 0x4(a1)	/* IR2 -> 0x4(a1) */
	swc2	$11, 0x8(a1)	/* IR3 -> 0x8(a1) */
	move	v0, a2	/* returns stale a2 (never set here) */
	j	ra
	nop
	.end	ApplyRotMatrix

/*
 * MATRIX *TransMatrix(MATRIX *m, VECTOR *v)
 * Set the translation part of a matrix in memory: m->t = *v (three words at m+0x14). Returns m.
 * Pure integer code, GTE not involved.
 */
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

/*
 * MATRIX *ScaleMatrixL(MATRIX *m, VECTOR *s)
 * Scale in place: m[i][j] = (m[i][j] * s[j]) >> 12 for all i,j, i.e. each COLUMN j is scaled
 * by s[j] (m = m * diag(s)). Integer multu/mflo only. Two adjacent halfwords are unpacked
 * from each word (low one sign-extended with sll/sra 16, high one with sra 16), multiplied by
 * the matching element of s (words at s+0, +4, +8), shifted >> 12 and re-packed. Returns m. Which
 * of ScaleMatrix / ScaleMatrixL is which in Psy-Q is unverified; this is by what the code does.
 */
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

/*
 * MATRIX *ScaleMatrix(MATRIX *m, VECTOR *s)
 * Scale in place: m[i][j] = (m[i][j] * s[i]) >> 12, each ROW i scaled by s[i] (m = diag(s) * m).
 * Same integer technique as ScaleMatrixL. Returns m. intro.c uses this to size the logo model.
 */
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

/*
 * void SetRotMatrix(MATRIX *m)
 * Load the rotation matrix RT (control regs 0-4: R11R12 R13R21 R22R23 R31R32 R33) from m.m.
 * The translation is separate: SetTransMatrix.
 */
	.ent	SetRotMatrix
	.globl	SetRotMatrix
SetRotMatrix:
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0x8(a0)
	lw	t3, 0xC(a0)
	lw	t4, 0x10(a0)
	ctc2	t0, $0	/* R11R12 = t0 */
	ctc2	t1, $1	/* R13R21 = t1 */
	ctc2	t2, $2	/* R22R23 = t2 */
	ctc2	t3, $3	/* R31R32 = t3 */
	ctc2	t4, $4	/* R33 = t4 */
	j	ra
	nop
	.end	SetRotMatrix

/*
 * void SetLightMatrix(MATRIX *m)
 * Load the light matrix LLM (control regs 8-12: L11L12 .. L33) from m.m: each row is the
 * direction of one light, used by NCS/NCDS/... and MVMVA with mx = 1.
 */
	.ent	SetLightMatrix
	.globl	SetLightMatrix
SetLightMatrix:
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0x8(a0)
	lw	t3, 0xC(a0)
	lw	t4, 0x10(a0)
	ctc2	t0, $8	/* L11L12 = t0 */
	ctc2	t1, $9	/* L13L21 = t1 */
	ctc2	t2, $10	/* L22L23 = t2 */
	ctc2	t3, $11	/* L31L32 = t3 */
	ctc2	t4, $12	/* L33 = t4 */
	j	ra
	nop
	.end	SetLightMatrix

/*
 * void SetColorMatrix(MATRIX *m)
 * Load the light colour matrix LCM (control regs 16-20: LR1LR2 LR3LG1 LG2LG3 LB1LB2 LB3) from
 * m.m; column k holds the colour of light k.
 */
	.ent	SetColorMatrix
	.globl	SetColorMatrix
SetColorMatrix:
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	lw	t2, 0x8(a0)
	lw	t3, 0xC(a0)
	lw	t4, 0x10(a0)
	ctc2	t0, $16	/* LR1LR2 = t0 */
	ctc2	t1, $17	/* LR3LG1 = t1 */
	ctc2	t2, $18	/* LG2LG3 = t2 */
	ctc2	t3, $19	/* LB1LB2 = t3 */
	ctc2	t4, $20	/* LB3 = t4 */
	j	ra
	nop
	.end	SetColorMatrix

/*
 * void SetTransMatrix(MATRIX *m)
 * Load the translation vector TR (control regs 5-7: TRX, TRY, TRZ) from the three words m->t
 * at m+0x14.
 */
	.ent	SetTransMatrix
	.globl	SetTransMatrix
SetTransMatrix:
	lw	t0, 0x14(a0)
	lw	t1, 0x18(a0)
	lw	t2, 0x1C(a0)
	ctc2	t0, $5	/* TRX = t0 */
	ctc2	t1, $6	/* TRY = t1 */
	ctc2	t2, $7	/* TRZ = t2 */
	j	ra
	nop
	.end	SetTransMatrix

/*
 * void PushMatrix(void)
 * Push the GTE's current RT and TR (control regs 0-7, a full 32-byte MATRIX image) onto a
 * software stack at gte_matrix_stack; the stack depth in bytes is gte_matrix_sp (0x20 per entry, limit
 * 0x280 = 20 entries). If full, calls the printf hook (printf) with the error string at
 * gte_push_error_msg ("Error: Can't push matrix,stack(max 20) is full!" per symbol notes) and returns
 * without pushing. ra is kept in a static (gte_saved_ra) across that call, so not reentrant.
 * The unusual .word pairs below are the lui/addiu of address loads that the assembler split.
 */
	.ent	PushMatrix
	.globl	PushMatrix
PushMatrix:
	lw	t6, gte_matrix_sp
	nop
	slti	$at, t6, 0x280	/* stack depth < 20 entries * 0x20? */
	bnez	$at, PushMatrix_push
	sw	ra, gte_saved_ra	/* save ra in a static (in bnez delay slot) */
	.word	LUI_A0_GTE_ERROR_MSG		/* lui a0, %hi(gte_push_error_msg); split pair */
	jal	printf	/* printf hook: error message */
	.word	ADDIU_A0_PUSH_ERROR_MSG		/* addiu a0, a0, %lo(gte_push_error_msg); split pair */
	lw	ra, gte_saved_ra
	nop
	j	ra
	nop
PushMatrix_push:
	.word	LUI_T7_MATRIX_STACK		/* lui t7, %hi(gte_matrix_stack); split pair */
	addu	t7, t7, t6
	.word	ADDIU_T7_MATRIX_STACK		/* addiu t7, t7, %lo(gte_matrix_stack); split pair */
	cfc2	t0, $0	/* t0 = R11R12 */
	cfc2	t1, $1	/* t1 = R13R21 */
	sw	t0, 0x0(t7)
	sw	t1, 0x4(t7)
	cfc2	t0, $2	/* t0 = R22R23 */
	cfc2	t1, $3	/* t1 = R31R32 */
	sw	t0, 0x8(t7)
	sw	t1, 0xC(t7)
	cfc2	t0, $4	/* t0 = R33 */
	nop
	sw	t0, 0x10(t7)
	cfc2	t0, $5	/* t0 = TRX */
	cfc2	t1, $6	/* t1 = TRY */
	cfc2	t2, $7	/* t2 = TRZ */
	sw	t0, 0x14(t7)
	sw	t1, 0x18(t7)
	sw	t2, 0x1C(t7)
	addi	t6, t6, 0x20	/* depth += 0x20 (one saved matrix) */
	sw	t6, gte_matrix_sp	/* store new depth */
	j	ra
	nop
	.end	PushMatrix

/*
 * void PopMatrix(void)
 * Pop the matrix saved by PushMatrix back into RT and TR (ctc2 control regs 0-7). If the stack
 * is empty (depth <= 0) prints the error string at gte_pop_error_msg (the "Can't pop matrix" message)
 * through the printf hook and returns. Depth is decremented before the load.
 */
	.ent	PopMatrix
	.globl	PopMatrix
PopMatrix:
	lw	t6, gte_matrix_sp
	nop
	bgtz	t6, PopMatrix_pop	/* depth > 0: something to pop */
	sw	ra, gte_saved_ra	/* save ra in a static (in bnez delay slot) */
	.word	LUI_A0_GTE_ERROR_MSG		/* lui a0, %hi(gte_pop_error_msg); split pair */
	jal	printf	/* printf hook: error message */
	.word	ADDIU_A0_POP_ERROR_MSG		/* addiu a0, a0, %lo(gte_pop_error_msg); split pair */
	lw	ra, gte_saved_ra
	nop
	j	ra
	nop
PopMatrix_pop:
	addi	t6, t6, -0x20	/* depth -= 0x20 */
	sw	t6, gte_matrix_sp
	.word	LUI_T7_MATRIX_STACK		/* lui t7, %hi(gte_matrix_stack); split pair */
	addu	t7, t7, t6
	.word	ADDIU_T7_MATRIX_STACK		/* addiu t7, t7, %lo(gte_matrix_stack); split pair */
	lw	t0, 0x0(t7)
	lw	t1, 0x4(t7)
	ctc2	t0, $0	/* R11R12 = t0 */
	ctc2	t1, $1	/* R13R21 = t1 */
	lw	t0, 0x8(t7)
	lw	t1, 0xC(t7)
	ctc2	t0, $2	/* R22R23 = t0 */
	ctc2	t1, $3	/* R31R32 = t1 */
	lw	t0, 0x10(t7)
	nop
	ctc2	t0, $4	/* R33 = t0 */
	nop
	lw	t0, 0x14(t7)
	lw	t1, 0x18(t7)
	lw	t2, 0x1C(t7)
	ctc2	t0, $5	/* TRX = t0 */
	ctc2	t1, $6	/* TRY = t1 */
	ctc2	t2, $7	/* TRZ = t2 */
	j	ra
	nop
	.end	PopMatrix

/*
 * void ReadRotMatrix(MATRIX *m)
 * Read the GTE's RT (control 0-4) into m.m and TR (control 5-7) into m->t: the inverse of
 * SetRotMatrix + SetTransMatrix. Eight cfc2 + sw pairs.
 */
	.ent	ReadRotMatrix
	.globl	ReadRotMatrix
ReadRotMatrix:
	cfc2	t0, $0	/* t0 = R11R12 */
	cfc2	t1, $1	/* t1 = R13R21 */
	cfc2	t2, $2	/* t2 = R22R23 */
	cfc2	t3, $3	/* t3 = R31R32 */
	cfc2	t4, $4	/* t4 = R33 */
	sw	t0, 0x0(a0)
	sw	t1, 0x4(a0)
	sw	t2, 0x8(a0)
	sw	t3, 0xC(a0)
	sw	t4, 0x10(a0)
	cfc2	t0, $5	/* t0 = TRX */
	cfc2	t1, $6	/* t1 = TRY */
	cfc2	t2, $7	/* t2 = TRZ */
	sw	t0, 0x14(a0)
	sw	t1, 0x18(a0)
	sw	t2, 0x1C(a0)
	j	ra
	nop
	.end	ReadRotMatrix

/*
 * void ReadLightMatrix(MATRIX *m)
 * Read LLM (control 8-12) into m.m and the background colour BK (control 13-15: RBK, GBK, BBK)
 * into the translation slots m->t.
 */
	.ent	ReadLightMatrix
	.globl	ReadLightMatrix
ReadLightMatrix:
	cfc2	t0, $8	/* t0 = L11L12 */
	cfc2	t1, $9	/* t1 = L13L21 */
	cfc2	t2, $10	/* t2 = L22L23 */
	cfc2	t3, $11	/* t3 = L31L32 */
	cfc2	t4, $12	/* t4 = L33 */
	sw	t0, 0x0(a0)
	sw	t1, 0x4(a0)
	sw	t2, 0x8(a0)
	sw	t3, 0xC(a0)
	sw	t4, 0x10(a0)
	cfc2	t0, $13	/* t0 = RBK */
	cfc2	t1, $14	/* t1 = GBK */
	cfc2	t2, $15	/* t2 = BBK */
	sw	t0, 0x14(a0)
	sw	t1, 0x18(a0)
	sw	t2, 0x1C(a0)
	j	ra
	nop
	.end	ReadLightMatrix

/*
 * void ReadColorMatrix(MATRIX *m)
 * Read LCM (control 16-20) into m.m and the far colour FC (control 21-23: RFC, GFC, BFC)
 * into the translation slots m->t.
 */
	.ent	ReadColorMatrix
	.globl	ReadColorMatrix
ReadColorMatrix:
	cfc2	t0, $16	/* t0 = LR1LR2 */
	cfc2	t1, $17	/* t1 = LR3LG1 */
	cfc2	t2, $18	/* t2 = LG2LG3 */
	cfc2	t3, $19	/* t3 = LB1LB2 */
	cfc2	t4, $20	/* t4 = LB3 */
	sw	t0, 0x0(a0)
	sw	t1, 0x4(a0)
	sw	t2, 0x8(a0)
	sw	t3, 0xC(a0)
	sw	t4, 0x10(a0)
	cfc2	t0, $21	/* t0 = RFC */
	cfc2	t1, $22	/* t1 = GFC */
	cfc2	t2, $23	/* t2 = BFC */
	sw	t0, 0x14(a0)
	sw	t1, 0x18(a0)
	sw	t2, 0x1C(a0)
	j	ra
	nop
	.end	ReadColorMatrix

/* data: the sine table (rsin/rcos, libgte/regmat.c), the matrix stack and its messages */
	.data
#ifndef SHELL_JP10	/* (v1.0J: the table is regmat.c's .data, after this file's: sintable.h) */
	.globl	gte_sin_table
gte_sin_table:			/* sin(0..90 degrees) in 0x400 steps, 4096 = 1.0 */
	.half	0x0000, 0x0006, 0x000D, 0x0013, 0x0019, 0x001F, 0x0026, 0x002C
	.half	0x0032, 0x0039, 0x003F, 0x0045, 0x004B, 0x0052, 0x0058, 0x005E
	.half	0x0065, 0x006B, 0x0071, 0x0077, 0x007E, 0x0084, 0x008A, 0x0090
	.half	0x0097, 0x009D, 0x00A3, 0x00AA, 0x00B0, 0x00B6, 0x00BC, 0x00C3
	.half	0x00C9, 0x00CF, 0x00D6, 0x00DC, 0x00E2, 0x00E8, 0x00EF, 0x00F5
	.half	0x00FB, 0x0101, 0x0108, 0x010E, 0x0114, 0x011B, 0x0121, 0x0127
	.half	0x012D, 0x0134, 0x013A, 0x0140, 0x0146, 0x014D, 0x0153, 0x0159
	.half	0x015F, 0x0166, 0x016C, 0x0172, 0x0178, 0x017F, 0x0185, 0x018B
	.half	0x0191, 0x0198, 0x019E, 0x01A4, 0x01AA, 0x01B1, 0x01B7, 0x01BD
	.half	0x01C3, 0x01CA, 0x01D0, 0x01D6, 0x01DC, 0x01E3, 0x01E9, 0x01EF
	.half	0x01F5, 0x01FC, 0x0202, 0x0208, 0x020E, 0x0215, 0x021B, 0x0221
	.half	0x0227, 0x022D, 0x0234, 0x023A, 0x0240, 0x0246, 0x024D, 0x0253
	.half	0x0259, 0x025F, 0x0265, 0x026C, 0x0272, 0x0278, 0x027E, 0x0284
	.half	0x028B, 0x0291, 0x0297, 0x029D, 0x02A3, 0x02AA, 0x02B0, 0x02B6
	.half	0x02BC, 0x02C2, 0x02C9, 0x02CF, 0x02D5, 0x02DB, 0x02E1, 0x02E8
	.half	0x02EE, 0x02F4, 0x02FA, 0x0300, 0x0306, 0x030D, 0x0313, 0x0319
	.half	0x031F, 0x0325, 0x032B, 0x0332, 0x0338, 0x033E, 0x0344, 0x034A
	.half	0x0350, 0x0356, 0x035D, 0x0363, 0x0369, 0x036F, 0x0375, 0x037B
	.half	0x0381, 0x0388, 0x038E, 0x0394, 0x039A, 0x03A0, 0x03A6, 0x03AC
	.half	0x03B2, 0x03B9, 0x03BF, 0x03C5, 0x03CB, 0x03D1, 0x03D7, 0x03DD
	.half	0x03E3, 0x03E9, 0x03EF, 0x03F6, 0x03FC, 0x0402, 0x0408, 0x040E
	.half	0x0414, 0x041A, 0x0420, 0x0426, 0x042C, 0x0432, 0x0438, 0x043E
	.half	0x0444, 0x044B, 0x0451, 0x0457, 0x045D, 0x0463, 0x0469, 0x046F
	.half	0x0475, 0x047B, 0x0481, 0x0487, 0x048D, 0x0493, 0x0499, 0x049F
	.half	0x04A5, 0x04AB, 0x04B1, 0x04B7, 0x04BD, 0x04C3, 0x04C9, 0x04CF
	.half	0x04D5, 0x04DB, 0x04E1, 0x04E7, 0x04ED, 0x04F3, 0x04F9, 0x04FF
	.half	0x0505, 0x050B, 0x0511, 0x0517, 0x051D, 0x0523, 0x0529, 0x052F
	.half	0x0534, 0x053A, 0x0540, 0x0546, 0x054C, 0x0552, 0x0558, 0x055E
	.half	0x0564, 0x056A, 0x0570, 0x0576, 0x057C, 0x0581, 0x0587, 0x058D
	.half	0x0593, 0x0599, 0x059F, 0x05A5, 0x05AB, 0x05B1, 0x05B6, 0x05BC
	.half	0x05C2, 0x05C8, 0x05CE, 0x05D4, 0x05DA, 0x05DF, 0x05E5, 0x05EB
	.half	0x05F1, 0x05F7, 0x05FD, 0x0602, 0x0608, 0x060E, 0x0614, 0x061A
	.half	0x061F, 0x0625, 0x062B, 0x0631, 0x0637, 0x063C, 0x0642, 0x0648
	.half	0x064E, 0x0654, 0x0659, 0x065F, 0x0665, 0x066B, 0x0670, 0x0676
	.half	0x067C, 0x0682, 0x0687, 0x068D, 0x0693, 0x0699, 0x069E, 0x06A4
	.half	0x06AA, 0x06AF, 0x06B5, 0x06BB, 0x06C1, 0x06C6, 0x06CC, 0x06D2
	.half	0x06D7, 0x06DD, 0x06E3, 0x06E8, 0x06EE, 0x06F4, 0x06F9, 0x06FF
	.half	0x0705, 0x070A, 0x0710, 0x0715, 0x071B, 0x0721, 0x0726, 0x072C
	.half	0x0732, 0x0737, 0x073D, 0x0742, 0x0748, 0x074E, 0x0753, 0x0759
	.half	0x075E, 0x0764, 0x076A, 0x076F, 0x0775, 0x077A, 0x0780, 0x0785
	.half	0x078B, 0x0790, 0x0796, 0x079B, 0x07A1, 0x07A6, 0x07AC, 0x07B2
	.half	0x07B7, 0x07BD, 0x07C2, 0x07C8, 0x07CD, 0x07D2, 0x07D8, 0x07DD
	.half	0x07E3, 0x07E8, 0x07EE, 0x07F3, 0x07F9, 0x07FE, 0x0804, 0x0809
	.half	0x080E, 0x0814, 0x0819, 0x081F, 0x0824, 0x082A, 0x082F, 0x0834
	.half	0x083A, 0x083F, 0x0845, 0x084A, 0x084F, 0x0855, 0x085A, 0x085F
	.half	0x0865, 0x086A, 0x086F, 0x0875, 0x087A, 0x087F, 0x0885, 0x088A
	.half	0x088F, 0x0895, 0x089A, 0x089F, 0x08A5, 0x08AA, 0x08AF, 0x08B4
	.half	0x08BA, 0x08BF, 0x08C4, 0x08C9, 0x08CF, 0x08D4, 0x08D9, 0x08DE
	.half	0x08E4, 0x08E9, 0x08EE, 0x08F3, 0x08F8, 0x08FE, 0x0903, 0x0908
	.half	0x090D, 0x0912, 0x0918, 0x091D, 0x0922, 0x0927, 0x092C, 0x0931
	.half	0x0937, 0x093C, 0x0941, 0x0946, 0x094B, 0x0950, 0x0955, 0x095A
	.half	0x095F, 0x0965, 0x096A, 0x096F, 0x0974, 0x0979, 0x097E, 0x0983
	.half	0x0988, 0x098D, 0x0992, 0x0997, 0x099C, 0x09A1, 0x09A6, 0x09AB
	.half	0x09B0, 0x09B5, 0x09BA, 0x09BF, 0x09C4, 0x09C9, 0x09CE, 0x09D3
	.half	0x09D8, 0x09DD, 0x09E2, 0x09E7, 0x09EC, 0x09F1, 0x09F6, 0x09FB
	.half	0x09FF, 0x0A04, 0x0A09, 0x0A0E, 0x0A13, 0x0A18, 0x0A1D, 0x0A22
	.half	0x0A26, 0x0A2B, 0x0A30, 0x0A35, 0x0A3A, 0x0A3F, 0x0A44, 0x0A48
	.half	0x0A4D, 0x0A52, 0x0A57, 0x0A5C, 0x0A60, 0x0A65, 0x0A6A, 0x0A6F
	.half	0x0A73, 0x0A78, 0x0A7D, 0x0A82, 0x0A86, 0x0A8B, 0x0A90, 0x0A95
	.half	0x0A99, 0x0A9E, 0x0AA3, 0x0AA7, 0x0AAC, 0x0AB1, 0x0AB5, 0x0ABA
	.half	0x0ABF, 0x0AC3, 0x0AC8, 0x0ACD, 0x0AD1, 0x0AD6, 0x0ADB, 0x0ADF
	.half	0x0AE4, 0x0AE8, 0x0AED, 0x0AF2, 0x0AF6, 0x0AFB, 0x0AFF, 0x0B04
	.half	0x0B08, 0x0B0D, 0x0B11, 0x0B16, 0x0B1B, 0x0B1F, 0x0B24, 0x0B28
	.half	0x0B2D, 0x0B31, 0x0B36, 0x0B3A, 0x0B3E, 0x0B43, 0x0B47, 0x0B4C
	.half	0x0B50, 0x0B55, 0x0B59, 0x0B5E, 0x0B62, 0x0B66, 0x0B6B, 0x0B6F
	.half	0x0B74, 0x0B78, 0x0B7C, 0x0B81, 0x0B85, 0x0B89, 0x0B8E, 0x0B92
	.half	0x0B97, 0x0B9B, 0x0B9F, 0x0BA3, 0x0BA8, 0x0BAC, 0x0BB0, 0x0BB5
	.half	0x0BB9, 0x0BBD, 0x0BC1, 0x0BC6, 0x0BCA, 0x0BCE, 0x0BD2, 0x0BD7
	.half	0x0BDB, 0x0BDF, 0x0BE3, 0x0BE8, 0x0BEC, 0x0BF0, 0x0BF4, 0x0BF8
	.half	0x0BFC, 0x0C01, 0x0C05, 0x0C09, 0x0C0D, 0x0C11, 0x0C15, 0x0C19
	.half	0x0C1E, 0x0C22, 0x0C26, 0x0C2A, 0x0C2E, 0x0C32, 0x0C36, 0x0C3A
	.half	0x0C3E, 0x0C42, 0x0C46, 0x0C4A, 0x0C4E, 0x0C52, 0x0C56, 0x0C5A
	.half	0x0C5E, 0x0C62, 0x0C66, 0x0C6A, 0x0C6E, 0x0C72, 0x0C76, 0x0C7A
	.half	0x0C7E, 0x0C82, 0x0C86, 0x0C8A, 0x0C8E, 0x0C91, 0x0C95, 0x0C99
	.half	0x0C9D, 0x0CA1, 0x0CA5, 0x0CA9, 0x0CAC, 0x0CB0, 0x0CB4, 0x0CB8
	.half	0x0CBC, 0x0CC0, 0x0CC3, 0x0CC7, 0x0CCB, 0x0CCF, 0x0CD2, 0x0CD6
	.half	0x0CDA, 0x0CDE, 0x0CE1, 0x0CE5, 0x0CE9, 0x0CED, 0x0CF0, 0x0CF4
	.half	0x0CF8, 0x0CFB, 0x0CFF, 0x0D03, 0x0D06, 0x0D0A, 0x0D0E, 0x0D11
	.half	0x0D15, 0x0D18, 0x0D1C, 0x0D20, 0x0D23, 0x0D27, 0x0D2A, 0x0D2E
	.half	0x0D32, 0x0D35, 0x0D39, 0x0D3C, 0x0D40, 0x0D43, 0x0D47, 0x0D4A
	.half	0x0D4E, 0x0D51, 0x0D55, 0x0D58, 0x0D5C, 0x0D5F, 0x0D62, 0x0D66
	.half	0x0D69, 0x0D6D, 0x0D70, 0x0D74, 0x0D77, 0x0D7A, 0x0D7E, 0x0D81
	.half	0x0D85, 0x0D88, 0x0D8B, 0x0D8F, 0x0D92, 0x0D95, 0x0D99, 0x0D9C
	.half	0x0D9F, 0x0DA2, 0x0DA6, 0x0DA9, 0x0DAC, 0x0DB0, 0x0DB3, 0x0DB6
	.half	0x0DB9, 0x0DBC, 0x0DC0, 0x0DC3, 0x0DC6, 0x0DC9, 0x0DCC, 0x0DD0
	.half	0x0DD3, 0x0DD6, 0x0DD9, 0x0DDC, 0x0DDF, 0x0DE3, 0x0DE6, 0x0DE9
	.half	0x0DEC, 0x0DEF, 0x0DF2, 0x0DF5, 0x0DF8, 0x0DFB, 0x0DFE, 0x0E01
	.half	0x0E04, 0x0E07, 0x0E0A, 0x0E0D, 0x0E10, 0x0E13, 0x0E16, 0x0E19
	.half	0x0E1C, 0x0E1F, 0x0E22, 0x0E25, 0x0E28, 0x0E2B, 0x0E2E, 0x0E31
	.half	0x0E34, 0x0E37, 0x0E3A, 0x0E3C, 0x0E3F, 0x0E42, 0x0E45, 0x0E48
	.half	0x0E4B, 0x0E4D, 0x0E50, 0x0E53, 0x0E56, 0x0E59, 0x0E5B, 0x0E5E
	.half	0x0E61, 0x0E64, 0x0E66, 0x0E69, 0x0E6C, 0x0E6F, 0x0E71, 0x0E74
	.half	0x0E77, 0x0E79, 0x0E7C, 0x0E7F, 0x0E81, 0x0E84, 0x0E87, 0x0E89
	.half	0x0E8C, 0x0E8F, 0x0E91, 0x0E94, 0x0E96, 0x0E99, 0x0E9B, 0x0E9E
	.half	0x0EA1, 0x0EA3, 0x0EA6, 0x0EA8, 0x0EAB, 0x0EAD, 0x0EB0, 0x0EB2
	.half	0x0EB5, 0x0EB7, 0x0EBA, 0x0EBC, 0x0EBF, 0x0EC1, 0x0EC3, 0x0EC6
	.half	0x0EC8, 0x0ECB, 0x0ECD, 0x0ECF, 0x0ED2, 0x0ED4, 0x0ED6, 0x0ED9
	.half	0x0EDB, 0x0EDD, 0x0EE0, 0x0EE2, 0x0EE4, 0x0EE7, 0x0EE9, 0x0EEB
	.half	0x0EEE, 0x0EF0, 0x0EF2, 0x0EF4, 0x0EF7, 0x0EF9, 0x0EFB, 0x0EFD
	.half	0x0EFF, 0x0F02, 0x0F04, 0x0F06, 0x0F08, 0x0F0A, 0x0F0C, 0x0F0E
	.half	0x0F11, 0x0F13, 0x0F15, 0x0F17, 0x0F19, 0x0F1B, 0x0F1D, 0x0F1F
	.half	0x0F21, 0x0F23, 0x0F25, 0x0F27, 0x0F29, 0x0F2B, 0x0F2D, 0x0F2F
	.half	0x0F31, 0x0F33, 0x0F35, 0x0F37, 0x0F39, 0x0F3B, 0x0F3D, 0x0F3F
	.half	0x0F41, 0x0F43, 0x0F45, 0x0F46, 0x0F48, 0x0F4A, 0x0F4C, 0x0F4E
	.half	0x0F50, 0x0F51, 0x0F53, 0x0F55, 0x0F57, 0x0F59, 0x0F5A, 0x0F5C
	.half	0x0F5E, 0x0F60, 0x0F61, 0x0F63, 0x0F65, 0x0F67, 0x0F68, 0x0F6A
	.half	0x0F6C, 0x0F6D, 0x0F6F, 0x0F71, 0x0F72, 0x0F74, 0x0F76, 0x0F77
	.half	0x0F79, 0x0F7A, 0x0F7C, 0x0F7D, 0x0F7F, 0x0F81, 0x0F82, 0x0F84
	.half	0x0F85, 0x0F87, 0x0F88, 0x0F8A, 0x0F8B, 0x0F8D, 0x0F8E, 0x0F90
	.half	0x0F91, 0x0F93, 0x0F94, 0x0F95, 0x0F97, 0x0F98, 0x0F9A, 0x0F9B
	.half	0x0F9C, 0x0F9E, 0x0F9F, 0x0FA1, 0x0FA2, 0x0FA3, 0x0FA5, 0x0FA6
	.half	0x0FA7, 0x0FA8, 0x0FAA, 0x0FAB, 0x0FAC, 0x0FAE, 0x0FAF, 0x0FB0
	.half	0x0FB1, 0x0FB3, 0x0FB4, 0x0FB5, 0x0FB6, 0x0FB7, 0x0FB8, 0x0FBA
	.half	0x0FBB, 0x0FBC, 0x0FBD, 0x0FBE, 0x0FBF, 0x0FC0, 0x0FC2, 0x0FC3
	.half	0x0FC4, 0x0FC5, 0x0FC6, 0x0FC7, 0x0FC8, 0x0FC9, 0x0FCA, 0x0FCB
	.half	0x0FCC, 0x0FCD, 0x0FCE, 0x0FCF, 0x0FD0, 0x0FD1, 0x0FD2, 0x0FD3
	.half	0x0FD4, 0x0FD5, 0x0FD5, 0x0FD6, 0x0FD7, 0x0FD8, 0x0FD9, 0x0FDA
	.half	0x0FDB, 0x0FDC, 0x0FDC, 0x0FDD, 0x0FDE, 0x0FDF, 0x0FE0, 0x0FE0
	.half	0x0FE1, 0x0FE2, 0x0FE3, 0x0FE3, 0x0FE4, 0x0FE5, 0x0FE6, 0x0FE6
	.half	0x0FE7, 0x0FE8, 0x0FE8, 0x0FE9, 0x0FEA, 0x0FEA, 0x0FEB, 0x0FEC
	.half	0x0FEC, 0x0FED, 0x0FED, 0x0FEE, 0x0FEF, 0x0FEF, 0x0FF0, 0x0FF0
	.half	0x0FF1, 0x0FF1, 0x0FF2, 0x0FF2, 0x0FF3, 0x0FF3, 0x0FF4, 0x0FF4
	.half	0x0FF5, 0x0FF5, 0x0FF6, 0x0FF6, 0x0FF7, 0x0FF7, 0x0FF8, 0x0FF8
	.half	0x0FF8, 0x0FF9, 0x0FF9, 0x0FF9, 0x0FFA, 0x0FFA, 0x0FFA, 0x0FFB
	.half	0x0FFB, 0x0FFB, 0x0FFC, 0x0FFC, 0x0FFC, 0x0FFC, 0x0FFD, 0x0FFD
	.half	0x0FFD, 0x0FFD, 0x0FFE, 0x0FFE, 0x0FFE, 0x0FFE, 0x0FFE, 0x0FFF
	.half	0x0FFF, 0x0FFF, 0x0FFF, 0x0FFF, 0x0FFF, 0x0FFF, 0x1000, 0x1000
	.half	0x1000, 0x1000, 0x1000, 0x1000, 0x1000, 0x1000, 0x1000, 0x1000
#endif
#ifdef SHELL_V4X
	.globl	gte_atan_table
gte_atan_table:			/* atan(0..1) for ratan2 (libgte/ratan.c, v4.x): 1025 entries, 0x200 = 45 degrees */
	.half	0x0000, 0x0001, 0x0002, 0x0002, 0x0003, 0x0003, 0x0004, 0x0005
	.half	0x0005, 0x0006, 0x0007, 0x0007, 0x0008, 0x0009, 0x0009, 0x000A
	.half	0x000A, 0x000B, 0x000C, 0x000C, 0x000D, 0x000E, 0x000E, 0x000F
	.half	0x0010, 0x0010, 0x0011, 0x0011, 0x0012, 0x0013, 0x0013, 0x0014
	.half	0x0015, 0x0015, 0x0016, 0x0017, 0x0017, 0x0018, 0x0018, 0x0019
	.half	0x001A, 0x001A, 0x001B, 0x001C, 0x001C, 0x001D, 0x001E, 0x001E
	.half	0x001F, 0x001F, 0x0020, 0x0021, 0x0021, 0x0022, 0x0023, 0x0023
	.half	0x0024, 0x0024, 0x0025, 0x0026, 0x0026, 0x0027, 0x0028, 0x0028
	.half	0x0029, 0x002A, 0x002A, 0x002B, 0x002B, 0x002C, 0x002D, 0x002D
	.half	0x002E, 0x002F, 0x002F, 0x0030, 0x0031, 0x0031, 0x0032, 0x0032
	.half	0x0033, 0x0034, 0x0034, 0x0035, 0x0036, 0x0036, 0x0037, 0x0037
	.half	0x0038, 0x0039, 0x0039, 0x003A, 0x003B, 0x003B, 0x003C, 0x003D
	.half	0x003D, 0x003E, 0x003E, 0x003F, 0x0040, 0x0040, 0x0041, 0x0042
	.half	0x0042, 0x0043, 0x0043, 0x0044, 0x0045, 0x0045, 0x0046, 0x0047
	.half	0x0047, 0x0048, 0x0049, 0x0049, 0x004A, 0x004A, 0x004B, 0x004C
	.half	0x004C, 0x004D, 0x004E, 0x004E, 0x004F, 0x004F, 0x0050, 0x0051
	.half	0x0051, 0x0052, 0x0053, 0x0053, 0x0054, 0x0054, 0x0055, 0x0056
	.half	0x0056, 0x0057, 0x0058, 0x0058, 0x0059, 0x0059, 0x005A, 0x005B
	.half	0x005B, 0x005C, 0x005D, 0x005D, 0x005E, 0x005E, 0x005F, 0x0060
	.half	0x0060, 0x0061, 0x0062, 0x0062, 0x0063, 0x0063, 0x0064, 0x0065
	.half	0x0065, 0x0066, 0x0067, 0x0067, 0x0068, 0x0068, 0x0069, 0x006A
	.half	0x006A, 0x006B, 0x006B, 0x006C, 0x006D, 0x006D, 0x006E, 0x006F
	.half	0x006F, 0x0070, 0x0070, 0x0071, 0x0072, 0x0072, 0x0073, 0x0074
	.half	0x0074, 0x0075, 0x0075, 0x0076, 0x0077, 0x0077, 0x0078, 0x0078
	.half	0x0079, 0x007A, 0x007A, 0x007B, 0x007C, 0x007C, 0x007D, 0x007D
	.half	0x007E, 0x007F, 0x007F, 0x0080, 0x0080, 0x0081, 0x0082, 0x0082
	.half	0x0083, 0x0083, 0x0084, 0x0085, 0x0085, 0x0086, 0x0087, 0x0087
	.half	0x0088, 0x0088, 0x0089, 0x008A, 0x008A, 0x008B, 0x008B, 0x008C
	.half	0x008D, 0x008D, 0x008E, 0x008E, 0x008F, 0x0090, 0x0090, 0x0091
	.half	0x0091, 0x0092, 0x0093, 0x0093, 0x0094, 0x0094, 0x0095, 0x0096
	.half	0x0096, 0x0097, 0x0098, 0x0098, 0x0099, 0x0099, 0x009A, 0x009B
	.half	0x009B, 0x009C, 0x009C, 0x009D, 0x009E, 0x009E, 0x009F, 0x009F
	.half	0x00A0, 0x00A1, 0x00A1, 0x00A2, 0x00A2, 0x00A3, 0x00A4, 0x00A4
	.half	0x00A5, 0x00A5, 0x00A6, 0x00A6, 0x00A7, 0x00A8, 0x00A8, 0x00A9
	.half	0x00A9, 0x00AA, 0x00AB, 0x00AB, 0x00AC, 0x00AC, 0x00AD, 0x00AE
	.half	0x00AE, 0x00AF, 0x00AF, 0x00B0, 0x00B1, 0x00B1, 0x00B2, 0x00B2
	.half	0x00B3, 0x00B4, 0x00B4, 0x00B5, 0x00B5, 0x00B6, 0x00B6, 0x00B7
	.half	0x00B8, 0x00B8, 0x00B9, 0x00B9, 0x00BA, 0x00BB, 0x00BB, 0x00BC
	.half	0x00BC, 0x00BD, 0x00BE, 0x00BE, 0x00BF, 0x00BF, 0x00C0, 0x00C0
	.half	0x00C1, 0x00C2, 0x00C2, 0x00C3, 0x00C3, 0x00C4, 0x00C5, 0x00C5
	.half	0x00C6, 0x00C6, 0x00C7, 0x00C7, 0x00C8, 0x00C9, 0x00C9, 0x00CA
	.half	0x00CA, 0x00CB, 0x00CB, 0x00CC, 0x00CD, 0x00CD, 0x00CE, 0x00CE
	.half	0x00CF, 0x00CF, 0x00D0, 0x00D1, 0x00D1, 0x00D2, 0x00D2, 0x00D3
	.half	0x00D3, 0x00D4, 0x00D5, 0x00D5, 0x00D6, 0x00D6, 0x00D7, 0x00D7
	.half	0x00D8, 0x00D9, 0x00D9, 0x00DA, 0x00DA, 0x00DB, 0x00DB, 0x00DC
	.half	0x00DD, 0x00DD, 0x00DE, 0x00DE, 0x00DF, 0x00DF, 0x00E0, 0x00E1
	.half	0x00E1, 0x00E2, 0x00E2, 0x00E3, 0x00E3, 0x00E4, 0x00E4, 0x00E5
	.half	0x00E6, 0x00E6, 0x00E7, 0x00E7, 0x00E8, 0x00E8, 0x00E9, 0x00EA
	.half	0x00EA, 0x00EB, 0x00EB, 0x00EC, 0x00EC, 0x00ED, 0x00ED, 0x00EE
	.half	0x00EF, 0x00EF, 0x00F0, 0x00F0, 0x00F1, 0x00F1, 0x00F2, 0x00F2
	.half	0x00F3, 0x00F4, 0x00F4, 0x00F5, 0x00F5, 0x00F6, 0x00F6, 0x00F7
	.half	0x00F7, 0x00F8, 0x00F8, 0x00F9, 0x00FA, 0x00FA, 0x00FB, 0x00FB
	.half	0x00FC, 0x00FC, 0x00FD, 0x00FD, 0x00FE, 0x00FE, 0x00FF, 0x0100
	.half	0x0100, 0x0101, 0x0101, 0x0102, 0x0102, 0x0103, 0x0103, 0x0104
	.half	0x0104, 0x0105, 0x0106, 0x0106, 0x0107, 0x0107, 0x0108, 0x0108
	.half	0x0109, 0x0109, 0x010A, 0x010A, 0x010B, 0x010B, 0x010C, 0x010D
	.half	0x010D, 0x010E, 0x010E, 0x010F, 0x010F, 0x0110, 0x0110, 0x0111
	.half	0x0111, 0x0112, 0x0112, 0x0113, 0x0113, 0x0114, 0x0114, 0x0115
	.half	0x0116, 0x0116, 0x0117, 0x0117, 0x0118, 0x0118, 0x0119, 0x0119
	.half	0x011A, 0x011A, 0x011B, 0x011B, 0x011C, 0x011C, 0x011D, 0x011D
	.half	0x011E, 0x011E, 0x011F, 0x0120, 0x0120, 0x0121, 0x0121, 0x0122
	.half	0x0122, 0x0123, 0x0123, 0x0124, 0x0124, 0x0125, 0x0125, 0x0126
	.half	0x0126, 0x0127, 0x0127, 0x0128, 0x0128, 0x0129, 0x0129, 0x012A
	.half	0x012A, 0x012B, 0x012B, 0x012C, 0x012C, 0x012D, 0x012D, 0x012E
	.half	0x012E, 0x012F, 0x012F, 0x0130, 0x0130, 0x0131, 0x0131, 0x0132
	.half	0x0133, 0x0133, 0x0134, 0x0134, 0x0135, 0x0135, 0x0136, 0x0136
	.half	0x0137, 0x0137, 0x0138, 0x0138, 0x0139, 0x0139, 0x013A, 0x013A
	.half	0x013B, 0x013B, 0x013C, 0x013C, 0x013D, 0x013D, 0x013E, 0x013E
	.half	0x013F, 0x013F, 0x0140, 0x0140, 0x0141, 0x0141, 0x0142, 0x0142
	.half	0x0142, 0x0143, 0x0143, 0x0144, 0x0144, 0x0145, 0x0145, 0x0146
	.half	0x0146, 0x0147, 0x0147, 0x0148, 0x0148, 0x0149, 0x0149, 0x014A
	.half	0x014A, 0x014B, 0x014B, 0x014C, 0x014C, 0x014D, 0x014D, 0x014E
	.half	0x014E, 0x014F, 0x014F, 0x0150, 0x0150, 0x0151, 0x0151, 0x0152
	.half	0x0152, 0x0153, 0x0153, 0x0154, 0x0154, 0x0154, 0x0155, 0x0155
	.half	0x0156, 0x0156, 0x0157, 0x0157, 0x0158, 0x0158, 0x0159, 0x0159
	.half	0x015A, 0x015A, 0x015B, 0x015B, 0x015C, 0x015C, 0x015D, 0x015D
	.half	0x015D, 0x015E, 0x015E, 0x015F, 0x015F, 0x0160, 0x0160, 0x0161
	.half	0x0161, 0x0162, 0x0162, 0x0163, 0x0163, 0x0164, 0x0164, 0x0164
	.half	0x0165, 0x0165, 0x0166, 0x0166, 0x0167, 0x0167, 0x0168, 0x0168
	.half	0x0169, 0x0169, 0x016A, 0x016A, 0x016A, 0x016B, 0x016B, 0x016C
	.half	0x016C, 0x016D, 0x016D, 0x016E, 0x016E, 0x016F, 0x016F, 0x0170
	.half	0x0170, 0x0170, 0x0171, 0x0171, 0x0172, 0x0172, 0x0173, 0x0173
	.half	0x0174, 0x0174, 0x0174, 0x0175, 0x0175, 0x0176, 0x0176, 0x0177
	.half	0x0177, 0x0178, 0x0178, 0x0179, 0x0179, 0x0179, 0x017A, 0x017A
	.half	0x017B, 0x017B, 0x017C, 0x017C, 0x017D, 0x017D, 0x017D, 0x017E
	.half	0x017E, 0x017F, 0x017F, 0x0180, 0x0180, 0x0181, 0x0181, 0x0181
	.half	0x0182, 0x0182, 0x0183, 0x0183, 0x0184, 0x0184, 0x0184, 0x0185
	.half	0x0185, 0x0186, 0x0186, 0x0187, 0x0187, 0x0187, 0x0188, 0x0188
	.half	0x0189, 0x0189, 0x018A, 0x018A, 0x018B, 0x018B, 0x018B, 0x018C
	.half	0x018C, 0x018D, 0x018D, 0x018E, 0x018E, 0x018E, 0x018F, 0x018F
	.half	0x0190, 0x0190, 0x0191, 0x0191, 0x0191, 0x0192, 0x0192, 0x0193
	.half	0x0193, 0x0193, 0x0194, 0x0194, 0x0195, 0x0195, 0x0196, 0x0196
	.half	0x0196, 0x0197, 0x0197, 0x0198, 0x0198, 0x0199, 0x0199, 0x0199
	.half	0x019A, 0x019A, 0x019B, 0x019B, 0x019B, 0x019C, 0x019C, 0x019D
	.half	0x019D, 0x019D, 0x019E, 0x019E, 0x019F, 0x019F, 0x01A0, 0x01A0
	.half	0x01A0, 0x01A1, 0x01A1, 0x01A2, 0x01A2, 0x01A2, 0x01A3, 0x01A3
	.half	0x01A4, 0x01A4, 0x01A4, 0x01A5, 0x01A5, 0x01A6, 0x01A6, 0x01A6
	.half	0x01A7, 0x01A7, 0x01A8, 0x01A8, 0x01A9, 0x01A9, 0x01A9, 0x01AA
	.half	0x01AA, 0x01AB, 0x01AB, 0x01AB, 0x01AC, 0x01AC, 0x01AD, 0x01AD
	.half	0x01AD, 0x01AE, 0x01AE, 0x01AF, 0x01AF, 0x01AF, 0x01B0, 0x01B0
	.half	0x01B0, 0x01B1, 0x01B1, 0x01B2, 0x01B2, 0x01B2, 0x01B3, 0x01B3
	.half	0x01B4, 0x01B4, 0x01B4, 0x01B5, 0x01B5, 0x01B6, 0x01B6, 0x01B6
	.half	0x01B7, 0x01B7, 0x01B8, 0x01B8, 0x01B8, 0x01B9, 0x01B9, 0x01B9
	.half	0x01BA, 0x01BA, 0x01BB, 0x01BB, 0x01BB, 0x01BC, 0x01BC, 0x01BD
	.half	0x01BD, 0x01BD, 0x01BE, 0x01BE, 0x01BE, 0x01BF, 0x01BF, 0x01C0
	.half	0x01C0, 0x01C0, 0x01C1, 0x01C1, 0x01C2, 0x01C2, 0x01C2, 0x01C3
	.half	0x01C3, 0x01C3, 0x01C4, 0x01C4, 0x01C5, 0x01C5, 0x01C5, 0x01C6
	.half	0x01C6, 0x01C6, 0x01C7, 0x01C7, 0x01C8, 0x01C8, 0x01C8, 0x01C9
	.half	0x01C9, 0x01C9, 0x01CA, 0x01CA, 0x01CB, 0x01CB, 0x01CB, 0x01CC
	.half	0x01CC, 0x01CC, 0x01CD, 0x01CD, 0x01CD, 0x01CE, 0x01CE, 0x01CF
	.half	0x01CF, 0x01CF, 0x01D0, 0x01D0, 0x01D0, 0x01D1, 0x01D1, 0x01D1
	.half	0x01D2, 0x01D2, 0x01D3, 0x01D3, 0x01D3, 0x01D4, 0x01D4, 0x01D4
	.half	0x01D5, 0x01D5, 0x01D5, 0x01D6, 0x01D6, 0x01D7, 0x01D7, 0x01D7
	.half	0x01D8, 0x01D8, 0x01D8, 0x01D9, 0x01D9, 0x01D9, 0x01DA, 0x01DA
	.half	0x01DA, 0x01DB, 0x01DB, 0x01DC, 0x01DC, 0x01DC, 0x01DD, 0x01DD
	.half	0x01DD, 0x01DE, 0x01DE, 0x01DE, 0x01DF, 0x01DF, 0x01DF, 0x01E0
	.half	0x01E0, 0x01E0, 0x01E1, 0x01E1, 0x01E1, 0x01E2, 0x01E2, 0x01E3
	.half	0x01E3, 0x01E3, 0x01E4, 0x01E4, 0x01E4, 0x01E5, 0x01E5, 0x01E5
	.half	0x01E6, 0x01E6, 0x01E6, 0x01E7, 0x01E7, 0x01E7, 0x01E8, 0x01E8
	.half	0x01E8, 0x01E9, 0x01E9, 0x01E9, 0x01EA, 0x01EA, 0x01EA, 0x01EB
	.half	0x01EB, 0x01EB, 0x01EC, 0x01EC, 0x01EC, 0x01ED, 0x01ED, 0x01ED
	.half	0x01EE, 0x01EE, 0x01EE, 0x01EF, 0x01EF, 0x01EF, 0x01F0, 0x01F0
	.half	0x01F0, 0x01F1, 0x01F1, 0x01F1, 0x01F2, 0x01F2, 0x01F2, 0x01F3
	.half	0x01F3, 0x01F3, 0x01F4, 0x01F4, 0x01F4, 0x01F5, 0x01F5, 0x01F5
	.half	0x01F6, 0x01F6, 0x01F6, 0x01F7, 0x01F7, 0x01F7, 0x01F8, 0x01F8
	.half	0x01F8, 0x01F9, 0x01F9, 0x01F9, 0x01FA, 0x01FA, 0x01FA, 0x01FB
	.half	0x01FB, 0x01FB, 0x01FC, 0x01FC, 0x01FC, 0x01FD, 0x01FD, 0x01FD
	.half	0x01FE, 0x01FE, 0x01FE, 0x01FF, 0x01FF, 0x01FF, 0x01FF, 0x0200
	.half	0x0200
	.align	4		/* (to 16 bytes: the table ends an object here) */
#endif
gte_saved_ra:			/* ra across the nested call (not reentrant) */
	.word	0
gte_unused_f14:
	.word	0, 0
gte_matrix_sp:			/* bytes in use on the matrix stack (0x20 per entry) */
	.word	0
gte_matrix_stack:		/* PushMatrix/PopMatrix: 20 entries */
	.space	0x280
gte_push_error_msg:
	.asciiz	"Error: Can't push matrix,stack(max 20) is full!\n"
gte_pop_error_msg:
	.asciiz	"Error: Can't pop matrix,stack is empty!\n"
gte_not_impl_msg:
	.asciiz	"This function is not implemented.\n"
