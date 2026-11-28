/*
 * shell: VRAM page allocator for the text/glyph cache. Two occupancy bitmaps (vram_pixel_map and
 * vram_clut_map, one cell per 64x? block) track which rectangles of a 16x256 cell grid are used;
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
static char vram_pixel_map_cells[0x8000], vram_clut_map_cells[0x8000];
static BITMAP vram_pixel_map, vram_clut_map;
static RECT vram_pixel_area, vram_clut_area;
extern char vram_map_char_fmt[], vram_map_newline_fmt[];

char vram_map_char_fmt[] = "%c";
char vram_map_newline_fmt[] = "\n";

extern void bmp_init(), bmp_clear(), bmp_invert(), bmp_fill_rect();
extern int bmp_find_free_rect(), bmp_get_pixel();
extern void func_8005A950();
extern void vram_reset_maps();

void vram_init(a, b)
    RECT *a, *b;
{
    bmp_init(&vram_pixel_map, 0x10, 0x200, vram_pixel_map_cells, 1);
    vram_pixel_area.x = a->x / 64;
    vram_pixel_area.y = a->y;
    vram_pixel_area.w = PAGES(a->w);
    vram_pixel_area.h = a->h;
    bmp_init(&vram_clut_map, 0x10, 0x200, vram_clut_map_cells, 1);
    vram_clut_area.x = b->x / 64;
    vram_clut_area.y = b->y;
    vram_clut_area.w = PAGES(b->w);
    vram_clut_area.h = b->h;
    vram_reset_maps();
}

void vram_reset_maps()
{
    bmp_clear(&vram_pixel_map);
    bmp_fill_rect(&vram_pixel_map, &vram_pixel_area, 1);
    bmp_fill_rect(&vram_pixel_map, &vram_clut_area, 1);
    bmp_clear(&vram_clut_map);
    bmp_fill_rect(&vram_clut_map, &vram_clut_area, 1);
    bmp_invert(&vram_clut_map);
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
    ok1 = bmp_find_free_rect(&vram_pixel_map, &area, w1, h1, &px, &py, 0);
    if (ok1 == 0) {
        area.x = 0;
        area.y = 0x100;
        area.w = 0x10;
        area.h = 0x100;
        ok1 = bmp_find_free_rect(&vram_pixel_map, &area, w1, h1, &px, &py, 0);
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
        ok2 = bmp_find_free_rect(&vram_clut_map, &area, w2, h2, &px, &py, 0);
        if (ok2 == 0) {
            area.x = 0;
            area.y = 0x100;
            area.w = 0x10;
            area.h = 0x100;
            ok2 = bmp_find_free_rect(&vram_clut_map, &area, w2, h2, &px, &py, 0);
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
    bmp_fill_rect(&vram_pixel_map, &c, 1);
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
    bmp_fill_rect(&vram_clut_map, &c, 1);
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
    bmp_fill_rect(&vram_pixel_map, &c, 0);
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
    bmp_fill_rect(&vram_clut_map, &c, 0);
    return 0;
}

void vram_dump_pixel_map()
{
    int x, y;

    for (y = 0; y < vram_pixel_map.h; y++) {
        for (x = 0; x < vram_pixel_map.w; x++) {
            func_8005A950(vram_map_char_fmt, bmp_get_pixel(&vram_pixel_map, x, y) ? 0x40 : 0x5F);
        }
        func_8005A950(vram_map_newline_fmt);
    }
}
