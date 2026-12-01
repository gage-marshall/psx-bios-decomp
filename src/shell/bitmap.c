/*
 * shell: small packed-bitmap library (bits-per-pixel image with 32-bit row words): clear,
 * invert, copy, AND, get/set pixel, init, rectangle search (bmp_find_free_rect looks for a free
 * rectangle by scanning with bmp_test_rect) and a 4-connected flood fill (bmp_flood_fill)
 * using an explicit point stack at bmp_fill_stack (capacity bmp_fill_stack_size).
 */
#include "common.h"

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

struct rect {
    short x;
    short y;
    short w;
    short h;
};

extern struct point *bmp_fill_stack;
extern int bmp_fill_stack_size;

extern unsigned bmp_get_pixel();
extern void bmp_set_pixel();
extern int bmp_words_per_row();
extern int bmp_size_words();
extern int bmp_test_rect();
extern int bmp_push_neighbors();
extern unsigned bmp_get_neighbor();
extern void bmp_neighbor_pos();

/* clear */
void bmp_clear(b)
    struct bitmap *b;
{
    unsigned *p = b->data;
    int n = b->nwords;

    while (n--) {
        *p++ = 0;
    }
}

/* invert */
void bmp_invert(b)
    struct bitmap *b;
{
    unsigned *p = b->data;
    int n = b->nwords;

    while (n--) {
        *p = ~*p;
        p++;
    }
}

/* copy */
void bmp_copy(src, dst)
    struct bitmap *src;
    struct bitmap *dst;
{
    unsigned *s = src->data;
    unsigned *d = dst->data;
    int n = src->nwords;

    while (n--) {
        *d++ = *s++;
    }
}

/* and */
void bmp_and(a, b, dst)
    struct bitmap *a;
    struct bitmap *b;
    struct bitmap *dst;
{
    unsigned *pa = a->data;
    unsigned *pb = b->data;
    unsigned *pd = dst->data;
    int n = a->nwords;

    while (n--) {
        *pd++ = *pa++ & *pb++;
    }
}

/* get pixel (-1 when outside) */
/* NON_MATCHING: 4 edits, 19 register differences (SCPH-5501). A row pointer and the shift
 * computed at its use bring the multiply/divide schedule closer. The ROM still uses different
 * registers for bpp, per and mod, and positions the stride load differently. Inlining the bpp
 * and divisor expressions did not recover that allocation. */
unsigned bmp_get_pixel(b, x, y)
    struct bitmap *b;
    short x;
    short y;
{
    short bpp;
    unsigned per;
    int shift;
    unsigned mod;
    unsigned mask;
    unsigned *row;

    if (x < 0 || y < 0 || x >= b->w || y >= b->h) {
        return -1;
    }
    bpp = b->bpp;
    per = 32U / bpp;
    shift = 32 - bpp;
    mask = -1U << shift;
    mod = x % per;
    mask >>= mod;
    if (mask == 0) ;
    row = &b->data[b->stride * y];
    return (row[x / per] & mask) >> (shift - mod);
}

/* set pixel */
/* NON_MATCHING: 4 edits, 17 register differences (SCPH-5501). Forming the row pointer before adding
 * the word index recovers the address calculation. The ROM still schedules the shift and stride
 * load differently. An explicit column copy improved scheduling further but increased register
 * differences and removed the ROM's argument copy. */
void bmp_set_pixel(b, x, y, v)
    struct bitmap *b;
    short x;
    short y;
    int v;
{
    short bpp;
    unsigned per;
    int shift;
    unsigned mod;
    unsigned mask;
    unsigned *p;

    if (x >= 0 && y >= 0 && x < b->w && y < b->h) {
        bpp = b->bpp;
        per = 32U / bpp;
        shift = 32 - bpp;
        mask = -1U << shift;
        mod = x % per;
        mask >>= mod;
        if (mask == 0) ;
        v <<= shift - mod;
        p = &b->data[b->stride * y];
        p += x / per;
        *p = (*p & ~mask) | v;
    }
}

int bmp_init(b, w, h, data, bpp)
    struct bitmap *b;
    short w;
    short h;
    unsigned *data;
    int bpp;
{
    b->w = w;
    b->h = h;
    b->bpp = bpp;
    b->stride = bmp_words_per_row(w, bpp);
    b->data = data;
    b->nwords = bmp_size_words(w, h, bpp);
    bmp_clear(b);
    return b->nwords;
}

/* words per row */
int bmp_words_per_row(w, bpp)
    short w;
    short bpp;
{
    int per = 32U / bpp;
    int extra = w % per != 0 ? 1 : 0;

    return w / per + extra;
}

int bmp_size_words(w, h, bpp)
    short w;
    short h;
    short bpp;
{
    return bmp_words_per_row(w, bpp) * h;
}

/* find the first position where a rectangle fits */
int bmp_find_free_rect(img, mask, rw, rh, out_x, out_y, val)
    struct bitmap *img;
    struct bitmap *mask;
    short rw;
    short rh;
    short *out_x;
    short *out_y;
    int val;
{
    short x;
    short y;
    struct rect r;
    int unused[3];

    r.w = rw;
    r.h = rh;
    for (y = 0; y < img->h; y++) {
        for (x = 0; x < img->w; x++) {
            r.x = x;
            r.y = y;
            if (bmp_test_rect(img, &r, mask, val) == 0) {
                *out_x = x;
                *out_y = y;
                return 1;
            }
        }
    }
    return 0;
}

/* test whether rectangle r of img is entirely `val` and fits inside area; 0 = ok */
int bmp_test_rect(img, r, area, val)
    struct bitmap *img;
    struct rect *r;
    struct rect *area;
    int val;
{
    short y;
    short x;

    if (r->x < area->x || area->x + area->w < r->x + r->w) {
        return 1;
    }
    if (r->y < area->y || area->y + area->h < r->y + r->h) {
        return -1;
    }
    if (img->w - r->x < r->w) {
        return 1;
    }
    if (img->h - r->y < r->h) {
        return -1;
    }
    for (y = r->y; y < r->y + r->h; y++) {
        for (x = r->x; x < r->x + r->w; x++) {
            if (bmp_get_pixel(img, x, y) != val) {
                if (y == 0) {
                    return 1;
                }
                return -1;
            }
        }
    }
    return 0;
}

/* (the European shells have no flood fill; the PS one shells have it in bgimage.c's object) */
#if !defined(SHELL_EU) && !defined(SHELL_PSONE)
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
#endif
