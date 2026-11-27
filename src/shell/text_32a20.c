/*
 * shell: background effect drawn behind a menu: a coloured quad tiled into 2x2 Gouraud
 * polygons with random corner colours (func_8004AA20, func_8004B168), and a cellular
 * automaton ("life") field seeded with random cells (func_8004ACFC).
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

extern unsigned char D_800783D0[6][4];  /* palette */

extern void func_8004A040();
extern void func_8004A070();
extern void func_8004A0A8();
extern void func_8004A0E4();
extern void func_8004A220();
extern void func_8004A754();
extern void func_8004B430();
extern void func_8004F398();
extern void func_80051A6C();
extern int func_8005A930();     /* rand */
extern void func_8004B168();

/* NON_MATCHING: frame now matches (360); remaining: ox/2 in $v0 instead of $v1 and the order the colour
 * loads are interleaved with the vertex stores */
void func_8004AA20(r)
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
            func_8004B168(&c[i][j]);
    for (i = 0; i < 2; i++) {
        for (j = 0; j < 2; j++) {
            func_80051A6C(&p[i][j]);
            setXY4(&p[i][j], j * w / 2 + r->x, i * h / 2 + r->y, j * w / 2 + r->x + w / 2, i * h / 2 + r->y, j * w / 2 + r->x, i * h / 2 + r->y + h / 2, j * w / 2 + r->x + w / 2, i * h / 2 + r->y + h / 2); setRGB3(&p[i][j], c[i][j], c[i][j + 1], c[i + 1][j]) setRGB1(&p[i][j], c[i + 1][j + 1]);
            func_8004F398(&p[i][j]);
        }
    }
}

void func_8004ACFC(a, b, n1, n2)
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
    func_8004A040(a);
    func_8004A040(b);
    for (i = 0; i < n1; i++)
        func_8004A220(a, abs(func_8005A930() % (w - 2)) + 1,
                      abs(func_8005A930() % (h - 2)) + 1, 1);
    for (i = 0; i < n2; i++)
        func_8004A220(a, abs(func_8005A930() % (w * 6 / 8)) + w / 8,
                      abs(func_8005A930() % (h * 6 / 8)) + h / 8, 1);
    func_8004A0A8(a, b);
    func_8004A070(b);
    func_8004A754(a, 0, 0, 1);
    func_8004A0E4(a, b, a);
    func_8004B430(a);
}

void func_8004B168(c)
    struct Color *c;
{
    unsigned char *src;

    src = D_800783D0[func_8005A930() % 6];
    c->r = src[0];
    c->g = src[1];
    c->b = src[2];
}
