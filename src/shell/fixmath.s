/*
 * The shell's own fixed-point helpers (not Psy-Q code): GTE start-up, weighted sums and
 * interpolation of 3-vectors and colours, integer square root / reciprocal square root, and vector
 * normalisation. Fixed point throughout: 0x1000 = 1.0 (12-bit fraction).
 *
 * Two techniques are used. (1) The GTE as a scalar*vector multiplier: IR0 holds the scalar,
 * IR1-IR3 the vector, and GPF/GPL (general purpose interpolation, with or without adding the
 * previous MAC) or INTPL (blend toward the far colour FC) do three multiplies at once; results
 * are read back from IR1-IR3. Note IR1-IR3 are 16-bit, so 32-bit vector variants truncate their
 * results to 16 bits. (2) The GTE leading-zero counter: write LZCS (data reg 30), read LZCR
 * (data reg 31) to normalise a value before a table lookup (sqrt / 1/sqrt tables in .data).
 *
 * Usage: intro.c calls fx_init_gte; regmat.c's gte_matrix_orthonormalise calls
 * fx_vec32_normalize. No caller of the other functions was found in the decompiled C, so they
 * are probably either unused library code or called from code not yet decompiled.
 *
 * Several functions return mfc2 $31, which is LZCR (a data register), not the FLAG control
 * register (that needs cfc2 $31). The value is then meaningless; presumably the author meant
 * FLAG. The return value is unused as far as is known.
 */
#include "regdef.h"
#include "version.h"

/*
 * Split %hi/%lo pairs are spelled out as words (the assembler has no %lo): their low halves are
 * this shell's data addresses (the US v2.1/v2.2 shell's data sits 0x40 lower, SCPH-5903's 0x110
 * higher, the US v2.0 shell's 0x690 lower).
 */
#ifdef SHELL_US21
#define LH_T5_FX_SQRT_TABLE	0x85AD83C4
#define LH_T5_FX_RSQRT_TABLE	0x85AD8544
#elif defined(SHELL_EU21)	/* (the European v2.1/v2.2 shell's tables are at 0x80075DA4) */
#define LUI_T5_FX_TABLE		0x3C0D8007
#define LH_T5_FX_SQRT_TABLE	0x85AD5DA4
#define LH_T5_FX_RSQRT_TABLE	0x85AD5F24
#elif defined(SHELL_EU30)	/* (European v3.0: 0x80075F54) */
#define LUI_T5_FX_TABLE		0x3C0D8007
#define LH_T5_FX_SQRT_TABLE	0x85AD5F54
#define LH_T5_FX_RSQRT_TABLE	0x85AD60D4
#elif defined(SHELL_EU20)	/* (European v2.0: 0x80075A74) */
#define LUI_T5_FX_TABLE		0x3C0D8007
#define LH_T5_FX_SQRT_TABLE	0x85AD5A74
#define LH_T5_FX_RSQRT_TABLE	0x85AD5BF4
#elif defined(SHELL_VCD22)	/* (0x110 higher) */
#define LH_T5_FX_SQRT_TABLE	0x85AD8514
#define LH_T5_FX_RSQRT_TABLE	0x85AD8694
#elif defined(SHELL_US20)	/* (0x690 lower: below 0x80078000, so the %hi changes too) */
#define LUI_T5_FX_TABLE		0x3C0D8007
#define LH_T5_FX_SQRT_TABLE	0x85AD7D74
#define LH_T5_FX_RSQRT_TABLE	0x85AD7EF4
#elif defined(SHELL_JP21) || defined(SHELL_DTLH1100)
#define LH_T5_FX_SQRT_TABLE	0x85ADB1D4	/* (the Japanese v2.1/v2.2 shell's data: 0x2DD0 higher) */
#define LH_T5_FX_RSQRT_TABLE	0x85ADB354
#elif defined(SHELL_JP30)
#define LH_T5_FX_SQRT_TABLE	0x85ADB1A4	/* (the Japanese v3.0 shell's: 0x2DA0 higher) */
#define LH_T5_FX_RSQRT_TABLE	0x85ADB324
#elif defined(SHELL_V40)	/* (v4.0J: 0x80089B04) */
#define LUI_T5_FX_TABLE		0x3C0D8009
#define LH_T5_FX_SQRT_TABLE	0x85AD9B04
#define LH_T5_FX_RSQRT_TABLE	0x85AD9C84
#elif defined(SHELL_V43)	/* (v4.3J: 0x8008E6C4) */
#define LUI_T5_FX_TABLE		0x3C0D8009
#define LH_T5_FX_SQRT_TABLE	0x85ADE6C4
#define LH_T5_FX_RSQRT_TABLE	0x85ADE844
#elif defined(SHELL_V44)	/* (v4.4: 0x8008E6E4) */
#define LUI_T5_FX_TABLE		0x3C0D8009
#define LH_T5_FX_SQRT_TABLE	0x85ADE6E4
#define LH_T5_FX_RSQRT_TABLE	0x85ADE864
#elif defined(SHELL_V45)	/* (v4.5: 0x8008E6F4) */
#define LUI_T5_FX_TABLE		0x3C0D8009
#define LH_T5_FX_SQRT_TABLE	0x85ADE6F4
#define LH_T5_FX_RSQRT_TABLE	0x85ADE874
#elif defined(SHELL_V41)	/* (v4.1: 0x80088AA4) */
#define LUI_T5_FX_TABLE		0x3C0D8009
#define LH_T5_FX_SQRT_TABLE	0x85AD8AA4
#define LH_T5_FX_RSQRT_TABLE	0x85AD8C24
#elif defined(SHELL_JP10)	/* (Japanese v1.0: 0x8007B2D4) */
#define LH_T5_FX_SQRT_TABLE	0x85ADB2D4
#define LH_T5_FX_RSQRT_TABLE	0x85ADB454
#elif defined(SHELL_JP11)	/* (Japanese v1.1: 0x80079FD4) */
#define LH_T5_FX_SQRT_TABLE	0x85AD9FD4
#define LH_T5_FX_RSQRT_TABLE	0x85ADA154
#else
#define LH_T5_FX_SQRT_TABLE	0x85AD8404
#define LH_T5_FX_RSQRT_TABLE	0x85AD8584
#endif
#ifndef LUI_T5_FX_TABLE
#define LUI_T5_FX_TABLE		0x3C0D8008
#endif
#include "gte.h"

	.set	noreorder
	.set	noat
	.text

/*
 * void fx_init_gte(void)
 * Enable the GTE and give it the shell's default projection set-up. Sets CU2 (bit 30) in the
 * COP0 status register so cop2 instructions are legal, then writes:
 *   ZSF3 = 0x155 (341 = 1024/3) and ZSF4 = 0x100 (256 = 1024/4): AVSZ3/AVSZ4 therefore map
 *          the depth sum onto a 1024-entry ordering table (intro.c's OT has 0x400 entries);
 *   H    = 0x3E8 (1000), the projection plane distance;
 *   DQA  = -0x1062 (-4194), DQB = 0x1400000: depth-cue slope and offset;
 *   OFX  = OFY = 0.
 * intro_run_scene overrides H and the offsets right afterwards with SetGeomScreen/Offset.
 */
	.ent	fx_init_gte
	.globl	fx_init_gte
fx_init_gte:
	nop
	mfc0	v0, $12	/* COP0 Status */
	lui	v1, (0x40000000 >> 16)	/* bit 30 = CU2 (cop2 usable) */
	or	v0, v0, v1
	mtc0	v0, $12	/* Status |= CU2 */
	nop
	li	t0, 0x155	/* 341 = 1024 / 3 */
	ctc2	t0, $29	/* ZSF3 = t0 */
	nop
	li	t0, 0x100	/* 256 = 1024 / 4 */
	ctc2	t0, $30	/* ZSF4 = t0 */
	nop
	li	t0, 0x3E8	/* H = 1000 */
	ctc2	t0, $26	/* H = t0 */
	nop
	li	t0, -0x1062	/* DQA = -4194 */
	ctc2	t0, $27	/* DQA = t0 */
	nop
	lui	t0, (0x1400000 >> 16)	/* DQB = 0x01400000 */
	ctc2	t0, $28	/* DQB = t0 */
	nop
	ctc2	zero, $24	/* OFX = zero */
	ctc2	zero, $25	/* OFY = zero */
	nop
	j	ra
	nop
	.end	fx_init_gte

/*
 * int fx_vec32_weighted_sum(VECTOR *a, VECTOR *b, long s1, long s2, VECTOR *out)
 * out = (a*s1 + b*s2) >> 12, element-wise on 3-vectors of 32-bit words (out passed on the stack
 * at 0x10(sp)). GPF(1) computes MAC = IR*IR0 >> 12 for the first term, GPL(1) adds the second
 * term (MAC + IR*IR0, then >> 12). The operands are loaded straight into IR1-IR3 with lwc2, so
 * they are effectively 16-bit values; the result is read back from IR1-IR3 (saturated to
 * 16 bits) and stored as three words. Returns mfc2 $31 = LZCR (see file header).
 */
	.ent	fx_vec32_weighted_sum
	.globl	fx_vec32_weighted_sum
fx_vec32_weighted_sum:
	mtc2	a2, $8	/* IR0 = s1 */
	lwc2	$9, 0x0(a0)	/* IR1 <- 0x0(a0) */
	lwc2	$10, 0x4(a0)	/* IR2 <- 0x4(a0) */
	lwc2	$11, 0x8(a0)	/* IR3 <- 0x8(a0) */
	nop
	GPF(1)	/* GPF: IR1-3*IR0 -> MAC1-3, IR1-3 (>>12) */
	mfc2	v0, $31	/* v0 = LZCR (data 31; FLAG would need cfc2) */
	mtc2	a3, $8	/* IR0 = s2 */
	lwc2	$9, 0x0(a1)	/* IR1 <- 0x0(a1) */
	lwc2	$10, 0x4(a1)	/* IR2 <- 0x4(a1) */
	lwc2	$11, 0x8(a1)	/* IR3 <- 0x8(a1) */
	nop
	GPL(1)	/* GPL: MAC1-3 + IR1-3*IR0 -> MAC1-3, IR1-3 (>>12) */
	lw	t0, 0x10(sp)
	nop
	swc2	$9, 0x0(t0)	/* IR1 -> 0x0(t0) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$9, 0x0(t0)	/* IR1 -> 0x0(t0) (repeat of previous insn) */
#endif
	swc2	$10, 0x4(t0)	/* IR2 -> 0x4(t0) */
	swc2	$11, 0x8(t0)	/* IR3 -> 0x8(t0) */
	j	ra
	nop
	.end	fx_vec32_weighted_sum

/*
 * int fx_vec32_weighted_sum_raw(VECTOR *a, VECTOR *b, long s1, long s2, VECTOR *out)
 * Same as fx_vec32_weighted_sum but with sf = 0 (GPF(0)/GPL(0)): no >> 12, so out = a*s1 + b*s2
 * (IR-saturated to 16 bits). Use when s1/s2 are plain integers rather than 4.12 fractions.
 */
	.ent	fx_vec32_weighted_sum_raw
	.globl	fx_vec32_weighted_sum_raw
fx_vec32_weighted_sum_raw:
	mtc2	a2, $8	/* IR0 = s1 */
	lwc2	$9, 0x0(a0)	/* IR1 <- 0x0(a0) */
	lwc2	$10, 0x4(a0)	/* IR2 <- 0x4(a0) */
	lwc2	$11, 0x8(a0)	/* IR3 <- 0x8(a0) */
	nop
	GPF(0)	/* GPF: IR1-3*IR0 -> MAC1-3, IR1-3 (no shift) */
	mfc2	v0, $31	/* v0 = LZCR (data 31; FLAG would need cfc2) */
	mtc2	a3, $8	/* IR0 = s2 */
	lwc2	$9, 0x0(a1)	/* IR1 <- 0x0(a1) */
	lwc2	$10, 0x4(a1)	/* IR2 <- 0x4(a1) */
	lwc2	$11, 0x8(a1)	/* IR3 <- 0x8(a1) */
	nop
	GPL(0)	/* GPL: MAC1-3 + IR1-3*IR0 -> MAC1-3, IR1-3 (no shift) */
	lw	t0, 0x10(sp)
	nop
	swc2	$9, 0x0(t0)	/* IR1 -> 0x0(t0) */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	swc2	$9, 0x0(t0)	/* IR1 -> 0x0(t0) (repeat of previous insn) */
#endif
	swc2	$10, 0x4(t0)	/* IR2 -> 0x4(t0) */
	swc2	$11, 0x8(t0)	/* IR3 -> 0x8(t0) */
	j	ra
	nop
	.end	fx_vec32_weighted_sum_raw

/*
 * int fx_vec16_weighted_sum(SVECTOR *a, SVECTOR *b, long s1, long s2, SVECTOR *out)
 * out = (a*s1 + b*s2) >> 12 for 16-bit 3-vectors (6 bytes: x,y packed in the first word, z in
 * the low half of the second). The integer code unpacks each vector: x = word0 & 0xFFFF
 * (zero-extended, not sign-extended), y = word0 >> 16 (arithmetic), z = word1 & 0xFFFF, writes
 * them to IR1-IR3, runs GPF(1) then GPL(1), and re-packs IR1-IR3 as (x & 0xFFFF) | y << 16 and
 * a z word. Returns LZCR (see file header).
 */
	.ent	fx_vec16_weighted_sum
	.globl	fx_vec16_weighted_sum
fx_vec16_weighted_sum:
	lw	t0, 0x0(a0)
	lw	t2, 0x4(a0)
	sra	t1, t0, 16
	andi	t0, t0, 0xFFFF
	andi	t2, t2, 0xFFFF
	mtc2	a2, $8	/* IR0 = s1 */
	mtc2	t0, $9	/* IR1 = t0 */
	mtc2	t1, $10	/* IR2 = t1 */
	mtc2	t2, $11	/* IR3 = t2 */
	nop
	GPF(1)	/* GPF: IR1-3*IR0 -> MAC1-3, IR1-3 (>>12) */
	lw	t0, 0x0(a1)
	lw	t2, 0x4(a1)
	sra	t1, t0, 16
	andi	t0, t0, 0xFFFF
	andi	t2, t2, 0xFFFF
	mfc2	v0, $31	/* v0 = LZCR (data 31; FLAG would need cfc2) */
	mtc2	a3, $8	/* IR0 = s2 */
	mtc2	t0, $9	/* IR1 = t0 */
	mtc2	t1, $10	/* IR2 = t1 */
	mtc2	t2, $11	/* IR3 = t2 */
	nop
	GPL(1)	/* GPL: MAC1-3 + IR1-3*IR0 -> MAC1-3, IR1-3 (>>12) */
	mfc2	t0, $9	/* t0 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
#endif
	mfc2	t1, $10	/* t1 = IR2 */
	andi	t0, t0, 0xFFFF
	sll	t1, t1, 16
	or	t0, t0, t1
	lw	t5, 0x10(sp)
	mfc2	t2, $11	/* t2 = IR3 */
	sw	t0, 0x0(t5)
	sw	t2, 0x4(t5)
	j	ra
	nop
	.end	fx_vec16_weighted_sum

/*
 * int fx_vec16_weighted_sum_raw(SVECTOR *a, SVECTOR *b, long s1, long s2, SVECTOR *out)
 * Same as fx_vec16_weighted_sum with sf = 0: out = a*s1 + b*s2, no >> 12.
 */
	.ent	fx_vec16_weighted_sum_raw
	.globl	fx_vec16_weighted_sum_raw
fx_vec16_weighted_sum_raw:
	lw	t0, 0x0(a0)
	lw	t2, 0x4(a0)
	sra	t1, t0, 16
	andi	t0, t0, 0xFFFF
	andi	t2, t2, 0xFFFF
	mtc2	a2, $8	/* IR0 = s1 */
	mtc2	t0, $9	/* IR1 = t0 */
	mtc2	t1, $10	/* IR2 = t1 */
	mtc2	t2, $11	/* IR3 = t2 */
	nop
	GPF(0)	/* GPF: IR1-3*IR0 -> MAC1-3, IR1-3 (no shift) */
	lw	t0, 0x0(a1)
	lw	t2, 0x4(a1)
	sra	t1, t0, 16
	andi	t0, t0, 0xFFFF
	andi	t2, t2, 0xFFFF
	mfc2	v0, $31	/* v0 = LZCR (data 31; FLAG would need cfc2) */
	mtc2	a3, $8	/* IR0 = s2 */
	mtc2	t0, $9	/* IR1 = t0 */
	mtc2	t1, $10	/* IR2 = t1 */
	mtc2	t2, $11	/* IR3 = t2 */
	nop
	GPL(0)	/* GPL: MAC1-3 + IR1-3*IR0 -> MAC1-3, IR1-3 (no shift) */
	mfc2	t0, $9	/* t0 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
#endif
	mfc2	t1, $10	/* t1 = IR2 */
	andi	t0, t0, 0xFFFF
	sll	t1, t1, 16
	or	t0, t0, t1
	lw	t5, 0x10(sp)
	mfc2	t2, $11	/* t2 = IR3 */
	sw	t0, 0x0(t5)
	sw	t2, 0x4(t5)
	j	ra
	nop
	.end	fx_vec16_weighted_sum_raw

/*
 * int fx_vec2_u8_weighted_sum(u_char *a, u_char *b, long s1, long s2, u_char *out)
 * out[i] = (a[i]*s1 + b[i]*s2) >> 12 for two unsigned bytes (a 2-component colour / texture
 * coordinate blend). Bytes are loaded with lbu into IR1,IR2; GPF(1) then GPL(1); the result
 * bytes are IR1,IR2 stored with sb (no clamp besides the IR saturation). Returns LZCR.
 */
	.ent	fx_vec2_u8_weighted_sum
	.globl	fx_vec2_u8_weighted_sum
fx_vec2_u8_weighted_sum:
	lbu	t0, 0x0(a0)
	lbu	t1, 0x1(a0)
	mtc2	a2, $8	/* IR0 = s1 */
	mtc2	t0, $9	/* IR1 = t0 */
	mtc2	t1, $10	/* IR2 = t1 */
	nop
	GPF(1)	/* GPF: IR1-3*IR0 -> MAC1-3, IR1-3 (>>12) */
	lbu	t0, 0x0(a1)
	lbu	t1, 0x1(a1)
	mfc2	v0, $31	/* v0 = LZCR (data 31; FLAG would need cfc2) */
	mtc2	a3, $8	/* IR0 = s2 */
	mtc2	t0, $9	/* IR1 = t0 */
	mtc2	t1, $10	/* IR2 = t1 */
	nop
	GPL(1)	/* GPL: MAC1-3 + IR1-3*IR0 -> MAC1-3, IR1-3 (>>12) */
	mfc2	t0, $9	/* t0 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
#endif
	mfc2	t1, $10	/* t1 = IR2 */
	lw	t5, 0x10(sp)
	nop
	sb	t0, 0x0(t5)
	sb	t1, 0x1(t5)
	j	ra
	nop
	.end	fx_vec2_u8_weighted_sum

/*
 * int fx_vec3_u8_weighted_sum(u_char *a, u_char *b, long s1, long s2, u_char *out)
 * Three-byte version (an RGB colour blend): out[i] = (a[i]*s1 + b[i]*s2) >> 12 for i = 0..2.
 * Returns LZCR.
 */
	.ent	fx_vec3_u8_weighted_sum
	.globl	fx_vec3_u8_weighted_sum
fx_vec3_u8_weighted_sum:
	lbu	t0, 0x0(a0)
	lbu	t1, 0x1(a0)
	lbu	t2, 0x2(a0)
	mtc2	a2, $8	/* IR0 = s1 */
	mtc2	t0, $9	/* IR1 = t0 */
	mtc2	t1, $10	/* IR2 = t1 */
	mtc2	t2, $11	/* IR3 = t2 */
	nop
	GPF(1)	/* GPF: IR1-3*IR0 -> MAC1-3, IR1-3 (>>12) */
	lbu	t0, 0x0(a1)
	lbu	t1, 0x1(a1)
	lbu	t2, 0x2(a1)
	mfc2	v0, $31	/* v0 = LZCR (data 31; FLAG would need cfc2) */
	mtc2	a3, $8	/* IR0 = s2 */
	mtc2	t0, $9	/* IR1 = t0 */
	mtc2	t1, $10	/* IR2 = t1 */
	mtc2	t2, $11	/* IR3 = t2 */
	nop
	GPL(1)	/* GPL: MAC1-3 + IR1-3*IR0 -> MAC1-3, IR1-3 (>>12) */
	mfc2	t0, $9	/* t0 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
#endif
	mfc2	t1, $10	/* t1 = IR2 */
	mfc2	t2, $11	/* t2 = IR3 */
	lw	t5, 0x10(sp)
	nop
	sb	t0, 0x0(t5)
	sb	t1, 0x1(t5)
	sb	t2, 0x2(t5)
	j	ra
	nop
	.end	fx_vec3_u8_weighted_sum

/*
 * long fx_vec32_normalize(VECTOR *in, VECTOR *out)
 * Scale a 3-vector of 32-bit words to unit length (length 0x1000 assumed): computes
 * len2 = x*x + y*y + z*z (multu/mflo, low 32 bits only), calls fx_rsqrt_setup(len2, &mant,
 * &shift) to get a table mantissa for 1/sqrt and a shift, then out = (in * mant) >> shift for
 * each component. Returns len2 (the squared length, left in v1). ra is saved in a static word
 * (fx_saved_ra), so this is not reentrant; the mantissa and shift also go through statics
 * (fx_rsqrt_mant, fx_rsqrt_shift). len2 == 0 makes fx_rsqrt_setup return -1 without writing mant/shift;
 * the result is then left stale (the return value is not checked). Used by regmat.c's
 * gte_matrix_orthonormalize.
 */
	.ent	fx_vec32_normalize
	.globl	fx_vec32_normalize
fx_vec32_normalize:
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	multu	t0, t0	/* x*x */
	lw	t2, 0x8(a0)
	mflo	t3
	nop
	nop
	multu	t1, t1	/* y*y */
	mflo	t4
	add	t3, t3, t4
	nop
	multu	t2, t2	/* z*z */
	mflo	t5
	add	v1, t3, t5	/* v1 = len2 = x*x + y*y + z*z */
	nop
	move	t7, a0
	move	t8, a1
	move	a0, v1
	la	a1, fx_rsqrt_mant
	la	a2, fx_rsqrt_shift
	sw	ra, fx_saved_ra	/* save ra in a static (jal clobbers it) */
	jal	fx_rsqrt_setup	/* fx_rsqrt_setup(len2, &mant, &shift) */
	nop
	lw	ra, fx_saved_ra
	nop
	lw	t4, fx_rsqrt_mant
	lw	t5, fx_rsqrt_shift
	lw	t0, 0x0(t7)
	lw	t1, 0x4(t7)
	multu	t0, t4
	lw	t2, 0x8(t7)
	move	v0, v1	/* return len2 */
	mflo	t0
	sra	t0, t0, t5
	sw	t0, 0x0(t8)
	multu	t1, t4
	mflo	t1
	sra	t1, t1, t5
	sw	t1, 0x4(t8)
	multu	t2, t4
	mflo	t2
	sra	t2, t2, t5
	j	ra
	sw	t2, 0x8(t8)
	.end	fx_vec32_normalize

/*
 * long fx_vec16_normalize(SVECTOR *in, SVECTOR *out)
 * fx_vec32_normalize for 16-bit components: the input is still read as three words (x,y,z
 * each a full word, i.e. a VECTOR) but the results are stored as three halfwords (sh) at
 * out+0, +2, +4. Returns the squared length.
 */
	.ent	fx_vec16_normalize
	.globl	fx_vec16_normalize
fx_vec16_normalize:
	lw	t0, 0x0(a0)
	lw	t1, 0x4(a0)
	multu	t0, t0	/* x*x */
	lw	t2, 0x8(a0)
	mflo	t3
	nop
	nop
	multu	t1, t1	/* y*y */
	mflo	t4
	add	t3, t3, t4
	nop
	multu	t2, t2	/* z*z */
	mflo	t5
	add	v1, t3, t5	/* v1 = len2 */
	nop
	move	t7, a0
	move	t8, a1
	move	a0, v1
	la	a1, fx_rsqrt_mant
	la	a2, fx_rsqrt_shift
	sw	ra, fx_saved_ra	/* save ra in a static (jal clobbers it) */
	jal	fx_rsqrt_setup	/* fx_rsqrt_setup(len2, &mant, &shift) */
	nop
	lw	ra, fx_saved_ra
	nop
	lw	t4, fx_rsqrt_mant
	lw	t5, fx_rsqrt_shift
	lw	t0, 0x0(t7)
	lw	t1, 0x4(t7)
	multu	t0, t4
	lw	t2, 0x8(t7)
	move	v0, v1	/* return len2 */
	mflo	t0
	sra	t0, t0, t5
	sh	t0, 0x0(t8)
	multu	t1, t4
	mflo	t1
	sra	t1, t1, t5
	sh	t1, 0x2(t8)
	multu	t2, t4
	mflo	t2
	sra	t2, t2, t5
	j	ra
	sh	t2, 0x4(t8)
	.end	fx_vec16_normalize

/*
 * long fx_sqrt_int(unsigned long x)
 * Integer square root of x by table lookup. LZCS = x, LZCR = number of leading zeros; (LZCR == 32
 * means x == 0, return 0). t2 = LZCR rounded down to even; x is shifted so its leading bits
 * land at bit 7/6 giving a mantissa m in 0x40..0xFF; the 192-entry halfword table at
 * fx_sqrt_table (indexed by m - 0x40) holds the root of the mantissa scaled by about 512 (that
 * scale is inferred, the table contents were not checked); the result is
 * (table << ((31 - t2) / 2)) >> 12. The sign handling is that of the GTE counter, so negative
 * x gives a meaningless result. The andi at the top (t0 = LZCR & 1) is dead.
 */
	.ent	fx_sqrt_int
	.globl	fx_sqrt_int
fx_sqrt_int:
	mtc2	a0, $30	/* LZCS = x */
	nop
	nop
	mfc2	v0, $31	/* v0 = LZCR (leading sign bits of x) */
	li	$at, 0x20	/* LZCR == 32: x was 0 -> return 0 */
	beq	v0, $at, fx_sqrt_int_zero
	nop
	andi	t0, v0, 0x1
	li	t2, -0x2
	and	t2, v0, t2	/* t2 = LZCR & ~1 (even leading-zero count) */
	li	t1, 0x1F	/* t1 = output shift constant */
	sub	t1, t1, t2
	sra	t1, t1, 1	/* t1 = (const - t2) / 2 */
	addi	t3, t2, -0x18	/* shift that puts the top bits at bit 7/6 */
	bltz	t3, fx_sqrt_int_shift_right
	nop
	sll	t4, a0, t3
	b	fx_sqrt_int_lookup
fx_sqrt_int_shift_right:
	li	t3, 0x18
	sub	t3, t3, t2
	sra	t4, a0, t3
fx_sqrt_int_lookup:
	addi	t4, t4, -0x40	/* mantissa m (0x40..0xFF) -> table index */
	sll	t4, t4, 1	/* halfword table: byte offset */
	.word	LUI_T5_FX_TABLE		/* lui t5, %hi(fx_sqrt_table); split pair */
	addu	t5, t5, t4
	.word	LH_T5_FX_SQRT_TABLE		/* lh t5, %lo(fx_sqrt_table)(t5); split pair */
	nop
	sll	t5, t5, t1	/* table entry << t1 */
	srl	v0, t5, 12	/* v0 = (entry << t1) >> 12 */
	j	ra
	nop
fx_sqrt_int_zero:
	j	ra
	li	v0, 0x0
	.end	fx_sqrt_int

/*
 * long fx_sqrt_fixed(long x)
 * Square root of a 20.12 fixed-point number, returned as 20.12: the same algorithm as
 * fx_sqrt_int with the final shift constant 19 instead of 31, i.e. sqrt(x/4096)*4096. The shift
 * (19 - t2) / 2 can be negative, in which case the table value is shifted right (srl by the
 * negated amount) instead of left. Returns 0 for x == 0.
 */
	.ent	fx_sqrt_fixed
	.globl	fx_sqrt_fixed
fx_sqrt_fixed:
	mtc2	a0, $30	/* LZCS = x */
	nop
	nop
	mfc2	v0, $31	/* v0 = LZCR (leading sign bits of x) */
	li	$at, 0x20	/* LZCR == 32: x was 0 -> return 0 */
	beq	v0, $at, fx_sqrt_fixed_zero
	nop
	andi	t0, v0, 0x1
	li	t2, -0x2
	and	t2, v0, t2	/* t2 = LZCR & ~1 (even leading-zero count) */
	li	t1, 0x13	/* t1 = output shift constant */
	sub	t1, t1, t2
	sra	t1, t1, 1	/* t1 = (const - t2) / 2 */
	addi	t3, t2, -0x18	/* shift that puts the top bits at bit 7/6 */
	bltz	t3, fx_sqrt_fixed_shift_right
	nop
	sll	t4, a0, t3
	b	fx_sqrt_fixed_lookup
fx_sqrt_fixed_shift_right:
	li	t3, 0x18
	sub	t3, t3, t2
	sra	t4, a0, t3
fx_sqrt_fixed_lookup:
	addi	t4, t4, -0x40	/* mantissa m (0x40..0xFF) -> table index */
	sll	t4, t4, 1	/* halfword table: byte offset */
	.word	LUI_T5_FX_TABLE		/* lui t5, %hi(fx_sqrt_table); split pair */
	addu	t5, t5, t4
	.word	LH_T5_FX_SQRT_TABLE		/* lh t5, %lo(fx_sqrt_table)(t5); split pair */
	nop
	bltz	t1, fx_sqrt_fixed_negative_shift	/* negative shift: right-shift path */
	nop
	sll	v0, t5, t1	/* t1 >= 0: v0 = entry << t1 ... */
	j	ra
	nop
fx_sqrt_fixed_negative_shift:
	neg	t1, t1
	j	ra
	srl	v0, t5, t1	/* t1 < 0: v0 = entry >> -t1 */
fx_sqrt_fixed_zero:
	j	ra
	li	v0, 0x0
	.end	fx_sqrt_fixed

/*
 * int fx_rsqrt_setup(unsigned long x, long *mantissa, long *shift)
 * Prepare 1/sqrt(x): the same normalisation as fx_sqrt_int, then *shift = (31 - t2) / 2 and
 * *mantissa = entry of the table at fx_rsqrt_table (second table, 1/sqrt of the 0x40..0xFF
 * mantissa) with index m - 0x40. Returns 1 on success, -1 if x == 0 (LZCR == 32) or LZCR == 0
 * (the latter cannot happen with a plain count; defensive). Callers compute v * mantissa >> shift.
 */
	.ent	fx_rsqrt_setup
	.globl	fx_rsqrt_setup
fx_rsqrt_setup:
	mtc2	a0, $30	/* LZCS = x */
	nop
	nop
	mfc2	v0, $31	/* v0 = LZCR (leading sign bits of x) */
	li	$at, 0x20	/* LZCR == 32: x was 0 -> return 0 */
	beq	v0, $at, fx_rsqrt_setup_fail
	nop
	beqz	v0, fx_rsqrt_setup_fail	/* LZCR == 0 (defensive): return -1 */
	nop
	andi	t0, v0, 0x1
	li	t2, -0x2
	and	t2, v0, t2	/* t2 = LZCR & ~1 (even leading-zero count) */
	li	t1, 0x1F	/* t1 = output shift constant */
	sub	t1, t1, t2
	sra	t1, t1, 1	/* t1 = (const - t2) / 2 */
	addi	t3, t2, -0x18	/* shift that puts the top bits at bit 7/6 */
	bltz	t3, fx_rsqrt_setup_shift_right
	nop
	sll	t4, a0, t3
	b	fx_rsqrt_setup_lookup
fx_rsqrt_setup_shift_right:
	li	t3, 0x18
	sub	t3, t3, t2
	sra	t4, a0, t3
fx_rsqrt_setup_lookup:
	addi	t4, t4, -0x40	/* mantissa m (0x40..0xFF) -> table index */
	sll	t4, t4, 1	/* halfword table: byte offset */
	.word	LUI_T5_FX_TABLE		/* lui t5, %hi(fx_rsqrt_table); split pair */
	addu	t5, t5, t4
	.word	LH_T5_FX_RSQRT_TABLE		/* lh t5, %lo(fx_rsqrt_table)(t5); split pair */
	sw	t1, 0x0(a2)	/* *shift = t1 */
	sw	t5, 0x0(a1)	/* *mantissa = table[m - 0x40] */
	li	v0, 0x1
	j	ra
	nop
fx_rsqrt_setup_fail:
	j	ra
	li	v0, -0x1
	.end	fx_rsqrt_setup

/*
 * void fx_vec16_add_scaled_array(SVECTOR *dst, SVECTOR *src, int n, long scale)
 * For i in 0..n-1: dst[i] += (src[i] * scale) >> 12, on arrays of 8-byte 16-bit vectors
 * (x,y packed in a word, z in the next halfword; the last halfword is padding and untouched).
 * IR0 = scale once, then per element IR1-IR3 = src, GPF(1) (IR*IR0 >> 12), and the results are
 * added to dst with plain integer adds and stored with sh (so dst wraps modulo 16 bits).
 * The loop runs at least once (the end test is at the bottom).
 */
	.ent	fx_vec16_add_scaled_array
	.globl	fx_vec16_add_scaled_array
fx_vec16_add_scaled_array:
	sll	a2, a2, 3
	add	a2, a2, a1
	mtc2	a3, $8	/* IR0 = a3 */
fx_vec16_add_scaled_array_loop:
	lw	t0, 0x0(a1)
	lh	t2, 0x4(a1)
	sra	t1, t0, 16
	andi	t0, t0, 0xFFFF
	mtc2	t0, $9	/* IR1 = t0 */
	mtc2	t1, $10	/* IR2 = t1 */
	mtc2	t2, $11	/* IR3 = t2 */
	nop
	nop
	GPF(1)	/* GPF: IR1-3*IR0 -> MAC1-3, IR1-3 (>>12) */
	lw	v0, 0x0(a0)
	lh	a3, 0x4(a0)
	sra	v1, v0, 16
	andi	v0, v0, 0xFFFF
	addi	a1, a1, 0x8
	mfc2	t0, $9	/* t0 = IR1 */
	mfc2	t1, $10	/* t1 = IR2 */
	mfc2	t2, $11	/* t2 = IR3 */
	add	v0, v0, t0
	add	v1, v1, t1
	add	a3, a3, t2
	sh	v0, 0x0(a0)
	sh	v1, 0x2(a0)
	sh	a3, 0x4(a0)
	addi	a0, a0, 0x8
	bne	a1, a2, fx_vec16_add_scaled_array_loop
	nop
	j	ra
	nop
	.end	fx_vec16_add_scaled_array

/*
 * void fx_vec16_lerp(SVECTOR *from, SVECTOR *to, long t, SVECTOR *out)
 * Linear interpolation of two 16-bit vectors using the GTE's INTPL: the first vector is loaded
 * into the far-colour registers (RFC,GFC,BFC = control 21-23, sign-extended), the second into
 * IR1-IR3, IR0 = t; INTPL computes IR + (FC - IR)*IR0 >> 12, so out = to + (from - to)*t/4096:
 * t = 0 gives *to, t = 0x1000 gives *from. Output packed as x|y<<16 and a z word.
 */
	.ent	fx_vec16_lerp
	.globl	fx_vec16_lerp
fx_vec16_lerp:
	lw	t0, 0x0(a0)
	lh	t2, 0x4(a0)
	sra	t1, t0, 16
	sll	t0, t0, 16
	sra	t0, t0, 16
	mtc2	a2, $8	/* IR0 = a2 */
	ctc2	t0, $21	/* RFC = t0 */
	ctc2	t1, $22	/* GFC = t1 */
	ctc2	t2, $23	/* BFC = t2 */
	lw	t0, 0x0(a1)
	lh	t2, 0x4(a1)
	sra	t1, t0, 16
	sll	t0, t0, 16
	sra	t0, t0, 16
	mtc2	t0, $9	/* IR1 = t0 */
	mtc2	t1, $10	/* IR2 = t1 */
	mtc2	t2, $11	/* IR3 = t2 */
	nop
	nop
	INTPL	/* INTPL: IR + (FC - IR)*IR0 -> IR1-3, RGB2 */
	mfc2	t0, $9	/* t0 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
#endif
	mfc2	t1, $10	/* t1 = IR2 */
	mfc2	t2, $11	/* t2 = IR3 */
	andi	t0, t0, 0xFFFF
	sll	t1, t1, 16
	or	t0, t0, t1
	sw	t0, 0x0(a3)
	sw	t2, 0x4(a3)
	j	ra
	nop
	.end	fx_vec16_lerp

/*
 * void fx_vec2_u8_lerp(u_char *from, u_char *to, long t, u_char *out)
 * INTPL interpolation of two byte pairs (same form as fx_vec16_lerp: out = to + (from - to)*t >>
 * 12 per byte, with from in RFC,GFC and to in IR1,IR2). The trailing extra nop is padding.
 */
	.ent	fx_vec2_u8_lerp
	.globl	fx_vec2_u8_lerp
fx_vec2_u8_lerp:
	lbu	t0, 0x0(a0)
	lbu	t1, 0x1(a0)
	mtc2	a2, $8	/* IR0 = a2 */
	ctc2	t0, $21	/* RFC = t0 */
	ctc2	t1, $22	/* GFC = t1 */
	lbu	t0, 0x0(a1)
	lbu	t1, 0x1(a1)
	mtc2	t0, $9	/* IR1 = t0 */
	mtc2	t1, $10	/* IR2 = t1 */
	nop
	nop
	INTPL	/* INTPL: IR + (FC - IR)*IR0 -> IR1-3, RGB2 */
	mfc2	t0, $9	/* t0 = IR1 */
#ifndef SHELL_JP10	/* (v1.0: not repeated) */
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
#endif
	mfc2	t1, $10	/* t1 = IR2 */
	sb	t0, 0x0(a3)
	sb	t1, 0x1(a3)
	j	ra
	nop
	nop
	.end	fx_vec2_u8_lerp

/* data: statics (not reentrant) and the lookup tables, indexed by mantissa - 0x40 */
	.data
fx_unused_3f0:
	.word	0
fx_saved_ra:			/* ra across the nested call */
	.word	0
fx_unused_3f8:
	.word	0
fx_rsqrt_mant:			/* fx_rsqrt_setup's results */
	.word	0
fx_rsqrt_shift:
	.word	0
fx_sqrt_table:			/* square roots of 0x40..0xFF, scaled by about 512 */
	.half	0x1000, 0x101F, 0x103F, 0x105E, 0x107E, 0x109C, 0x10BB, 0x10DA
	.half	0x10F8, 0x1116, 0x1134, 0x1152, 0x116F, 0x118C, 0x11A9, 0x11C6
	.half	0x11E3, 0x1200, 0x121C, 0x1238, 0x1254, 0x1270, 0x128C, 0x12A7
	.half	0x12C2, 0x12DE, 0x12F9, 0x1314, 0x132E, 0x1349, 0x1364, 0x137E
	.half	0x1398, 0x13B2, 0x13CC, 0x13E6, 0x1400, 0x1419, 0x1432, 0x144C
	.half	0x1465, 0x147E, 0x1497, 0x14B0, 0x14C8, 0x14E1, 0x14F9, 0x1512
	.half	0x152A, 0x1542, 0x155A, 0x1572, 0x158A, 0x15A2, 0x15B9, 0x15D1
	.half	0x15E8, 0x1600, 0x1617, 0x162E, 0x1645, 0x165C, 0x1673, 0x1689
	.half	0x16A0, 0x16B7, 0x16CD, 0x16E4, 0x16FA, 0x1710, 0x1726, 0x173C
	.half	0x1752, 0x1768, 0x177E, 0x1794, 0x17AA, 0x17BF, 0x17D5, 0x17EA
	.half	0x1800, 0x1815, 0x182A, 0x183F, 0x1854, 0x1869, 0x187E, 0x1893
	.half	0x18A8, 0x18BD, 0x18D1, 0x18E6, 0x18FA, 0x190F, 0x1923, 0x1938
	.half	0x194C, 0x1960, 0x1974, 0x1988, 0x199C, 0x19B0, 0x19C4, 0x19D8
	.half	0x19EC, 0x1A00, 0x1A13, 0x1A27, 0x1A3A, 0x1A4E, 0x1A61, 0x1A75
	.half	0x1A88, 0x1A9B, 0x1AAE, 0x1AC2, 0x1AD5, 0x1AE8, 0x1AFB, 0x1B0E
	.half	0x1B21, 0x1B33, 0x1B46, 0x1B59, 0x1B6C, 0x1B7E, 0x1B91, 0x1BA3
	.half	0x1BB6, 0x1BC8, 0x1BDB, 0x1BED, 0x1C00, 0x1C12, 0x1C24, 0x1C36
	.half	0x1C48, 0x1C5A, 0x1C6C, 0x1C7E, 0x1C90, 0x1CA2, 0x1CB4, 0x1CC6
	.half	0x1CD8, 0x1CE9, 0x1CFB, 0x1D0D, 0x1D1E, 0x1D30, 0x1D41, 0x1D53
	.half	0x1D64, 0x1D76, 0x1D87, 0x1D98, 0x1DAA, 0x1DBB, 0x1DCC, 0x1DDD
	.half	0x1DEE, 0x1E00, 0x1E11, 0x1E22, 0x1E33, 0x1E43, 0x1E54, 0x1E65
	.half	0x1E76, 0x1E87, 0x1E98, 0x1EA8, 0x1EB9, 0x1ECA, 0x1EDA, 0x1EEB
	.half	0x1EFB, 0x1F0C, 0x1F1C, 0x1F2D, 0x1F3D, 0x1F4E, 0x1F5E, 0x1F6E
	.half	0x1F7E, 0x1F8F, 0x1F9F, 0x1FAF, 0x1FBF, 0x1FCF, 0x1FDF, 0x1FEF
fx_rsqrt_table:			/* reciprocal square roots of 0x40..0xFF */
	.half	0x1000, 0x0FE0, 0x0FC1, 0x0FA3, 0x0F85, 0x0F68, 0x0F4C, 0x0F30
	.half	0x0F15, 0x0EFB, 0x0EE1, 0x0EC7, 0x0EAE, 0x0E96, 0x0E7E, 0x0E66
	.half	0x0E4F, 0x0E38, 0x0E22, 0x0E0C, 0x0DF7, 0x0DE2, 0x0DCD, 0x0DB9
	.half	0x0DA5, 0x0D91, 0x0D7E, 0x0D6B, 0x0D58, 0x0D45, 0x0D33, 0x0D21
	.half	0x0D10, 0x0CFF, 0x0CEE, 0x0CDD, 0x0CCC, 0x0CBC, 0x0CAC, 0x0C9C
	.half	0x0C8D, 0x0C7D, 0x0C6E, 0x0C5F, 0x0C51, 0x0C42, 0x0C34, 0x0C26
	.half	0x0C18, 0x0C0A, 0x0BFD, 0x0BEF, 0x0BE2, 0x0BD5, 0x0BC8, 0x0BBB
	.half	0x0BAF, 0x0BA2, 0x0B96, 0x0B8A, 0x0B7E, 0x0B72, 0x0B67, 0x0B5B
	.half	0x0B50, 0x0B45, 0x0B39, 0x0B2E, 0x0B24, 0x0B19, 0x0B0E, 0x0B04
	.half	0x0AF9, 0x0AEF, 0x0AE5, 0x0ADB, 0x0AD1, 0x0AC7, 0x0ABD, 0x0AB4
	.half	0x0AAA, 0x0AA1, 0x0A97, 0x0A8E, 0x0A85, 0x0A7C, 0x0A73, 0x0A6A
	.half	0x0A61, 0x0A59, 0x0A50, 0x0A47, 0x0A3F, 0x0A37, 0x0A2E, 0x0A26
	.half	0x0A1E, 0x0A16, 0x0A0E, 0x0A06, 0x09FE, 0x09F6, 0x09EF, 0x09E7
	.half	0x09E0, 0x09D8, 0x09D1, 0x09C9, 0x09C2, 0x09BB, 0x09B4, 0x09AD
	.half	0x09A5, 0x099E, 0x0998, 0x0991, 0x098A, 0x0983, 0x097C, 0x0976
	.half	0x096F, 0x0969, 0x0962, 0x095C, 0x0955, 0x094F, 0x0949, 0x0943
	.half	0x093C, 0x0936, 0x0930, 0x092A, 0x0924, 0x091E, 0x0918, 0x0912
	.half	0x090D, 0x0907, 0x0901, 0x08FB, 0x08F6, 0x08F0, 0x08EB, 0x08E5
	.half	0x08E0, 0x08DA, 0x08D5, 0x08CF, 0x08CA, 0x08C5, 0x08BF, 0x08BA
	.half	0x08B5, 0x08B0, 0x08AB, 0x08A6, 0x08A1, 0x089C, 0x0897, 0x0892
	.half	0x088D, 0x0888, 0x0883, 0x087E, 0x087A, 0x0875, 0x0870, 0x086B
	.half	0x0867, 0x0862, 0x085E, 0x0859, 0x0855, 0x0850, 0x084C, 0x0847
	.half	0x0843, 0x083E, 0x083A, 0x0836, 0x0831, 0x082D, 0x0829, 0x0824
	.half	0x0820, 0x081C, 0x0818, 0x0814, 0x0810, 0x080C, 0x0808, 0x0804
