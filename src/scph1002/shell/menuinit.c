/*
 * shell (European shells): the menu's display set-up, an object of its own here (SCPH-5501 has
 * these in shell/menu.c). menu_init_display_buffers builds the two display buffers (0x20F0 bytes
 * each) and renders the menu's flat and bevelled texture images; menu_init_bg_polygon gives a
 * buffer its background: two gouraud quads (grey to light grey, light grey to blue-grey) and two
 * line grids (src/scph1002/shell/grid.c) in place of SCPH-5501's ring.
 */
#include "common.h"

char menu_grid_color_dark[4] = { 0x10, 0x10, 0x10, 0x00 };     /* r, g, b, (code) */
char menu_grid_color_light[12] = { 0xC8, 0xC8, 0xC8, 0x00 };
extern int shell_is_pal;

extern void SetBackColor(), SetFarColor(), SetGeomOffset(), SetGeomScreen();
extern void gfx_set_hires_flag(), gfx_make_solid_image(), gfx_make_bevel_image();
extern void PutDrawEnv(), PutDispEnv(), SetDefDispEnv(), SetDefDrawEnv();
extern void SetPolyG4(), grid_init();
extern void menu_init_bg_polygon();

#define BUF_SIZE 0x20F0         /* one display buffer */

void menu_init_display_buffers(buf)
    char *buf;
{
    int unused;                 /* (dead: puts col at the ROM's slot) */
    char col[3];
    char col2[3];

    SetGeomOffset(0x140, 0xF0);
    SetGeomScreen(0x200);
    SetBackColor(0, 0, 0);
    SetFarColor(0x80, 0x80, 0xFF);
    gfx_set_hires_flag(1);
    SetDefDispEnv(buf, 0, 0, 0x280, 0x1E0);
    SetDefDispEnv(buf + BUF_SIZE, 0, 0, 0x280, 0x1E0);
    SetDefDrawEnv(buf + 0x5C, 0, 2, 0x280, 0x1DE);
    SetDefDrawEnv(buf + BUF_SIZE + 0x5C, 0, 2, 0x280, 0x1DE);
    if (shell_is_pal != 0) {
        *(short *)(buf + BUF_SIZE + 0x68) = 0;
        *(short *)(buf + 0x68) = 0;
        *(short *)(buf + BUF_SIZE + 0x64) = 3;
        *(short *)(buf + 0x64) = 3;
        *(short *)(buf + BUF_SIZE + 0x66) = 0x1B;
        *(short *)(buf + 0x66) = 0x1B;
        *(char *)(buf + BUF_SIZE + 0x6E) = 1;
        *(char *)(buf + 0x6E) = 1;
    }
    *(char *)(buf + BUF_SIZE + 0x17) = 1;
    *(short *)(buf + BUF_SIZE + 0x6A) = 0xEF;
    *(short *)(buf + 0x6A) = 0xEF;
    *(char *)(buf + 0x17) = 1;
    PutDrawEnv(buf);
    PutDrawEnv(buf + BUF_SIZE);
    PutDispEnv(buf + 0x5C);
    PutDispEnv(buf + BUF_SIZE + 0x5C);
    col[0] = 0x30; col[1] = 0x30; col[2] = 0x30;
    gfx_make_solid_image(0x801A8800, 8, 8, col);
    col[0] = 0xAE;
    col[1] = 0xAE;
    col[2] = 0xAE;
    col2[0] = 0x56;
    col2[1] = 0x56;
    col2[2] = 0x56;
    gfx_make_bevel_image(0x801A8900, 0x60, 0x14, col, col2, 0xC8, 0x10);
    col[0] = 0x3B; col[1] = 0x1E; col[2] = 0x8D;
    gfx_make_solid_image(0x801A9900, 8, 8, col);
    col[0] = 0x23; col[1] = 0x92; col[2] = 0x81;
    gfx_make_solid_image(0x801A9A00, 8, 8, col);
    col[0] = 0x35; col[1] = 0x3D; col[2] = 0xB4;
    gfx_make_solid_image(0x801A9B00, 8, 8, col);
    col[0] = 0xC8; col[1] = 0; col[2] = 0;
    gfx_make_solid_image(0x801A9C00, 8, 8, col);
    col[0] = 0xAE;
    col[1] = 0xAE;
    col[2] = 0xAE;
    col2[0] = 0x56;
    col2[1] = 0x56;
    col2[2] = 0x56;
    gfx_make_bevel_image(0x801A9D00, 0x30, 0x16, col, col2, 0xC8, 0x10);
    col[0] = 0x18; col[1] = 0x18; col[2] = 0x18;
    gfx_make_solid_image(0x801AA600, 8, 8, col);
    col[0] = 0xAE;
    col[1] = 0xAE;
    col[2] = 0xAE;
    col2[0] = 0x56;
    col2[1] = 0x56;
    col2[2] = 0x56;
    gfx_make_bevel_image(0x801AA700, 0x30, 0x16, col2, col, 0x10, 0xC8);
    col[0] = 0xAE;
    col[1] = 0xAE;
    col[2] = 0xAE;
    col2[0] = 0x56;
    col2[1] = 0x56;
    col2[2] = 0x56;
    gfx_make_bevel_image(0x801AB000, 0x90, 0x30, col, col2, 0xC8, 0x10);
    col[0] = 0xAE;
    col[1] = 0xAE;
    col[2] = 0xAE;
    col2[0] = 0x56;
    col2[1] = 0x56;
    col2[2] = 0x56;
    gfx_make_bevel_image(0x801AE800, 0x90, 0x30, col2, col, 0x10, 0xC8);
    col[0] = 0xAE;
    col[1] = 0xAE;
    col[2] = 0xAE;
    col2[0] = 0x56;
    col2[1] = 0x56;
    col2[2] = 0x56;
    gfx_make_bevel_image(0x801B2000, 0x60, 0x14, col2, col, 0x10, 0xC8);
    menu_init_bg_polygon(buf);
    menu_init_bg_polygon(buf + BUF_SIZE);
    *(char *)(buf + BUF_SIZE + 0x17) = 0;
    *(char *)(buf + 0x17) = 0;
    PutDrawEnv(buf);
    PutDrawEnv(buf + BUF_SIZE);
}

typedef struct {                /* libgpu POLY_G4 */
    unsigned long tag;
    unsigned char r0, g0, b0, code;
    short x0, y0;
    unsigned char r1, g1, b1, pad1;
    short x1, y1;
    unsigned char r2, g2, b2, pad2;
    short x2, y2;
    unsigned char r3, g3, b3, pad3;
    short x3, y3;
} POLY_G4;

typedef struct {
    char env[0x5C];             /* DRAWENV */
    char disp[0x14];            /* DISPENV */
    unsigned long ot[0x406];
    POLY_G4 bg[2];              /* 0x1088 */
    char grid[2][0x810];        /* 0x10D0 */
} DBUF;

#define setRGB0(p, r, g, b)     (p)->r0 = (r), (p)->g0 = (g), (p)->b0 = (b)
#define setRGB1(p, r, g, b)     (p)->r1 = (r), (p)->g1 = (g), (p)->b1 = (b)
#define setRGB2(p, r, g, b)     (p)->r2 = (r), (p)->g2 = (g), (p)->b2 = (b)
#define setRGB3(p, r, g, b)     (p)->r3 = (r), (p)->g3 = (g), (p)->b3 = (b)
#define setXY4(p, _x0, _y0, _x1, _y1, _x2, _y2, _x3, _y3) \
    (p)->x0 = (_x0), (p)->y0 = (_y0), (p)->x1 = (_x1), (p)->y1 = (_y1), \
    (p)->x2 = (_x2), (p)->y2 = (_y2), (p)->x3 = (_x3), (p)->y3 = (_y3)

void menu_init_bg_polygon(buf)
    DBUF *buf;
{
    SetPolyG4(&buf->bg[0]);
    setXY4(&buf->bg[0], 0, 0, 400, 0, 0, 480, 400, 480); setRGB0(&buf->bg[0], 0x5A, 0x5F, 0x5D); setRGB1(&buf->bg[0], 0xB4, 0xB4, 0xB4); setRGB2(&buf->bg[0], 0x5A, 0x5F, 0x5D); setRGB3(&buf->bg[0], 0xB4, 0xB4, 0xB4);
    SetPolyG4(&buf->bg[1]);
    setXY4(&buf->bg[1], 400, 0, 640, 0, 400, 480, 640, 480); setRGB0(&buf->bg[1], 0xB4, 0xB4, 0xB4); setRGB1(&buf->bg[1], 0x8C, 0x8F, 0x8E); setRGB2(&buf->bg[1], 0xB4, 0xB4, 0xB4); setRGB3(&buf->bg[1], 0x8C, 0x8F, 0x8E);
    grid_init(buf->grid[0], 0x30, 2, 0x38, -4, 640, 480, menu_grid_color_dark);
    grid_init(buf->grid[1], 0x30, 2, 0x3A, -2, 640, 480, menu_grid_color_light);
}
