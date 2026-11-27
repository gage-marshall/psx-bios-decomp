/*
 * shell: VRAM page allocator for the text/glyph cache. Two occupancy bitmaps (D_800DDE30 and
 * D_800DDE40, one cell per 64x? block) track which rectangles of a 16x256 cell grid are used;
 * func_80049A1C finds room for two rectangles, the helpers mark/clear rectangles and
 * func_80049F54 dumps a bitmap as text ('@' used, '_' free), a debug leftover.
 */
#include "common.h"

typedef struct {
    short x, y, w, h;
} RECT;

typedef struct {
    short w, h;
    char data[12];
} BITMAP;

#define PAGES(n) ((n) / 64 + ((n) % 64 != 0 ? 1 : 0))

extern BITMAP D_800DDE30, D_800DDE40;
extern RECT D_800DDE50, D_800DDE58;
extern char D_800CDE30[], D_800D5E30[];
extern char D_800783C0[], D_800783C4[];

extern void func_8004A314(), func_8004A040(), func_8004A070(), func_8004B388();
extern int func_8004A480(), func_8004A130();
extern void func_8005A950();
extern void func_80049998();

/* NON_MATCHING: 52 diffs; ROM emits one lui for the first RECT's x/y/w stores (nop in the delay slot), mine re-emits it for y */
void func_80049800(a, b)
    RECT *a, *b;
{
    func_8004A314(&D_800DDE30, 0x10, 0x200, D_800CDE30, 1);
    D_800DDE50.x = a->x / 64;
    D_800DDE50.y = a->y;
    D_800DDE50.w = PAGES(a->w);
    D_800DDE50.h = a->h;
    func_8004A314(&D_800DDE40, 0x10, 0x200, D_800D5E30, 1);
    D_800DDE58.x = b->x / 64;
    D_800DDE58.y = b->y;
    D_800DDE58.w = PAGES(b->w);
    D_800DDE58.h = b->h;
    func_80049998();
}

void func_80049998()
{
    func_8004A040(&D_800DDE30);
    func_8004B388(&D_800DDE30, &D_800DDE50, 1);
    func_8004B388(&D_800DDE30, &D_800DDE58, 1);
    func_8004A040(&D_800DDE40);
    func_8004B388(&D_800DDE40, &D_800DDE58, 1);
    func_8004A070(&D_800DDE40);
}

/* NON_MATCHING: 119 diffs; ROM stores area.x/area.y after the (w % 64) test and has its RECT 8 bytes lower in the frame; calls and logic are the same */
int func_80049A1C(w1, h1, w2, h2, r1, r2)
    short w1, h1, w2, h2;
    RECT *r1, *r2;
{
    short px, py;
    RECT area;
    int ok1, ok2;

    area.x = 0;
    area.y = 0;
    w1 = PAGES(w1);
    area.w = 0x10;
    area.h = 0x100;
    ok1 = func_8004A480(&D_800DDE30, &area, w1, h1, &px, &py, 0);
    if (ok1 == 0) {
        area.x = 0;
        area.y = 0x100;
        area.w = 0x10;
        area.h = 0x100;
        ok1 = func_8004A480(&D_800DDE30, &area, w1, h1, &px, &py, 0);
    }
    r1->x = px << 6;
    r1->w = w1 << 6;
    r1->y = py;
    r1->h = h1;
    if (w2 > 0) {
        ok2 = 1;
        if (h2 > 0) {
            area.x = 0;
            area.y = 0;
            w2 = PAGES(w2);
            area.w = 0x10;
            area.h = 0x100;
            ok2 = func_8004A480(&D_800DDE40, &area, w2, h2, &px, &py, 0);
            if (ok2 == 0) {
                area.x = 0;
                area.y = 0x100;
                area.w = 0x10;
                area.h = 0x100;
                ok2 = func_8004A480(&D_800DDE40, &area, w2, h2, &px, &py, 0);
            }
            r2->x = px << 6;
            r2->w = w2 << 6;
            r2->y = py;
            r2->h = h2;
        }
    } else {
        ok2 = 1;
    }
    return ok1 & ok2;
}

int func_80049C94(r)
    RECT *r;
{
    RECT c;

    c.x = r->x / 64;
    c.y = r->y;
    c.w = PAGES(r->w);
    c.h = r->h;
    func_8004B388(&D_800DDE30, &c, 1);
    return 0;
}

int func_80049D44(r)
    RECT *r;
{
    RECT c;

    c.x = r->x / 64;
    c.y = r->y;
    c.w = PAGES(r->w);
    c.h = r->h;
    func_8004B388(&D_800DDE40, &c, 1);
    return 0;
}

int func_80049DF4(r)
    RECT *r;
{
    RECT c;

    c.x = r->x / 64;
    c.y = r->y;
    c.w = PAGES(r->w);
    c.h = r->h;
    func_8004B388(&D_800DDE30, &c, 0);
    return 0;
}

int func_80049EA4(r)
    RECT *r;
{
    RECT c;

    c.x = r->x / 64;
    c.y = r->y;
    c.w = PAGES(r->w);
    c.h = r->h;
    func_8004B388(&D_800DDE40, &c, 0);
    return 0;
}

void func_80049F54()
{
    int x, y;

    for (y = 0; y < D_800DDE30.h; y++) {
        for (x = 0; x < D_800DDE30.w; x++) {
            func_8005A950(D_800783C0, func_8004A130(&D_800DDE30, x, y) ? 0x40 : 0x5F);
        }
        func_8005A950(D_800783C4);
    }
}
