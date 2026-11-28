/*
 * shell (European shells): the menu background's line grid, in place of SCPH-5501's ring
 * (shell/ring.c). A grid is two sets of LINE_F2 primitives in the display buffer: horizontal
 * lines every `step` pixels down to `h`, vertical ones across to `w`, `n` times over with the
 * start moved on by one pixel each time (a soft, thick grid).
 */
#include "common.h"

typedef struct {            /* libgpu LINE_F2 */
    unsigned long tag;
    unsigned char r0, g0, b0, code;
    short x0, y0;
    short x1, y1;
} LINE_F2;

typedef struct {
    LINE_F2 hline[64];
    LINE_F2 vline[64];
    short x, y;
    short w, h;             /* extent of the vertical / horizontal lines */
    short n, step;
    unsigned char r, g, b;
} GRID;

extern void SetLineF2(), AddPrim();
extern void grid_make_hline(), grid_make_vline();

void grid_add_to_ot(g, ot)
    GRID *g;
    unsigned long *ot;
{
    LINE_F2 *h, *v;
    int i, j;

    h = g->hline;
    v = g->vline;
    for (i = 0; i < g->n; i++) {
        for (j = i; j < g->h; j += g->step)
            AddPrim(ot, h++);
        for (j = i; j < g->w; j += g->step)
            AddPrim(ot, v++);
    }
}

/* NON_MATCHING: frame and stack slots match; the ROM copies step to $s4 before the $s2/$s3 saves
 * and loads the stack arguments before saving $ra (prologue scheduling), 18 words */
void grid_init(g, step, n, x, y, w, h, col)
    GRID *g;
    int step, n, x, y, w, h;
    unsigned char *col;
{
    int i, j;
    LINE_F2 *hl, *vl;

    g->step = step;
    g->x = x;
    g->y = y;
    g->n = n;
    g->w = w - step - x;
    g->h = h;
    g->r = col[0];
    g->g = col[1];
    g->b = col[2];
    hl = g->hline;
    vl = g->vline;
    for (i = 0; i < n; i++) {
        for (j = i; j < h; j += step)
            grid_make_hline(hl++, j, x, y, w, h, col);
        for (j = i; j < w - step - x; j += step)
            grid_make_vline(vl++, j, x, y, w, h, col);
    }
}

void grid_make_hline(p, j, x, y, w, h, col)
    LINE_F2 *p;
    int j, x, y, w, h;
    unsigned char *col;
{
    SetLineF2(p);
    p->r0 = col[0], p->g0 = col[1], p->b0 = col[2];
    p->x0 = 0, p->y0 = y + j, p->x1 = w, p->y1 = y + j;
}

void grid_make_vline(p, j, x, y, w, h, col)
    LINE_F2 *p;
    int j, x, y, w, h;
    unsigned char *col;
{
    SetLineF2(p);
    p->r0 = col[0], p->g0 = col[1], p->b0 = col[2];
    p->x0 = x + j, p->y0 = 0, p->x1 = x + j, p->y1 = h;
}
