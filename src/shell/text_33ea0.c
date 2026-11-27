/*
 * shell: Sony libgte (geometry transformation engine library), first part. The first
 * 35 functions are one- to few-instruction wrappers around GTE (cop2) register moves and
 * are hand-written assembly; the rest is plain C: matrix transpose, rotation matrices
 * built from SVECTOR angles (4096 = 360 degrees), rsin/rcos from a lookup table,
 * and a few fog/depth-cue helpers.
 */
#include "common.h"

typedef struct {
    short m[3][3];
    long t[3];
} MATRIX;

typedef struct {
    short vx, vy, vz, pad;
} SVECTOR;
typedef struct { long vx, vy, vz, pad; } VECTOR;

extern short gte_sin_table[];      /* quarter-wave sine table */
extern short D_8007970E[];      /* the same table, read backwards */
extern short D_80077710[];
extern short D_8007A70E[];
extern short D_80078F0E[];
extern short D_80077F10[];
extern short D_80079F0E[];
extern short D_80076F10[];

extern void gte_lddqa();
extern void gte_lddqb();
extern int rsin(int a);
extern int rsin_lookup(int a);
extern int rcos(int a);
extern void fx_vec32_normalize();
extern void OuterProduct12();

/* hand-written asm: gte_ldv0 (lwc2: load vector V0 (SVECTOR) into GTE data regs 0,1) */
/* hand-written asm: gte_ldv1 (lwc2: load vector V1 into GTE data regs 2,3) */
/* hand-written asm: gte_ldv2 (lwc2: load vector V2 into GTE data regs 4,5) */
/* hand-written asm: gte_ldv3 (lwc2: load vectors V0,V1,V2 into GTE data regs 0-5) */
/* hand-written asm: gte_ldrgbc (lwc2: load GTE data reg 6 (RGBC)) */
/* hand-written asm: gte_ldrgb3 (lwc2: load GTE screen Z FIFO regs 20-22) */
/* hand-written asm: gte_ldir3 (mtc2: write GTE IR1-IR3) */
/* hand-written asm: gte_ldir0 (mtc2: write GTE IR0) */
/* hand-written asm: SetBackColor (ctc2: write GTE rotation-translation TR regs 13-15 (shifted)) */
/* hand-written asm: SetFarColor (ctc2: write GTE control regs 21-23 (shifted)) */
/* hand-written asm: gte_ldsz3 (mtc2: write GTE MAC1-MAC3) */
/* hand-written asm: gte_ldsz4 (mtc2: write GTE data regs 16-19 (SZ FIFO)) */
/* hand-written asm: gte_ldsxy3 (mtc2: write GTE RGB FIFO regs 12-14) */
/* hand-written asm: gte_ldrtdiag (ctc2: write GTE control regs 0,2,4) */
/* hand-written asm: gte_ldmac3 (mtc2: write GTE IR/MAC regs 25-27) */
/* hand-written asm: gte_ldlzcs (mtc2: write GTE LZCS (reg 30)) */
/* hand-written asm: SetGeomOffset (ctc2: write GTE OFX/OFY (control 24,25)) */
/* hand-written asm: SetGeomScreen (ctc2: write GTE H (control 26)) */
/* hand-written asm: gte_lddqa (ctc2: write GTE DQA (control 27)) */
/* hand-written asm: gte_lddqb (ctc2: write GTE DQB (control 28)) */
/* hand-written asm: gte_rdotz (mfc2: read GTE SZ (data reg 7)) */
/* hand-written asm: gte_rdir0 (mfc2: read GTE IR0 (data reg 8)) */
/* hand-written asm: gte_stir3 (swc2: store GTE IR1-IR3) */
/* hand-written asm: gte_stsz (swc2: store GTE data reg 19) */
/* hand-written asm: gte_stsz3 (swc2: store GTE MAC regs 17-19) */
/* hand-written asm: gte_stsz4 (swc2: store GTE data regs 16-19) */
/* hand-written asm: gte_stsxy3 (swc2: store GTE RGB FIFO regs 12-14) */
/* hand-written asm: gte_strgb3 (swc2: store GTE regs 20-22) */
/* hand-written asm: gte_rdmac0 (mfc2: read GTE control/data reg 24) */
/* hand-written asm: gte_stmac3 (swc2: store GTE regs 25-27) */
/* hand-written asm: gte_storgb (mfc2: read GTE color reg, split 5:5:5 into three words) */
/* hand-written asm: gte_rdlzcr (mfc2: read GTE data reg 31 (LZCR)) */
/* hand-written asm: gte_rdflag (cfc2: read GTE FLAG (control 31)) */
/* hand-written asm: ReadGeomOffset (cfc2: read GTE OFX/OFY (control 24,25)) */
/* hand-written asm: ReadGeomScreen (cfc2: read GTE control reg) */

/* TransposeMatrix */
MATRIX *TransposeMatrix(m0, m1)
    MATRIX *m0;
    MATRIX *m1;
{
    int i, j;

    for (i = 0; i < 3; i++)
        for (j = 0; j < 3; j++)
            m1->m[i][j] = m0->m[j][i];
    return m1;
}

/* RotMatrix: rotation matrix from angles r (Z * Y * X) */
MATRIX *RotMatrix(r, m)
    SVECTOR *r;
    MATRIX *m;
{
    int cx, cy, cz, sx, sy, sz;
    int t, u;

    cx = rcos(r->vx);
    cy = rcos(r->vy);
    cz = rcos(r->vz);
    sx = rsin(r->vx);
    sy = -rsin(r->vy);
    sz = rsin(r->vz);
    m->m[0][0] = cz * cy >> 12;
    t = cz * sy >> 12;
    m->m[1][0] = (sz * cx >> 12) - (t * sx >> 12);
    m->m[2][0] = (sz * sx >> 12) + (t * cx >> 12);
    m->m[0][1] = -(sz * cy) >> 12;
    u = sz * sy >> 12;
    m->m[1][1] = (cz * cx >> 12) + (u * sx >> 12);
    m->m[2][1] = (cz * sx >> 12) - (u * cx >> 12);
    m->m[0][2] = -sy;
    m->m[1][2] = -(cy * sx) >> 12;
    m->m[2][2] = cy * cx >> 12;
    return m;
}

/* RotMatrixYXZ: rotation matrix from angles r (Y * X * Z) */
MATRIX *RotMatrixYXZ(r, m)
    SVECTOR *r;
    MATRIX *m;
{
    int cx, cy, cz, sx, sy, sz;
    int t, u;

    cx = rcos(r->vx);
    cy = rcos(r->vy);
    cz = rcos(r->vz);
    sx = rsin(r->vx);
    sy = rsin(r->vy);
    sz = rsin(r->vz);
    t = sy * sx >> 12;
    m->m[0][0] = (cy * cz >> 12) + (t * sz >> 12);
    m->m[1][0] = sz * cx >> 12;
    u = cy * sx >> 12;
    m->m[2][0] = (u * sz >> 12) - (sy * cz >> 12);
    m->m[0][1] = (t * cz >> 12) - (cy * sz >> 12);
    m->m[1][1] = cz * cx >> 12;
    m->m[2][1] = (sy * sz >> 12) + (u * cz >> 12);
    m->m[0][2] = sy * cx >> 12;
    m->m[1][2] = -sx;
    m->m[2][2] = cy * cx >> 12;
    return m;
}

/* RotMatrixX: rotate m about the X axis by angle r */
/* NON_MATCHING: the ROM keeps the three subtraction results in their own registers, sign-normalised (sll/sra) before the store (not the sums); uopt drops every short/register/struct temp, comma chain, chained assignment tried (the m loads after both calls, in this order, is right) */
MATRIX *RotMatrixX(r, m)
    short r;
    MATRIX *m;
{
    int c, s;
    short a, b, d, e, f, g;

    c = rcos(r);
    s = rsin(r);
    a = m->m[1][0];
    b = m->m[2][0];
    d = m->m[1][1];
    e = m->m[2][1];
    f = m->m[1][2];
    g = m->m[2][2];
    m->m[1][0] = (c * a - s * b) >> 12;
    m->m[1][1] = (c * d - s * e) >> 12;
    m->m[1][2] = (c * f - s * g) >> 12;
    m->m[2][0] = (s * a + c * b) >> 12;
    m->m[2][1] = (s * d + c * e) >> 12;
    m->m[2][2] = (s * f + c * g) >> 12;
    return m;
}

/* RotMatrixY: rotate m about the Y axis by angle r */
/* NON_MATCHING: the ROM keeps the three subtraction results in their own registers, sign-normalised (sll/sra) before the store (not the sums); uopt drops every short/register/struct temp, comma chain, chained assignment tried (the m loads after both calls, in this order, is right) */
MATRIX *RotMatrixY(r, m)
    short r;
    MATRIX *m;
{
    int c, s;
    short a, b, d, e, f, g;

    c = rcos(r);
    s = -rsin(r);
    a = m->m[0][0];
    b = m->m[2][0];
    d = m->m[0][1];
    e = m->m[2][1];
    f = m->m[0][2];
    g = m->m[2][2];
    m->m[0][0] = (c * a - s * b) >> 12;
    m->m[0][1] = (c * d - s * e) >> 12;
    m->m[0][2] = (c * f - s * g) >> 12;
    m->m[2][0] = (s * a + c * b) >> 12;
    m->m[2][1] = (s * d + c * e) >> 12;
    m->m[2][2] = (s * f + c * g) >> 12;
    return m;
}

/* RotMatrixZ: rotate m about the Z axis by angle r */
/* NON_MATCHING: the ROM keeps the three subtraction results in their own registers, sign-normalised (sll/sra) before the store (not the sums); uopt drops every short/register/struct temp, comma chain, chained assignment tried (the m loads after both calls, in this order, is right) */
MATRIX *RotMatrixZ(r, m)
    short r;
    MATRIX *m;
{
    int c, s;
    short a, b, d, e, f, g;

    c = rcos(r);
    s = rsin(r);
    a = m->m[0][0];
    b = m->m[1][0];
    d = m->m[0][1];
    e = m->m[1][1];
    f = m->m[0][2];
    g = m->m[1][2];
    m->m[0][0] = (c * a - s * b) >> 12;
    m->m[0][1] = (c * d - s * e) >> 12;
    m->m[0][2] = (c * f - s * g) >> 12;
    m->m[1][0] = (s * a + c * b) >> 12;
    m->m[1][1] = (s * d + c * e) >> 12;
    m->m[1][2] = (s * f + c * g) >> 12;
    return m;
}

/* rsin: sine of a 4096-unit angle, result scaled by 4096 */
int rsin(a)
    int a;
{
    if (a < 0) {
        a = -a;
        a %= 4096;
        return -rsin_lookup(a);
    }
    a %= 4096;
    return rsin_lookup(a);
}

/* sine table lookup for an angle already reduced to one turn */
int rsin_lookup(int a)
{
    if (a >= 0 && a < 0x400)
        return gte_sin_table[a];
    if (a >= 0x400 && a < 0x800)
        return *(short *)((char *)D_8007970E + -2 * a);
    if (a >= 0x800 && a < 0xC00)
        return -D_80077710[a];
    if (a >= 0xC00 && a < 0x1000)
        return -*(short *)((char *)D_8007A70E + -2 * a);
}

/* rcos: cosine of a 4096-unit angle, result scaled by 4096 */
int rcos(int a)
{
    if (a < 0)
        a = -a;
    a %= 4096;
    if (a >= 0 && a < 0x400)
        return *(short *)((char *)D_80078F0E + -2 * a);
    if (a >= 0x400 && a < 0x800)
        return -D_80077F10[a];
    if (a >= 0x800 && a < 0xC00)
        return -*(short *)((char *)D_80079F0E + -2 * a);
    if (a >= 0xC00 && a < 0x1000)
        return D_80076F10[a];
}

/* SetFogNear-style depth cue setup (DQA = -a * 64 / b, DQB = 0x01400000) */
void SetFogNear(a, b)
    int a;
    int b;
{
    gte_lddqa(-a * 64 / b);
    gte_lddqb(0x01400000);
}

/* SetFogNear: DQA = -a * 320 / b, DQB = 0x01400000 */
void SetFogFar(a, b)
    int a;
    int b;
{
    gte_lddqa(-320 * a / b);
    gte_lddqb(0x01400000);
}

/*
 * Orthonormalise a rotation matrix. d = m - I (the stack MATRIX is used only for its
 * short fields); cof holds the absolute 2x2 cofactors of d. The largest one selects which
 * two rows of d are kept (u, v); w = u x v, and the three columns of out are re-derived
 * with cross products + normalisation (OuterProduct12, fx_vec32_normalize).
 *
 * NON_MATCHING: size and frame now match (0x368, 0x100); 71/218 instructions differ, all
 * register naming. The ROM narrows d22 (lh/addiu/sll/sra) in one register ($31); ours uses a
 * temp ($3) plus a narrowed copy. The temp t2 (d.m[2][2] through a local) is what makes the
 * ROM's store/reload of d.m[1][1], d.m[1][2] appear; no temp -> 209 differ. The switch arms
 * are in ROM order (6-8, 3-5, 0-2).
 */
/* NON_MATCHING: 71/218, register naming only (see above) */
void gte_matrix_orthonormalize(m, out)
    MATRIX *m;
    MATRIX *out;
{
    MATRIX d;
    int cof[9];
    VECTOR v, u, w, r0, r2, r1;
    int i, j, max, idx, t2;

    d.m[0][0] = m->m[0][0] - 0x1000;
    d.m[0][1] = m->m[0][1];
    d.m[0][2] = m->m[0][2];
    d.m[1][0] = m->m[1][0];
    d.m[1][1] = m->m[1][1] - 0x1000;
    d.m[1][2] = m->m[1][2];
    d.m[2][0] = m->m[2][0];
    d.m[2][1] = m->m[2][1];
    t2 = m->m[2][2] - 0x1000;
    d.m[2][2] = t2;
    cof[0] = d.m[1][1] * d.m[2][2] - d.m[1][2] * d.m[2][1];
    cof[1] = d.m[1][0] * d.m[2][2] - d.m[0][2] * d.m[2][0];
    cof[2] = d.m[1][0] * d.m[2][1] - d.m[1][1] * d.m[2][0];
    cof[3] = d.m[0][1] * d.m[2][2] - d.m[0][2] * d.m[2][1];
    cof[4] = d.m[0][0] * d.m[2][2] - d.m[0][2] * d.m[2][0];
    cof[5] = d.m[0][0] * d.m[2][1] - d.m[0][1] * d.m[2][0];
    cof[6] = cof[3];
    cof[7] = d.m[0][0] * d.m[1][2] - d.m[0][2] * d.m[1][0];
    cof[8] = d.m[0][0] * d.m[1][1] - d.m[0][1] * d.m[1][0];
    for (i = 0; i < 3; i++) {
        for (j = 0; j < 3; j++) {
            if (cof[i * 3 + j] < 0)
                cof[i * 3 + j] = -cof[i * 3 + j];
        }
    }
    max = cof[0];
    idx = 0;
    for (i = 0; i < 3; i++) {
        for (j = 0; j < 3; j++) {
            if (max < cof[i * 3 + j]) {
                max = cof[i * 3 + j];
                idx = i * 3 + j;
            }
        }
    }
    switch (idx) {
    case 6:
    case 7:
    case 8:
        u.vx = d.m[0][0]; u.vy = d.m[0][1]; u.vz = d.m[0][2];
        v.vx = d.m[1][0]; v.vy = d.m[1][1]; v.vz = d.m[1][2];
        break;
    case 3:
    case 4:
    case 5:
        u.vx = d.m[0][0]; u.vy = d.m[0][1]; u.vz = d.m[0][2];
        v.vx = d.m[2][0]; v.vy = d.m[2][1]; v.vz = d.m[2][2];
        break;
    case 0:
    case 1:
    case 2:
        u.vx = d.m[1][0]; u.vy = d.m[1][1]; u.vz = d.m[1][2];
        v.vx = d.m[2][0]; v.vy = d.m[2][1]; v.vz = d.m[2][2];
        break;
    }
    OuterProduct12(&u, &v, &w);
    fx_vec32_normalize(&w, &r0);
    out->m[0][0] = r0.vx;
    out->m[1][0] = r0.vy;
    out->m[2][0] = r0.vz;
    fx_vec32_normalize(&u, &r1);
    out->m[0][1] = r1.vx;
    out->m[1][1] = r1.vy;
    out->m[2][1] = r1.vz;
    OuterProduct12(&r0, &r1, &w);
    fx_vec32_normalize(&w, &r2);
    out->m[0][2] = r2.vx;
    out->m[1][2] = r2.vy;
    out->m[2][2] = r2.vz;
}

/* true if m is within a small distance of the identity matrix (0x1000 = 1.0) */
int gte_matrix_near_identity(m)
    MATRIX *m;
{
    int i, j;
    int d[3][3];
    int sum;

    d[0][0] = m->m[0][0] - 0x1000;
    d[0][1] = m->m[0][1];
    d[0][2] = m->m[0][2];
    d[1][0] = m->m[1][0];
    d[1][1] = m->m[1][1] - 0x1000;
    d[1][2] = m->m[1][2];
    d[2][0] = m->m[2][0];
    d[2][1] = m->m[2][1];
    d[2][2] = m->m[2][2] - 0x1000;
    sum = 0;
    for (i = 0; i < 3; i++) {
        for (j = 0; j < 3; j++) {
            if (d[i][j] < 0)
                d[i][j] = -d[i][j];
            sum += d[i][j];
        }
    }
    if (sum < 20)
        return 1;
    return 0;
}
