/*
 * shell: simple vector shapes made of one Gouraud-shaded polygon: a triangle (type 13,
 * POLY_G3) or a diamond/quad (type 14, POLY_G4). A Shape keeps a master copy of the
 * primitive at +0x30 and a transformed working copy at +0x0C (scaled, then offset by its
 * position and the screen centre 320,240).
 */
#include "common.h"

struct Vtx {
    unsigned char r, g, b, pad;
    short x, y;
};

struct PolyG4 {
    unsigned int tag;
    struct Vtx v[4];
};

struct Shape {
    short type;                 /* 13: triangle, 14: quad */
    short x, y;
    short pad;
    int scale;                  /* 0x1000 = 1.0 */
    struct PolyG4 work;         /* 0x0C */
    struct PolyG4 master;       /* 0x30 */
};

extern void func_800308C4();
extern void func_800519CC();
extern void func_80051A6C();
extern void func_8004813C();
extern void func_8004818C();
extern void func_800481DC();
extern void func_8004825C();
extern void func_800482EC();
extern void func_8004834C();
extern void func_800483D4();
extern void func_8004844C();
extern void func_800484E4();
extern void func_80048544();
extern void func_800485BC();
extern void func_800486A0();
extern void func_800487CC();
extern void func_80048898();

void func_80047FA0(s, w, h)
    struct Shape *s;
    short w;
    short h;
{
    w /= 2;
    h /= 2;
    func_8004813C(s);
    func_8004825C(s, 0, -w, 0);
    func_8004825C(s, 1, 0, -h);
    func_8004825C(s, 2, 0, h);
    func_8004825C(s, 3, w, 0);
    func_8004834C(s, 0, 0);
}

void func_80048078(s, w, h)
    struct Shape *s;
    short w;
    short h;
{
    w /= 2;
    h /= 2;
    func_8004818C(s);
    func_8004825C(s, 0, 0, -h);
    func_8004825C(s, 1, -w, h);
    func_8004825C(s, 2, w, h);
    func_8004834C(s, 0, 0);
}

void func_8004813C(s)
    struct Shape *s;
{
    s->type = 14;
    func_80051A6C(&s->work);
    func_80051A6C(&s->master);
    s->x = 0;
    s->y = 0;
    s->scale = 0x1000;
}

void func_8004818C(s)
    struct Shape *s;
{
    s->type = 13;
    func_800519CC(&s->work);
    func_800519CC(&s->master);
    s->x = 0;
    s->y = 0;
    s->scale = 0x1000;
}

void func_800481DC(s, i, r, g, b)
    struct Shape *s;
    short i, r, g, b;
{
    switch (s->type) {
    case 13:
        func_800483D4(&s->master, i, r, g, b);
        break;
    case 14:
        func_8004844C(&s->master, i, r, g, b);
        break;
    }
}

void func_8004825C(s, i, x, y)
    struct Shape *s;
    short i, x, y;
{
    switch (s->type) {
    case 13:
        func_800484E4(&s->master, i, x, y);
        break;
    case 14:
        func_80048544(&s->master, i, x, y);
        break;
    }
}

void func_800482CC(s, scale)
    struct Shape *s;
    int scale;
{
    s->scale = scale;
    func_800482EC(s);
}

void func_800482EC(s)
    struct Shape *s;
{
    switch (s->type) {
    case 13:
        func_800487CC(s, &s->master, &s->work);
        break;
    case 14:
        func_80048898(s, &s->master, &s->work);
        break;
    }
}

void func_8004834C(s, x, y)
    struct Shape *s;
    short x, y;
{
    s->x = x;
    s->y = y;
    func_800482EC(s);
}

void func_80048380(s, dx, dy)
    struct Shape *s;
    short dx, dy;
{
    s->x += dx;
    s->y += dy;
    func_800482EC(s);
}

void func_800483C4(s, pad)
    struct Shape *s;
    short pad;
{
    s->pad = pad;
}

/* set vertex colour (triangle) */
void func_800483D4(p, i, r, g, b)
    struct PolyG4 *p;
    short i, r, g, b;
{
    switch (i) {
    case 0:
        p->v[0].r = r;
        p->v[0].g = g;
        p->v[0].b = b;
        break;
    case 1:
        p->v[1].r = r;
        p->v[1].g = g;
        p->v[1].b = b;
        break;
    case 2:
        p->v[2].r = r;
        p->v[2].g = g;
        p->v[2].b = b;
        break;
    }
}

/* set vertex colour (quad) */
void func_8004844C(p, i, r, g, b)
    struct PolyG4 *p;
    short i, r, g, b;
{
    switch (i) {
    case 0:
        p->v[0].r = r;
        p->v[0].g = g;
        p->v[0].b = b;
        break;
    case 1:
        p->v[1].r = r;
        p->v[1].g = g;
        p->v[1].b = b;
        break;
    case 2:
        p->v[2].r = r;
        p->v[2].g = g;
        p->v[2].b = b;
        break;
    case 3:
        p->v[3].r = r;
        p->v[3].g = g;
        p->v[3].b = b;
        break;
    }
}

/* set vertex position (triangle) */
void func_800484E4(p, i, x, y)
    struct PolyG4 *p;
    short i, x, y;
{
    switch (i) {
    case 0:
        p->v[0].x = x;
        p->v[0].y = y;
        break;
    case 1:
        p->v[1].x = x;
        p->v[1].y = y;
        break;
    case 2:
        p->v[2].x = x;
        p->v[2].y = y;
        break;
    }
}

/* set vertex position (quad) */
void func_80048544(p, i, x, y)
    struct PolyG4 *p;
    short i, x, y;
{
    switch (i) {
    case 0:
        p->v[0].x = x;
        p->v[0].y = y;
        break;
    case 1:
        p->v[1].x = x;
        p->v[1].y = y;
        break;
    case 2:
        p->v[2].x = x;
        p->v[2].y = y;
        break;
    case 3:
        p->v[3].x = x;
        p->v[3].y = y;
        break;
    }
}

void func_800485BC(p, s)
    struct PolyG4 *p;
    int s;
{
    p->v[0].x = p->v[0].x * s / 0x1000;
    p->v[0].y = p->v[0].y * s / 0x1000;
    p->v[1].x = p->v[1].x * s / 0x1000;
    p->v[1].y = p->v[1].y * s / 0x1000;
    p->v[2].x = p->v[2].x * s / 0x1000;
    p->v[2].y = p->v[2].y * s / 0x1000;
}

void func_800486A0(p, s)
    struct PolyG4 *p;
    int s;
{
    p->v[0].x = p->v[0].x * s / 0x1000;
    p->v[0].y = p->v[0].y * s / 0x1000;
    p->v[1].x = p->v[1].x * s / 0x1000;
    p->v[1].y = p->v[1].y * s / 0x1000;
    p->v[2].x = p->v[2].x * s / 0x1000;
    p->v[2].y = p->v[2].y * s / 0x1000;
    p->v[3].x = p->v[3].x * s / 0x1000;
    p->v[3].y = p->v[3].y * s / 0x1000;
}

void func_800487CC(s, master, work)
    struct Shape *s;
    struct PolyG4 *master;
    struct PolyG4 *work;
{
    func_800308C4(work, master, 0x1C);
    func_800485BC(work, s->scale);
    work->v[0].x = work->v[0].x + s->x + 0x140;
    work->v[0].y = work->v[0].y + s->y + 0xF0;
    work->v[1].x = work->v[1].x + s->x + 0x140;
    work->v[1].y = work->v[1].y + s->y + 0xF0;
    work->v[2].x = work->v[2].x + s->x + 0x140;
    work->v[2].y = work->v[2].y + s->y + 0xF0;
}

void func_80048898(s, master, work)
    struct Shape *s;
    struct PolyG4 *master;
    struct PolyG4 *work;
{
    func_800308C4(work, master, 0x24);
    func_800486A0(work, s->scale);
    work->v[0].x = work->v[0].x + s->x + 0x140;
    work->v[0].y = work->v[0].y + s->y + 0xF0;
    work->v[1].x = work->v[1].x + s->x + 0x140;
    work->v[1].y = work->v[1].y + s->y + 0xF0;
    work->v[2].x = work->v[2].x + s->x + 0x140;
    work->v[2].y = work->v[2].y + s->y + 0xF0;
    work->v[3].x = work->v[3].x + s->x + 0x140;
    work->v[3].y = work->v[3].y + s->y + 0xF0;
}
