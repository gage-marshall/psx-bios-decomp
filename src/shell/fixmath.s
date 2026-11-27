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
	swc2	$9, 0x0(t0)	/* IR1 -> 0x0(t0) (repeat of previous insn) */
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
	swc2	$9, 0x0(t0)	/* IR1 -> 0x0(t0) (repeat of previous insn) */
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
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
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
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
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
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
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
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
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
 * (D_800783F4), so this is not reentrant; the mantissa and shift also go through statics
 * (D_800783FC, D_80078400). len2 == 0 makes fx_rsqrt_setup return -1 without writing mant/shift;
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
	la	a1, D_800783FC
	la	a2, D_80078400
	sw	ra, D_800783F4	/* save ra in a static (jal clobbers it) */
	jal	fx_rsqrt_setup	/* fx_rsqrt_setup(len2, &mant, &shift) */
	nop
	lw	ra, D_800783F4
	nop
	lw	t4, D_800783FC
	lw	t5, D_80078400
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
	la	a1, D_800783FC
	la	a2, D_80078400
	sw	ra, D_800783F4	/* save ra in a static (jal clobbers it) */
	jal	fx_rsqrt_setup	/* fx_rsqrt_setup(len2, &mant, &shift) */
	nop
	lw	ra, D_800783F4
	nop
	lw	t4, D_800783FC
	lw	t5, D_80078400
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
 * D_80078404 (indexed by m - 0x40) holds the root of the mantissa scaled by about 512 (that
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
	beq	v0, $at, L8004BC2C
	nop
	andi	t0, v0, 0x1
	li	t2, -0x2
	and	t2, v0, t2	/* t2 = LZCR & ~1 (even leading-zero count) */
	li	t1, 0x1F	/* t1 = output shift constant */
	sub	t1, t1, t2
	sra	t1, t1, 1	/* t1 = (const - t2) / 2 */
	addi	t3, t2, -0x18	/* shift that puts the top bits at bit 7/6 */
	bltz	t3, L8004BBF8
	nop
	sll	t4, a0, t3
	b	L8004BC04
L8004BBF8:
	li	t3, 0x18
	sub	t3, t3, t2
	sra	t4, a0, t3
L8004BC04:
	addi	t4, t4, -0x40	/* mantissa m (0x40..0xFF) -> table index */
	sll	t4, t4, 1	/* halfword table: byte offset */
	.word	0x3C0D8008		/* lui t5, %hi(D_80078404); split pair */
	addu	t5, t5, t4
	.word	0x85AD8404		/* lh t5, %lo(D_80078404)(t5); split pair */
	nop
	sll	t5, t5, t1	/* table entry << t1 */
	srl	v0, t5, 12	/* v0 = (entry << t1) >> 12 */
	j	ra
	nop
L8004BC2C:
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
	beq	v0, $at, L8004BCC0
	nop
	andi	t0, v0, 0x1
	li	t2, -0x2
	and	t2, v0, t2	/* t2 = LZCR & ~1 (even leading-zero count) */
	li	t1, 0x13	/* t1 = output shift constant */
	sub	t1, t1, t2
	sra	t1, t1, 1	/* t1 = (const - t2) / 2 */
	addi	t3, t2, -0x18	/* shift that puts the top bits at bit 7/6 */
	bltz	t3, L8004BC7C
	nop
	sll	t4, a0, t3
	b	L8004BC88
L8004BC7C:
	li	t3, 0x18
	sub	t3, t3, t2
	sra	t4, a0, t3
L8004BC88:
	addi	t4, t4, -0x40	/* mantissa m (0x40..0xFF) -> table index */
	sll	t4, t4, 1	/* halfword table: byte offset */
	.word	0x3C0D8008		/* lui t5, %hi(D_80078404); split pair */
	addu	t5, t5, t4
	.word	0x85AD8404		/* lh t5, %lo(D_80078404)(t5); split pair */
	nop
	bltz	t1, L8004BCB4	/* negative shift: right-shift path */
	nop
	sll	v0, t5, t1	/* t1 >= 0: v0 = entry << t1 ... */
	j	ra
	nop
L8004BCB4:
	neg	t1, t1
	j	ra
	srl	v0, t5, t1	/* t1 < 0: v0 = entry >> -t1 */
L8004BCC0:
	j	ra
	li	v0, 0x0
	.end	fx_sqrt_fixed

/*
 * int fx_rsqrt_setup(unsigned long x, long *mantissa, long *shift)
 * Prepare 1/sqrt(x): the same normalisation as fx_sqrt_int, then *shift = (31 - t2) / 2 and
 * *mantissa = entry of the table at D_80078584 (second table, 1/sqrt of the 0x40..0xFF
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
	beq	v0, $at, L8004BD4C
	nop
	beqz	v0, L8004BD4C	/* LZCR == 0 (defensive): return -1 */
	nop
	andi	t0, v0, 0x1
	li	t2, -0x2
	and	t2, v0, t2	/* t2 = LZCR & ~1 (even leading-zero count) */
	li	t1, 0x1F	/* t1 = output shift constant */
	sub	t1, t1, t2
	sra	t1, t1, 1	/* t1 = (const - t2) / 2 */
	addi	t3, t2, -0x18	/* shift that puts the top bits at bit 7/6 */
	bltz	t3, L8004BD18
	nop
	sll	t4, a0, t3
	b	L8004BD24
L8004BD18:
	li	t3, 0x18
	sub	t3, t3, t2
	sra	t4, a0, t3
L8004BD24:
	addi	t4, t4, -0x40	/* mantissa m (0x40..0xFF) -> table index */
	sll	t4, t4, 1	/* halfword table: byte offset */
	.word	0x3C0D8008		/* lui t5, %hi(D_80078584); split pair */
	addu	t5, t5, t4
	.word	0x85AD8584		/* lh t5, %lo(D_80078584)(t5); split pair */
	sw	t1, 0x0(a2)	/* *shift = t1 */
	sw	t5, 0x0(a1)	/* *mantissa = table[m - 0x40] */
	li	v0, 0x1
	j	ra
	nop
L8004BD4C:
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
L8004BD60:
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
	bne	a1, a2, L8004BD60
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
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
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
	mfc2	t0, $9	/* t0 = IR1 (repeat of previous insn) */
	mfc2	t1, $10	/* t1 = IR2 */
	sb	t0, 0x0(a3)
	sb	t1, 0x1(a3)
	j	ra
	nop
	nop
	.end	fx_vec2_u8_lerp

