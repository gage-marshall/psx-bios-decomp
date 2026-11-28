/*
 * libgpu: environment setup helpers (draw/display environment initialisation and a
 * rectangle-based GPU command wrapper).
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

char gpu_env_rcsid[] = "ext.c,v 1.1 1995/02/15 04:59:46 shima Exp";     /* (Sony's file name) */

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
    d->f12 = 0;
    d->f13 = 0;
    return d;
}
