/*
 * Sony libgte, assembly part: matrix algebra, perspective transformation, lighting and depth
 * cueing, built on the GTE (cop2). Prototypes below are the Psy-Q ones where the function is a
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
	mfc2	t3, $9	/* t3 = IR1 (repeat of previous insn) */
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
	mfc2	t6, $9	/* t6 = IR1 (repeat of previous insn) */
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
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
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
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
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
	mfc2	t3, $9	/* t3 = IR1 (repeat of previous insn) */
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
	mfc2	t6, $9	/* t6 = IR1 (repeat of previous insn) */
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
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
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
	mfc2	t3, $9	/* t3 = IR1 (repeat of previous insn) */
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
	mfc2	t6, $9	/* t6 = IR1 (repeat of previous insn) */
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
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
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
	ctc2	zero, $5	/* TRX = zero (repeat of previous insn) */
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
	mfc2	t3, $9	/* t3 = IR1 (repeat of previous insn) */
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
	mfc2	t6, $9	/* t6 = IR1 (repeat of previous insn) */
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
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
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
	ctc2	zero, $5	/* TRX = zero (repeat of previous insn) */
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
	mfc2	t3, $9	/* t3 = IR1 (repeat of previous insn) */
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
	mfc2	t6, $9	/* t6 = IR1 (repeat of previous insn) */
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
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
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
	mfc2	t3, $9	/* t3 = IR1 (repeat of previous insn) */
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
	mfc2	t6, $9	/* t6 = IR1 (repeat of previous insn) */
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
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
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
	ctc2	zero, $5	/* TRX = zero (repeat of previous insn) */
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
	mfc2	t3, $9	/* t3 = IR1 (repeat of previous insn) */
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
	mfc2	t6, $9	/* t6 = IR1 (repeat of previous insn) */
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
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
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
	swc2	$9, 0x0(a2)	/* IR1 -> 0x0(a2) (repeat of previous insn) */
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
	swc2	$9, 0x0(a1)	/* IR1 -> 0x0(a1) (repeat of previous insn) */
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
 * 0x280 = 20 entries). If full, calls the printf hook (func_8005A950) with the error string at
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
	bnez	$at, L8004DBF4
	sw	ra, gte_saved_ra	/* save ra in a static (in bnez delay slot) */
	.word	LUI_A0_GTE_ERROR_MSG		/* lui a0, %hi(gte_push_error_msg); split pair */
	jal	func_8005A950	/* printf hook: error message */
	.word	ADDIU_A0_PUSH_ERROR_MSG		/* addiu a0, a0, %lo(gte_push_error_msg); split pair */
	lw	ra, gte_saved_ra
	nop
	j	ra
	nop
L8004DBF4:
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
	bgtz	t6, L8004DC90	/* depth > 0: something to pop */
	sw	ra, gte_saved_ra	/* save ra in a static (in bnez delay slot) */
	.word	LUI_A0_GTE_ERROR_MSG		/* lui a0, %hi(gte_pop_error_msg); split pair */
	jal	func_8005A950	/* printf hook: error message */
	.word	ADDIU_A0_POP_ERROR_MSG		/* addiu a0, a0, %lo(gte_pop_error_msg); split pair */
	lw	ra, gte_saved_ra
	nop
	j	ra
	nop
L8004DC90:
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
	swc2	$14, 0x0(a1)	/* SXY2 -> 0x0(a1) (repeat of previous insn) */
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
	swc2	$12, 0x0(a3)	/* SXY0 -> 0x0(a3) (repeat of previous insn) */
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
	swc2	$25, 0x0(a1)	/* MAC1 -> 0x0(a1) (repeat of previous insn) */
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
	swc2	$25, 0x0(a1)	/* MAC1 -> 0x0(a1) (repeat of previous insn) */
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
	swc2	$9, 0x0(a1)	/* IR1 -> 0x0(a1) (repeat of previous insn) */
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
	swc2	$9, 0x0(a1)	/* IR1 -> 0x0(a1) (repeat of previous insn) */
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
	swc2	$22, 0x0(a3)	/* RGB2 -> 0x0(a3) (repeat of previous insn) */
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
	swc2	$22, 0x0(a2)	/* RGB2 -> 0x0(a2) (repeat of previous insn) */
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
	swc2	$20, 0x0(t0)	/* RGB0 -> 0x0(t0) (repeat of previous insn) */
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
	swc2	$22, 0x0(a2)	/* RGB2 -> 0x0(a2) (repeat of previous insn) */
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
	swc2	$9, 0x0(a1)	/* IR1 -> 0x0(a1) (repeat of previous insn) */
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
	swc2	$25, 0x0(a1)	/* MAC1 -> 0x0(a1) (repeat of previous insn) */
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
	swc2	$22, 0x0(a1)	/* RGB2 -> 0x0(a1) (repeat of previous insn) */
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
	swc2	$20, 0x0(a3)	/* RGB0 -> 0x0(a3) (repeat of previous insn) */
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
	swc2	$22, 0x0(a3)	/* RGB2 -> 0x0(a3) (repeat of previous insn) */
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
	swc2	$20, 0x0(t0)	/* RGB0 -> 0x0(t0) (repeat of previous insn) */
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
	swc2	$22, 0x0(a2)	/* RGB2 -> 0x0(a2) (repeat of previous insn) */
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
	swc2	$20, 0x0(t0)	/* RGB0 -> 0x0(t0) (repeat of previous insn) */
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
	swc2	$22, 0x0(a3)	/* RGB2 -> 0x0(a3) (repeat of previous insn) */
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
	swc2	$22, 0x0(a2)	/* RGB2 -> 0x0(a2) (repeat of previous insn) */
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
	mfc2	v0, $24	/* v0 = MAC0 (repeat of previous insn) */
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
	mfc2	v0, $24	/* v0 = MAC0 (repeat of previous insn) */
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
	mfc2	v0, $24	/* v0 = MAC0 (repeat of previous insn) */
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
	mfc2	v0, $24	/* v0 = MAC0 (repeat of previous insn) */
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
	mfc2	v0, $24	/* v0 = MAC0 (repeat of previous insn) */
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
	mfc2	v0, $7	/* v0 = OTZ (repeat of previous insn) */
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
	mfc2	v0, $7	/* v0 = OTZ (repeat of previous insn) */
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
	mfc2	v0, $7	/* v0 = OTZ (repeat of previous insn) */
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
	mfc2	v0, $7	/* v0 = OTZ (repeat of previous insn) */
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
	swc2	$25, 0x0(a2)	/* MAC1 -> 0x0(a2) (repeat of previous insn) */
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
	swc2	$25, 0x0(a2)	/* MAC1 -> 0x0(a2) (repeat of previous insn) */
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
L8004E3D8:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	nop
	RTPS	/* RTPS: V0 -> SXY2, SZ3, IR0 (depth cue), MAC0 */
	addi	a0, a0, 0x8
	cfc2	v1, $31	/* v1 = FLAG */
	swc2	$12, 0x0(a1)	/* SXY0 (older vertex; SXY2 would be reg 14) */
	swc2	$8, 0x0(a2)	/* IR0 (depth cue) -> sz[i] */
	cfc2	t1, $31	/* t1 = FLAG */
	addi	a1, a1, 0x4
	sw	t1, 0x0(a3)
	addi	a2, a2, 0x4
	addi	a3, a3, 0x4
	addi	t0, t0, -0x1
	bgtz	t0, L8004E3D8	/* loop while --n > 0 */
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
L8004E428:
	lwc2	$0, 0x0(a0)	/* VXY0 (vx,vy) <- 0x0(a0) */
	lwc2	$1, 0x4(a0)	/* VZ0 (vz) <- 0x4(a0) */
	lwc2	$2, 0x8(a0)	/* VXY1 (vx,vy) <- 0x8(a0) */
	lwc2	$3, 0xC(a0)	/* VZ1 (vz) <- 0xC(a0) */
	lwc2	$2, 0x10(a0)	/* VXY1 again (V2 = regs 4,5 never loaded) */
	lwc2	$3, 0x14(a0)	/* VZ1 again (see header) */
	nop
	RTPT	/* RTPT: V0-V2 -> SXY0-2, SZ1-3, IR0 (last vertex) */
	addi	a0, a0, 0x18
	cfc2	v1, $31	/* v1 = FLAG */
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
	bgtz	t0, L8004E428	/* loop while --n > 0 */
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
	swc2	$12, 0x0(t0)	/* SXY0 -> 0x0(t0) (repeat of previous insn) */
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
	swc2	$14, 0x0(t0)	/* SXY2 -> 0x0(t0) (repeat of previous insn) */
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
	swc2	$12, 0x0(a3)	/* SXY0 -> 0x0(a3) (repeat of previous insn) */
	swc2	$13, 0x0(t0)	/* SXY1 -> 0x0(t0) */
	swc2	$14, 0x0(t1)	/* SXY2 -> 0x0(t1) */
	cfc2	t0, $31	/* t0 = FLAG */
	swc2	$8, 0x0(t2)	/* IR0 -> 0x0(t2) */
	sw	t0, 0x0(t3)
	AVSZ3	/* AVSZ3: OTZ = (ZSF3*(SZ1+SZ2+SZ3)) >> 12 */
	mfc2	v0, $7	/* v0 = OTZ */
	mfc2	v0, $7	/* v0 = OTZ (repeat of previous insn) */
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
	swc2	$12, 0x0(t0)	/* SXY0 -> 0x0(t0) (repeat of previous insn) */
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
	swc2	$14, 0x0(t0)	/* SXY2 -> 0x0(t0) (repeat of previous insn) */
	cfc2	t0, $31	/* t0 = FLAG */
	swc2	$8, 0x0(t1)	/* IR0 -> 0x0(t1) */
	or	t0, t0, v1	/* combined FLAG of RTPT and RTPS */
	sw	t0, 0x0(t2)
	AVSZ4	/* AVSZ4: OTZ = (ZSF4*(SZ0+SZ1+SZ2+SZ3)) >> 12 */
	mfc2	v0, $7	/* v0 = OTZ */
	mfc2	v0, $7	/* v0 = OTZ (repeat of previous insn) */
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
	cfc2	v0, $31	/* v0 = FLAG (repeat of previous insn) */
	nop
	sw	v0, 0x0(a1)
	NCLIP	/* NCLIP: MAC0 = signed area of SXY0,SXY1,SXY2 */
	mfc2	v0, $24	/* v0 = MAC0 */
	mfc2	v0, $24	/* v0 = MAC0 (repeat of previous insn) */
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
	cfc2	v0, $31	/* v0 = FLAG (repeat of previous insn) */
	nop
	NCLIP	/* NCLIP: MAC0 = signed area of SXY0,SXY1,SXY2 */
	sw	v0, 0x0(t0)
	nop
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	mfc2	v0, $24	/* v0 = MAC0 */
	mfc2	v0, $24	/* v0 = MAC0 (repeat of previous insn) */
	nop
	bgtz	v0, L8004E68C	/* MAC0 > 0: visible, store results */
	nop
	b	L8004E6AC
	nop
L8004E68C:
	swc2	$12, 0x0(a3)	/* SXY0 -> 0x0(a3) */
	swc2	$13, 0x0(t0)	/* SXY1 -> 0x0(t0) */
	swc2	$14, 0x0(t1)	/* SXY2 -> 0x0(t1) */
	swc2	$8, 0x0(t2)	/* IR0 -> 0x0(t2) */
	mfc2	t0, $19	/* t0 = SZ3 */
	lw	t1, 0x1C(sp)
	sra	t0, t0, 2	/* otz = SZ3 >> 2 */
	sw	t0, 0x0(t1)
L8004E6AC:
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
	cfc2	v1, $31	/* v1 = FLAG (repeat of previous insn) */
	nop
	NCLIP	/* NCLIP: MAC0 = signed area of SXY0,SXY1,SXY2 */
	sw	v1, 0x0(t0)
	nop
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	mfc2	v0, $24	/* v0 = MAC0 */
	mfc2	v0, $24	/* v0 = MAC0 (repeat of previous insn) */
	nop
	bgtz	v0, L8004E718	/* MAC0 > 0: visible, continue with v3 */
	nop
	b	L8004E768
	nop
L8004E718:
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
	swc2	$14, 0x0(t0)	/* SXY2 -> 0x0(t0) (repeat of previous insn) */
	mfc2	t4, $19	/* t4 = SZ3 */
	swc2	$8, 0x0(t1)	/* IR0 -> 0x0(t1) */
	cfc2	v0, $31	/* v0 = FLAG */
	sra	t4, t4, 2	/* otz = SZ3 >> 2 */
	sw	t4, 0x0(t2)
	or	v0, v0, v1	/* combined FLAG (also left in v0 as return) */
	sw	v0, 0x0(t3)
L8004E768:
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
	cfc2	t1, $31	/* t1 = FLAG (repeat of previous insn) */
	nop
	sw	t1, 0x0(t0)
	NCLIP	/* NCLIP: MAC0 = signed area of SXY0,SXY1,SXY2 */
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	mfc2	v0, $24	/* v0 = MAC0 */
	mfc2	v0, $24	/* v0 = MAC0 (repeat of previous insn) */
	nop
	bgtz	v0, L8004E7D0	/* MAC0 > 0: visible */
	nop
	b	L8004E7FC
	nop
L8004E7D0:
	swc2	$12, 0x0(a3)	/* SXY0 -> 0x0(a3) */
	swc2	$13, 0x0(t0)	/* SXY1 -> 0x0(t0) */
	swc2	$14, 0x0(t1)	/* SXY2 -> 0x0(t1) */
	swc2	$8, 0x0(t2)	/* IR0 -> 0x0(t2) */
	nop
	AVSZ3	/* AVSZ3: OTZ = (ZSF3*(SZ1+SZ2+SZ3)) >> 12 */
	lw	t1, 0x1C(sp)
	mfc2	t0, $7	/* t0 = OTZ */
	mfc2	t0, $7	/* t0 = OTZ (repeat of previous insn) */
	nop
	sw	t0, 0x0(t1)
L8004E7FC:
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
	cfc2	v0, $31	/* v0 = FLAG (repeat of previous insn) */
	nop
	sw	v0, 0x0(t0)
	NCLIP	/* NCLIP: MAC0 = signed area of SXY0,SXY1,SXY2 */
	mfc2	t1, $24	/* t1 = MAC0 */
	mfc2	t1, $24	/* t1 = MAC0 (repeat of previous insn) */
	lw	t0, 0x1C(sp)
	nop
	sw	t1, 0x0(t0)
	bltz	t1, L8004E860	/* MAC0 < 0: drawn (opposite sense to the others) */
	nop
	li	v0, -0x1	/* culled: return -1 */
	b	L8004E8A8
L8004E860:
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
	mfc2	t0, $7	/* t0 = OTZ (repeat of previous insn) */
	lw	t1, 0x20(sp)
	nop
	sw	t0, 0x0(t1)
	li	v0, 0x0	/* drawn: return 0 */
L8004E8A8:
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
	cfc2	v1, $31	/* v1 = FLAG (repeat of previous insn) */
	nop
	sw	v1, 0x0(t0)
	NCLIP	/* NCLIP: MAC0 = signed area of SXY0,SXY1,SXY2 */
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	mfc2	v0, $24	/* v0 = MAC0 */
	mfc2	v0, $24	/* v0 = MAC0 (repeat of previous insn) */
	nop
	bgtz	v0, L8004E910	/* MAC0 > 0: visible */
	nop
	b	L8004E968
	nop
L8004E910:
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
	swc2	$14, 0x0(t0)	/* SXY2 -> 0x0(t0) (repeat of previous insn) */
	cfc2	t3, $31	/* t3 = FLAG */
	swc2	$8, 0x0(t1)	/* IR0 -> 0x0(t1) */
	or	t3, t3, v1	/* combined FLAG of RTPT and RTPS */
	sw	t3, 0x0(t2)
	AVSZ4	/* AVSZ4: OTZ = (ZSF4*(SZ0+SZ1+SZ2+SZ3)) >> 12 */
	lw	t1, 0x24(sp)
	mfc2	t0, $7	/* t0 = OTZ */
	mfc2	t0, $7	/* t0 = OTZ (repeat of previous insn) */
	nop
	sw	t0, 0x0(t1)
L8004E968:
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
	swc2	$14, 0x0(a3)	/* SXY2 -> 0x0(a3) */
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
	swc2	$22, 0x0(t0)	/* RGB2 -> 0x0(t0) */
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
	swc2	$12, 0x0(t0)	/* SXY0 -> 0x0(t0) (repeat of previous insn) */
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
	swc2	$20, 0x0(t0)	/* RGB0 -> 0x0(t0) (repeat of previous insn) */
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
	cfc2	t1, $31	/* t1 = FLAG (repeat of previous insn) */
	nop
	sw	t1, 0x0(t0)
	NCLIP	/* NCLIP: MAC0 = signed area of SXY0,SXY1,SXY2 */
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	mfc2	v0, $24	/* v0 = MAC0 */
	mfc2	v0, $24	/* v0 = MAC0 (repeat of previous insn) */
	nop
	bgtz	v0, L8004EAC8	/* MAC0 > 0: visible */
	nop
	b	L8004EB3C
L8004EAC8:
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
	swc2	$12, 0x0(t0)	/* SXY0 -> 0x0(t0) (repeat of previous insn) */
	swc2	$13, 0x0(t1)	/* SXY1 -> 0x0(t1) */
	swc2	$14, 0x0(t2)	/* SXY2 -> 0x0(t2) */
	swc2	$20, 0x0(t3)	/* RGB0 -> 0x0(t3) */
	swc2	$21, 0x0(t4)	/* RGB1 -> 0x0(t4) */
	swc2	$22, 0x0(t5)	/* RGB2 -> 0x0(t5) */
	nop
	AVSZ3	/* AVSZ3: OTZ = (ZSF3*(SZ1+SZ2+SZ3)) >> 12 */
	lw	t1, 0x34(sp)
	mfc2	t0, $7	/* t0 = OTZ */
	mfc2	t0, $7	/* t0 = OTZ (repeat of previous insn) */
	nop
	sw	t0, 0x0(t1)
L8004EB3C:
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
	cfc2	t1, $31	/* t1 = FLAG (repeat of previous insn) */
	nop
	sw	t1, 0x0(t0)
	NCLIP	/* NCLIP: MAC0 = signed area of SXY0,SXY1,SXY2 */
	lw	t0, 0x10(sp)
	lw	t1, 0x14(sp)
	lw	t2, 0x18(sp)
	mfc2	v0, $24	/* v0 = MAC0 */
	mfc2	v0, $24	/* v0 = MAC0 (repeat of previous insn) */
	nop
	bgtz	v0, L8004EBA0	/* MAC0 > 0: visible */
	nop
	b	L8004EC14
L8004EBA0:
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
	swc2	$12, 0x0(t0)	/* SXY0 -> 0x0(t0) (repeat of previous insn) */
	swc2	$13, 0x0(t1)	/* SXY1 -> 0x0(t1) */
	swc2	$14, 0x0(t2)	/* SXY2 -> 0x0(t2) */
	swc2	$20, 0x0(t3)	/* RGB0 -> 0x0(t3) */
	swc2	$21, 0x0(t4)	/* RGB1 -> 0x0(t4) */
	swc2	$22, 0x0(t5)	/* RGB2 -> 0x0(t5) */
	nop
	AVSZ3	/* AVSZ3: OTZ = (ZSF3*(SZ1+SZ2+SZ3)) >> 12 */
	lw	t1, 0x34(sp)
	mfc2	t0, $7	/* t0 = OTZ */
	mfc2	t0, $7	/* t0 = OTZ (repeat of previous insn) */
	nop
	sw	t0, 0x0(t1)
L8004EC14:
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
	cfc2	v0, $31	/* v0 = FLAG (repeat of previous insn) */
	nop
	sw	v0, 0x0(t0)
	lwc2	$0, 0x0(a1)	/* VXY0 (vx,vy) <- 0x0(a1) */
	lwc2	$1, 0x4(a1)	/* VZ0 (vz) <- 0x4(a1) */
	nop
	MVMVA(1, 1, 0, 3, 1)	/* MVMVA: LLM*V0 -> MAC1-3, IR1-3 >>12, IR >= 0 */
	lw	t0, 0x14(sp)
L8004EC54:
	SQR(1)	/* SQR: IR1-3 = IR1-3 squared (>>12) */
	addi	t0, t0, -0x1
	bgtz	t0, L8004EC54	/* do-while: SQR n times (at least once) */
	nop
	lwc2	$6, 0x0(a2)	/* RGBC <- 0x0(a2) */
	nop
	CDP	/* CDP: colour (RGBC*IR, BK, LCM) with depth cue (IR0) -> RGB2 */
	lw	t0, 0x10(sp)
	swc2	$14, 0x0(a3)	/* SXY2 -> 0x0(a3) */
	swc2	$14, 0x0(a3)	/* SXY2 -> 0x0(a3) (repeat of previous insn) */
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
L8004ECA4:
	SQR(1)	/* SQR: IR1-3 = IR1-3 squared (>>12) */
	addi	t0, t0, -0x1
	bgtz	t0, L8004ECA4	/* do-while: SQR n times (at least once) */
	nop
	lwc2	$6, 0x0(a1)	/* RGBC <- 0x0(a1) */
	mtc2	a2, $8	/* IR0 = a2 */
	nop
	CDP	/* CDP: colour (RGBC*IR, BK, LCM) with depth cue (IR0) -> RGB2 */
	swc2	$22, 0x0(a3)	/* RGB2 -> 0x0(a3) */
	swc2	$22, 0x0(a3)	/* RGB2 -> 0x0(a3) (repeat of previous insn) */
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
L8004ECE8:
	SQR(1)	/* SQR: IR1-3 = IR1-3 squared (>>12) */
	addi	t0, t0, -0x1
	bgtz	t0, L8004ECE8	/* do-while: SQR n times (at least once) */
	nop
	lwc2	$6, 0x0(a1)	/* RGBC <- 0x0(a1) */
	nop
	CC	/* CC: BK + LCM*IR, times RGBC -> RGB2 */
	swc2	$22, 0x0(a2)	/* RGB2 -> 0x0(a2) */
	swc2	$22, 0x0(a2)	/* RGB2 -> 0x0(a2) (repeat of previous insn) */
	j	ra
	nop
	nop
	nop
	nop
	.end	ColorMatCol

/* data: the sine table (rsin/rcos, libgte/regmat.c), the matrix stack and its messages */
	.data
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
