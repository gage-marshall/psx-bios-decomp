/*
 * shell: simple vector shapes made of one Gouraud-shaded polygon: a triangle (type 13,
 * POLY_G3) or a diamond/quad (type 14, POLY_G4). A Shape keeps a master copy of the
 * primitive at +0x30 and a transformed working copy at +0x0C (scaled, then offset by its
 * position and the screen centre 320,240).
 */
#include "common.h"

struct Vtx {
    unsigned char r, g, b, pad;
    short x, y;
};

struct PolyG4 {
    unsigned int tag;
    struct Vtx v[4];
};

struct Shape {
    short type;                 /* 13: triangle, 14: quad */
    short x, y;
    short pad;
    int scale;                  /* 0x1000 = 1.0 */
    struct PolyG4 work;         /* 0x0C */
    struct PolyG4 master;       /* 0x30 */
};

extern void util_copy_bytes_b();
extern void SetPolyG3();
extern void SetPolyG4();
extern void shape_init_quad();
extern void shape_init_tri();
extern void shape_set_vertex_color();
extern void shape_set_vertex_pos();
extern void shape_update_work();
extern void shape_set_position();
extern void shape_tri_set_vertex_color();
extern void shape_quad_set_vertex_color();
extern void shape_tri_set_vertex_pos();
extern void shape_quad_set_vertex_pos();
extern void shape_tri_scale_vertices();
extern void shape_quad_scale_vertices();
extern void shape_tri_transform();
extern void shape_quad_transform();

void shape_init_diamond(s, w, h)
    struct Shape *s;
    short w;
    short h;
{
    w /= 2;
    h /= 2;
    shape_init_quad(s);
    shape_set_vertex_pos(s, 0, -w, 0);
    shape_set_vertex_pos(s, 1, 0, -h);
    shape_set_vertex_pos(s, 2, 0, h);
    shape_set_vertex_pos(s, 3, w, 0);
    shape_set_position(s, 0, 0);
}

void shape_init_triangle(s, w, h)
    struct Shape *s;
    short w;
    short h;
{
    w /= 2;
    h /= 2;
    shape_init_tri(s);
    shape_set_vertex_pos(s, 0, 0, -h);
    shape_set_vertex_pos(s, 1, -w, h);
    shape_set_vertex_pos(s, 2, w, h);
    shape_set_position(s, 0, 0);
}

void shape_init_quad(s)
    struct Shape *s;
{
    s->type = 14;
    SetPolyG4(&s->work);
    SetPolyG4(&s->master);
    s->x = 0;
    s->y = 0;
    s->scale = 0x1000;
}

void shape_init_tri(s)
    struct Shape *s;
{
    s->type = 13;
    SetPolyG3(&s->work);
    SetPolyG3(&s->master);
    s->x = 0;
    s->y = 0;
    s->scale = 0x1000;
}

void shape_set_vertex_color(s, i, r, g, b)
    struct Shape *s;
    short i, r, g, b;
{
    switch (s->type) {
    case 13:
        shape_tri_set_vertex_color(&s->master, i, r, g, b);
        break;
    case 14:
        shape_quad_set_vertex_color(&s->master, i, r, g, b);
        break;
    }
}

void shape_set_vertex_pos(s, i, x, y)
    struct Shape *s;
    short i, x, y;
{
    switch (s->type) {
    case 13:
        shape_tri_set_vertex_pos(&s->master, i, x, y);
        break;
    case 14:
        shape_quad_set_vertex_pos(&s->master, i, x, y);
        break;
    }
}

void shape_set_scale(s, scale)
    struct Shape *s;
    int scale;
{
    s->scale = scale;
    shape_update_work(s);
}

void shape_update_work(s)
    struct Shape *s;
{
    switch (s->type) {
    case 13:
        shape_tri_transform(s, &s->master, &s->work);
        break;
    case 14:
        shape_quad_transform(s, &s->master, &s->work);
        break;
    }
}

void shape_set_position(s, x, y)
    struct Shape *s;
    short x, y;
{
    s->x = x;
    s->y = y;
    shape_update_work(s);
}

void shape_move(s, dx, dy)
    struct Shape *s;
    short dx, dy;
{
    s->x += dx;
    s->y += dy;
    shape_update_work(s);
}

void shape_set_aux(s, pad)
    struct Shape *s;
    short pad;
{
    s->pad = pad;
}

/* set vertex colour (triangle) */
void shape_tri_set_vertex_color(p, i, r, g, b)
    struct PolyG4 *p;
    short i, r, g, b;
{
    switch (i) {
    case 0:
        p->v[0].r = r;
        p->v[0].g = g;
        p->v[0].b = b;
        break;
    case 1:
        p->v[1].r = r;
        p->v[1].g = g;
        p->v[1].b = b;
        break;
    case 2:
        p->v[2].r = r;
        p->v[2].g = g;
        p->v[2].b = b;
        break;
    }
}

/* set vertex colour (quad) */
void shape_quad_set_vertex_color(p, i, r, g, b)
    struct PolyG4 *p;
    short i, r, g, b;
{
    switch (i) {
    case 0:
        p->v[0].r = r;
        p->v[0].g = g;
        p->v[0].b = b;
        break;
    case 1:
        p->v[1].r = r;
        p->v[1].g = g;
        p->v[1].b = b;
        break;
    case 2:
        p->v[2].r = r;
        p->v[2].g = g;
        p->v[2].b = b;
        break;
    case 3:
        p->v[3].r = r;
        p->v[3].g = g;
        p->v[3].b = b;
        break;
    }
}

/* set vertex position (triangle) */
void shape_tri_set_vertex_pos(p, i, x, y)
    struct PolyG4 *p;
    short i, x, y;
{
    switch (i) {
    case 0:
        p->v[0].x = x;
        p->v[0].y = y;
        break;
    case 1:
        p->v[1].x = x;
        p->v[1].y = y;
        break;
    case 2:
        p->v[2].x = x;
        p->v[2].y = y;
        break;
    }
}

/* set vertex position (quad) */
void shape_quad_set_vertex_pos(p, i, x, y)
    struct PolyG4 *p;
    short i, x, y;
{
    switch (i) {
    case 0:
        p->v[0].x = x;
        p->v[0].y = y;
        break;
    case 1:
        p->v[1].x = x;
        p->v[1].y = y;
        break;
    case 2:
        p->v[2].x = x;
        p->v[2].y = y;
        break;
    case 3:
        p->v[3].x = x;
        p->v[3].y = y;
        break;
    }
}

void shape_tri_scale_vertices(p, s)
    struct PolyG4 *p;
    int s;
{
    p->v[0].x = p->v[0].x * s / 0x1000;
    p->v[0].y = p->v[0].y * s / 0x1000;
    p->v[1].x = p->v[1].x * s / 0x1000;
    p->v[1].y = p->v[1].y * s / 0x1000;
    p->v[2].x = p->v[2].x * s / 0x1000;
    p->v[2].y = p->v[2].y * s / 0x1000;
}

void shape_quad_scale_vertices(p, s)
    struct PolyG4 *p;
    int s;
{
    p->v[0].x = p->v[0].x * s / 0x1000;
    p->v[0].y = p->v[0].y * s / 0x1000;
    p->v[1].x = p->v[1].x * s / 0x1000;
    p->v[1].y = p->v[1].y * s / 0x1000;
    p->v[2].x = p->v[2].x * s / 0x1000;
    p->v[2].y = p->v[2].y * s / 0x1000;
    p->v[3].x = p->v[3].x * s / 0x1000;
    p->v[3].y = p->v[3].y * s / 0x1000;
}

#ifdef SHELL_V41ON
extern int shell_screen_height;     /* 480, or 512 on PAL */
#define SHAPE_CENTRE_Y  (shell_screen_height / 2)
#else
#define SHAPE_CENTRE_Y  0xF0
#endif
void shape_tri_transform(s, master, work)
    struct Shape *s;
    struct PolyG4 *master;
    struct PolyG4 *work;
{
    util_copy_bytes_b(work, master, 0x1C);
    shape_tri_scale_vertices(work, s->scale);
    work->v[0].x = work->v[0].x + s->x + 0x140;
    work->v[0].y = work->v[0].y + s->y + SHAPE_CENTRE_Y;
    work->v[1].x = work->v[1].x + s->x + 0x140;
    work->v[1].y = work->v[1].y + s->y + SHAPE_CENTRE_Y;
    work->v[2].x = work->v[2].x + s->x + 0x140;
    work->v[2].y = work->v[2].y + s->y + SHAPE_CENTRE_Y;
}

void shape_quad_transform(s, master, work)
    struct Shape *s;
    struct PolyG4 *master;
    struct PolyG4 *work;
{
    util_copy_bytes_b(work, master, 0x24);
    shape_quad_scale_vertices(work, s->scale);
    work->v[0].x = work->v[0].x + s->x + 0x140;
    work->v[0].y = work->v[0].y + s->y + SHAPE_CENTRE_Y;
    work->v[1].x = work->v[1].x + s->x + 0x140;
    work->v[1].y = work->v[1].y + s->y + SHAPE_CENTRE_Y;
    work->v[2].x = work->v[2].x + s->x + 0x140;
    work->v[2].y = work->v[2].y + s->y + SHAPE_CENTRE_Y;
    work->v[3].x = work->v[3].x + s->x + 0x140;
    work->v[3].y = work->v[3].y + s->y + SHAPE_CENTRE_Y;
}
