/*
 * shell: VRAM page allocator for the text/glyph cache. Two occupancy bitmaps (D_800DDE30 and
 * D_800DDE40, one cell per 64x? block) track which rectangles of a 16x256 cell grid are used;
 * vram_alloc_rects finds room for two rectangles, the helpers mark/clear rectangles and
 * vram_dump_pixel_map dumps a bitmap as text ('@' used, '_' free), a debug leftover.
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

/* this file's .bss (0x800CDE30): the two bitmaps' cell storage, the bitmaps, the page rects */
static char D_800CDE30[0x8000], D_800D5E30[0x8000];
static BITMAP D_800DDE30, D_800DDE40;
static RECT D_800DDE50, D_800DDE58;
extern char D_800783C0[], D_800783C4[];

extern void bmp_init(), bmp_clear(), bmp_invert(), bmp_fill_rect();
extern int bmp_find_free_rect(), bmp_get_pixel();
extern void func_8005A950();
extern void vram_reset_maps();

void vram_init(a, b)
    RECT *a, *b;
{
    bmp_init(&D_800DDE30, 0x10, 0x200, D_800CDE30, 1);
    D_800DDE50.x = a->x / 64;
    D_800DDE50.y = a->y;
    D_800DDE50.w = PAGES(a->w);
    D_800DDE50.h = a->h;
    bmp_init(&D_800DDE40, 0x10, 0x200, D_800D5E30, 1);
    D_800DDE58.x = b->x / 64;
    D_800DDE58.y = b->y;
    D_800DDE58.w = PAGES(b->w);
    D_800DDE58.h = b->h;
    vram_reset_maps();
}

void vram_reset_maps()
{
    bmp_clear(&D_800DDE30);
    bmp_fill_rect(&D_800DDE30, &D_800DDE50, 1);
    bmp_fill_rect(&D_800DDE30, &D_800DDE58, 1);
    bmp_clear(&D_800DDE40);
    bmp_fill_rect(&D_800DDE40, &D_800DDE58, 1);
    bmp_invert(&D_800DDE40);
}

int vram_alloc_rects(w1, h1, w2, h2, r1, r2)
    short w1, h1, w2, h2;
    RECT *r1, *r2;
{
    short px, py;
    int ok1, ok2;
    RECT area;

    w1 = PAGES(w1);
    area.x = 0;
    area.y = 0;
    area.w = 0x10;
    area.h = 0x100;
    ok1 = bmp_find_free_rect(&D_800DDE30, &area, w1, h1, &px, &py, 0);
    if (ok1 == 0) {
        area.x = 0;
        area.y = 0x100;
        area.w = 0x10;
        area.h = 0x100;
        ok1 = bmp_find_free_rect(&D_800DDE30, &area, w1, h1, &px, &py, 0);
    }
    r1->x = px << 6;
    r1->y = py;
    r1->w = w1 << 6;
    r1->h = h1;
    if (w2 > 0 && h2 > 0) {
        w2 = PAGES(w2);
        area.x = 0;
        area.y = 0;
        area.w = 0x10;
        area.h = 0x100;
        ok2 = bmp_find_free_rect(&D_800DDE40, &area, w2, h2, &px, &py, 0);
        if (ok2 == 0) {
            area.x = 0;
            area.y = 0x100;
            area.w = 0x10;
            area.h = 0x100;
            ok2 = bmp_find_free_rect(&D_800DDE40, &area, w2, h2, &px, &py, 0);
        }
        r2->x = px << 6;
        r2->y = py;
        r2->w = w2 << 6;
        r2->h = h2;
    } else {
        ok2 = 1;
    }
    return ok1 & ok2;
}

int vram_mark_pixel_rect(r)
    RECT *r;
{
    RECT c;

    c.x = r->x / 64;
    c.y = r->y;
    c.w = PAGES(r->w);
    c.h = r->h;
    bmp_fill_rect(&D_800DDE30, &c, 1);
    return 0;
}

int vram_mark_clut_rect(r)
    RECT *r;
{
    RECT c;

    c.x = r->x / 64;
    c.y = r->y;
    c.w = PAGES(r->w);
    c.h = r->h;
    bmp_fill_rect(&D_800DDE40, &c, 1);
    return 0;
}

int vram_free_pixel_rect(r)
    RECT *r;
{
    RECT c;

    c.x = r->x / 64;
    c.y = r->y;
    c.w = PAGES(r->w);
    c.h = r->h;
    bmp_fill_rect(&D_800DDE30, &c, 0);
    return 0;
}

int vram_free_clut_rect(r)
    RECT *r;
{
    RECT c;

    c.x = r->x / 64;
    c.y = r->y;
    c.w = PAGES(r->w);
    c.h = r->h;
    bmp_fill_rect(&D_800DDE40, &c, 0);
    return 0;
}

void vram_dump_pixel_map()
{
    int x, y;

    for (y = 0; y < D_800DDE30.h; y++) {
        for (x = 0; x < D_800DDE30.w; x++) {
            func_8005A950(D_800783C0, bmp_get_pixel(&D_800DDE30, x, y) ? 0x40 : 0x5F);
        }
        func_8005A950(D_800783C4);
    }
}
