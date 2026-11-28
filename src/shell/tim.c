/*
 * shell: TIM loading. tim_upload_to_vram uploads a TIM to VRAM using the page allocator in vram.c,
 * tim_parse_header is its TIM header parser; plus the hi-res flag and the VRAM page reset. Its own
 * object: SCPH-5501 links it right after kanji.c (on a 16-byte boundary), the Japanese shells after
 * object.c.
 */
#include "common.h"

typedef struct {
    short x, y, w, h;
} RECT;

#define setRECT(r, _x, _y, _w, _h) ((r)->x = (_x), (r)->y = (_y), (r)->w = (_w), (r)->h = (_h))

typedef struct {
    short x, y;
    unsigned short w, h;
} URECT;

typedef struct {            /* parsed TIM, like libgpu's TIM_IMAGE with the rects inline */
    unsigned long mode;
    URECT prect;            /* pixel rectangle */
    unsigned long *paddr;
    URECT crect;             /* palette rectangle */
    unsigned long *caddr;
} TIMIMG;

extern void vram_init(), vram_mark_pixel_rect(), vram_mark_clut_rect();
extern int vram_alloc_rects();
extern void LoadImage();
extern short GetTPage();
extern void tim_parse_header();
extern void func_8005A950();    /* printf */

/* this file's .data (ROM 0x60350) */
static int vram_tim_pixel_x = 640, vram_tim_pixel_y = 0, vram_tim_clut_x = 0, vram_tim_clut_y = 480;
extern int gfx_hires_flag;

int gfx_get_hires_flag()
{
    return gfx_hires_flag;
}

void gfx_set_hires_flag(arg0)
    int arg0;
{
    gfx_hires_flag = arg0;
}

void gfx_reset_vram_pages()
{
    RECT a, b;

#ifdef SHELL_V41ON
    setRECT(&a, 0, 0, 0x280, 0x200);
    setRECT(&b, 0x280, 0x180, 0x180, 0x80);
#else
    setRECT(&a, 0, 0, 0x280, 0x1E0);
    setRECT(&b, 0, 0x1E0, 0x280, 0x20);
#endif
    vram_init(&a, &b);
}

int tim_upload_to_vram(tim, info, out)
    unsigned long *tim;
    TIMIMG *info;
    short *out;
{
#ifndef SHELL_V41ON
    int unused;
#endif
    RECT r, ra, rb;

    if (*tim != 0x10) {
        return -1;
    }
    tim_parse_header(tim + 1, info);
    if ((info->mode & 8) == 0) {
        info->crect.w = 0;
        info->crect.h = 0;
    }
    info->mode &= 3;
    if (vram_alloc_rects((short)info->prect.w, (short)info->prect.h, (short)info->crect.w, (short)info->crect.h, &ra, &rb) != 0) {
        vram_tim_pixel_x = ra.x;
        vram_tim_pixel_y = ra.y;
        vram_mark_pixel_rect(&ra);
        if ((unsigned short)info->crect.w != 0 && (unsigned short)info->crect.h != 0) {
            vram_tim_clut_x = rb.x;
            vram_tim_clut_y = rb.y;
            vram_mark_clut_rect(&rb);
        }
    } else {
#ifdef SHELL_V41ON
        func_8005A950("VRAM is Full!!!\n");
#endif
        return -1;
    }
    out[0] = GetTPage(info->mode & 7, 0, vram_tim_pixel_x, vram_tim_pixel_y);
    out[1] = vram_tim_pixel_x % 64;
    out[2] = vram_tim_pixel_y % 256;
    if (info->mode >= 2) {
        info->crect.x = 0;
        info->crect.y = 0;
        info->crect.h = 0;
        info->crect.w = 0;
    }
    info->prect.x = vram_tim_pixel_x;
    info->prect.y = vram_tim_pixel_y;
    r.x = info->prect.x;
    r.y = info->prect.y;
    r.w = (unsigned short)info->prect.w;
    r.h = (unsigned short)info->prect.h;
    LoadImage(&r, info->paddr);
    if (info->mode < 2) {
        info->crect.x = vram_tim_clut_x;
        r.x = vram_tim_clut_x;
        info->crect.y = vram_tim_clut_y;
        r.y = vram_tim_clut_y;
        r.w = (unsigned short)info->crect.w;
        r.h = (unsigned short)info->crect.h;
        LoadImage(&r, info->caddr);
    }
    return 0;
}

/* NON_MATCHING: 50/75; p++ steps now match the ROM, but the ROM hoists the p[1] length load as a temp ($t0) where mine
 * allocates a saved-length local to $v0 (q lands in $v1 instead of $v0) and places the first addiu later */
void tim_parse_header(p, t)
    unsigned long *p;
    TIMIMG *t;
{
    unsigned long *q, len;

    t->mode = p[0];
    if ((t->mode >> 3) & 1) {
        /* palette block, then pixel block */
        len = p[1];
        t->crect.x = p[2] & 0xFFFF;
        t->crect.y = (p[2] >> 16) & 0xFFFF;
        t->crect.w = p[3] & 0xFFFF;
        p++;
        t->crect.h = (p[2] >> 16) & 0xFFFF;
        q = p + (len >> 2);
        p++;
        p++;
        p++;
        t->caddr = p;
        t->prect.x = q[1] & 0xFFFF;
        q++;
        t->prect.y = (q[0] >> 16) & 0xFFFF;
        q++;
        t->prect.w = q[0] & 0xFFFF;
        q++;
        t->prect.h = (q[-1] >> 16) & 0xFFFF;
        t->paddr = q;
        return;
    }
    t->prect.x = p[2] & 0xFFFF;
    p++;
    t->prect.y = (p[1] >> 16) & 0xFFFF;
    p++;
    t->prect.w = p[1] & 0xFFFF;
    p++;
    t->prect.h = (p[0] >> 16) & 0xFFFF;
    p++;
    t->paddr = p;
}
