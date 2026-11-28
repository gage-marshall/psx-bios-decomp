/*
 * shell (PS one): the background image generators (gen_noise_image: a noise texture cut by a blob
 * mask; gen_ring_image: a gradient ring rendered off screen) and the packed bitmaps' flood fill,
 * one object after swdraw. The other v4.x shells have the same functions in ring.c and bitmap.c;
 * the PS one shells link the ring primitives (ring.c) after bgfx and bitmap.c without the fill,
 * as the European shells do.
 */
#include "common.h"

extern void SetDefDispEnv(), PutDrawEnv(), bg_draw_random_gradient_quads(), StoreImage();
extern void bmp_size_words(), bmp_init(), bmp_set_fill_stack(), bg_make_blob_mask();
extern int A_2F();
extern unsigned bmp_get_pixel();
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

struct bitmap {
    short w;
    short h;
    short stride;       /* words per row */
    short bpp;
    int nwords;
    unsigned *data;
};

struct point {
    short x;
    short y;
};

extern struct point *bmp_fill_stack;
extern int bmp_fill_stack_size;

extern int bmp_push_neighbors();
extern unsigned bmp_get_neighbor();
extern void bmp_neighbor_pos();

void bmp_set_fill_stack(stack, size)
    struct point *stack;
    int size;
{
    bmp_fill_stack = stack;
    bmp_fill_stack_size = size;
}

/* flood fill from (x, y) with value v */
void bmp_flood_fill(b, x, y, v)
    struct bitmap *b;
    short x;
    short y;
    int v;
{
    unsigned old;
    int sp;
    struct point p;

    old = bmp_get_pixel(b, x, y);
    if (old != -1) {
        bmp_fill_stack[0].x = x;
        sp = 1;
        bmp_fill_stack[0].y = y;
        do {
            sp--;
            p.x = bmp_fill_stack[sp].x;
            p.y = bmp_fill_stack[sp].y;
            if (bmp_get_pixel(b, p.x, p.y) == old) {
                bmp_set_pixel(b, p.x, p.y, v);
                sp = bmp_push_neighbors(b, &p, old, sp);
            }
        } while (sp > 0);
    }
}

/* push the 4 neighbours of *p that hold `old` */
int bmp_push_neighbors(b, p, old, sp)
    struct bitmap *b;
    struct point *p;
    unsigned old;
    int sp;
{
    struct point q;
    int dir;

    for (dir = 0; dir < 4; dir++) {
        if (bmp_get_neighbor(b, p, &q, dir) == old) {
            bmp_fill_stack[sp].x = q.x;
            bmp_fill_stack[sp].y = q.y;
            sp++;
            if (sp >= bmp_fill_stack_size) {
                sp--;
            }
        }
    }
    return sp;
}

unsigned bmp_get_neighbor(b, p, q, dir)
    struct bitmap *b;
    struct point *p;
    struct point *q;
    int dir;
{
    bmp_neighbor_pos(p, q, dir);
    return bmp_get_pixel(b, q->x, q->y);
}

/* q = neighbour of p in direction dir (0 up, 1 right, 2 down, else left) */
void bmp_neighbor_pos(p, q, dir)
    struct point *p;
    struct point *q;
    int dir;
{
    switch (dir) {
    case 0:
        q->x = p->x;
        q->y = p->y - 1;
        break;
    case 1:
        q->x = p->x + 1;
        q->y = p->y;
        break;
    case 2:
        q->x = p->x;
        q->y = p->y + 1;
        break;
    default:
        q->x = p->x - 1;
        q->y = p->y;
        break;
    }
}
