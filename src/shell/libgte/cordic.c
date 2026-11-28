/*
 * shell/libgte/cordic: new in the v4.x shells' libgte (its own object, between regs.s and
 * regmat.c): sine, cosine, square root, logarithm and arctangent by CORDIC iterations, with
 * no lookup table but their angle/logarithm steps, and RotMatrix built on that sine and cosine.
 * Fixed point 4.12 throughout; angles in 4096ths of a turn. The sound scope's graphics (PsyQ
 * code) call csqrt. All names are ours.
 */
#include "common.h"

typedef struct {
    short m[3][3];
    long t[3];
} MATRIX;

typedef struct {
    short vx, vy, vz, pad;
} SVECTOR;

extern long gte_lzc(long v);

int csin_quadrant(int a);
int ccos(int a);
int csin(int a);
int clog_mantissa(int a);
int csqrt_mantissa(int a);

/* atan(2^-i) in 4096ths of a turn */
int cordic_atan_table[12] = {
    0x1FF, 0x12E, 0x9F, 0x51, 0x29, 0x14, 0xA, 0x5, 0x3, 0x1,
};
int cordic_angle_table[6] = {
    0x1FF, 0x12E, 0x9F, 0x51, 0x29, 0x14,
};
/* ln(1 + 2^-i) in 4.12 (ln 2 first) */
int cordic_log_table[7] = {
    0xB17, 0x67D, 0x392, 0x1E2, 0xF8, 0x7E, 0x3F,
};

/* RotMatrix with the CORDIC sine and cosine */
MATRIX *RotMatrixC(r, m)
    SVECTOR *r;
    MATRIX *m;
{
    int cx, cy, cz, sx, sy, sz;
    int t, u;

    cx = ccos(r->vx);
    cy = ccos(r->vy);
    cz = ccos(r->vz);
    sx = csin(r->vx);
    sy = -csin(r->vy);
    sz = csin(r->vz);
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

/* sine and cosine of a (0 .. 0x400): six rotations from the gain-corrected unit vector */
void cordic_sincos(a, s, c)
    int a;
    int *s, *c;
{
    int i;
    int x[7], y[7], z[7];

    y[0] = 0;
    x[0] = 0x9B7;
    z[0] = a;
    for (i = 0; i < 6; i++) {
        if (z[i] >= 0) {
            x[i + 1] = x[i] - (y[i] >> i);
            y[i + 1] = y[i] + (x[i] >> i);
            z[i + 1] = z[i] - cordic_angle_table[i];
        } else {
            x[i + 1] = x[i] + (y[i] >> i);
            y[i + 1] = y[i] - (x[i] >> i);
            z[i + 1] = z[i] + cordic_angle_table[i];
        }
    }
    *c = x[6] - (z[6] * y[6] >> 12);
    *s = y[6] + (z[6] * x[6] >> 12);
}

/* sine of a (0 .. 0xFFF) */
int csin_quadrant(a)
    int a;
{
    int s, c;

    if (a >= 0 && a < 0x400) {
        cordic_sincos(a, &s, &c);
        return s;
    }
    if (a >= 0x400 && a < 0x800) {
        cordic_sincos(0x7FF - a, &s, &c);
        return s;
    }
    if (a >= 0x800 && a < 0xC00) {
        cordic_sincos(a - 0x800, &s, &c);
        return -s;
    }
    if (a >= 0xC00 && a < 0x1000) {
        cordic_sincos(0xFFF - a, &s, &c);
        return -s;
    }
}

int ccos(a)
    int a;
{
    int s, c;

    if (a < 0)
        a = -a;
    a %= 0x1000;
    if (a >= 0 && a < 0x400) {
        cordic_sincos(a, &s, &c);
        return c;
    }
    if (a >= 0x400 && a < 0x800) {
        cordic_sincos(0x7FF - a, &s, &c);
        return -c;
    }
    if (a >= 0x800 && a < 0xC00) {
        cordic_sincos(a - 0x800, &s, &c);
        return -c;
    }
    if (a >= 0xC00 && a < 0x1000) {
        cordic_sincos(0xFFF - a, &s, &c);
        return c;
    }
}

int csin(a)
    int a;
{
    if (a < 0) {
        a = -a;
        a %= 0x1000;
        return -csin_quadrant(a);
    }
    a %= 0x1000;
    return csin_quadrant(a);
}

/* ln(a / 4096) for a in 0x800 .. 0x1000 */
int clog_mantissa(a)
    int a;
{
    int x[7], y[7];
    int i, v;

    x[0] = a;
    y[0] = 0;
    for (i = 1; i < 7; i++) {
        v = x[i - 1] + (x[i - 1] >> i);
        if (v >= 0x1000) {
            x[i] = x[i - 1];
            y[i] = y[i - 1];
        } else {
            x[i] = v;
            y[i] = y[i - 1] - cordic_log_table[i];
        }
    }
    return y[6] + x[6] - 0x1000;
}

/* ln(a / 4096) */
int clog(a)
    int a;
{
    int e, n;

    e = (n = 32 - gte_lzc(a)) - 12;
    if (n >= 12)
        a >>= e;
    else
        a <<= -e;
    return clog_mantissa(a) + e * cordic_log_table[0];
}

/* square root of a mantissa, by hyperbolic rotations (step 4 done twice) */
int csqrt_mantissa(a)
    int a;
{
    int x[7], xt, y[7], yt;
    int i;

    x[0] = a + 0x5D50AD;
    y[0] = a - 0x5D50AD;
    for (i = 1; i < 7; i++) {
        if (i != 4) {
            if (y[i - 1] >= 0) {
                x[i] = x[i - 1] - (y[i - 1] >> i);
                y[i] = y[i - 1] - (x[i - 1] >> i);
            } else {
                x[i] = x[i - 1] + (y[i - 1] >> i);
                y[i] = y[i - 1] + (x[i - 1] >> i);
            }
        } else {
            if (y[i - 1] >= 0) {
                xt = x[i - 1];
                x[i - 1] = x[i - 1] - (y[i - 1] >> i);
                y[i - 1] = y[i - 1] - (xt >> i);
                if (y[i - 1] >= 0) {
                    x[i] = x[i - 1] - (y[i - 1] >> i);
                    y[i] = y[i - 1] - (x[i - 1] >> i);
                } else {
                    x[i] = x[i - 1] + (y[i - 1] >> i);
                    y[i] = y[i - 1] + (x[i - 1] >> i);
                }
            } else {
                xt = x[i - 1];
                x[i - 1] = x[i - 1] + (y[i - 1] >> i);
                y[i - 1] = y[i - 1] + (xt >> i);
                if (y[i - 1] >= 0) {
                    x[i] = x[i - 1] - (y[i - 1] >> i);
                    y[i] = y[i - 1] - (x[i - 1] >> i);
                } else {
                    x[i] = x[i - 1] + (y[i - 1] >> i);
                    y[i] = y[i - 1] + (x[i - 1] >> i);
                }
            }
        }
    }
    return x[6];
}

int csqrt(a)
    int a;
{
    int n, h, e, m;

    if (a == 0)
        return 0;
    n = 8 - gte_lzc(a);
    if (n >= 0) {
        h = n >> 1;
        e = h;
        m = a >> (h << 1);
    } else {
        h = (n >> 1) + 1;
        e = h;
        m = a << -(h << 1);
    }
    e -= 6;
    if (e >= 0)
        return csqrt_mantissa(m) << e;
    return csqrt_mantissa(m) >> -e;
}

/* atan(a / 4096) in 4096ths of a turn */
int catan(a)
    int a;
{
    int i;
    int x[13], y[13], z[13];

    y[0] = a;
    x[0] = 0x1000;
    z[0] = 0;
    for (i = 0; i < 12; i++) {
        if (y[i] < 0) {
            x[i + 1] = x[i] - (y[i] >> i);
            y[i + 1] = y[i] + (x[i] >> i);
            z[i + 1] = z[i] - cordic_atan_table[i];
        } else {
            x[i + 1] = x[i] + (y[i] >> i);
            y[i + 1] = y[i] - (x[i] >> i);
            z[i + 1] = z[i] + cordic_atan_table[i];
        }
    }
    return z[12];
}
