/*
 * shell: background effect drawn behind a menu: a coloured quad tiled into 2x2 Gouraud
 * polygons with random corner colours (bg_draw_random_gradient_quads, bg_random_color), and a cellular
 * automaton ("life") field seeded with random cells (bg_make_blob_mask).
 */
#include "common.h"

#define abs(x) ((x) < 0 ? -(x) : (x))

struct Rect {
    short x, y, w, h;
};

struct Color {
    unsigned char r, g, b, pad;
};

struct Vtx {
    unsigned char r, g, b, pad;
    short x, y;
};

struct PolyG4 {
    unsigned int tag;
    struct Vtx v[4];
};

#define setXY4(p, _x0, _y0, _x1, _y1, _x2, _y2, _x3, _y3) ((p)->v[0].x = (_x0), (p)->v[0].y = (_y0), (p)->v[1].x = (_x1), (p)->v[1].y = (_y1), (p)->v[2].x = (_x2), (p)->v[2].y = (_y2), (p)->v[3].x = (_x3), (p)->v[3].y = (_y3))
/* colour setters: three vertices as plain statements, the last as a comma expression
 * (the form decides how many expression temps the frame reserves; see codegen-patterns) */
#define setRGB3(p, c0, c1, c2) \
    (p)->v[0].r = (c0).r; (p)->v[0].g = (c0).g; (p)->v[0].b = (c0).b; \
    (p)->v[1].r = (c1).r; (p)->v[1].g = (c1).g; (p)->v[1].b = (c1).b; \
    (p)->v[2].r = (c2).r; (p)->v[2].g = (c2).g; (p)->v[2].b = (c2).b;
#define setRGB1(p, c3) ((p)->v[3].r = (c3).r, (p)->v[3].g = (c3).g, (p)->v[3].b = (c3).b)

struct Grid {
    short w, h;
};

unsigned char bg_palette[6][4] = {      /* background colours: r, g, b, (pad) */
    { 0x00, 0x00, 0xFF, 0x00 }, { 0x00, 0xFF, 0x00, 0x00 }, { 0x00, 0xFF, 0xFF, 0x00 },
    { 0xFF, 0x00, 0x00, 0x00 }, { 0xFF, 0x00, 0xFF, 0x00 }, { 0xFF, 0xFF, 0x00, 0x00 },
};

extern void bmp_clear();
extern void bmp_invert();
extern void bmp_copy();
extern void bmp_and();
extern void bmp_set_pixel();
extern void bmp_flood_fill();
extern void bmp_median_filter();
extern void DrawPrim();
extern void SetPolyG4();
extern int func_8005A930();     /* rand */
extern void bg_random_color();

/* NON_MATCHING: frame now matches (360); remaining: ox/2 in $v0 instead of $v1 and the order the colour
 * loads are interleaved with the vertex stores */
void bg_draw_random_gradient_quads(r)
    struct Rect *r;
{
    struct PolyG4 p[2][2];
    struct Color c[3][3];
    int w, h;
    int i, j;

    w = r->w;
    h = r->h;
    for (i = 0; i < 3; i++)
        for (j = 0; j < 3; j++)
            bg_random_color(&c[i][j]);
    for (i = 0; i < 2; i++) {
        for (j = 0; j < 2; j++) {
            SetPolyG4(&p[i][j]);
            setXY4(&p[i][j], j * w / 2 + r->x, i * h / 2 + r->y, j * w / 2 + r->x + w / 2, i * h / 2 + r->y, j * w / 2 + r->x, i * h / 2 + r->y + h / 2, j * w / 2 + r->x + w / 2, i * h / 2 + r->y + h / 2); setRGB3(&p[i][j], c[i][j], c[i][j + 1], c[i + 1][j]) setRGB1(&p[i][j], c[i + 1][j + 1]);
            DrawPrim(&p[i][j]);
        }
    }
}

void bg_make_blob_mask(a, b, n1, n2)
    struct Grid *a;
    struct Grid *b;
    int n1;
    int n2;
{
    int i;
    int unused[2];
    int w, h;

    w = a->w;
    h = a->h;
    bmp_clear(a);
    bmp_clear(b);
    for (i = 0; i < n1; i++)
        bmp_set_pixel(a, abs(func_8005A930() % (w - 2)) + 1,
                      abs(func_8005A930() % (h - 2)) + 1, 1);
    for (i = 0; i < n2; i++)
        bmp_set_pixel(a, abs(func_8005A930() % (w * 6 / 8)) + w / 8,
                      abs(func_8005A930() % (h * 6 / 8)) + h / 8, 1);
    bmp_copy(a, b);
    bmp_invert(b);
    bmp_flood_fill(a, 0, 0, 1);
    bmp_and(a, b, a);
    bmp_median_filter(a);
}

void bg_random_color(c)
    struct Color *c;
{
    unsigned char *src;

    src = bg_palette[func_8005A930() % 6];
    c->r = src[0];
    c->g = src[1];
    c->b = src[2];
}
