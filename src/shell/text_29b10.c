/*
 * shell: 3D start-up scene (the spinning logo model). intro_run_scene runs the scene for 0x5B
 * frames, intro_unpack_model unpacks the model's faces into D_80138F28, intro_init_buffer_bg initialises
 * the background polygons of one display buffer.
 */
#include "common.h"

typedef unsigned long u_long;

typedef struct {
    short x, y, z, pad;
} SVEC;

typedef struct {            /* unpacked face, 0x24 bytes */
    SVEC v0, v1, v2;
    SVEC n;
    unsigned char rgb[3];
    unsigned char code;
} FACE;

typedef struct {            /* POLY_F3 (0x14 bytes) */
    u_long tag;
    unsigned char r0, g0, b0, code;
    short x0, y0, x1, y1, x2, y2;
} POLY3;

typedef struct {            /* POLY_F4 (0x18 bytes) */
    u_long tag;
    unsigned char r0, g0, b0, code;
    short x0, y0, x1, y1, x2, y2, x3, y3;
} POLY4;

typedef struct {
    short x, y, w, h;
} RECT;

#define setXYWH(p, _x0, _y0, _w, _h) \
    (p)->x0 = (_x0), (p)->y0 = (_y0), (p)->x1 = (_x0) + (_w), (p)->y1 = (_y0), \
    (p)->x2 = (_x0), (p)->y2 = (_y0) + (_h), (p)->x3 = (_x0) + (_w), (p)->y3 = (_y0) + (_h)

typedef struct {            /* per-buffer drawing state */
    RECT clip;
    char env[0x5C - 8];
    char disp[0x14];
    u_long ot[0x400];
    POLY4 bg;
} BUF;

extern FACE D_80138F28[];
extern POLY3 D_80083FD0[2][600];
extern BUF D_800EA8A8;
extern void func_80051A1C();
extern void func_8005197C();

extern void audio_tone_set_c_on();
extern void audio_tone_set_c_off();
extern void disp_fade_out();
extern void fx_init_gte();
extern void func_8004BF30(), func_8004BF50(), func_8004BFE4(), func_8004BFFC();
extern void func_8004C190();
extern void func_8004CB20();
extern void func_8004D89C(), func_8004D9E4();
extern void func_8004DB08(), func_8004DB38(), func_8004DB68(), func_8004DB98();
extern void func_8004E098();
extern int func_8004E770();
extern void func_8004F0A0();
extern void func_8004F364(), func_8004F410(), func_8004F464(), func_8004F51C();
extern void func_8005157C();    /* SetDefDrawEnv */
extern void func_8005161C();    /* SetDefDispEnv */
extern void func_80051834();    /* AddPrim-like */
extern void VSync();
extern int intro_unpack_model();
extern void intro_init_buffer_bg();
extern BUF *D_8005AE5C;
extern BUF D_800EBCC8, D_800EA8A8;
extern char D_800EA904[], D_800EBD24[];
extern char D_80078070[], D_80078090[], D_800780B0[], D_800780C4[], D_800780CC[];
extern int D_800780C0, D_80079E20;
extern int *D_80079F18;
extern char D_8013E3C8[];
extern FACE D_80138F28[], D_80138F30[], D_80138F38[], D_80138F40[], D_80138F48[];
extern short D_800EA90C, D_800EA90E, D_800EA910, D_800EA912;
extern short D_800EBD2C, D_800EBD2E, D_800EBD30, D_800EBD32;
extern char D_800EA916, D_800EBD36, D_800EA8BF, D_800EBCDF;

void intro_run_scene(flag)
    int flag;
{
    int i, nfaces, buf;
    int sa0, s9c, s98, cnt;

    D_800780C0 = 0;
    fx_init_gte();
    nfaces = intro_unpack_model(D_80079F18);
    if (flag)
        disp_fade_out(0xC);
    func_8005157C(&D_800EA8A8, 0, 0, 0x280, 0x1E0);
    func_8005157C(&D_800EBCC8, 0, 0, 0x280, 0x1E0);
    func_8005161C(D_800EA904, 0, 2, 0x280, 0x1DE);
    func_8005161C(D_800EBD24, 0, 2, 0x280, 0x1DE);
    D_800EBCDF = 0;
    D_800EA8BF = 0;
    if (D_80079E20) {
        D_800EBD2C = 3;
        D_800EA90C = 3;
        D_800EBD2E = 0x1B;
        D_800EA90E = 0x1B;
        D_800EBD30 = 0;
        D_800EA910 = 0;
        D_800EBD36 = 1;
        D_800EA916 = 1;
    }
    D_800EBD32 = 0xEC;
    D_800EA912 = 0xEC;
    func_8004BFE4(0x140, 0xF0);
    func_8004BFFC(0x400);
    func_8004BF30(0x64, 0x64, 0x64);
    func_8004BF50(0, 0, 0);
    func_8004CB20(0x2710, 0x400);
    intro_init_buffer_bg(&D_800EA8A8);
    intro_init_buffer_bg(&D_800EBCC8);
    func_8004DB68(D_80078090);
    func_8004DB38(D_80078070);
    func_8004D9E4(D_8013E3C8, D_800780B0);
    D_800780C0 = 0x3C;
    audio_tone_set_c_on();
    func_8004C190(D_800780C4, D_8013E3C8);
    func_8004D89C(D_8013E3C8, D_800780CC);
    do {
        D_8005AE5C = D_8005AE5C == &D_800EA8A8 ? &D_800EBCC8 : &D_800EA8A8;
        buf = D_8005AE5C == &D_800EA8A8 ? 0 : 1;
        func_8004F364(D_8005AE5C->ot, 0x400);
        func_80051834(&D_8005AE5C->ot[0x3FF], &D_8005AE5C->bg);
        func_8004F0A0(0);
        VSync(0);
        if (D_800780C0 >= 0x3C) {
            func_8004DB08(D_8013E3C8);
            func_8004DB98(D_8013E3C8);
            func_8004CB20(D_800780C0 * 0x85 - 0x1B44, 0x400);
            for (i = 0; i < nfaces; i++) {
                cnt = func_8004E770(&D_80138F28[i], &D_80138F30[i], &D_80138F38[i],
                                    &D_80083FD0[buf][i].x0, &D_80083FD0[buf][i].x1,
                                    &D_80083FD0[buf][i].x2, &s9c, &sa0, &s98);
                func_8004E098(&D_80138F40[i], &D_80138F48[i], s9c, &D_80083FD0[buf][i].r0);
                sa0 >>= 2;
                if (sa0 > 0 && sa0 < 0x400 && cnt > 0)
                    func_80051834(D_8005AE5C->ot + sa0, &D_80083FD0[buf][i]);
            }
            func_8004F464(D_8005AE5C);
            func_8004F51C(D_8005AE5C->disp);
            func_8004F410(&D_8005AE5C->ot[0x3FF]);
        }
        D_800780C0++;
    } while (D_800780C0 < 0x5B);
    audio_tone_set_c_off();
}

/* NON_MATCHING: 197/205 (size 0x318 vs 0x334). Behaviour is identical to the ROM (the face table is
 * walked with `base` itself, as the ROM does with $a0). Only register allocation differs: the ROM keeps
 * vert/norm/i/table/the two switch constants in $t0-$t5 and all single-use index/pointer temps in
 * $s2-$s7/$fp/$ra (10 saves, frame 0x68); we put the vars in $v0-$a3 and the temps in $t1-$t5. */
int intro_unpack_model(base)
    u_long *base;
{
    u_long *vert, *norm;
    int n, i;
    FACE *o;
    u_long *p0, *p1, *p2, *q0, *q1, *q2;
    u_long s2, s5, ra;

    base += 3;
    vert = base + (base[0] >> 2);
    norm = base + (base[2] >> 2);
    n = base[5];
    base += 7;
    for (i = 0; i < n; i++) {
        switch (base[0] >> 24) {
        case 0x20:
            s2 = base[2];
            s5 = base[3];
            o = &D_80138F28[i];
            p0 = vert + (s2 >> 16) * 2;
            o->v0.x = p0[0] & 0xFFFF;
            o->v0.y = p0[0] >> 16;
            o->v0.z = p0[1];
            p1 = vert + (s5 & 0xFFFF) * 2;
            o->v1.x = p1[0] & 0xFFFF;
            o->v1.y = p1[0] >> 16;
            o->v1.z = p1[1];
            p2 = vert + (s5 >> 16) * 2;
            o->v2.x = p2[0] & 0xFFFF;
            o->v2.y = p2[0] >> 16;
            o->v2.z = p2[1];
            q0 = norm + (s2 & 0xFFFF) * 2;
            base += 4;
            o->n.x = q0[0] & 0xFFFF;
            o->n.y = q0[0] >> 16;
            o->n.z = q0[1];
            *(u_long *)o->rgb = base[-3];
            break;
        case 0x30:
            s2 = base[2];
            s5 = base[3];
            ra = base[4];
            o = &D_80138F28[i];
            p0 = vert + (s2 >> 16) * 2;
            o->v0.x = p0[0] & 0xFFFF;
            o->v0.y = p0[0] >> 16;
            o->v0.z = p0[1];
            p1 = vert + (s5 >> 16) * 2;
            o->v1.x = p1[0] & 0xFFFF;
            o->v1.y = p1[0] >> 16;
            o->v1.z = p1[1];
            p2 = vert + (ra >> 16) * 2;
            o->v2.x = p2[0] & 0xFFFF;
            o->v2.y = p2[0] >> 16;
            o->v2.z = p2[1];
            q0 = norm + (s5 & 0xFFFF) * 2;
            q1 = norm + (s2 & 0xFFFF) * 2;
            q2 = norm + (ra & 0xFFFF) * 2;
            base += 5;
            o->n.x = ((q1[0] & 0xFFFF) + (q0[0] & 0xFFFF) + (q2[0] & 0xFFFF)) / 3;
            o->n.y = ((q1[0] >> 16) + (q0[0] >> 16) + (q2[0] >> 16)) / 3;
            o->n.z = (q1[1] + q0[1] + q2[1]) / 3;
            *(u_long *)o->rgb = base[-4];
            o->code = 0x20;
            break;
        }
    }
    return n;
}

void intro_init_buffer_bg(buf)
    BUF *buf;
{
    int i;
    POLY3 *p;

    func_80051A1C(&buf->bg);
    buf->bg.r0 = 0;
    buf->bg.g0 = 0;
    buf->bg.b0 = 0;
    setXYWH(&buf->bg, buf->clip.x, buf->clip.y, 0x280, 0x1E0);
    for (i = 0; i < 0x258; i++) {
        p = D_80083FD0[buf == &D_800EA8A8 ? 0 : 1];     /* this buffer's polygon row */
        func_8005197C(&p[i]);
    }
}
