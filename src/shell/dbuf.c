/*
 * shell (v4.1 on): the display-buffer helpers. The menus' two 0x1420-byte display buffers
 * (drawing and display environments, the ordering table, the background polygon and ring) were
 * set up and submitted inline in v4.0J (menuinit.c, dispbuf.c); v4.1 moved that here and sizes
 * the screen by shell_screen_height (480, or 512 on PAL). Its own object after the sound scope.
 */
#include "common.h"

extern int shell_is_pal, shell_screen_height;
extern void gfx_set_hires_flag(), SetDefDrawEnv(), SetDefDispEnv(), PutDrawEnv(), PutDispEnv();
extern void DrawPrim(), SetPolyF4(), ClearOTagR(), AddPrim(), gfx_queue_frame();

#ifdef SHELL_PSONE
#define DBUF_SIZE 0x20F0        /* one display buffer (PS one: the European shells' buffers) */
#else
#define DBUF_SIZE 0x1420
#endif

typedef struct {
    short x, y, w, h;
} RECT;

typedef struct {
    unsigned long tag;
    unsigned char r0, g0, b0, code;
    short x0, y0, x1, y1, x2, y2, x3, y3;
} POLY4;

typedef struct {
    RECT clip;                  /* DRAWENV */
    char env[0x5C - 8];
    char disp[0x14];            /* DISPENV */
    unsigned long ot[0x400];
    POLY4 bg;                   /* the background */
    char ring[0x2A8];           /* the ring sprite (ring.c) */
} DBUF;

#define setXYWH(p, _x0, _y0, _w, _h) \
    (p)->x0 = (_x0), (p)->y0 = (_y0), (p)->x1 = (_x0) + (_w), (p)->y1 = (_y0), \
    (p)->x2 = (_x0), (p)->y2 = (_y0) + (_h), (p)->x3 = (_x0) + (_w), (p)->y3 = (_y0) + (_h)

/* both buffers' environments; on PAL the display starts at line 22 (0x16) and is 254 lines */
/* NON_MATCHING: the ROM compares shell_is_pal with an immediate 1 (`li $at,1`) and loads 1 again
 * for the PAL branch's and the final byte stores; ours keeps one register with 1 for all three
 * (chained or separate stores, -signed: no change) */
void dbuf_init_env(buf)
    char *buf;
{
    gfx_set_hires_flag(1);
    SetDefDrawEnv(buf, 0, 0, 0x280, shell_screen_height);
    SetDefDrawEnv(buf + DBUF_SIZE, 0, 0, 0x280, shell_screen_height);
    SetDefDispEnv(buf + 0x5C, 0, 2, 0x280, shell_screen_height - 2);
    SetDefDispEnv(buf + DBUF_SIZE + 0x5C, 0, 2, 0x280, shell_screen_height - 2);
    if (shell_is_pal == 1) {
        *(short *)(buf + DBUF_SIZE + 0x68) = 0;
        *(short *)(buf + 0x68) = 0;
        *(short *)(buf + DBUF_SIZE + 0x64) = 3;
        *(short *)(buf + 0x64) = 3;
        *(char *)(buf + DBUF_SIZE + 0x6E) = 1;
        *(char *)(buf + 0x6E) = 1;
        *(short *)(buf + DBUF_SIZE + 0x6A) = 0xFE;
        *(short *)(buf + 0x6A) = 0xFE;
        *(short *)(buf + DBUF_SIZE + 0x66) = 0x16;
        *(short *)(buf + 0x66) = 0x16;
    } else {
        *(short *)(buf + 0x6A) = *(short *)(buf + DBUF_SIZE + 0x6A) = (shell_screen_height - 2) / 2;
    }
    *(char *)(buf + DBUF_SIZE + 0x17) = 1;
    *(char *)(buf + 0x17) = 1;
    PutDrawEnv(buf);
    PutDrawEnv(buf + DBUF_SIZE);
    PutDispEnv(buf + 0x5C);
    PutDispEnv(buf + DBUF_SIZE + 0x5C);
}

/* draw both buffers' backgrounds once */
void dbuf_draw_background(buf)
    char *buf;
{
    *(char *)(buf + DBUF_SIZE + 0x17) = 1;
    *(char *)(buf + 0x17) = 1;
    PutDrawEnv(buf);
    DrawPrim(buf + 0x1070);
    PutDrawEnv(buf + DBUF_SIZE);
    DrawPrim(buf + DBUF_SIZE + 0x1070);
    *(char *)(buf + DBUF_SIZE + 0x17) = 0;
    *(char *)(buf + 0x17) = 0;
    PutDrawEnv(buf);
    PutDrawEnv(buf + DBUF_SIZE);
}

/* the background polygon over the whole screen (one line short on PAL) */
void dbuf_init_bg_poly(buf)
    DBUF *buf;
{
    SetPolyF4(&buf->bg);
    setXYWH(&buf->bg, buf->clip.x, buf->clip.y, 0x280, shell_screen_height - (shell_screen_height == 512 ? 1 : 0));
}

void dbuf_set_bg_color(buf, r, g, b)
    DBUF *buf;
    int r, g, b;
{
    buf->bg.r0 = r;
    buf->bg.g0 = g;
    buf->bg.b0 = b;
}

/* switch to the other buffer and clear its ordering table */
void dbuf_flip(cur, pbuf)
    char *cur;
    char **pbuf;
{
    if (cur == *pbuf) {
        *pbuf = cur + DBUF_SIZE;
    } else {
        *pbuf = cur;
    }
    ClearOTagR(*pbuf + 0x70, 0x400);
}

/* the background at depth n from the back */
void dbuf_add_prim(buf, n)
    DBUF *buf;
    int n;
{
    AddPrim(&buf->ot[0x400] - n, &buf->bg);
}

/* the 0x70-byte environment pair is passed by value: a word-aligned 0x5C-byte part (aligned
 * lw/sw copy) and a char-only 0x14-byte part (lwl/lwr copy) */
typedef struct { long w[0x5C / 4]; } ENVPART_A;
typedef struct { char c[0x14]; } ENVPART_B;
typedef struct { ENVPART_A a; ENVPART_B b; } ENVPARTS;

/* queue the buffer's list for the next frame */
void dbuf_submit(buf, mode)
    char *buf;
    int mode;
{
    gfx_queue_frame(buf + 0x106C, ((ENVPARTS *)buf)->a, ((ENVPARTS *)buf)->b, mode);
}
