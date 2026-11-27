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

/* NON_MATCHING: ROM frame is 24 bytes larger, stores the packed short coordinates through normalised (sll/sra) temporaries and uses different registers; logic identical */
void func_8004AA20(r)
    struct Rect *r;
{
    struct PolyG4 p[2][2];
    struct Color c[3][3];
    int w, h;
    int i, j;
    int ox, oy;

    w = r->w;
    h = r->h;
    for (i = 0; i < 3; i++)
        for (j = 0; j < 3; j++)
            func_8004B168(&c[i][j]);
    for (i = 0; i < 2; i++) {
        oy = i * h / 2;
        for (j = 0; j < 2; j++) {
            ox = j * w / 2;
            func_80051A6C(&p[i][j]);
            p[i][j].v[0].x = r->x + ox;
            p[i][j].v[0].y = r->y + oy;
            p[i][j].v[1].x = r->x + ox + w / 2;
            p[i][j].v[1].y = r->y + oy;
            p[i][j].v[2].x = r->x + ox;
            p[i][j].v[2].y = r->y + oy + h / 2;
            p[i][j].v[3].x = r->x + ox + w / 2;
            p[i][j].v[3].y = r->y + oy + h / 2;
            p[i][j].v[0].r = c[i][j].r;
            p[i][j].v[0].g = c[i][j].g;
            p[i][j].v[0].b = c[i][j].b;
            p[i][j].v[1].r = c[i][j + 1].r;
            p[i][j].v[1].g = c[i][j + 1].g;
            p[i][j].v[1].b = c[i][j + 1].b;
            p[i][j].v[2].r = c[i + 1][j].r;
            p[i][j].v[2].g = c[i + 1][j].g;
            p[i][j].v[2].b = c[i + 1][j].b;
            p[i][j].v[3].r = c[i + 1][j + 1].r;
            p[i][j].v[3].g = c[i + 1][j + 1].g;
            p[i][j].v[3].b = c[i + 1][j + 1].b;
            func_8004F398(&p[i][j]);
        }
    }
}

/* NON_MATCHING: 6 instructions, locals w/h sit 4 bytes higher in the frame than in the ROM */
void func_8004ACFC(a, b, n1, n2)
    struct Grid *a;
    struct Grid *b;
    int n1;
    int n2;
{
    int w, h;
    int unused[2];
    int i;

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
