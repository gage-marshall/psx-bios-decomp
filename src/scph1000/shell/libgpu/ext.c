/*
 * shell/libgpu: ext.c 1.15 (1994) of the v1.x shells, the environment helpers. Older than the
 * ext.c 1.1 (1995) in src/shell/libgpu/env.c: besides LoadTPage/LoadClut and the two default
 * environment set-ups it has two unused variants (a drawing environment whose clip area is
 * given by its corners, a display environment that picks the video mode from the size).
 */
#include "common.h"

typedef struct {
    s16 x, y, w, h;
} RECT;

typedef struct {
    s16 x, y, w, h;         /* 0x00 */
    s16 x2, y2;             /* 0x08 */
    s16 f0C, f0E, f10, f12; /* 0x0C */
    s16 f14;                /* 0x14 */
    u8 f16, f17, f18, f19, f1A, f1B;
} DRAW;

typedef struct {
    s16 x, y, w, h;
    s16 f08, f0A, f0C, f0E;
    u8 f10, f11, f12, f13;
} DISP;

static char rcsid[] = "$Id: ext.c,v 1.15 1994/08/23 08:30:11 suzu Exp $";

extern void LoadImage(RECT *rect, int a);
extern int GetTPage(int a, int b, int c, int d);
extern void GetClut(int a, int b);

void LoadTPage(a0, mode, a2, x, y, w, h)
    int a0, mode, a2, x, y, w, h;
{
    RECT r;

    r.x = x;
    r.y = y;
    r.h = h;
    switch (mode) {
    case 0:
        r.w = w / 4;
        break;
    case 1:
        r.w = w / 2;
        break;
    case 2:
        r.w = w;
        break;
    }
    LoadImage(&r, a0);
    GetTPage(mode, a2, x, y);
}

void LoadClut(int a0, int a1, int a2)
{
    RECT r;

    r.x = a1, r.y = a2, r.w = 0x100, r.h = 1;
    LoadImage(&r, a0);
    GetClut(a1, a2);
}

/* (unused) a drawing environment with the clip area given by its corners */
DRAW *gpu_set_def_drawenv_corners(DRAW *d, int x, int y, int w, int h)
{
    d->f16 = 1;
    if (h == 0x1E0)
        d->f17 = 0;
    else
        d->f17 = 1;
    d->x = x;
    d->y = y;
    d->x2 = x;
    d->y2 = y;
    d->f0C = 0;
    d->f0E = 0;
    d->w = x + w - 1, d->h = y + h - 1;
    d->f10 = 0;
    d->f12 = 0;
    d->f14 = GetTPage(0, 0, 0x280, 0);
    d->f18 = 0;
    return d;
}

DRAW *SetDefDrawEnv(DRAW *d, int x, int y, int w, int h)
{
    d->w = w;
    d->f0C = 0;
    d->f0E = 0;
    d->f10 = 0;
    d->f12 = 0;
    d->f19 = 0;
    d->f1A = 0;
    d->f1B = 0;
    d->h = h;
    d->x = x, d->y = y;
    d->f16 = 1;
    if (h == 0x1E0)
        d->f17 = 0;
    else
        d->f17 = 1;
    d->x2 = x;
    d->y2 = y;
    d->f14 = GetTPage(0, 0, 0x280, 0);
    d->f18 = 0;
    return d;
}

/* (unused) a display environment: the GPU video mode from the size */
DISP *gpu_set_def_dispenv_mode(DISP *d, int x, int y, int w, int h)
{
    d->x = x;
    d->y = y;
    switch (w) {
    case 0x100:
        if (h == 0xF0)
            d->f08 = 0;
        else
            d->f08 = 8;
        break;
    case 0x140:
        if (h == 0xF0)
            d->f08 = 1;
        else
            d->f08 = 9;
        break;
    case 0x200:
        if (h == 0xF0)
            d->f08 = 2;
        else
            d->f08 = 10;
        break;
    case 0x280:
        if (h == 0xF0)
            d->f08 = 3;
        else
            d->f08 = 11;
        break;
    default:
        d->f08 = 0;
        break;
    }
    return d;
}

DISP *SetDefDispEnv(DISP *d, int x, int y, int w, int h)
{
    d->x = x;
    d->y = y;
    d->w = w;
    d->h = h;
    d->f0E = 0;
    d->f0C = 0;
    d->f0A = 0;
    d->f08 = 0;
    d->f11 = 0;
    d->f10 = 0;
    return d;
}
