/*
 * shell: screen/display management. Double-buffered draw/display environments (D_800EA8A8 /
 * D_800EBCC8, the "current" one is D_8005AE5C), NTSC/PAL-style interlace (640x480) vs
 * 640x240 setup in disp_set_video_mode, fade helpers that interpolate the three brightness
 * values D_80078394/98/9C over N frames, and builders for TIM-like image packets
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
extern void func_8004ED4C();
extern void func_8004F0A0();
extern void func_8004F124();
extern void func_8004F364();
extern void func_8004F410();
extern void func_8004F464();
extern void func_8004F51C();
extern void func_8005157C();
extern void func_8005161C();
extern void func_80051834();
extern void func_80051A1C();
extern int VSync();
extern int func_8005A044();
extern void util_copy_bytes_b();

extern char *D_8005AE5C;
extern int D_80078390;
extern int D_80078394;
extern int D_80078398;
extern int D_8007839C;
extern int D_800783B0;
extern int D_800783B4;
extern int D_800783B8;
extern int D_80079E20;
extern int D_80079E64;
extern struct bytes8 D_80089E00;
extern struct words28 D_80089E08;
extern int D_80089E24;
extern int D_80089E28;
/* the two per-display-buffer structs (same layout as text_29b10's BUF): the clip rect
 * loads and the background polygon stores must address the same object for as1 to
 * schedule them as in the ROM (pattern card nm-47240) */
typedef struct { short x, y, w, h; } BUFRECT;
typedef struct { unsigned long tag; unsigned char r0, g0, b0, code;
                 short x0, y0, x1, y1, x2, y2, x3, y3; } BUFPOLY4;
typedef struct { BUFRECT clip; char env[0x5C - 8]; char disp[0x14];
                 unsigned long ot[0x400]; BUFPOLY4 bg; } BUF;
extern BUF D_800EA8A8, D_800EBCC8;
#define setXYWH(p, _x0, _y0, _w, _h) \
    (p)->x0 = (_x0), (p)->y0 = (_y0), (p)->x1 = (_x0) + (_w), (p)->y1 = (_y0), \
    (p)->x2 = (_x0), (p)->y2 = (_y0) + (_h), (p)->x3 = (_x0) + (_w), (p)->y3 = (_y0) + (_h)
extern short D_800EA904[];
extern short D_800EA90C;
extern short D_800EA90E;
extern short D_800EA910;
extern short D_800EA912;
extern char D_800EA916;
extern short D_800EBD24[];
extern short D_800EBD2C;
extern short D_800EBD2E;
extern short D_800EBD30;
extern short D_800EBD32;
extern char D_800EBD36;

/* set up both buffers for interlaced (arg != 0) or non-interlaced video */
void disp_set_video_mode(arg)
    short arg;
{
    if (D_800783B4 == 0 || gfx_get_hires_flag() != arg) {
        func_8004ED4C(0);
        gfx_set_hires_flag(arg);
        if (arg != 0) {
            D_80089E24 = 640;
            D_80089E28 = 480;
            func_8005157C(&D_800EA8A8, 0, 0, 640, 480);
            func_8005157C(&D_800EBCC8, 0, 0, D_80089E24, D_80089E28);
            func_8005161C(D_800EA904, 0, 2, D_80089E24, D_80089E28 - 2);
            func_8005161C(D_800EBD24, 0, 2, D_80089E24, D_80089E28 - 2);
            if (D_80079E20 != 0) {
                D_800EA90C = D_800EBD2C = 3;
                D_800EA90E = D_800EBD2E = 27;
                D_800EA910 = D_800EBD30 = 0;
                D_800EA916 = D_800EBD36 = 1;
            }
            D_800EA912 = D_800EBD32 = (D_80089E28 - 2) / 2;
        } else {
            D_80089E24 = 640;
            D_80089E28 = 240;
            func_8005157C(&D_800EA8A8, 0, 1, 640, 240);
            func_8005157C(&D_800EBCC8, 0, 241, D_80089E24, D_80089E28);
            func_8005161C(D_800EA904, 0, 241, D_80089E24, D_80089E28 - 1);
            func_8005161C(D_800EBD24, 0, 1, D_80089E24, D_80089E28 - 1);
            if (D_80079E20 != 0) {
                D_800EA90C = D_800EBD2C = 3;
                D_800EA90E = D_800EBD2E = 27;
                D_800EA910 = D_800EBD30 = 0;
                D_800EA916 = D_800EBD36 = 1;
            }
            D_800EA912 = D_800EBD32 = D_80089E28 - 1;
        }
        func_80051A1C(&D_800EA8A8.bg);
        setXYWH(&D_800EA8A8.bg, D_800EA8A8.clip.x, D_800EA8A8.clip.y, D_80089E24, D_80089E28);
        func_80051A1C(&D_800EBCC8.bg, D_800EA8A8.clip.x, D_800EA8A8.clip.y);
        setXYWH(&D_800EBCC8.bg, D_800EBCC8.clip.x, D_800EBCC8.clip.y, D_80089E24, D_80089E28);
        D_800783B4++;
    }
}

void disp_release_video()
{
    if (D_800783B4 != 0) {
        D_800783B4--;
    }
    if (D_800783B4 == 0) {
        func_8004ED4C(1);
        func_8004ED4C(0);
    }
}

void disp_release_video_sync()
{
    if (D_800783B4 != 0) {
        D_800783B4--;
    }
    if (D_800783B4 == 0) {
        VSync(0);
        func_8004ED4C(3);
    }
}

/* swap the current buffer; returns 1 if the new current buffer is the second one */
short disp_swap_buffer()
{
    int v;

    if (D_8005AE5C == (char *)&D_800EA8A8) {
        D_8005AE5C = (char *)&D_800EBCC8;
    } else {
        D_8005AE5C = (char *)&D_800EA8A8;
    }
    func_8004F364(D_8005AE5C + 0x70, 0x400);
    if (D_8005AE5C == (char *)&D_800EA8A8) {
        v = 0;
    } else {
        v = 1;
    }
    return v;
}

void disp_end_frame()
{
    func_8004F0A0(0);
    VSync(0);
    func_8004F464(D_8005AE5C);
    func_8004F51C(D_8005AE5C + 0x5C);
    func_8004F410(D_8005AE5C + 0x106C);
    if (D_80079E64 == 0) {
        D_80079E64 = 1;
    } else {
        D_80079E64 = 0;
    }
}

void disp_apply_fade_color()
{
    D_8005AE5C[0x1074] = D_80078394;
    D_8005AE5C[0x1075] = D_80078398;
    D_8005AE5C[0x1076] = D_8007839C;
    func_80051834(D_8005AE5C + 0x106C, D_8005AE5C + 0x1070);
}

int pad_read_filtered(arg)
    short arg;
{
    int v = func_8005A044(arg);

    if (v == D_800783B8) {
        return v & D_800783B0;
    }
    D_800783B8 = v;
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
    short sr = D_80078394 / n;
    short sg = D_80078398 / n;
    short sb = D_8007839C / n;

    for (i = 0; i <= n; i++) {
        if (i == n) {
            r = D_80078394;
            g = D_80078398;
            b = D_8007839C;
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
    short sr = D_80078394 / n;
    short sg = D_80078398 / n;
    short sb = D_8007839C / n;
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
    D_80078394 = r;
    D_80078398 = g;
    D_8007839C = b;
}

void disp_enable_overlay_prims(a, b)
    struct bytes8 *a;
    struct words28 *b;
{
    D_80089E00 = *a;
    D_80089E08 = *b;
    D_80078390 = 1;
}

void disp_disable_overlay_prims()
{
    D_80078390 = 0;
}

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
        func_8004F124(rc, buf);
        buf += r[2] * 4;
        rc[1] += 2;
    }
}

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
