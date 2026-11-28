/*
 * shell: 3D start-up scene (the spinning logo model). intro_run_scene runs the scene for 0x5B
 * frames, intro_unpack_model unpacks the model's faces into intro_faces, intro_init_buffer_bg initialises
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

extern FACE intro_faces[];
extern POLY3 intro_polys[2][600];
extern BUF disp_buffers;
extern void SetPolyF4();
extern void SetPolyF3();

extern void audio_tone_set_c_on();
extern void audio_tone_set_c_off();
extern void disp_fade_out();
extern void fx_init_gte();
extern void SetBackColor(), SetFarColor(), SetGeomOffset(), SetGeomScreen();
extern void RotMatrix();
extern void SetFogFar();
extern void TransMatrix(), ScaleMatrix();
extern void SetRotMatrix(), SetLightMatrix(), SetColorMatrix(), SetTransMatrix();
extern void NormalColorDpq();
extern int RotAverageNclip3();
extern void DrawSync();
extern void ClearOTagR(), DrawOTag(), PutDrawEnv(), PutDispEnv();
extern void SetDefDispEnv();    /* SetDefDrawEnv */
extern void SetDefDrawEnv();    /* SetDefDispEnv */
extern void AddPrim();    /* AddPrim-like */
extern void VSync();
extern int intro_unpack_model();
extern void intro_init_buffer_bg();
extern BUF *disp_cur_buffer;
extern BUF disp_buffer1, disp_buffers;
extern char D_800EA904[], D_800EBD24[];
extern int shell_is_pal;

/* GTE parameters: MATRIX { short m[3][3]; long t[3]; }, VECTOR { long vx, vy, vz, pad; },
   SVECTOR { short vx, vy, vz, pad; } */
short intro_light_matrix[16] = { 0, 0, 0xFA0, 0, -0xFA0, 0, -0xFA0, 0, 0 };
short intro_color_matrix[16] = { 0xFA0, 0xBB8, 0xFA0, 0xFA0, 0xBB8, 0xFA0, 0xFA0, 0xBB8, 0xFA0 };
long intro_scale_vector[4] = { 0x23E8, 0x1000, 0x1000, 0 };
int intro_frame = 0;
short intro_rotation[4] = { 0x104, -0x1E, 0, 0 };
long intro_translation[1] = { 0 };
extern int *disc_sector_buffer;
extern char intro_matrix[];
extern FACE intro_faces[], D_80138F30[], D_80138F38[], D_80138F40[], D_80138F48[];
extern short D_800EA90C, D_800EA90E, D_800EA910, D_800EA912;
extern short D_800EBD2C, D_800EBD2E, D_800EBD30, D_800EBD32;
extern char D_800EA916, D_800EBD36, D_800EA8BF, D_800EBCDF;

void intro_run_scene(flag)
    int flag;
{
    int i, nfaces, buf;
    int sa0, s9c, s98, cnt;

    intro_frame = 0;
    fx_init_gte();
    nfaces = intro_unpack_model(disc_sector_buffer);
    if (flag)
        disp_fade_out(0xC);
    SetDefDispEnv(&disp_buffers, 0, 0, 0x280, 0x1E0);
    SetDefDispEnv(&disp_buffer1, 0, 0, 0x280, 0x1E0);
    SetDefDrawEnv(D_800EA904, 0, 2, 0x280, 0x1DE);
    SetDefDrawEnv(D_800EBD24, 0, 2, 0x280, 0x1DE);
    D_800EBCDF = 0;
    D_800EA8BF = 0;
#ifdef SHELL_US20
    if (shell_is_pal) {                 /* (v2.0: only PAL sets the screen) */
        D_800EA90C = 2;
        D_800EA90E = 0x1C;
        D_800EA910 = 0;
        D_800EA912 = 0xEF;
        D_800EBD2C = 2;
        D_800EBD2E = 0x1C;
        D_800EBD30 = 0;
        D_800EBD32 = 0xEF;
        D_800EBD36 = 1;
        D_800EA916 = 1;
    }
#else
    if (shell_is_pal) {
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
#endif
    SetGeomOffset(0x140, 0xF0);
    SetGeomScreen(0x400);
    SetBackColor(0x64, 0x64, 0x64);
    SetFarColor(0, 0, 0);
    SetFogFar(0x2710, 0x400);
    intro_init_buffer_bg(&disp_buffers);
    intro_init_buffer_bg(&disp_buffer1);
    SetColorMatrix(intro_color_matrix);
    SetLightMatrix(intro_light_matrix);
    ScaleMatrix(intro_matrix, intro_scale_vector);
    intro_frame = 0x3C;
    audio_tone_set_c_on();
    RotMatrix(intro_rotation, intro_matrix);
    TransMatrix(intro_matrix, intro_translation);
    do {
        disp_cur_buffer = disp_cur_buffer == &disp_buffers ? &disp_buffer1 : &disp_buffers;
        buf = disp_cur_buffer == &disp_buffers ? 0 : 1;
        ClearOTagR(disp_cur_buffer->ot, 0x400);
        AddPrim(&disp_cur_buffer->ot[0x3FF], &disp_cur_buffer->bg);
        DrawSync(0);
        VSync(0);
        if (intro_frame >= 0x3C) {
            SetRotMatrix(intro_matrix);
            SetTransMatrix(intro_matrix);
            SetFogFar(intro_frame * 0x85 - 0x1B44, 0x400);
            for (i = 0; i < nfaces; i++) {
                cnt = RotAverageNclip3(&intro_faces[i], &D_80138F30[i], &D_80138F38[i],
                                    &intro_polys[buf][i].x0, &intro_polys[buf][i].x1,
                                    &intro_polys[buf][i].x2, &s9c, &sa0, &s98);
                NormalColorDpq(&D_80138F40[i], &D_80138F48[i], s9c, &intro_polys[buf][i].r0);
                sa0 >>= 2;
                if (sa0 > 0 && sa0 < 0x400 && cnt > 0)
                    AddPrim(disp_cur_buffer->ot + sa0, &intro_polys[buf][i]);
            }
            PutDrawEnv(disp_cur_buffer);
            PutDispEnv(disp_cur_buffer->disp);
            DrawOTag(&disp_cur_buffer->ot[0x3FF]);
        }
        intro_frame++;
    } while (intro_frame < 0x5B);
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
            o = &intro_faces[i];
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
            o = &intro_faces[i];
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

    SetPolyF4(&buf->bg);
    buf->bg.r0 = 0;
    buf->bg.g0 = 0;
    buf->bg.b0 = 0;
    setXYWH(&buf->bg, buf->clip.x, buf->clip.y, 0x280, 0x1E0);
    for (i = 0; i < 0x258; i++) {
        p = intro_polys[buf == &disp_buffers ? 0 : 1];     /* this buffer's polygon row */
        SetPolyF3(&p[i]);
    }
}
