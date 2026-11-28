/*
 * shell: screen/display management. Double-buffered draw/display environments (disp_buffers /
 * disp_buffer1, the "current" one is disp_cur_buffer), NTSC/PAL-style interlace (640x480) vs
 * 640x240 setup in disp_set_video_mode, fade helpers that interpolate the three brightness
 * values disp_fade_r/98/9C over N frames, and builders for TIM-like image packets
 * (tim_build_image_packet: 4bpp / 8bpp / 16bpp, clut + pixels).
 */
#include "common.h"

struct bytes8 {
    char b[8];
};

struct Tim4 {
    int id;
    int flag;
    int bnum;
    short x, y, w, h;
    char clut[0x20];
    int pbnum;
    short px, py, pw, ph;
    char pix[1];
};

struct Tim8 {
    int id;
    int flag;
    int bnum;
    short x, y, w, h;
    char clut[0x200];
    int pbnum;
    short px, py, pw, ph;
    char pix[1];
};

struct Tim16 {
    int id;
    int flag;
    int bnum;
    short x, y, w, h;
    char pix[1];
};

struct words28 {
    int w[7];
};

extern void disp_set_fade_color(short, short, short);
extern void util_copy_bytes_c();
extern int gfx_get_hires_flag();
extern void gfx_set_hires_flag();
extern void ResetGraph();
extern void DrawSync();
extern void LoadImage();
extern void ClearOTagR();
extern void DrawOTag();
extern void PutDrawEnv();
extern void PutDispEnv();
extern void SetDefDispEnv();
extern void SetDefDrawEnv();
extern void AddPrim();
extern void SetPolyF4();
extern int VSync();
extern int PadRead();
extern void util_copy_bytes_b();

#ifdef SHELL_V41ON
/*
 * v4.1 on: the menus' buffer helpers (dbuf.c) took over the environments and the background, so
 * all that is left here is presenting a buffer and two background fades (not called); no .data
 */
extern void dbuf_flip(), dbuf_add_prim(), dbuf_submit(), gfx_present_queued_frame();
extern void dbuf_set_bg_color();

/* submit the buffer, wait for the vertical blank and switch to the queued frame */
void disp_present(buf)
    char *buf;
{
    dbuf_submit(buf, 0);
    VSync(0);
    gfx_present_queued_frame();
}

/* show the background alone for n frames */
void disp_hold_frames(cur, pbuf, n)
    char *cur;
    char **pbuf;
    int n;
{
    int i;

    for (i = 0; i < n; i++) {
        dbuf_flip(cur, pbuf);
        dbuf_add_prim(*pbuf, 1);
        disp_present(*pbuf);
    }
}

/* fade the background in from black to (r, g, b) over n frames */
void disp_fade_bg_in(cur, pbuf, r, g, b, n)
    char *cur;
    char **pbuf;
    int r, g, b;
    short n;
{
    int i;
    int ar, ag, ab;             /* (not used) */

    for (i = 0; i <= n; i++) {
        dbuf_flip(cur, pbuf);
        dbuf_set_bg_color(*pbuf, (short)(r * i / n), (short)(g * i / n), (short)(b * i / n));
        dbuf_add_prim(*pbuf, 2);
        disp_present(*pbuf);
    }
    disp_hold_frames(cur, pbuf, 1);
}

/* fade the background out from (r, g, b) to black over n frames */
void disp_fade_bg_out(cur, pbuf, r, g, b, n)
    char *cur;
    char **pbuf;
    int r, g, b;
    short n;
{
    int i;
    int ar, ag, ab;             /* (not used) */

    for (i = n; i > 0; i--) {
        dbuf_flip(cur, pbuf);
        dbuf_set_bg_color(*pbuf, (short)(r * i / n), (short)(g * i / n), (short)(b * i / n));
        dbuf_add_prim(*pbuf, 1);
        disp_present(*pbuf);
    }
    disp_hold_frames(cur, pbuf, 1);
}
#else
extern char *disp_cur_buffer;
#ifdef SHELL_JP10
extern int disp_pad_last;               /* (v1.0: first in the data) */
#endif
int disp_overlay_enabled = 0;
int disp_fade_r = 0;
int disp_fade_g = 0;
int disp_fade_b = 0;
int disp_unused_83a0[4] = { 640, 0, 0, 480 };   /* (screen width and height: not read) */
int disp_pad_filter_mask = 0;
int disp_video_refcount = 0;
int disp_pad_last = 0;
extern int shell_is_pal;
extern int disp_buffer_index;
extern struct bytes8 disp_overlay_bytes;
extern struct words28 disp_overlay_words;
extern int disp_width;
extern int disp_height;
/* the two per-display-buffer structs (same layout as text_29b10's BUF): the clip rect
 * loads and the background polygon stores must address the same object for as1 to
 * schedule them as in the ROM (pattern card nm-47240) */
typedef struct { short x, y, w, h; } BUFRECT;
typedef struct { unsigned long tag; unsigned char r0, g0, b0, code;
                 short x0, y0, x1, y1, x2, y2, x3, y3; } BUFPOLY4;
#ifdef SHELL_V1X
/* (v1.x: a 4096-entry ordering table and a block fill for the background) */
#define DISP_OTLEN 0x1000
typedef struct { unsigned long tag; unsigned char r0, g0, b0, code;
                 short x0, y0, w, h; } BUFBLKFILL;
typedef struct { BUFRECT clip; char env[0x5C - 8]; char disp[0x14];
                 unsigned long ot[DISP_OTLEN]; BUFBLKFILL bg; } BUF;
extern void SetBlockFill();
#else
#define DISP_OTLEN 0x400
typedef struct { BUFRECT clip; char env[0x5C - 8]; char disp[0x14];
                 unsigned long ot[DISP_OTLEN]; BUFPOLY4 bg; } BUF;
#endif
#define DISP_OT     0x70                        /* offsets in a buffer: the ordering table, */
#define DISP_OT_END (DISP_OT + DISP_OTLEN * 4 - 4)  /* its last entry, */
#define DISP_BG     (DISP_OT + DISP_OTLEN * 4)      /* the background primitive */
extern BUF disp_buffers, disp_buffer1;
#define setXYWH(p, _x0, _y0, _w, _h) \
    (p)->x0 = (_x0), (p)->y0 = (_y0), (p)->x1 = (_x0) + (_w), (p)->y1 = (_y0), \
    (p)->x2 = (_x0), (p)->y2 = (_y0) + (_h), (p)->x3 = (_x0) + (_w), (p)->y3 = (_y0) + (_h)
extern short disp_buffer0_disp[];   /* each buffer's DISPENV (+0x5C) and its fields: screen RECT, pad0 (PutDispEnv: 1 = PAL) */
extern short disp_buffer0_screen_x;
extern short disp_buffer0_screen_y;
extern short disp_buffer0_screen_w;
extern short disp_buffer0_screen_h;
extern char disp_buffer0_pal;
extern short disp_buffer1_disp[];
extern short disp_buffer1_screen_x;
extern short disp_buffer1_screen_y;
extern short disp_buffer1_screen_w;
extern short disp_buffer1_screen_h;
extern char disp_buffer1_pal;

/* set up both buffers for interlaced (arg != 0) or non-interlaced video */
#ifdef SHELL_V1X
#ifdef SHELL_JP10
extern void B_puts();
#endif

void disp_set_video_mode(arg)
    short arg;
{
#ifdef SHELL_JP10
    B_puts("GPU Initialize\n");
#endif
    if (disp_video_refcount == 0 || gfx_get_hires_flag() != arg) {
        ResetGraph(0);
        gfx_set_hires_flag(arg);
        if (arg != 0) {
            disp_width = 640;
            disp_height = 480;
            SetDefDispEnv(&disp_buffers, 0, 0, 640, 480);
            SetDefDispEnv(&disp_buffer1, 0, 0, disp_width, disp_height);
            SetDefDrawEnv(disp_buffer0_disp, 0, 0, disp_width, disp_height);
            SetDefDrawEnv(disp_buffer1_disp, 0, 0, disp_width, disp_height);
        } else {
            disp_width = 640;
            disp_height = 240;
            SetDefDispEnv(&disp_buffers, 0, 0, 640, 240);
            SetDefDispEnv(&disp_buffer1, 0, 240, disp_width, disp_height);
            SetDefDrawEnv(disp_buffer0_disp, 0, 240, disp_width, disp_height);
            SetDefDrawEnv(disp_buffer1_disp, 0, 0, disp_width, disp_height);
        }
        SetBlockFill(&disp_buffers.bg);
        disp_buffers.bg.x0 = disp_buffers.clip.x;
        disp_buffers.bg.y0 = disp_buffers.clip.y;
        disp_buffers.bg.w = disp_width;
        disp_buffers.bg.h = disp_height;
        SetBlockFill(&disp_buffer1.bg);
        disp_buffer1.bg.x0 = disp_buffer1.clip.x;
        disp_buffer1.bg.y0 = disp_buffer1.clip.y;
        disp_buffer1.bg.w = disp_width;
        disp_buffer1.bg.h = disp_height;
        disp_video_refcount++;
    }
}
#else
void disp_set_video_mode(arg)
    short arg;
{
    if (disp_video_refcount == 0 || gfx_get_hires_flag() != arg) {
        ResetGraph(0);
        gfx_set_hires_flag(arg);
        if (arg != 0) {
            disp_width = 640;
            disp_height = 480;
            SetDefDispEnv(&disp_buffers, 0, 0, 640, 480);
            SetDefDispEnv(&disp_buffer1, 0, 0, disp_width, disp_height);
            SetDefDrawEnv(disp_buffer0_disp, 0, 2, disp_width, disp_height - 2);
            SetDefDrawEnv(disp_buffer1_disp, 0, 2, disp_width, disp_height - 2);
#ifdef SHELL_V20
            if (shell_is_pal != 0) {        /* (v2.0: only PAL sets the screen) */
                disp_buffer0_screen_x = 2;
                disp_buffer0_screen_y = 28;
                disp_buffer0_screen_w = 0;
                disp_buffer0_screen_h = (disp_height - 2) / 2;
                disp_buffer1_screen_x = 2;
                disp_buffer1_screen_y = 28;
                disp_buffer1_screen_w = 0;
                disp_buffer1_screen_h = (disp_height - 2) / 2;
                disp_buffer1_pal = 1;
                disp_buffer0_pal = 1;
            }
#else
            if (shell_is_pal != 0) {
                disp_buffer0_screen_x = disp_buffer1_screen_x = 3;
                disp_buffer0_screen_y = disp_buffer1_screen_y = 27;
                disp_buffer0_screen_w = disp_buffer1_screen_w = 0;
                disp_buffer0_pal = disp_buffer1_pal = 1;
            }
            disp_buffer0_screen_h = disp_buffer1_screen_h = (disp_height - 2) / 2;
#endif
        } else {
            disp_width = 640;
            disp_height = 240;
            SetDefDispEnv(&disp_buffers, 0, 1, 640, 240);
            SetDefDispEnv(&disp_buffer1, 0, 241, disp_width, disp_height);
            SetDefDrawEnv(disp_buffer0_disp, 0, 241, disp_width, disp_height - 1);
            SetDefDrawEnv(disp_buffer1_disp, 0, 1, disp_width, disp_height - 1);
#ifdef SHELL_V20
            if (shell_is_pal != 0) {        /* (v2.0: only PAL sets the screen) */
                disp_buffer0_screen_x = 2;
                disp_buffer0_screen_y = 28;
                disp_buffer0_screen_w = 0;
                disp_buffer0_screen_h = disp_height - 1;
                disp_buffer1_screen_x = 2;
                disp_buffer1_screen_y = 28;
                disp_buffer1_screen_w = 0;
                disp_buffer1_screen_h = disp_height - 1;
                disp_buffer1_pal = 1;
                disp_buffer0_pal = 1;
            }
#else
            if (shell_is_pal != 0) {
                disp_buffer0_screen_x = disp_buffer1_screen_x = 3;
                disp_buffer0_screen_y = disp_buffer1_screen_y = 27;
                disp_buffer0_screen_w = disp_buffer1_screen_w = 0;
                disp_buffer0_pal = disp_buffer1_pal = 1;
            }
            disp_buffer0_screen_h = disp_buffer1_screen_h = disp_height - 1;
#endif
        }
        SetPolyF4(&disp_buffers.bg);
        setXYWH(&disp_buffers.bg, disp_buffers.clip.x, disp_buffers.clip.y, disp_width, disp_height);
        SetPolyF4(&disp_buffer1.bg, disp_buffers.clip.x, disp_buffers.clip.y);
        setXYWH(&disp_buffer1.bg, disp_buffer1.clip.x, disp_buffer1.clip.y, disp_width, disp_height);
        disp_video_refcount++;
    }
}
#endif

void disp_release_video()
{
    if (disp_video_refcount != 0) {
        disp_video_refcount--;
    }
    if (disp_video_refcount == 0) {
        ResetGraph(1);
        ResetGraph(0);
    }
}

void disp_release_video_sync()
{
    if (disp_video_refcount != 0) {
        disp_video_refcount--;
    }
    if (disp_video_refcount == 0) {
#ifndef SHELL_JP10
        VSync(0);
#endif
        ResetGraph(3);
    }
}

/* swap the current buffer; returns 1 if the new current buffer is the second one */
short disp_swap_buffer()
{
    int v;

    if (disp_cur_buffer == (char *)&disp_buffers) {
        disp_cur_buffer = (char *)&disp_buffer1;
    } else {
        disp_cur_buffer = (char *)&disp_buffers;
    }
    ClearOTagR(disp_cur_buffer + DISP_OT, DISP_OTLEN);
    if (disp_cur_buffer == (char *)&disp_buffers) {
        v = 0;
    } else {
        v = 1;
    }
    return v;
}

void disp_end_frame()
{
    DrawSync(0);
    VSync(0);
    PutDrawEnv(disp_cur_buffer);
    PutDispEnv(disp_cur_buffer + 0x5C);
    DrawOTag(disp_cur_buffer + DISP_OT_END);
    if (disp_buffer_index == 0) {
        disp_buffer_index = 1;
    } else {
        disp_buffer_index = 0;
    }
}

void disp_apply_fade_color()
{
    disp_cur_buffer[DISP_BG + 4] = disp_fade_r;
    disp_cur_buffer[DISP_BG + 5] = disp_fade_g;
    disp_cur_buffer[DISP_BG + 6] = disp_fade_b;
    AddPrim(disp_cur_buffer + DISP_OT_END, disp_cur_buffer + DISP_BG);
}

int pad_read_filtered(arg)
    short arg;
{
    int v = PadRead(arg);

    if (v == disp_pad_last) {
        return v & disp_pad_filter_mask;
    }
    disp_pad_last = v;
    return v;
}

void disp_flush_frames()
{
    int i;

    for (i = 0; i != 4; i++) {
        disp_swap_buffer();
        disp_apply_fade_color();
        disp_end_frame();
    }
}

/* fade from the current brightness to the target over n frames */
void disp_fade_in(n)
    short n;
{
    short r, g, b;
    int i;
    short sr = disp_fade_r / n;
    short sg = disp_fade_g / n;
    short sb = disp_fade_b / n;

    for (i = 0; i <= n; i++) {
        if (i == n) {
            r = disp_fade_r;
            g = disp_fade_g;
            b = disp_fade_b;
        } else {
            r = sr * i;
            g = sg * i;
            b = sb * i;
        }
        disp_swap_buffer();
        disp_set_fade_color(r, g, b);
        disp_apply_fade_color();
        disp_end_frame();
    }
}

void disp_fade_out(n)
    short n;
{
    short sr = disp_fade_r / n;
    short sg = disp_fade_g / n;
    short sb = disp_fade_b / n;
    short r, g, b;
    int i;

    for (i = n; i > 0; i--) {
        r = sr * i;
        g = sg * i;
        b = sb * i;
        disp_swap_buffer();
        disp_set_fade_color(r, g, b);
        disp_apply_fade_color();
        disp_end_frame();
    }
    disp_flush_frames();
}

void disp_set_fade_color(r, g, b)
    short r;
    short g;
    short b;
{
    disp_fade_r = r;
    disp_fade_g = g;
    disp_fade_b = b;
}

void disp_enable_overlay_prims(a, b)
    struct bytes8 *a;
    struct words28 *b;
{
    disp_overlay_bytes = *a;
    disp_overlay_words = *b;
    disp_overlay_enabled = 1;
}

void disp_disable_overlay_prims()
{
    disp_overlay_enabled = 0;
}
#endif /* SHELL_V41ON */

/* fill in a TIM-style image packet (header, clut, pixels): 4bpp (0), 8bpp (1) or 16bpp (2) */
void tim_build_image_packet(tim, w, h, mode, pix, clut)
    struct Tim4 *tim;
    int w;
    int h;
    int mode;
    char *pix;
    char *clut;
{
    struct Tim8 *t8 = (struct Tim8 *)tim;
    struct Tim16 *t16 = (struct Tim16 *)tim;

    switch (mode) {
    case 0:
        tim->x = 0;
        tim->y = 0;
        tim->id = 0x10;
        tim->w = 0x10;
        tim->h = 1;
        tim->flag = mode | 8;
        tim->bnum = 0x2C;
        util_copy_bytes_b(tim->clut, clut, 0x20);
        tim->px = 0;
        tim->py = 0;
        tim->pw = w;
        tim->ph = h;
        tim->pbnum = w * h * 2 + 0xC;
        util_copy_bytes_b(tim->pix, pix, w * h * 2);
        break;
    case 1:
        t8->x = 0;
        t8->y = 0;
        t8->h = 1;
        t8->id = 0x10;
        t8->flag = mode | 8;
        t8->w = 0x100;
        t8->bnum = 0x10C;
        util_copy_bytes_c(t8->clut, clut, 0x100);
        t8->px = 0;
        t8->py = 0;
        t8->pw = w;
        t8->ph = h;
        t8->pbnum = w * h * 2 + 0xC;
        util_copy_bytes_c(t8->pix, pix, w * h * 2);
        break;
    case 2:
        t16->flag = mode;
        t16->x = 0;
        t16->id = 0x10;
        t16->y = 0;
        t16->w = w;
        t16->h = h;
        t16->bnum = w * h + 0xC;
        util_copy_bytes_c(t16->pix, pix, w * h * 2);
        break;
    }
}

#ifndef SHELL_V41ON
/* upload an image row-pair by row-pair (every other line, for the interlaced field) */
void gfx_load_image_interlaced(r, buf)
    short *r;
    char *buf;
{
    short rc[4];

    rc[0] = r[0];
    rc[1] = r[1];
    rc[2] = r[2];
    rc[3] = 1;
    if (VSync(1) != 0) {
        rc[1]++;
    }
    while (rc[1] < r[1] + r[3]) {
        LoadImage(rc, buf);
        buf += r[2] * 4;
        rc[1] += 2;
    }
}
#endif

/* byte copy (src, dst, n) */
void util_copy_bytes_c(src, dst, n)
    char *src;
    char *dst;
    int n;
{
    while (n--) {
        *dst++ = *src++;
    }
}
