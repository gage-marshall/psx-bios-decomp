/*
 * shell: procedural 16-bit TIM image generators (the shell's animated background/texture).
 * gen_noise_image fills a w*h image with random dots/noise; gen_ring_image and the helpers below
 * draw a 0x1000-step circular fan of 0x1C-byte primitives (a gradient ring) into a buffer.
 */
#include "common.h"

extern void SetDefDispEnv(), PutDrawEnv(), bg_draw_random_gradient_quads(), StoreImage();
extern void bmp_size_words(), bmp_init(), bmp_set_fill_stack(), bg_make_blob_mask();
extern int A_2F(), bmp_get_pixel();
extern void bmp_set_pixel();
extern void SetBlockFill(), DrawPrim(), AddPrim(), SetPolyG3();
extern int gfx_get_hires_flag();
extern int rsin();     /* rsin */
extern int rcos();     /* rcos */
extern char gen_fill_stack[], gen_bitmap_buf_a[], gen_bitmap_buf_b[];

#define ABS(a) ((a) < 0 ? -(a) : (a))

typedef struct {
    short x, y, w, h;
} RECT;

typedef struct {            /* libgpu DRAWENV */
    RECT clip;
    short ofs[2];
    RECT tw;
    unsigned short tpage;
    unsigned char dtd, dfe, isbg, r0, g0, b0;
    char dr_env[0x40];
} DRAWENV;

typedef struct {
    int id;
    int flag;
    int size;
    short x, y, w, h;
    short data[1];
} TIM;      /* simplified 16-bit image: header + pixels at +0x14 */

#ifndef SHELL_PSONE   /* (the PS one shells: in bgimage.c's object, as gen_ring_image) */
/* matches; two hints: a dead `int unused[3]` after sp84 (frame +12) and the loop test copy shares rx's register, i.e. `(rx = n--) != 0` (a plain `n-- != 0` puts the copy in $v0 and spills s0) */
void gen_noise_image(tim, w, h, n)
    TIM *tim;
    int w, h;
    int n;
{
    DRAWENV env;
    RECT r;
    char sp94[16], sp84[16];
    int unused[3];
    int size;
    int x, y;
    int rx, ry;
    short *data;

    SetDefDispEnv(&env, 0, 0, 0x348, 0x1E0);
    env.dfe = 1;
    PutDrawEnv(&env);
    r.y = 0;
    r.x = 0x280;
    r.w = w;
    r.h = h;
    bg_draw_random_gradient_quads(&r);
    data = tim->data;
    StoreImage(&r, data);
    bmp_size_words(w, h, 1);
    bmp_init(sp94, w, h, gen_bitmap_buf_a, 1);
    bmp_init(sp84, w, h, gen_bitmap_buf_b, 1);
    bmp_set_fill_stack(gen_fill_stack, 0xFFFF);
    size = w * h;
    bg_make_blob_mask(sp94, sp84, size * 45 / 100, size * 10 / 100);
    while ((rx = n--) != 0) {
        rx = ABS(A_2F() % (w - 2));
        ry = ABS(A_2F() % (h - 2));
        bmp_set_pixel(sp94, rx + 1, ry + 1, 0);
    }
    for (y = 0; y < h; y++) {
        for (x = 0; x < w; x++) {
            if (bmp_get_pixel(sp94, x, y) != 0) {
                data[y * w + x] = 0;
            }
        }
    }
    tim->id = 0x10;
    tim->flag = 2;
    tim->x = 0;
    tim->y = 0;
    tim->w = w;
    tim->h = h;
    tim->size = size * 2 + 0xC;
}
#endif

typedef struct {            /* libgpu POLY_G3 */
    unsigned int tag;
    unsigned char r0, g0, b0, code;
    short x0, y0;
    unsigned char r1, g1, b1, pad1;
    short x1, y1;
    unsigned char r2, g2, b2, pad2;
    short x2, y2;
} POLY_G3;

typedef struct {            /* circular fan of 32 triangles */
    POLY_G3 prim[32];
    short cx, cy;
    short ox, oy;
    short rx, ry;
    short step;
    unsigned char c1[4];
    unsigned char c2[3];
} RING;

typedef struct {            /* libgpu TILE */
    unsigned int tag;
    unsigned char r0, g0, b0, code;
    short x0, y0;
    short w, h;
} TILE;

extern void ring_draw(), ring_init(), ring_make_slice();

#ifndef SHELL_PSONE
void gen_ring_image(tim, step, w, h, cx, cy, r, ox, oy, c1, c2)
    TIM *tim;
    int step, w, h, cx, cy, r, ox, oy;
    unsigned char *c1, *c2;
{
    DRAWENV env;
    TILE tile;
    RECT rect;
    RING ring;

    SetDefDispEnv(&env, 0, 0, 0x348, 0x1E0);
    env.dfe = 1;
    PutDrawEnv(&env);
    rect.y = 0;
    rect.x = 0x280;
    rect.w = w;
    rect.h = h;
    SetBlockFill(&tile);
    tile.r0 = 0;
    tile.g0 = 0;
    tile.b0 = 0;
    tile.x0 = rect.x;
    tile.y0 = rect.y;
    tile.w = rect.w;
    tile.h = rect.h;
    DrawPrim(&tile);
    if (gfx_get_hires_flag() != 0) {
        ring_init(&ring, step, cx + 0x280, cy, r, r, ox, oy, c1, c2);
    } else {
        ring_init(&ring, step, cx + 0x280, cy / 2, r, r / 2, ox, oy / 2, c1, c2);
    }
    ring_draw(&ring);
    StoreImage(&rect, tim->data);
    tim->id = 0x10;
    tim->flag = 2;
    tim->x = 0;
    tim->y = 0;
    tim->w = w;
    tim->h = h;
    tim->size = w * h * 2 + 0xC;
}
#endif

void ring_add_to_ot(ring, dr)
    RING *ring;
    char *dr;
{
    int i, a;
    POLY_G3 *p;

    p = ring->prim;
    a = 0;
    do {
        AddPrim(dr, p++);
        a += ring->step;
    } while (a < 0x1000);
}

void ring_draw(ring)
    RING *ring;
{
    int i, a;
    POLY_G3 *p;

    p = ring->prim;
    a = 0;
    do {
        DrawPrim(p++);
        a += ring->step;
    } while (a < 0x1000);
}

void ring_init(ring, step, cx, cy, rx, ry, ox, oy, c1, c2)
    RING *ring;
    int step, cx, cy;
    int rx, ry, ox, oy;
    unsigned char *c1, *c2;
{
    int a;
    POLY_G3 *p;

    ring->ox = ox;
    ring->step = step;
    ring->cx = cx;
    ring->cy = cy;
    ring->oy = oy;
    ring->rx = rx;
    ring->ry = ry;
    p = ring->prim;
    ring->c1[0] = c1[0];
    a = 0;
    ring->c1[1] = c1[1];
    ring->c1[2] = c1[2];
    ring->c2[0] = c2[0];
    ring->c2[1] = c2[1];
    ring->c2[2] = c2[2];
    do {
        ring_make_slice(p++, a, cx, cy, rx, ry, ox, oy, c1, c2, step);
        a += step;
    } while (a < 0x1000);
}

void ring_rebuild(ring)
    RING *ring;
{
    int a;
    POLY_G3 *p;

    p = ring->prim;
    a = 0;
    do {
        ring_make_slice(p++, a, ring->cx, ring->cy, ring->rx, ring->ry, ring->ox, ring->oy,
                      ring->c1, ring->c2, ring->step);
        a += ring->step;
    } while (a < 0x1000);
}

/* NON_MATCHING: 62 diffs; frame size matches (dead int unused[2]); remaining: ROM keeps the colour pointers in a1/a2 where mine uses v0/v1, a2 spill slot is 4 bytes off (64 vs 68). Tried: all 720 declaration orders, dead array sizes 1-4, local copies of c1/c2, array-typed params */
void ring_make_slice(p, ang, cx, cy, rx, ry, ox, oy, c1, c2, step)
    POLY_G3 *p;
    int ang, cx, cy, rx, ry, ox, oy;
    unsigned char *c1, *c2;
    int step;
{
    int x1, y1, x2;
    int unused[2];
    int a2;
    int y2;

    SetPolyG3(p);
    p->r0 = c2[0];
    p->g0 = c2[1];
    p->b0 = c2[2];
    p->r1 = c1[0];
    p->g1 = c1[1];
    p->b1 = c1[2];
    p->r2 = c1[0];
    p->g2 = c1[1];
    p->b2 = c1[2];
    x1 = (rx * rcos(ang)) >> 12;
    a2 = ang + step;
    x2 = (rx * rcos(a2)) >> 12;
    y1 = (ry * -rsin(ang)) >> 12;
    y2 = (ry * -rsin(a2)) >> 12;
    p->x0 = cx + ox;
    p->y0 = cy + oy;
    p->x1 = x1 + cx;
    p->y1 = y1 + cy;
    p->x2 = x2 + cx;
    p->y2 = y2 + cy;
}
