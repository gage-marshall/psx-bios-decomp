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
    char code;                  /* (signed: its 0x20 is not the case label's constant) */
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

#ifndef SHELL_V1X
typedef struct {            /* per-buffer drawing state */
    RECT clip;
    char env[0x5C - 8];
    char disp[0x14];
    u_long ot[0x400];
    POLY4 bg;
} BUF;
#endif

#ifdef SHELL_V1X
/*
 * v1.x: the polygons live in the display buffers (two 0x3F60-byte buffers), the camera moves
 * in steps (intro_camera_step) until frame 0x5B, and the licence model is this file's data
 */
typedef struct {            /* BLK_FILL */
    u_long tag;
    unsigned char r0, g0, b0, code;
    short x0, y0, w, h;
} FILL;

typedef struct {            /* per-buffer drawing state */
    RECT clip;
    char env[0x5C - 8];
    char disp[0x14];
    u_long ot[0x400];
    FILL bg;
    POLY3 poly[600];
} BUF;

extern FACE intro_faces[];
extern BUF disp_buffers[2];
extern BUF *disp_cur_buffer;
extern char *intro_work_buf;
extern char intro_matrix[];
extern int *disc_sector_buffer;
extern void SetBlockFill(), SetPolyF3();
extern void audio_tone_set_c_on(), audio_tone_set_c_off(), disp_fade_out(), fx_init_gte();
extern void SetBackColor(), SetFarColor(), SetGeomOffset(), SetGeomScreen(), SetFogFar();
extern void RotMatrix(), TransMatrix(), ScaleMatrix();
extern void SetRotMatrix(), SetLightMatrix(), SetColorMatrix(), SetTransMatrix();
extern void NormalColorDpq();
extern int RotAverageNclip3();
extern void DrawSync(), VSync(), ClearOTagR(), DrawOTag(), PutDrawEnv(), PutDispEnv(), AddPrim();
extern void SetDefDrawEnv(), SetDefDispEnv();
extern int intro_unpack_model(), intro_camera_step();
extern void intro_init_buffer_bg();
#ifdef SHELL_JP10
extern void SetGraphDebug(), shell_set_post_code(), printf();
#endif

#ifdef SHELL_JP10
/* (v1.0: the matrices and counters first, the model, then the two strings in
   intro_run_scene, then the camera's rotation and translation after it) */
short intro_light_matrix[16] = { 0, 0, 0xFA0, 0, -0xFA0, 0, -0xFA0, 0, 0 };
short intro_color_matrix[16] = { 0xFA0, 0xBB8, 0xFA0, 0xFA0, 0xBB8, 0xFA0, 0xFA0, 0xBB8, 0xFA0 };
long intro_scale_vector[4] = { 0x23E8, 0x1000, 0x1000, 0 };
int intro_unused_c78 = 0;
int intro_unused_c7c = 0;
int intro_cam_reset = 0;        /* 0: start close up, 1: start far away */
int intro_cam_moving = 0;       /* the camera swings in during frames 1-0x3B */
int intro_frame = 0;
/* the intro model (a TMD, src/shell/assets/) as the disc's sectors 5-11 hold it: the strict
   license check compares them with this (disc_check_license) */
unsigned long disc_license_ref[0xE00] = {
#include "assets/intro_logo_tmd.h"
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF
};
#else
/* the intro model (a TMD, src/shell/assets/) as the disc's sectors 5-11 hold it: the strict
   license check compares them with this (disc_check_license) */
unsigned long disc_license_ref[0xE00] = {
#include "assets/intro_logo_tmd.h"
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
    0xFFFFFFFF, 0xFFFFFFFF
};
short intro_rotation[4] = { 0xA0, 0x40, 0, 0 };
long intro_translation[4] = { 0, -0x20, 0x1400, 0 };
short intro_light_matrix[16] = { 0, 0, 0xFA0, 0, -0xFA0, 0, -0xFA0, 0, 0 };
short intro_color_matrix[16] = { 0xFA0, 0xBB8, 0xFA0, 0xFA0, 0xBB8, 0xFA0, 0xFA0, 0xBB8, 0xFA0 };
long intro_scale_vector[4] = { 0x23E8, 0x1000, 0x1000, 0 };
int intro_unused_c78 = 0;
int intro_unused_c7c = 0;
int intro_cam_reset = 0;        /* 0: start close up, 1: start far away */
int intro_cam_moving = 0;       /* the camera swings in during frames 1-0x3B */
int intro_frame = 0;
#endif

void intro_run_scene(flag)
    int flag;
{
    int unused[2];              /* (dead locals: the ROM's frame) */
    long otz, p, flg;
    int unused2[8];
    int i, nfaces, cnt;

    intro_work_buf = (char *)0x801C0000;
    intro_unused_c7c = 0;
    intro_cam_reset = 0;
    intro_cam_moving = 0;
    intro_frame = 0;
    fx_init_gte();
    nfaces = intro_unpack_model(disc_sector_buffer);
    if (flag)
        disp_fade_out(0xC);
#ifdef SHELL_JP10
    SetGraphDebug(1);
#endif
    SetDefDrawEnv(&disp_buffers[0], 0, 0, 0x280, 0x1E0);
    SetDefDrawEnv(&disp_buffers[1], 0, 0, 0x280, 0x1E0);
    SetDefDispEnv(disp_buffers[0].disp, 0, 0, 0x280, 0x1E0);
    SetDefDispEnv(disp_buffers[1].disp, 0, 0, 0x280, 0x1E0);
    disp_buffers[1].env[0x17 - 8] = 0;
    disp_buffers[0].env[0x17 - 8] = 0;
    SetGeomOffset(0x140, 0xF0);
    SetGeomScreen(0x400);
    SetBackColor(0x64, 0x64, 0x64);
    SetFarColor(0, 0, 0);
    SetFogFar(0x2710, 0x400);
    intro_init_buffer_bg(&disp_buffers[0]);
    intro_init_buffer_bg(&disp_buffers[1]);
    SetColorMatrix(intro_color_matrix);
    SetLightMatrix(intro_light_matrix);
    ScaleMatrix(intro_matrix, intro_scale_vector);
    intro_cam_reset = 1;
    intro_cam_moving = 1;
    intro_frame = 0x3C;
#ifdef SHELL_JP10
    printf("ps_logo_1();\n");          /* printf */
    audio_tone_set_c_on();
    shell_set_post_code(0xB);
#else
    audio_tone_set_c_on();
#endif
    while (intro_camera_step() == 0) {
        disp_cur_buffer = disp_cur_buffer == &disp_buffers[0] ? &disp_buffers[1] : &disp_buffers[0];
        ClearOTagR(disp_cur_buffer->ot, 0x400);
        AddPrim(&disp_cur_buffer->ot[0x3FF], &disp_cur_buffer->bg);
        DrawSync(0);
        VSync(0);
        if (intro_frame >= 0x3C) {
            SetRotMatrix(intro_matrix);
            SetTransMatrix(intro_matrix);
            SetFogFar(intro_frame * 0x85 - 0x1B44, 0x400);
            for (i = 0; i < nfaces; i++) {
                cnt = RotAverageNclip3(&intro_faces[i].v0, &intro_faces[i].v1, &intro_faces[i].v2,
                                       &disp_cur_buffer->poly[i].x0, &disp_cur_buffer->poly[i].x1,
                                       &disp_cur_buffer->poly[i].x2, &p, &otz, &flg);
                NormalColorDpq(&intro_faces[i].n, intro_faces[i].rgb, p, &disp_cur_buffer->poly[i].r0);
                otz >>= 2;
                if (otz > 0 && otz < 0x400 && cnt > 0)
                    AddPrim(disp_cur_buffer->ot + otz, &disp_cur_buffer->poly[i]);
            }
            PutDrawEnv(disp_cur_buffer);
            PutDispEnv(disp_cur_buffer->disp);
            DrawOTag(&disp_cur_buffer->ot[0x3FF]);
        }
        intro_frame++;
        if (intro_frame >= 0x5B)
            break;
    }
#ifdef SHELL_JP10
    printf("ps_logo_1_off();\n");
#endif
    audio_tone_set_c_off();
}
#ifdef SHELL_JP10
short intro_rotation[4] = { 0xA0, 0x40, 0, 0 };
long intro_translation[4] = { 0, -0x20, 0x1400, 0 };
#endif
#else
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
extern void SetDefDrawEnv();    /* SetDefDispEnv */
extern void SetDefDispEnv();    /* SetDefDrawEnv */
extern void AddPrim();    /* AddPrim-like */
extern void VSync();
extern int intro_unpack_model();
extern void intro_init_buffer_bg();
extern BUF *disp_cur_buffer;
extern BUF disp_buffer1, disp_buffers;
extern char disp_buffer0_disp[], disp_buffer1_disp[];
extern int shell_is_pal;
#ifdef SHELL_V41ON
extern int shell_screen_height;
extern void disp_fade_bg_out();
#endif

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
extern FACE intro_faces[], intro_faces_v1[], intro_faces_v2[], intro_faces_n[], intro_faces_rgb[];
extern short disp_buffer0_screen_x, disp_buffer0_screen_y, disp_buffer0_screen_w, disp_buffer0_screen_h;
extern short disp_buffer1_screen_x, disp_buffer1_screen_y, disp_buffer1_screen_w, disp_buffer1_screen_h;
extern char disp_buffer0_pal, disp_buffer1_pal, disp_buffer0_dfe, disp_buffer1_dfe;

void intro_run_scene(flag)
    int flag;
{
    int i, nfaces, buf;
    int sa0, s9c, s98, cnt;

    intro_frame = 0;
    fx_init_gte();
    nfaces = intro_unpack_model(disc_sector_buffer);
#ifdef SHELL_V41ON
    /* (v4.1 on: the screen height reset to NTSC's, the menus' background fade) */
    if (flag)
        disp_fade_bg_out(&disp_buffers, &disp_cur_buffer, 0xB4, 0xB4, 0xB4, 0xC);
    shell_screen_height = 0x1E0;
    SetDefDrawEnv(&disp_buffers, 0, 0, 0x280, shell_screen_height);
    SetDefDrawEnv(&disp_buffer1, 0, 0, 0x280, shell_screen_height);
    SetDefDispEnv(disp_buffer0_disp, 0, 2, 0x280, shell_screen_height - 2);
    SetDefDispEnv(disp_buffer1_disp, 0, 2, 0x280, shell_screen_height - 2);
    disp_buffer1_dfe = 0;
    disp_buffer0_dfe = 0;
    if (shell_is_pal) {
        disp_buffer1_screen_x = 3;
        disp_buffer0_screen_x = 3;
        disp_buffer1_screen_y = 0x1B;
        disp_buffer0_screen_y = 0x1B;
        disp_buffer1_screen_w = 0;
        disp_buffer0_screen_w = 0;
        disp_buffer1_pal = 1;
        disp_buffer0_pal = 1;
    }
    disp_buffer0_screen_h = disp_buffer1_screen_h = (shell_screen_height - 8) / 2;
    SetGeomOffset(0x140, shell_screen_height / 2);
#else
    if (flag)
        disp_fade_out(0xC);
    SetDefDrawEnv(&disp_buffers, 0, 0, 0x280, 0x1E0);
    SetDefDrawEnv(&disp_buffer1, 0, 0, 0x280, 0x1E0);
    SetDefDispEnv(disp_buffer0_disp, 0, 2, 0x280, 0x1DE);
    SetDefDispEnv(disp_buffer1_disp, 0, 2, 0x280, 0x1DE);
    disp_buffer1_dfe = 0;
    disp_buffer0_dfe = 0;
#ifdef SHELL_V20
    if (shell_is_pal) {                 /* (v2.0: only PAL sets the screen) */
        disp_buffer0_screen_x = 2;
        disp_buffer0_screen_y = 0x1C;
        disp_buffer0_screen_w = 0;
        disp_buffer0_screen_h = 0xEF;
        disp_buffer1_screen_x = 2;
        disp_buffer1_screen_y = 0x1C;
        disp_buffer1_screen_w = 0;
        disp_buffer1_screen_h = 0xEF;
        disp_buffer1_pal = 1;
        disp_buffer0_pal = 1;
    }
#else
    if (shell_is_pal) {
        disp_buffer1_screen_x = 3;
        disp_buffer0_screen_x = 3;
        disp_buffer1_screen_y = 0x1B;
        disp_buffer0_screen_y = 0x1B;
        disp_buffer1_screen_w = 0;
        disp_buffer0_screen_w = 0;
        disp_buffer1_pal = 1;
        disp_buffer0_pal = 1;
    }
    disp_buffer1_screen_h = 0xEC;
    disp_buffer0_screen_h = 0xEC;
#endif
    SetGeomOffset(0x140, 0xF0);
#endif /* SHELL_V41ON */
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
                cnt = RotAverageNclip3(&intro_faces[i], &intro_faces_v1[i], &intro_faces_v2[i],
                                    &intro_polys[buf][i].x0, &intro_polys[buf][i].x1,
                                    &intro_polys[buf][i].x2, &s9c, &sa0, &s98);
                NormalColorDpq(&intro_faces_n[i], &intro_faces_rgb[i], s9c, &intro_polys[buf][i].r0);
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
#endif /* SHELL_V1X */

/*
 * Unpacks a TMD's triangles (flat 0x20, gouraud 0x30) into intro_faces; returns their number.
 * A vertex or normal is two words (x, y | z), so i0-i2 and j0-j2 index the word arrays. The
 * gouraud face gets the mean of its three normals.
 */
int intro_unpack_model(base)
    u_long *base;
{
    u_long *vert, *norm;
    int n, i;
    FACE *o;
    int i0, i1, i2, j0, j1, j2;

    base += 3;
    vert = base + (base[0] >> 2);
    norm = base + (base[2] >> 2);
    n = base[5];
    base += 7;
    for (i = 0; i < n; i++) {
        switch (base[0] >> 24) {
        case 0x20:
            i0 = (base[2] >> 16) * 2;
            i1 = (base[3] & 0xFFFF) * 2;
            i2 = (base[3] >> 16) * 2;
            j0 = (base[2] & 0xFFFF) * 2;
            o = &intro_faces[i];
            o->v0.x = vert[i0] & 0xFFFF;
            o->v0.y = vert[i0] >> 16;
            o->v0.z = vert[i0 + 1];
            o->v1.x = vert[i1] & 0xFFFF;
            o->v1.y = vert[i1] >> 16;
            o->v1.z = vert[i1 + 1];
            o->v2.x = vert[i2] & 0xFFFF;
            o->v2.y = vert[i2] >> 16;
            if (i2) ;                   /* (a compiled-out check: the ROM's blocks end here) */
            o->v2.z = vert[i2 + 1];
            base += 4;
            o->n.x = norm[j0] & 0xFFFF;
            o->n.y = norm[j0] >> 16;
            o->n.z = norm[j0 + 1];
            *(u_long *)o->rgb = base[-3];
            break;
        case 0x30:
            i0 = (base[2] >> 16) * 2;
            i1 = (base[3] >> 16) * 2;
            i2 = (base[4] >> 16) * 2;
            j0 = (base[2] & 0xFFFF) * 2;
            j1 = (base[3] & 0xFFFF) * 2;
            j2 = (base[4] & 0xFFFF) * 2;
            o = &intro_faces[i];
            o->v0.x = vert[i0] & 0xFFFF;
            o->v0.y = vert[i0] >> 16;
            o->v0.z = vert[i0 + 1];
            o->v1.x = vert[i1] & 0xFFFF;
            o->v1.y = vert[i1] >> 16;
            o->v1.z = vert[i1 + 1];
            o->v2.x = vert[i2] & 0xFFFF;
            o->v2.y = vert[i2] >> 16;
            if (i2) ;                   /* (a compiled-out check: the ROM's blocks end here) */
            o->v2.z = vert[i2 + 1];
            base += 5;
            o->n.x = ((norm[j0] & 0xFFFF) + (norm[j1] & 0xFFFF) + (norm[j2] & 0xFFFF)) / 3;
            o->n.y = ((norm[j0] >> 16) + (norm[j1] >> 16) + (norm[j2] >> 16)) / 3;
            o->n.z = (norm[j0 + 1] + norm[j1 + 1] + norm[j2 + 1]) / 3;
            *(u_long *)o->rgb = base[-4];
            o->code = 0x20;
            break;
        }
    }
    return n;
}

#ifdef SHELL_V1X
void intro_init_buffer_bg(buf)
    BUF *buf;
{
    int i;
    unsigned short y;

    SetBlockFill(&buf->bg);
    buf->bg.x0 = buf->clip.x, buf->bg.w = 0x280, buf->bg.r0 = 0, buf->bg.g0 = 0, buf->bg.b0 = 0;
    y = buf->clip.y;
    buf->bg.h = 0x1E0, buf->bg.y0 = y;
    for (i = 0; i < 600; i++)
        SetPolyF3(&buf->poly[i]);
}

/* the camera: a swing in over frames 1-0x3B, then the final position (returns 0: go on) */
int intro_camera_step()
{
    if (intro_cam_moving == 1 && intro_frame > 0x3C) {
        intro_rotation[0] = 0x104;
        intro_rotation[1] = -0x1E;
        intro_rotation[2] = 0;
        intro_translation[0] = 0;
        intro_translation[1] = -0x154;
        intro_translation[2] = 0x1700;
    }
    if (intro_cam_moving == 1 && intro_frame > 0 && intro_frame < 0x3C) {
        intro_rotation[1] += 0x44;
        if (intro_frame > 0x28) {
            intro_translation[1] = -0x12C;
            intro_translation[2] = 0x1A00;
        }
    }
    if (intro_cam_reset == 0 && intro_frame == 0) {
        intro_rotation[0] = 0xD2;
        intro_rotation[1] = 0x81E;
        intro_translation[1] = 0;
        intro_translation[2] = 0x1400;
    }
    if (intro_cam_reset == 1 && intro_frame == 0) {
        intro_rotation[0] = 0xE0;
        intro_rotation[1] = 0x50;
        intro_translation[1] = 0;
        intro_translation[2] = 0x4800;
    }
    RotMatrix(intro_rotation, intro_matrix);
    TransMatrix(intro_matrix, intro_translation);
    return 0;
}
#elif defined(SHELL_V41ON)
void intro_init_buffer_bg(buf)
    BUF *buf;
{
    int i;
    POLY3 *p;

    SetPolyF4(&buf->bg);
    setXYWH(&buf->bg, buf->clip.x, buf->clip.y, 0x280, shell_screen_height);
    buf->bg.b0 = 0;
    buf->bg.g0 = 0;
    buf->bg.r0 = 0;
    for (i = 0; i < 0x258; i++) {
        p = intro_polys[buf == &disp_buffers ? 0 : 1];     /* this buffer's polygon row */
        SetPolyF3(&p[i]);
    }
}
#else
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
#endif /* SHELL_V1X */
