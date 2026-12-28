/*
 * shell: double-buffered display list handling. gfx_flip_display_buffer flips between two 0x1420-byte
 * display-list buffers, resets them and re-queues the sprites; gfx_submit_buffer passes a 0x70-byte
 * sprite structure by value to gfx_queue_frame.
 */
#include "common.h"

typedef struct {
    int w[0x1C];
} SPRITE;

extern volatile int disp_buffer_index;
extern int menu_pending_screen;
extern int menu_btn_a_count;
extern char menu_btn_b_sprites[];
extern SPRITE menu_btn_a_sprites[][0x40];
extern void ClearOTagR(), AddPrim(), ring_add_to_ot(), spr_add_to_ot_by_depth();
#if defined(SHELL_EU) || defined(SHELL_PSONE)
extern void grid_add_to_ot();
#define BUF_SIZE 0x20F0         /* (two gouraud quads and two line grids, no ring) */
#elif defined(SHELL_V1X)
#define BUF_SIZE 0x96A8         /* (a grid of quads and 64 lines before the ring) */
extern void DrawSync(), VSync(), PutDrawEnv(), PutDispEnv(), DrawOTag();
#else
#define BUF_SIZE 0x1420
#endif
extern void gfx_wait_frame_queue(), gfx_queue_frame();
#ifdef SHELL_V4X
extern int menu_current_screen;
#endif
#ifdef SHELL_V41ON
extern int shell_is_pal;
extern void dbuf_flip(), dbuf_add_prim(), dbuf_submit();
#endif
#ifdef SHELL_JP
extern SPRITE menu_btn_c_sprites[];
extern void menu_draw_pointer_sprite();
#endif

#ifdef SHELL_JP10
/*
 * v1.0: this object also holds the background grid's drawing code (menuinit.c sets it up); of it
 * only menu_init_cube_prims is called, the rest (a height map scroll, a debugging line list and
 * a lit cube of flat or textured quads) is unused.
 */
typedef struct {
    short vx, vy;
} DVECTOR;

typedef struct {                /* libgpu POLY_F4 */
    unsigned long tag;
    unsigned char r0, g0, b0, code;
    short x0, y0, x1, y1, x2, y2, x3, y3;
} POLY_F4;

typedef struct {                /* libgpu POLY_FT4 */
    unsigned long tag;
    unsigned char r0, g0, b0, code;
    short x0, y0;
    unsigned char u0, v0;
    unsigned short clut;
    short x1, y1;
    unsigned char u1, v1;
    unsigned short tpage;
    short x2, y2;
    unsigned char u2, v2;
    unsigned short pad1;
    short x3, y3;
    unsigned char u3, v3;
    unsigned short pad2;
} POLY_FT4;

typedef struct {                /* libgpu LINE_F2 */
    unsigned long tag;
    unsigned char r0, g0, b0, code;
    short x0, y0, x1, y1;
} LINE_F2;

typedef struct {                /* libgte */
    short m[3][3];
    long t[3];
} MATRIX;

typedef struct {
    long vx, vy, vz, pad;
} VECTOR;

typedef struct {
    short vx, vy, vz, pad;
} SVECTOR;

typedef struct {
    unsigned char r, g, b, cd;
} CVECTOR;

typedef struct {                /* a cube: main.c sets up its corners and face normals */
    SVECTOR verts[8];
    SVECTOR normals[6];
    SVECTOR f70[14];
    CVECTOR colors[6];          /* its faces' colours */
    char fF8[0xC];
} CUBE;

typedef struct {                /* a background animation (anim.c) */
    int active, loop, count, step, timer;
} ANIM;

typedef struct {
    int count;
    SPRITE spr[2][0x80];
} SPRLIST;

/* the menu's work area: the lit background grid's state, then the B buttons' sprites */
typedef struct {
    MATRIX unused0;             /* 0x000 */
    MATRIX rot;                 /* 0x020: the grid's rotation and translation */
    MATRIX world;               /* 0x040 */
    MATRIX light;               /* 0x060: the light directions */
    MATRIX color;               /* 0x080: the light colours */
    long wave_x[15][15];        /* 0x0A0: per grid point, the wave's amplitude */
    long wave_y[15][15];        /* 0x424 */
    VECTOR scale;               /* 0x7A8 */
    long ofs_x, ofs_y;          /* 0x7B8 */
    SVECTOR pos;                /* 0x7C0 */
    SVECTOR f7C8;               /* 0x7C8 */
    SVECTOR f7D0;               /* 0x7D0 */
    int cube_angle_x;           /* 0x7D8 */
    int cube_angle_y;           /* 0x7DC */
    CUBE cube;                  /* 0x7E0 */
    SVECTOR angle;              /* 0x8E4: the grid's rotation angles */
    VECTOR trans;               /* 0x8EC: and its position */
    int f8FC;                   /* 0x8FC */
    int lit;                    /* 0x900: 1: depth-cue the cell colours */
    int fog_far;                /* 0x904 */
    int f908;                   /* 0x908 */
    int f90C;                   /* 0x90C */
    int f910;                   /* 0x910 */
    int f914;                   /* 0x914 */
    int f918;                   /* 0x918 */
    int f91C;                   /* 0x91C */
    int bg_mode;                /* 0x920 */
    int f924;                   /* 0x924 */
    int f928;                   /* 0x928 */
    int bg_phase;               /* 0x92C */
    int f930;                   /* 0x930 */
    int f934;                   /* 0x934 */
    int f938;                   /* 0x938 */
    CVECTOR grid_color[15][15]; /* 0x93C */
    ANIM anim;                  /* 0xCC0 */
    SPRLIST btn_b;              /* 0xCD4 */
    int btn_a_count;            /* 0x7CD8: menu_btn_a_count (the other files' name) */
    SPRITE btn_a[2][0x40];      /* 0x7CDC: menu_btn_a_sprites */
} MENUWORK;

typedef struct {
    char env[0x5C];             /* DRAWENV */
    char disp[0x14];            /* DISPENV */
    unsigned long ot[0x400];
    char bg[0x10];              /* 0x1070: BLK_FILL */
    POLY_F4 cell[15][15][6];    /* 0x1080 */
    char ring[0x398];           /* 0x8F10 */
    LINE_F2 line[64];           /* 0x92A8 */
} DBUF;

extern MENUWORK menu_work;
extern short menu_height[15][15];
static int menu_line_count;    /* (menu_add_line's) */
extern long RotTransPers4(), NormalClip();
extern void DpqColor();
void menu_set_cube_colors();

/* give the grid's cells their colours, in both buffers */
void menu_init_cube_prims(buf, cube)
    char *buf;
    CUBE *cube;
{
    int i, j, n;
    DBUF *b;

    for (n = 0, b = (DBUF *)buf; n < 2; n++, b = (DBUF *)((char *)b + BUF_SIZE)) {
        for (i = 0; i < 15; i++) {
            for (j = 0; j < 15; j++) {
                menu_set_cube_colors(cube, b->cell[i][j]);
                b->cell[i][j][0].r0 = menu_work.grid_color[i][j].r;
                b->cell[i][j][0].g0 = menu_work.grid_color[i][j].g;
                b->cell[i][j][0].b0 = menu_work.grid_color[i][j].b;
            }
        }
    }
}
#endif

#ifdef SHELL_JP10
/* v1.0: STAND-IN. The ROM keeps the sprite table's address and 0x3FE out of registers in the loop
 * below (lui/addu/lw at each use) where this source alone hoists them into $s1-$s3. uopt charges
 * a first use of a saved register movcost * (number of basic blocks) / 4 and hoists only if the
 * loop saves more: so the original function had more basic blocks than its code shows, i.e.
 * statements that compiled to nothing. A debugging print macro switched off, used a dozen times
 * (a dump of registers or of the buffer's words, say), is the likeliest such thing and gives the
 * ROM's code exactly; any count from 12 to at least 24 does, before or after the loop, and v1.1's
 * copy has a dead 12-word local array here instead. What was printed is not known: the macro's
 * arguments below are empty on purpose, and DBUF_DEBUG_PRINT itself is this project's invention
 * (like CDP_DEBUG_PRINT in the v1.0 CD player). The macro must drop its arguments: with
 * `if (0) printf args` the format strings stay in .data, and the ROM has no such strings. Also 0/0, less plausibly: 23 `if (0) ;`,
 * 8 `if (1) ; else ;`, or uopt's -Wo,-zmovc:3 (which changes 371 other functions).
 * Not the cause: loop form, i's type or scope, register, the comparison's form, volatile or
 * static tables, position in the file, -g/-O flags. */
#define DBUF_DEBUG_PRINT(args)  do { if (0) ; } while (0)
#endif
void gfx_flip_display_buffer(cur, pbuf, arg2)
    char *cur;
    char **pbuf;
{
#ifdef SHELL_JP11
    int unused[12];             /* (dead locals: the v1.1 frame is 0x30 bytes bigger) */
    int unused2;
#endif
    int i;

#if defined(SHELL_PSONE)
    dbuf_flip(cur, pbuf);
    disp_buffer_index = 0;
    AddPrim(*pbuf + 0x106C, *pbuf + 0x1088);     /* (the European background) */
    AddPrim(*pbuf + 0x106C, *pbuf + 0x10AC);
    grid_add_to_ot(*pbuf + 0x10D0, *pbuf + 0x1068);
    grid_add_to_ot(*pbuf + 0x18E0, *pbuf + 0x1064);
#elif defined(SHELL_V41ON)
    dbuf_flip(cur, pbuf);
    disp_buffer_index = 0;
    if (shell_is_pal == 0) {
        ring_add_to_ot(*pbuf + 0x1088, *pbuf + 0x1064);
        dbuf_add_prim(*pbuf, 3);
    } else {
        ring_add_to_ot(*pbuf + 0x1088, *pbuf + 0x1064);
        dbuf_add_prim(*pbuf, 3);
    }
#else
    if (cur == *pbuf) {
        *pbuf = cur + BUF_SIZE;
        disp_buffer_index = 0;
    } else {
        *pbuf = cur;
        disp_buffer_index = 0;
    }
    ClearOTagR(*pbuf + 0x70, 0x400);
#ifdef SHELL_EU
    AddPrim(*pbuf + 0x106C, *pbuf + 0x1088);
    AddPrim(*pbuf + 0x106C, *pbuf + 0x10AC);
    grid_add_to_ot(*pbuf + 0x10D0, *pbuf + 0x1068);
    grid_add_to_ot(*pbuf + 0x18E0, *pbuf + 0x1064);
#elif defined(SHELL_V1X)
    AddPrim(*pbuf + 0x106C, *pbuf + 0x1070);
    ring_add_to_ot(*pbuf + 0x8F10, *pbuf + 0x1064);
#elif defined(SHELL_V40)
    ring_add_to_ot(*pbuf + 0x1088, *pbuf + 0x1064);
    AddPrim(*pbuf + 0x1064, *pbuf + 0x1070);
#else
    AddPrim(*pbuf + 0x106C, *pbuf + 0x1070);
    ring_add_to_ot(*pbuf + 0x1088, *pbuf + 0x1064);
#endif
#endif
#ifdef SHELL_JP10
    DBUF_DEBUG_PRINT((""));     /* (stand-in: see above) */
    DBUF_DEBUG_PRINT((""));     /* (stand-in: see above) */
    DBUF_DEBUG_PRINT((""));     /* (stand-in: see above) */
    DBUF_DEBUG_PRINT((""));     /* (stand-in: see above) */
    DBUF_DEBUG_PRINT((""));     /* (stand-in: see above) */
    DBUF_DEBUG_PRINT((""));     /* (stand-in: see above) */
    DBUF_DEBUG_PRINT((""));     /* (stand-in: see above) */
    DBUF_DEBUG_PRINT((""));     /* (stand-in: see above) */
    DBUF_DEBUG_PRINT((""));     /* (stand-in: see above) */
    DBUF_DEBUG_PRINT((""));     /* (stand-in: see above) */
    DBUF_DEBUG_PRINT((""));     /* (stand-in: see above) */
    DBUF_DEBUG_PRINT((""));     /* (stand-in: see above) */
    if (menu_pending_screen == -1) {
        for (i = 0; i < menu_work.btn_a_count; i++) {
            if (menu_work.btn_a[disp_buffer_index][i].w[0x1B] != 0x3FE) {
                spr_add_to_ot_by_depth(*pbuf, &menu_work.btn_a[disp_buffer_index][i]);
            }
        }
        /* (no mouse pointer: the menu cursor is drawn here) */
        menu_draw_pointer_sprite(*pbuf, &menu_btn_c_sprites[disp_buffer_index]);
    }
#else
    if (menu_pending_screen == -1) {
        for (i = 0; i < menu_btn_a_count; i++) {
            if (((SPRITE (*)[0x40])menu_btn_b_sprites)[disp_buffer_index][i].w[0x1C1D] != 0x3FE) {
                spr_add_to_ot_by_depth(*pbuf, &menu_btn_a_sprites[disp_buffer_index][i]);
            }
        }
#ifdef SHELL_JP
        /* (no mouse pointer: the menu cursor is drawn here) */
        menu_draw_pointer_sprite(*pbuf, &menu_btn_c_sprites[disp_buffer_index]);
#endif
    }
#endif
}

/* the 0x70-byte block is two by-value arguments: a word-aligned 0x5C-byte part (aligned
 * lw/sw copy) and a char-only 0x14-byte part (lwl/lwr copy) */
typedef struct { long w[0x5C / 4]; } SPRPART_A;
typedef struct { char c[0x14]; } SPRPART_B;
typedef struct { SPRPART_A a; SPRPART_B b; } SPRPARTS;

void gfx_submit_buffer(sp)
    char *sp;
{
#if defined(SHELL_V1X)
    /* (v1.x: no frame queue, the buffer is drawn here) */
    DrawSync(0);
    VSync(0);
    PutDrawEnv(sp);
    PutDispEnv(sp + 0x5C);
    DrawOTag(sp + 0x106C);
#elif defined(SHELL_V41ON)
    int mode;

    if (menu_current_screen == 1 || menu_current_screen == -1) {
        mode = 0;
    } else {
        mode = 2;
    }
    gfx_wait_frame_queue(1);
    dbuf_submit(sp, mode);
#elif defined(SHELL_V40)
    int mode;

    gfx_wait_frame_queue(1);
    /* (the menus and the card manager: a plain frame; the CD player's screens: mode 2) */
    if (menu_current_screen == 1 || menu_current_screen == -1) {
        mode = 0;
    } else {
        mode = 2;
    }
    gfx_queue_frame(sp + 0x106C, ((SPRPARTS *)sp)->a, ((SPRPARTS *)sp)->b, mode);
#else
    gfx_wait_frame_queue(1);
    gfx_queue_frame(sp + 0x106C, ((SPRPARTS *)sp)->a, ((SPRPARTS *)sp)->b);
#endif
}

#ifdef SHELL_JP10
/* (unused) scroll the height map one row down and one entry left, the new height last */
void menu_scroll_height(h)
    unsigned short h;
{
    int i, j;

    for (i = 1; i < 15; i++) {
        for (j = 0; j < 15; j++) {
            menu_height[15 - i][j] = menu_height[15 - i - 1][j];
        }
    }
    for (j = 1; j < 15; j++) {
        menu_height[0][j - 1] = menu_height[0][j];
    }
    menu_height[0][14] = h;
}

/* (unused) draw a line from p0 to p1 */
void menu_add_line(p0, p1, buf)
    DVECTOR *p0, *p1;
    DBUF *buf;
{
    buf->line[menu_line_count].x0 = p0->vx, buf->line[menu_line_count].y0 = p0->vy, buf->line[menu_line_count].x1 = p1->vx, buf->line[menu_line_count].y1 = p1->vy;
    AddPrim(&buf->ot[0x3F6], &buf->line[menu_line_count++]);
}

/* (unused) transform the cube into six flat quads (only three of them are set), light them and
   test which faces are seen */
void menu_transform_cube_f4(cube, f, clip, z, col1)
    CUBE *cube;
    POLY_F4 *f;
    long *clip, *z;
    CVECTOR *col1;
{
    long p, flag;

    *z = RotTransPers4(&cube->verts[0], &cube->verts[1], &cube->verts[2], &cube->verts[3],
                       &f[0].x0, &f[0].x1, &f[0].x3, &f[0].x2, &p, &flag);
    RotTransPers4(&cube->verts[4], &cube->verts[7], &cube->verts[6], &cube->verts[5],
                  &f[5].x0, &f[5].x1, &f[5].x3, &f[5].x2, &p, &flag);
    if (menu_work.lit == 1) {
        DpqColor(&cube->colors[0], p, &f[0].r0);
        DpqColor(col1, p, &f[1].r0);
        DpqColor(&cube->colors[2], p, &f[2].r0);
        DpqColor(&cube->colors[3], p, &f[3].r0);
        DpqColor(&cube->colors[4], p, &f[4].r0);
        DpqColor(&cube->colors[5], p, &f[5].r0);
    } else {
        *(long *)&f[0].r0 = *(long *)&cube->colors[0];
        *(long *)&f[1].r0 = *(long *)col1;
        *(long *)&f[2].r0 = *(long *)&cube->colors[2];
        *(long *)&f[3].r0 = *(long *)&cube->colors[3];
        *(long *)&f[4].r0 = *(long *)&cube->colors[4];
        *(long *)&f[5].r0 = *(long *)&cube->colors[5];
    }
    clip[0] = NormalClip(*(long *)&f[0].x0, *(long *)&f[0].x1, *(long *)&f[0].x3);
    clip[1] = NormalClip(*(long *)&f[5].x0, *(long *)&f[0].x0, *(long *)&f[0].x2);
    clip[2] = NormalClip(*(long *)&f[0].x2, *(long *)&f[0].x3, *(long *)&f[5].x3);
}

#define copyXY(d, s)    (*(long *)&(d) = *(long *)&(s))

/* (unused) add the cube's visible faces to ot[z] */
void menu_add_cube_f4(f, clip, ot, z)
    POLY_F4 *f;
    long *clip;
    unsigned long *ot;
    int z;
{
    if (clip[0] > 0) {
        AddPrim(&ot[z], &f[0]);
    } else {
        AddPrim(&ot[z], &f[5]);
    }
    if (clip[1] > 0) {
        copyXY(f[1].x0, f[0].x0);
        copyXY(f[1].x1, f[0].x2);
        copyXY(f[1].x2, f[5].x0);
        copyXY(f[1].x3, f[5].x1);
        AddPrim(&ot[z], &f[1]);
    } else {
        copyXY(f[3].x0, f[0].x3);
        copyXY(f[3].x1, f[0].x1);
        copyXY(f[3].x2, f[5].x3);
        copyXY(f[3].x3, f[5].x2);
        AddPrim(&ot[z], &f[3]);
    }
    if (clip[2] > 0) {
        copyXY(f[2].x0, f[0].x2);
        copyXY(f[2].x1, f[0].x3);
        copyXY(f[2].x2, f[5].x1);
        copyXY(f[2].x3, f[5].x3);
        AddPrim(&ot[z], &f[2]);
    } else {
        copyXY(f[4].x0, f[0].x1);
        copyXY(f[4].x1, f[0].x0);
        copyXY(f[4].x2, f[5].x2);
        copyXY(f[4].x3, f[5].x0);
        AddPrim(&ot[z], &f[4]);
    }
}

/* (unused) the same for six textured quads, unlit */
void menu_transform_cube_ft4(cube, f, clip, z)
    CUBE *cube;
    POLY_FT4 *f;
    long *clip, *z;
{
    long p, flag;

    *z = RotTransPers4(&cube->verts[0], &cube->verts[1], &cube->verts[2], &cube->verts[3],
                       &f[0].x0, &f[0].x1, &f[0].x3, &f[0].x2, &p, &flag);
    RotTransPers4(&cube->verts[4], &cube->verts[7], &cube->verts[6], &cube->verts[5],
                  &f[5].x0, &f[5].x1, &f[5].x3, &f[5].x2, &p, &flag);
    clip[0] = NormalClip(*(long *)&f[0].x0, *(long *)&f[0].x1, *(long *)&f[0].x3);
    clip[1] = NormalClip(*(long *)&f[5].x0, *(long *)&f[0].x0, *(long *)&f[0].x2);
    clip[2] = NormalClip(*(long *)&f[0].x2, *(long *)&f[0].x3, *(long *)&f[5].x3);
}

/* (unused) */
void menu_add_cube_ft4(f, clip, ot, z)
    POLY_FT4 *f;
    long *clip;
    unsigned long *ot;
    int z;
{
    if (clip[0] > 0) {
        AddPrim(&ot[z], &f[0]);
    } else {
        AddPrim(&ot[z], &f[5]);
    }
    if (clip[1] > 0) {
        copyXY(f[1].x0, f[0].x0);
        copyXY(f[1].x1, f[0].x2);
        copyXY(f[1].x2, f[5].x0);
        copyXY(f[1].x3, f[5].x1);
        AddPrim(&ot[z], &f[1]);
    } else {
        copyXY(f[3].x0, f[0].x3);
        copyXY(f[3].x1, f[0].x1);
        copyXY(f[3].x2, f[5].x3);
        copyXY(f[3].x3, f[5].x2);
        AddPrim(&ot[z], &f[3]);
    }
    if (clip[2] > 0) {
        copyXY(f[2].x0, f[0].x2);
        copyXY(f[2].x1, f[0].x3);
        copyXY(f[2].x2, f[5].x1);
        copyXY(f[2].x3, f[5].x3);
        AddPrim(&ot[z], &f[2]);
    } else {
        copyXY(f[4].x0, f[0].x1);
        copyXY(f[4].x1, f[0].x0);
        copyXY(f[4].x2, f[5].x2);
        copyXY(f[4].x3, f[5].x0);
        AddPrim(&ot[z], &f[4]);
    }
}

/* the six quads of a cell (or of the cube) take the cube's face colours */
void menu_set_cube_colors(cube, f)
    CUBE *cube;
    POLY_F4 *f;
{
    int i;

    for (i = 0; i < 6; i++) {
        f[i].r0 = cube->colors[i].r;
        f[i].g0 = cube->colors[i].g;
        f[i].b0 = cube->colors[i].b;
    }
}

/* (unused) texture coordinates of the six textured quads from a table of points */
void menu_set_cube_uv(t, f)
    SVECTOR *t;
    POLY_FT4 *f;
{
    int i;

    for (i = 0; i < 6; i++) {
        f[i].u0 = t[15].vx;
        f[i].v0 = t[15].vy;
        f[i].u1 = t[24].vx;
        f[i].v1 = t[24].vy;
        f[i].u2 = t[16].vx;
        f[i].v2 = t[16].vy;
        f[i].u3 = t[25].vx;
        f[i].v3 = t[25].vy;
    }
}

/* (unused) texture the six quads with the 16x16 tile at (u, v) */
void menu_set_cube_tile(f, v, u)
    POLY_FT4 *f;
    int v, u;
{
    int i;

    for (i = 0; i < 6; i++) {
        f[i].u0 = u * 16;
        f[i].v0 = v * 16;
        f[i].u1 = u * 16 + 16;
        f[i].v1 = v * 16;
        f[i].u2 = u * 16;
        f[i].v2 = v * 16 + 16;
        f[i].u3 = u * 16 + 16;
        f[i].v3 = v * 16 + 16;
    }
}
#endif
