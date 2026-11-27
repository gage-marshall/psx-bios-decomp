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
} DISP;

typedef struct {
    s16 x, y, w, h;
    s16 f08, f0A, f0C, f0E;
    u8 f10, f11, f12, f13;
} DRAW;

extern void func_8004F124(RECT *rect, int a);
extern int func_80051660(int a, int b, int c, int d);
extern void func_80051700(int a, int b);

void func_80051440(a0, mode, a2, x, y, w, h)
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
    func_8004F124(&r, a0);
    func_80051660(mode, a2, x, y);
}

void func_8005151C(int a0, int a1, int a2)
{
    RECT r;

    r.x = a1, r.y = a2, r.w = 0x100, r.h = 1;
    func_8004F124(&r, a0);
    func_80051700(a1, a2);
}

/* NON_MATCHING: x store scheduled one slot earlier (2/40 instructions) */
DISP *func_8005157C(DISP *d, int x, int y, int w, int h)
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
    d->x = x;
    d->y = y;
    d->f16 = 1;
    if (h == 0x1E0)
        d->f17 = 0;
    else
        d->f17 = 1;
    d->x2 = x;
    d->y2 = y;
    d->f14 = func_80051660(0, 0, 0x280, 0);
    d->f18 = 0;
    return d;
}

DRAW *func_8005161C(DRAW *d, int x, int y, int w, int h)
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
