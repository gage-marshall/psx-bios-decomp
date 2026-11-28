/*
 * shell: the menu's display buffers. menu_init_display_buffers builds the two display buffers and
 * the menu sprites, menu_init_bg_polygon initialises the background polygon of one buffer. Its own
 * object after menu.c (SCPH-5501's boundary is invisible: menu.c's text ends on 16 bytes there).
 *
 * The European shells' version is a different one (first half of this file): 0x20F0-byte buffers,
 * the menu's flat and bevelled texture images, and as background two gouraud quads (grey to light
 * grey, light grey to blue-grey) and two line grids (src/scph1002/shell/grid.c) in place of the ring.
 */
#include "common.h"

#ifdef SHELL_V4X
#define MENU_IMAGES 0x801B0000  /* the menu images built at boot (v4.x: 64 KB higher) */
#else
#define MENU_IMAGES 0x801A0000  /* the menu images built at boot */
#endif

#if defined(SHELL_EU) || defined(SHELL_PSONE)
#ifdef SHELL_PSONE
unsigned char menu_grid_color_dark[4] = { 0x10, 0x10, 0x10, 0x00 };     /* r, g, b, (code) */
unsigned char menu_grid_color_light[12] = { 0xC8, 0xC8, 0xC8, 0x00 };
#else
char menu_grid_color_dark[4] = { 0x10, 0x10, 0x10, 0x00 };     /* r, g, b, (code) */
char menu_grid_color_light[12] = { 0xC8, 0xC8, 0xC8, 0x00 };
#endif
extern int shell_is_pal;

extern void SetBackColor(), SetFarColor(), SetGeomOffset(), SetGeomScreen();
extern void gfx_set_hires_flag(), gfx_make_solid_image(), gfx_make_bevel_image();
extern void PutDrawEnv(), PutDispEnv(), SetDefDrawEnv(), SetDefDispEnv();
extern void SetPolyG4(), grid_init(), SetDispMask();
extern void menu_init_bg_polygon();

#define BUF_SIZE 0x20F0         /* one display buffer */

#ifdef SHELL_PSONE
extern int shell_screen_height;
extern void dbuf_init_env();

/* the PS one shells: v4.1's environments (dbuf.c, sized by the screen height) with the European
   images, some in other colours and places, and six more solid images */
void menu_init_display_buffers(buf)
    char *buf;
{
    char col[3];
    char col2[3];

    SetGeomOffset(0x140, shell_screen_height / 2);
    SetGeomScreen(0x200);
    SetBackColor(0, 0, 0);
    SetFarColor(0x80, 0x80, 0xFF);
    dbuf_init_env(buf);
    col[0] = 8; col[1] = 8; col[2] = 8;
    gfx_make_solid_image(MENU_IMAGES + 0x8800, 8, 8, col);
    col[0] = 0xAE;
    col[1] = 0xAE;
    col[2] = 0xAE;
    col2[0] = 0x56;
    col2[1] = 0x56;
    col2[2] = 0x56;
    gfx_make_bevel_image(MENU_IMAGES + 0x8900, 0x60, 0x14, col, col2, 0xC8, 0x10);
    col[0] = 0x3B; col[1] = 0x1E; col[2] = 0x8D;
    gfx_make_solid_image(MENU_IMAGES + 0x9900, 8, 8, col);
    col[0] = 0x23; col[1] = 0x92; col[2] = 0x81;
    gfx_make_solid_image(MENU_IMAGES + 0x9A00, 8, 8, col);
    col[0] = 0x35; col[1] = 0x3D; col[2] = 0xB4;
    gfx_make_solid_image(MENU_IMAGES + 0x9B00, 8, 8, col);
    col[0] = 0x91; col[1] = 0; col[2] = 0;
    gfx_make_solid_image(MENU_IMAGES + 0x9C00, 8, 8, col);
    col[0] = 0xAE;
    col[1] = 0xAE;
    col[2] = 0xAE;
    col2[0] = 0x56;
    col2[1] = 0x56;
    col2[2] = 0x56;
    gfx_make_bevel_image(MENU_IMAGES + 0x9D00, 0x30, 0x16, col, col2, 0xC8, 0x10);
    col[0] = 0x3C; col[1] = 0x3C; col[2] = 0x3C;
    gfx_make_solid_image(MENU_IMAGES + 0xAF00, 8, 8, col);
    col[0] = 0xAE;
    col[1] = 0xAE;
    col[2] = 0xAE;
    col2[0] = 0x56;
    col2[1] = 0x56;
    col2[2] = 0x56;
    gfx_make_bevel_image(MENU_IMAGES + 0xB000, 0x30, 0x16, col2, col, 0x10, 0xC8);
    col[0] = 0xAE;
    col[1] = 0xAE;
    col[2] = 0xAE;
    col2[0] = 0x56;
    col2[1] = 0x56;
    col2[2] = 0x56;
    gfx_make_bevel_image(MENU_IMAGES + 0xC200, 0x90, 0x18, col, col2, 0xC8, 0x10);
    col[0] = 0xAE;
    col[1] = 0xAE;
    col[2] = 0xAE;
    col2[0] = 0x56;
    col2[1] = 0x56;
    col2[2] = 0x56;
    gfx_make_bevel_image(MENU_IMAGES + 0xFA00, 0x90, 0x30, col2, col, 0x10, 0xC8);
    col[0] = 0xAE;
    col[1] = 0xAE;
    col[2] = 0xAE;
    col2[0] = 0x56;
    col2[1] = 0x56;
    col2[2] = 0x56;
    gfx_make_bevel_image(MENU_IMAGES + 0x13200, 0x60, 0x14, col2, col, 0x10, 0xC8);
    col[0] = 0xC8; col[1] = 0xAF; col[2] = 0x23;
    gfx_make_solid_image(MENU_IMAGES + 0x14400, 8, 8, col);
    col[0] = 0x2A; col[1] = 0x2A; col[2] = 0x2A;
    gfx_make_solid_image(MENU_IMAGES + 0x14500, 8, 8, col);
    col[0] = 0xC8; col[1] = 0xAF; col[2] = 0x23;
    gfx_make_solid_image(MENU_IMAGES + 0x14600, 8, 8, col);
    col[0] = 0x23; col[1] = 0x92; col[2] = 0x81;
    gfx_make_solid_image(MENU_IMAGES + 0x14700, 8, 8, col);
    col[0] = 0xD2; col[1] = 0xB4; col[2] = 0x14;
    gfx_make_solid_image(MENU_IMAGES + 0x14800, 8, 8, col);
    col[0] = 0x91; col[1] = 0; col[2] = 0;
    gfx_make_solid_image(MENU_IMAGES + 0x14900, 8, 8, col);
    menu_init_bg_polygon(buf);
    menu_init_bg_polygon(buf + BUF_SIZE);
}
#else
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
    SetDefDrawEnv(buf, 0, 0, 0x280, 0x1E0);
    SetDefDrawEnv(buf + BUF_SIZE, 0, 0, 0x280, 0x1E0);
    SetDefDispEnv(buf + 0x5C, 0, 2, 0x280, 0x1DE);
    SetDefDispEnv(buf + BUF_SIZE + 0x5C, 0, 2, 0x280, 0x1DE);
#ifdef SHELL_V20
    if (shell_is_pal != 0) {            /* (v2.0: the PAL screen two lines higher, height 240) */
        *(short *)(buf + 0x68) = 0;
        *(short *)(buf + BUF_SIZE + 0x68) = 0;
        *(short *)(buf + 0x64) = 2;
        *(short *)(buf + BUF_SIZE + 0x64) = 2;
        *(short *)(buf + 0x66) = 0x1C;
        *(short *)(buf + BUF_SIZE + 0x66) = 0x1C;
        *(short *)(buf + 0x6A) = 0xEF;
        *(short *)(buf + BUF_SIZE + 0x6A) = 0xEF;
        *(char *)(buf + BUF_SIZE + 0x6E) = 1;
        *(char *)(buf + 0x6E) = 1;
    }
    *(char *)(buf + BUF_SIZE + 0x17) = 1;
    *(char *)(buf + 0x17) = 1;
#else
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
#endif
    PutDrawEnv(buf);
    PutDrawEnv(buf + BUF_SIZE);
    PutDispEnv(buf + 0x5C);
    PutDispEnv(buf + BUF_SIZE + 0x5C);
#ifdef SHELL_V20
    SetDispMask(1);
#endif
    col[0] = 0x30; col[1] = 0x30; col[2] = 0x30;
    gfx_make_solid_image(MENU_IMAGES + 0x8800, 8, 8, col);
    col[0] = 0xAE;
    col[1] = 0xAE;
    col[2] = 0xAE;
    col2[0] = 0x56;
    col2[1] = 0x56;
    col2[2] = 0x56;
    gfx_make_bevel_image(MENU_IMAGES + 0x8900, 0x60, 0x14, col, col2, 0xC8, 0x10);
    col[0] = 0x3B; col[1] = 0x1E; col[2] = 0x8D;
    gfx_make_solid_image(MENU_IMAGES + 0x9900, 8, 8, col);
    col[0] = 0x23; col[1] = 0x92; col[2] = 0x81;
    gfx_make_solid_image(MENU_IMAGES + 0x9A00, 8, 8, col);
    col[0] = 0x35; col[1] = 0x3D; col[2] = 0xB4;
    gfx_make_solid_image(MENU_IMAGES + 0x9B00, 8, 8, col);
    col[0] = 0xC8; col[1] = 0; col[2] = 0;
    gfx_make_solid_image(MENU_IMAGES + 0x9C00, 8, 8, col);
    col[0] = 0xAE;
    col[1] = 0xAE;
    col[2] = 0xAE;
    col2[0] = 0x56;
    col2[1] = 0x56;
    col2[2] = 0x56;
    gfx_make_bevel_image(MENU_IMAGES + 0x9D00, 0x30, 0x16, col, col2, 0xC8, 0x10);
    col[0] = 0x18; col[1] = 0x18; col[2] = 0x18;
    gfx_make_solid_image(MENU_IMAGES + 0xA600, 8, 8, col);
    col[0] = 0xAE;
    col[1] = 0xAE;
    col[2] = 0xAE;
    col2[0] = 0x56;
    col2[1] = 0x56;
    col2[2] = 0x56;
    gfx_make_bevel_image(MENU_IMAGES + 0xA700, 0x30, 0x16, col2, col, 0x10, 0xC8);
    col[0] = 0xAE;
    col[1] = 0xAE;
    col[2] = 0xAE;
    col2[0] = 0x56;
    col2[1] = 0x56;
    col2[2] = 0x56;
    gfx_make_bevel_image(MENU_IMAGES + 0xB000, 0x90, 0x30, col, col2, 0xC8, 0x10);
    col[0] = 0xAE;
    col[1] = 0xAE;
    col[2] = 0xAE;
    col2[0] = 0x56;
    col2[1] = 0x56;
    col2[2] = 0x56;
    gfx_make_bevel_image(MENU_IMAGES + 0xE800, 0x90, 0x30, col2, col, 0x10, 0xC8);
    col[0] = 0xAE;
    col[1] = 0xAE;
    col[2] = 0xAE;
    col2[0] = 0x56;
    col2[1] = 0x56;
    col2[2] = 0x56;
    gfx_make_bevel_image(MENU_IMAGES + 0x12000, 0x60, 0x14, col2, col, 0x10, 0xC8);
    menu_init_bg_polygon(buf);
    menu_init_bg_polygon(buf + BUF_SIZE);
    *(char *)(buf + BUF_SIZE + 0x17) = 0;
    *(char *)(buf + 0x17) = 0;
    PutDrawEnv(buf);
    PutDrawEnv(buf + BUF_SIZE);
}
#endif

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

#ifdef SHELL_PSONE
/* (the PS one shells: the screen height's, 480 or 512) */
void menu_init_bg_polygon(buf)
    DBUF *buf;
{
    SetPolyG4(&buf->bg[0]);
    setXY4(&buf->bg[0], 0, 0, 400, 0, 0, shell_screen_height, 400, shell_screen_height); setRGB0(&buf->bg[0], 0x5A, 0x5F, 0x5D); setRGB1(&buf->bg[0], 0xB4, 0xB4, 0xB4); setRGB2(&buf->bg[0], 0x5A, 0x5F, 0x5D); setRGB3(&buf->bg[0], 0xB4, 0xB4, 0xB4);
    SetPolyG4(&buf->bg[1]);
    setXY4(&buf->bg[1], 400, 0, 640, 0, 400, shell_screen_height, 640, shell_screen_height); setRGB0(&buf->bg[1], 0xB4, 0xB4, 0xB4); setRGB1(&buf->bg[1], 0x8C, 0x8F, 0x8E); setRGB2(&buf->bg[1], 0xB4, 0xB4, 0xB4); setRGB3(&buf->bg[1], 0x8C, 0x8F, 0x8E);
    grid_init(buf->grid[0], 0x30, 2, 0x38, -4, 640, shell_screen_height, menu_grid_color_dark);
    grid_init(buf->grid[1], 0x30, 2, 0x3A, -2, 640, shell_screen_height, menu_grid_color_light);
}

/* the no-disc screen's background: red, the grids in red too */
void menu_init_bg_polygon_alt(buf)
    DBUF *buf;
{
    SetPolyG4(&buf->bg[0]);
    setXY4(&buf->bg[0], 0, 0, 400, 0, 0, shell_screen_height, 400, shell_screen_height);
    setRGB0(&buf->bg[0], 0xE6, 0xB4, 0xB4);
    setRGB1(&buf->bg[0], 0xA0, 0, 0);
    setRGB2(&buf->bg[0], 0xE6, 0xB4, 0xB4);
    setRGB3(&buf->bg[0], 0xA0, 0, 0);
    SetPolyG4(&buf->bg[1]);
    setXY4(&buf->bg[1], 400, 0, 640, 0, 400, shell_screen_height, 640, shell_screen_height);
    setRGB0(&buf->bg[1], 0xA0, 0, 0);
    setRGB1(&buf->bg[1], 0x96, 0, 0);
    setRGB2(&buf->bg[1], 0xA0, 0, 0);
    setRGB3(&buf->bg[1], 0x96, 0, 0);
    menu_grid_color_dark[0] = 0x42;
    menu_grid_color_dark[1] = 0x10;
    menu_grid_color_dark[2] = 0x10;
    menu_grid_color_light[0] = 0x96;
    menu_grid_color_light[1] = 0x32;
    menu_grid_color_light[2] = 0x32;
    grid_init(buf->grid[0], 0x30, 2, 0x38, -4, 640, shell_screen_height, menu_grid_color_dark);
    grid_init(buf->grid[1], 0x30, 2, 0x3A, -2, 640, shell_screen_height, menu_grid_color_light);
}
#else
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
#endif

#elif defined(SHELL_V1X)
/*
 * v1.x: 0x96A8-byte buffers. The background is a block fill, a 15x15 grid of six-quad cells and
 * 64 lines (initialised, never drawn) besides the ring; the two solid images are rendered here
 * (no genimage.c yet).
 *
 * v1.0 lights the grid: menu_work (below) holds the background's state, the grid's colours come
 * from menu_grid_colors, and menu_init_stub (empty in v1.1) initialises it all; the cube and the
 * light set-up are called from main.c.
 */
#ifdef SHELL_JP10
typedef struct {                /* one step of a background animation script (anim.c) */
    int frames;                 /* how long it lasts */
    int f04;
    int value;                  /* menu_anim_value while it runs */
    int unused[9];
} ANIMSTEP;

/* the grid's colours: a 16x16 table of which the 15x15 grid reads the first 225 entries */
unsigned char menu_grid_colors[16 * 16][3] = {
    { 0x00, 0x10, 0x58 }, { 0x00, 0x13, 0x5B }, { 0x00, 0x14, 0x5C }, { 0x00, 0x19, 0x60 },
    { 0x00, 0x1B, 0x62 }, { 0x00, 0x21, 0x66 }, { 0x00, 0x26, 0x6A }, { 0x00, 0x24, 0x69 },
    { 0x00, 0x24, 0x69 }, { 0x00, 0x23, 0x68 }, { 0x00, 0x22, 0x67 }, { 0x00, 0x1C, 0x62 },
    { 0x00, 0x17, 0x5E }, { 0x00, 0x14, 0x5B }, { 0x00, 0x13, 0x5B }, { 0x00, 0x12, 0x5A },
    { 0x00, 0x12, 0x5A }, { 0x00, 0x18, 0x5F }, { 0x00, 0x1A, 0x60 }, { 0x00, 0x21, 0x67 },
    { 0x00, 0x28, 0x6C }, { 0x00, 0x30, 0x73 }, { 0x00, 0x36, 0x79 }, { 0x00, 0x38, 0x7A },
    { 0x00, 0x3A, 0x7C }, { 0x00, 0x36, 0x78 }, { 0x00, 0x2E, 0x71 }, { 0x00, 0x2A, 0x6E },
    { 0x00, 0x1E, 0x64 }, { 0x00, 0x19, 0x60 }, { 0x00, 0x15, 0x5D }, { 0x00, 0x12, 0x5A },
    { 0x00, 0x15, 0x5D }, { 0x00, 0x18, 0x5F }, { 0x00, 0x21, 0x66 }, { 0x00, 0x2D, 0x70 },
    { 0x00, 0x38, 0x7A }, { 0x00, 0x45, 0x85 }, { 0x00, 0x50, 0x8E }, { 0x00, 0x55, 0x93 },
    { 0x00, 0x56, 0x93 }, { 0x00, 0x51, 0x8F }, { 0x00, 0x47, 0x87 }, { 0x00, 0x3B, 0x7C },
    { 0x00, 0x2D, 0x71 }, { 0x00, 0x21, 0x67 }, { 0x00, 0x18, 0x5F }, { 0x00, 0x15, 0x5C },
    { 0x00, 0x18, 0x5F }, { 0x00, 0x1F, 0x65 }, { 0x00, 0x2D, 0x70 }, { 0x00, 0x3B, 0x7C },
    { 0x00, 0x4D, 0x8C }, { 0x00, 0x5F, 0x9B }, { 0x00, 0x6C, 0xA7 }, { 0x00, 0x74, 0xAD },
    { 0x00, 0x72, 0xAB }, { 0x00, 0x6C, 0xA7 }, { 0x00, 0x5F, 0x9B }, { 0x00, 0x4E, 0x8D },
    { 0x00, 0x3C, 0x7E }, { 0x00, 0x2D, 0x70 }, { 0x00, 0x1F, 0x65 }, { 0x00, 0x17, 0x5E },
    { 0x00, 0x1C, 0x62 }, { 0x00, 0x28, 0x6C }, { 0x00, 0x37, 0x79 }, { 0x00, 0x4D, 0x8C },
    { 0x00, 0x65, 0xA0 }, { 0x00, 0x77, 0xB0 }, { 0x00, 0x84, 0xBB }, { 0x00, 0x8B, 0xC1 },
    { 0x00, 0x8A, 0xC0 }, { 0x00, 0x84, 0xBB }, { 0x00, 0x78, 0xB0 }, { 0x00, 0x65, 0xA0 },
    { 0x00, 0x4D, 0x8B }, { 0x00, 0x38, 0x7A }, { 0x00, 0x26, 0x6B }, { 0x00, 0x19, 0x60 },
    { 0x00, 0x20, 0x65 }, { 0x00, 0x2C, 0x70 }, { 0x00, 0x41, 0x82 }, { 0x00, 0x5D, 0x99 },
    { 0x00, 0x76, 0xAF }, { 0x00, 0x89, 0xBF }, { 0x00, 0x95, 0xC9 }, { 0x00, 0x9A, 0xCD },
    { 0x00, 0x9A, 0xCD }, { 0x00, 0x95, 0xC9 }, { 0x00, 0x8A, 0xBF }, { 0x00, 0x77, 0xAF },
    { 0x00, 0x5C, 0x99 }, { 0x00, 0x42, 0x83 }, { 0x00, 0x2C, 0x6F }, { 0x00, 0x1E, 0x64 },
    { 0x00, 0x22, 0x67 }, { 0x00, 0x31, 0x74 }, { 0x00, 0x4B, 0x8A }, { 0x00, 0x69, 0xA3 },
    { 0x00, 0x81, 0xB8 }, { 0x00, 0x94, 0xC8 }, { 0x00, 0x9E, 0xD0 }, { 0x00, 0xA1, 0xD3 },
    { 0x00, 0xA1, 0xD3 }, { 0x00, 0x9E, 0xD0 }, { 0x00, 0x93, 0xC8 }, { 0x00, 0x81, 0xB8 },
    { 0x00, 0x67, 0xA2 }, { 0x00, 0x4B, 0x8A }, { 0x00, 0x32, 0x75 }, { 0x00, 0x20, 0x65 },
    { 0x00, 0x22, 0x67 }, { 0x00, 0x36, 0x78 }, { 0x00, 0x50, 0x8F }, { 0x00, 0x6C, 0xA7 },
    { 0x00, 0x87, 0xBD }, { 0x00, 0x98, 0xCC }, { 0x00, 0xA0, 0xD2 }, { 0x00, 0xA3, 0xD5 },
    { 0x00, 0xA3, 0xD5 }, { 0x00, 0xA0, 0xD2 }, { 0x00, 0x98, 0xCB }, { 0x00, 0x87, 0xBD },
    { 0x00, 0x6B, 0xA5 }, { 0x00, 0x4F, 0x8E }, { 0x00, 0x35, 0x78 }, { 0x00, 0x22, 0x67 },
    { 0x00, 0x21, 0x67 }, { 0x00, 0x35, 0x77 }, { 0x00, 0x4E, 0x8D }, { 0x00, 0x6B, 0xA5 },
    { 0x00, 0x84, 0xBB }, { 0x00, 0x96, 0xCA }, { 0x00, 0x9F, 0xD1 }, { 0x00, 0xA2, 0xD4 },
    { 0x00, 0xA2, 0xD4 }, { 0x00, 0x9F, 0xD1 }, { 0x00, 0x96, 0xCA }, { 0x00, 0x84, 0xBB },
    { 0x00, 0x6B, 0xA5 }, { 0x00, 0x4D, 0x8C }, { 0x00, 0x33, 0x76 }, { 0x00, 0x23, 0x68 },
    { 0x00, 0x1E, 0x64 }, { 0x00, 0x2F, 0x73 }, { 0x00, 0x48, 0x88 }, { 0x00, 0x64, 0x9F },
    { 0x00, 0x7C, 0xB4 }, { 0x00, 0x90, 0xC5 }, { 0x00, 0x99, 0xCD }, { 0x00, 0x9E, 0xD1 },
    { 0x00, 0x9E, 0xD0 }, { 0x00, 0x99, 0xCD }, { 0x00, 0x90, 0xC5 }, { 0x00, 0x7C, 0xB4 },
    { 0x00, 0x63, 0x9E }, { 0x00, 0x47, 0x87 }, { 0x00, 0x30, 0x73 }, { 0x00, 0x20, 0x65 },
    { 0x00, 0x1B, 0x61 }, { 0x00, 0x2A, 0x6E }, { 0x00, 0x3F, 0x80 }, { 0x00, 0x57, 0x94 },
    { 0x00, 0x6D, 0xA7 }, { 0x00, 0x82, 0xB9 }, { 0x00, 0x8E, 0xC3 }, { 0x00, 0x93, 0xC7 },
    { 0x00, 0x93, 0xC8 }, { 0x00, 0x8E, 0xC3 }, { 0x00, 0x81, 0xB8 }, { 0x00, 0x6E, 0xA8 },
    { 0x00, 0x55, 0x93 }, { 0x00, 0x3C, 0x7E }, { 0x00, 0x29, 0x6D }, { 0x00, 0x1D, 0x63 },
    { 0x00, 0x19, 0x60 }, { 0x00, 0x23, 0x68 }, { 0x00, 0x33, 0x76 }, { 0x00, 0x46, 0x86 },
    { 0x00, 0x5A, 0x97 }, { 0x00, 0x6C, 0xA7 }, { 0x00, 0x7A, 0xB2 }, { 0x00, 0x80, 0xB7 },
    { 0x00, 0x80, 0xB7 }, { 0x00, 0x79, 0xB1 }, { 0x00, 0x6D, 0xA7 }, { 0x00, 0x59, 0x96 },
    { 0x00, 0x44, 0x84 }, { 0x00, 0x31, 0x74 }, { 0x00, 0x24, 0x69 }, { 0x00, 0x18, 0x5F },
    { 0x00, 0x15, 0x5D }, { 0x00, 0x1C, 0x62 }, { 0x00, 0x26, 0x6A }, { 0x00, 0x35, 0x78 },
    { 0x00, 0x43, 0x83 }, { 0x00, 0x53, 0x91 }, { 0x00, 0x5D, 0x9A }, { 0x00, 0x63, 0x9F },
    { 0x00, 0x63, 0x9F }, { 0x00, 0x5F, 0x9B }, { 0x00, 0x52, 0x90 }, { 0x00, 0x42, 0x83 },
    { 0x00, 0x34, 0x77 }, { 0x00, 0x26, 0x6B }, { 0x00, 0x1D, 0x63 }, { 0x00, 0x17, 0x5E },
    { 0x00, 0x11, 0x59 }, { 0x00, 0x17, 0x5E }, { 0x00, 0x1D, 0x63 }, { 0x00, 0x26, 0x6A },
    { 0x00, 0x2E, 0x71 }, { 0x00, 0x39, 0x7B }, { 0x00, 0x42, 0x82 }, { 0x00, 0x46, 0x86 },
    { 0x00, 0x45, 0x85 }, { 0x00, 0x43, 0x83 }, { 0x00, 0x3B, 0x7C }, { 0x00, 0x2F, 0x73 },
    { 0x00, 0x23, 0x68 }, { 0x00, 0x1D, 0x63 }, { 0x00, 0x17, 0x5E }, { 0x00, 0x14, 0x5C },
    { 0x00, 0x12, 0x5A }, { 0x00, 0x13, 0x5B }, { 0x00, 0x16, 0x5D }, { 0x00, 0x1A, 0x61 },
    { 0x00, 0x22, 0x67 }, { 0x00, 0x26, 0x6B }, { 0x00, 0x2C, 0x70 }, { 0x00, 0x2F, 0x72 },
    { 0x00, 0x30, 0x73 }, { 0x00, 0x2D, 0x70 }, { 0x00, 0x27, 0x6B }, { 0x00, 0x21, 0x67 },
    { 0x00, 0x1A, 0x60 }, { 0x00, 0x17, 0x5E }, { 0x00, 0x13, 0x5B }, { 0x00, 0x13, 0x5B },
    { 0x00, 0x11, 0x59 }, { 0x00, 0x12, 0x5A }, { 0x00, 0x13, 0x5B }, { 0x00, 0x16, 0x5D },
    { 0x00, 0x17, 0x5E }, { 0x00, 0x1B, 0x62 }, { 0x00, 0x1E, 0x64 }, { 0x00, 0x20, 0x65 },
    { 0x00, 0x1F, 0x65 }, { 0x00, 0x1F, 0x65 }, { 0x00, 0x1C, 0x62 }, { 0x00, 0x19, 0x60 },
    { 0x00, 0x16, 0x5D }, { 0x00, 0x13, 0x5B }, { 0x00, 0x13, 0x5B }, { 0x00, 0x10, 0x58 },
};
ANIMSTEP menu_anim_script[37] = {       /* (menu_init_stub sets its length; never run) */
    { 120, 1, 0x70 }, { 120, 1, 0xA0 }, { 120, 1, 0x4 }, { 120, 1, 0x30 },
    { 60, 1, 0x400 }, { 60, 1, 0x200 }, { 1, 1, 0xD00 }, { 120, 1, 0x70 },
    { 60, 1, 0x400 }, { 120, 1, 0xA0 }, { 120, 1, 0x4 }, { 120, 1, 0x30 },
    { 60, 1, 0x200 }, { 1, 1, 0xD00 }, { 120, 1, 0x70 }, { 120, 1, 0xA0 },
    { 120, 1, 0x4 }, { 120, 1, 0x30 }, { 60, 1, 0x400 }, { 60, 1, 0x200 },
    { 1, 1, 0xD00 }, { 120, 1, 0x70 }, { 1, 1, 0 }, { 120, 1, 0xA0 },
    { 120, 1, 0x4 }, { 120, 1, 0x30 }, { 60, 1, 0x400 }, { 60, 1, 0x200 },
    { 1, 1, 0xD00 }, { 120, 1, 0x70 }, { 1, 1, 0 }, { 120, 1, 0xA0 },
    { 120, 1, 0x4 }, { 120, 1, 0x30 }, { 60, 1, 0x400 }, { 60, 1, 0x200 },
    { 1, 1, 0xD00 },
};
#endif
char menu_ring_color_dark[4] = { 0x00, 0x00, 0x20, 0x00 };      /* r, g, b, (code) */
char menu_ring_color_light[12] = { 0x80, 0x80, 0xFF, 0x00 };
#ifdef SHELL_JP10
char menu_unused_seq[16] = { 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15 };
#endif
char menu_ring_color_blue[16] = { 0x01, 0x01, 0x8C, 0x00 };    /* (unused) */
extern void gfx_set_hires_flag();
extern void gen_noise_image();
extern void gen_ring_image();
extern void ring_init();
extern void SetBackColor(), SetFarColor(), SetGeomOffset(), SetGeomScreen();
extern void DrawPrim(), StoreImage(), SetDispMask();
extern void PutDrawEnv();
extern void PutDispEnv();
extern void SetDefDrawEnv();
extern void SetDefDispEnv();
extern void SetPolyF4(), SetBlockFill(), SetLineF2();
extern void menu_init_stub();
extern void menu_init_bg_polygon();

typedef struct {
    short x, y, w, h;
} RECT;

typedef struct {                /* libgpu DRAWENV */
    RECT clip;
    short ofs[2];
    RECT tw;
    unsigned short tpage;
    unsigned char dtd, dfe;
    unsigned char isbg, r0, g0, b0;
    unsigned long dr_env[16];
} DRAWENV;

typedef struct {                /* libgpu BLK_FILL */
    unsigned long tag;
    unsigned char r0, g0, b0, code;
    short x0, y0, w, h;
} BLK_FILL;

typedef struct {
    long id;                    /* 0x10: a TIM */
    long flag;                  /* 2: 16-bit direct colour */
    unsigned long bnum;         /* the pixel block: its size, VRAM position and size */
    short dx, dy, w, h;
    unsigned short data[1];
} IMAGE;

#define BUF_SIZE        0x96A8
#define setRGB0(p, r, g, b)     (p)->r0 = (r), (p)->g0 = (g), (p)->b0 = (b)

#ifdef SHELL_JP10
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
    int w[0x1C];
} SPRITE;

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
} MENUWORK;

extern MENUWORK menu_work;
extern int menu_cube_shown, menu_frame_count;
extern void SetLightMatrix(), SetColorMatrix(), SetFogFar(), NormalColorCol();
extern void anim_init(), anim_set_loop();
extern long rsin(), rcos(), fx_sqrt_int();
void menu_init_grid_colors();

#define setVector(v, _x, _y, _z)        (v)->vx = (_x), (v)->vy = (_y), (v)->vz = (_z)

/* the cube's eight corners, a cube of side n */
void menu_init_cube(v, n)
    SVECTOR *v;
    int n;
{
    setVector(&v[0], -n / 2, -n / 2, -n);
    setVector(&v[1], -n / 2, -n / 2, n);
    setVector(&v[2], n / 2, -n / 2, n);
    setVector(&v[3], n / 2, -n / 2, -n);
    setVector(&v[4], -n / 2, n / 2, -n);
    setVector(&v[5], -n / 2, n / 2, n);
    setVector(&v[6], n / 2, n / 2, n);
    setVector(&v[7], n / 2, n / 2, -n);
}

/* the cube's face normals */
void menu_init_light_matrix(v)
    SVECTOR *v;
{
    v[0].vx = 0;
    v[0].vz = 0;
    v[1].vx = 0;
    v[1].vy = 0;
    v[2].vy = 0;
    v[2].vz = 0;
    v[3].vx = 0;
    v[3].vy = 0;
    v[4].vy = 0;
    v[4].vz = 0;
    v[5].vx = 0;
    v[5].vz = 0;
    v[0].vy = 0x1000;
    v[1].vz = 0x1000;
    v[2].vx = -0x1000;
    v[3].vz = -0x1000;
    v[4].vx = 0x1000;
    v[5].vy = -0x1000;
}

/* (unused) light the six faces of a cube */
void menu_set_light(colors, normals, lmat, cmat, bk)
    CVECTOR *colors;
    SVECTOR *normals;
    MATRIX *lmat, *cmat;
    CVECTOR *bk;
{
    int i;
    CVECTOR col;

    col.r = 0xFF; col.g = 0xFF; col.b = 0xFF; col.cd = 0x28;
    SetLightMatrix(lmat);
    SetColorMatrix(cmat);
    SetBackColor(bk->r, bk->g, bk->b);
    for (i = 0; i < 6; i++) {
        NormalColorCol(&normals[i], &col, &colors[i]);
    }
}

/* copy menu_grid_colors to the grid's cells (POLY_F4 colour and code) */
void menu_init_grid_colors(w, h)
    short w, h;
{
    unsigned char *c;
    short x, y;

    c = menu_grid_colors[0];
    for (y = 0; y < h; y++) {
        for (x = 0; x < w; x++) {
            menu_work.grid_color[y][x].r = *c++;
            menu_work.grid_color[y][x].g = *c++;
            menu_work.grid_color[y][x].b = *c++;
            menu_work.grid_color[y][x].cd = 0x28;
        }
    }
}
#endif

void menu_init_display_buffers(buf)
    char *buf;
{
    int unused;
    char col[3];
    char col2[3];
    DRAWENV env;
    BLK_FILL fill;
    IMAGE *img;
    RECT rect;

    SetGeomOffset(0x140, 0xF0);
    SetGeomScreen(0x200);
    SetBackColor(0, 0, 0);
    SetFarColor(0x80, 0x80, 0xFF);
#ifdef SHELL_JP10
    menu_work.fog_far = 0x600;
    SetFogFar(0x600, 0x200);
#endif
    menu_init_stub();
    gfx_set_hires_flag(1);
    SetDefDrawEnv(buf, 0, 0, 0x280, 0x1E0);
    SetDefDrawEnv(buf + BUF_SIZE, 0, 0, 0x280, 0x1E0);
    SetDefDispEnv(buf + 0x5C, 0, 0, 0x280, 0x1E0);
    SetDefDispEnv(buf + BUF_SIZE + 0x5C, 0, 0, 0x280, 0x1E0);
    *(char *)(buf + BUF_SIZE + 0x17) = 1;
    *(char *)(buf + 0x17) = 1;
    PutDrawEnv(buf);
    PutDrawEnv(buf + BUF_SIZE);
    PutDispEnv(buf + 0x5C);
    PutDispEnv(buf + BUF_SIZE + 0x5C);
    SetDispMask(1);
#ifdef SHELL_JP10
    menu_init_grid_colors(15, 15);
#endif
    gen_noise_image(MENU_IMAGES + 0x8800, 0x6C, 0x23, 0xEC);
    gen_noise_image(MENU_IMAGES + 0xA800, 0x6C, 0x23, 0xEC);
    gen_noise_image(MENU_IMAGES + 0xC800, 0x6C, 0x23, 0xEC);
    gen_noise_image(MENU_IMAGES + 0xE800, 0x6C, 0x23, 0xEC);
    gen_noise_image(MENU_IMAGES + 0x10800, 0x6C, 0x23, 0xEC);
    gen_noise_image(MENU_IMAGES + 0x12800, 0x6C, 0x23, 0xEC);
    gen_ring_image(MENU_IMAGES + 0x16800, 0x80, 0x78, 0x78, 0x3C, 0x3C, 0x3B, -0xC, -0xC, menu_ring_color_dark, menu_ring_color_light);
    col[0] = 1; col[1] = 0x1A; col[2] = 0xD;
    col2[0] = 2; col2[1] = 0xFF; col2[2] = 0x8F;
    gen_ring_image(MENU_IMAGES + 0x1E800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, col, col2);
    col[0] = 1; col[1] = 1; col[2] = 0x8C;
    col2[0] = 1; col2[1] = 1; col2[2] = 0xFF;
    gen_ring_image(MENU_IMAGES + 0x20800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, menu_ring_color_dark, menu_ring_color_light);
    col[0] = 0x2D; col[1] = 1; col[2] = 1;
    col2[0] = 0xFF; col2[1] = 1; col2[2] = 1;
    gen_ring_image(MENU_IMAGES + 0x22800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, col, col2);
    col[0] = 0x2D; col[1] = 0x1E; col[2] = 1;
    col2[0] = 0xFF; col2[1] = 0xCC; col2[2] = 1;
    gen_ring_image(MENU_IMAGES + 0x24800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, col, col2);
    col[0] = 0x2D; col[1] = 0x2D; col[2] = 1;
    col2[0] = 0xFF; col2[1] = 0xFF; col2[2] = 1;
    gen_ring_image(MENU_IMAGES + 0x26800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, col, col2);
    col[0] = 0x17; col[1] = 5; col[2] = 0x2D;
    col2[0] = 0x99; col2[1] = 0x25; col2[2] = 0xFF;
    gen_ring_image(MENU_IMAGES + 0x28800, 0x80, 0x58, 0x58, 0x2C, 0x2C, 0x2B, -0xC, -0xC, col, col2);

    /* two solid images: fill a rectangle right of the screen in VRAM and read it back */
    SetDefDrawEnv(&env, 0, 0, 0x500, 0x1E0);
    env.dfe = 1;
    PutDrawEnv(&env);
    rect.x = 0x280;
    rect.y = 0;
    rect.w = 4;
    rect.h = 0x35;
    SetBlockFill(&fill);
    fill.x0 = rect.x;
    fill.y0 = rect.y;
    fill.w = rect.w;
    fill.h = rect.h;
    setRGB0(&fill, 10, 2, 20);
    DrawPrim(&fill);
    img = (IMAGE *)(MENU_IMAGES + 0x2C800);
    StoreImage(&rect, img->data);
    img->id = 0x10;
    img->flag = 2;
    img->dx = 0x280;
    img->dy = 0;
    img->w = rect.w;
    img->h = rect.h;
    img->bnum = rect.w * rect.h * sizeof(short) + 12;
    rect.x = 0x280;
    rect.y = 0;
    rect.w = 0x8C;
    rect.h = 0x1C;
    SetBlockFill(&fill);
    fill.x0 = rect.x;
    fill.y0 = rect.y;
    fill.w = rect.w;
    fill.h = rect.h;
    setRGB0(&fill, 0x3E, 0x3E, 0x8C);
    DrawPrim(&fill);
    img = (IMAGE *)(MENU_IMAGES + 0x2CA00);
    StoreImage(&rect, img->data);
    img->id = 0x10;
    img->flag = 2;
    img->dx = 0x280;
    img->dy = 0;
    img->w = rect.w;
    img->h = rect.h;
    img->bnum = rect.w * rect.h * sizeof(short) + 12;

    menu_init_bg_polygon(buf);
    menu_init_bg_polygon(buf + BUF_SIZE);
    PutDrawEnv(buf);
    DrawPrim(buf + 0x1070);
    PutDrawEnv(buf + BUF_SIZE);
    DrawPrim(buf + BUF_SIZE + 0x1070);
    *(char *)(buf + BUF_SIZE + 0x17) = 0;
    *(char *)(buf + 0x17) = 0;
    PutDrawEnv(buf);
    PutDrawEnv(buf + BUF_SIZE);
}

/* v1.0: initialise the background's state (v1.1: empty) */
void menu_init_stub()
{
#ifdef SHELL_JP10
    int i, j, r;

    menu_work.lit = 1;
    menu_work.scale.vx = 0x1000;
    menu_work.scale.vy = 0x1000;
    menu_work.scale.vz = 0x1000;
    menu_work.f8FC = 0;
    menu_work.f90C = 0;
    menu_work.f910 = 0x20;
    menu_work.f914 = 0x1000;
    menu_work.f918 = 0x1000;
    menu_work.f91C = 0;
    menu_work.bg_mode = 0;
    menu_work.f924 = 4;
    menu_work.f928 = 1;
    menu_work.bg_phase = 0;
    menu_work.f930 = 0;
    menu_work.f934 = 0;
    menu_work.f938 = 0x20;
    menu_cube_shown = 1;
    menu_work.world.m[0][0] = 0x1000;
    menu_work.world.m[0][1] = 0;
    menu_work.world.m[0][2] = 0;
    menu_work.world.m[1][0] = 0;
    menu_work.world.m[1][1] = 0x1000;
    menu_work.world.m[1][2] = 0;
    menu_work.world.m[2][0] = 0;
    menu_work.world.m[2][1] = 0;
    menu_work.world.m[2][2] = 0x1000;
    menu_work.world.t[0] = 0;
    menu_work.pos.vx = 0;
    menu_work.world.t[1] = 0;
    menu_work.pos.vy = 0;
    menu_work.world.t[2] = 0;
    menu_work.pos.vz = 0;
    menu_work.ofs_x = -0x15E;
    menu_work.ofs_y = -0x15E;
    menu_work.light.m[0][0] = 0x708;
    menu_work.light.m[0][1] = 0x9C4;
    menu_work.light.m[0][2] = 0xC80;
    menu_work.light.m[1][0] = -0x708;
    menu_work.light.m[1][1] = -0x9C4;
    menu_work.light.m[1][2] = -0xC80;
    menu_work.light.m[2][0] = 0;
    menu_work.light.m[2][1] = 0;
    menu_work.light.m[2][2] = 0;
    menu_work.color.m[0][0] = 0;
    menu_work.color.m[0][1] = 0x5DC;
    menu_work.color.m[0][2] = 0x708;
    menu_work.color.m[1][0] = 0;
    menu_work.color.m[1][1] = 0x5DC;
    menu_work.color.m[1][2] = 0x708;
    menu_work.color.m[2][0] = 0;
    menu_work.color.m[2][1] = 0x1F4;
    menu_work.color.m[2][2] = 0;
    menu_work.angle.vz = 0;
    menu_work.angle.vy = 0;
    menu_work.angle.vx = 0;
    menu_work.trans.vy = 0;
    menu_work.trans.vx = 0;
    menu_work.trans.vz = 0x800;
    menu_frame_count = 0;
    anim_init(&menu_work.anim, 37);
    anim_set_loop(&menu_work.anim, 1);
    for (i = 0; i < 15; i++) {
        for (j = 0; j < 15; j++) {
            r = fx_sqrt_int((i - 7) * (i - 7) + (j - 7) * (j - 7));
            menu_work.wave_x[i][j] = rcos((r << 12) / 10) * 300 / 4096 / (r + 1);
            menu_work.wave_y[i][j] = rsin((r << 12) / 10) * 300 / 4096 / (r + 1);
        }
    }
    menu_work.f7C8.vx = 0;
    menu_work.f7C8.vy = 0;
    menu_work.f7C8.vz = 0;
    menu_work.f7D0.vx = 0;
    menu_work.f7D0.vy = 0;
    menu_work.f7D0.vz = 0;
#endif
}

typedef struct {                /* libgpu POLY_F4 */
    unsigned long tag;
    unsigned char r0, g0, b0, code;
    short x0, y0, x1, y1, x2, y2, x3, y3;
} POLY_F4;

typedef struct {                /* libgpu LINE_F2 */
    unsigned long tag;
    unsigned char r0, g0, b0, code;
    short x0, y0, x1, y1;
} LINE_F2;

typedef struct {
    RECT clip;
    char env[0x5C - 8];
    char disp[0x14];
    unsigned long ot[0x400];
    BLK_FILL bg;                /* 0x1070 */
    POLY_F4 cell[15][15][6];    /* 0x1080 */
    char ring[0x398];           /* 0x8F10 */
    LINE_F2 line[64];           /* 0x92A8 */
} DBUF;

void menu_init_bg_polygon(buf)
    DBUF *buf;
{
    int i, j, k;
    unsigned short y;

    SetBlockFill(&buf->bg);
    buf->bg.r0 = 0;
    buf->bg.g0 = 0;
    buf->bg.x0 = buf->clip.x;
    y = buf->clip.y;
    buf->bg.y0 = y;
    buf->bg.w = 0x280;
    buf->bg.h = 0x1E0;
    buf->bg.b0 = 0x20;
    for (j = 0; j < 64; j++) {
        SetLineF2(&buf->line[j]);
        buf->line[j].r0 = 0xFF;
        buf->line[j].g0 = 0x80;
        buf->line[j].b0 = 0x40;
    }
    ring_init(buf->ring, 0x100, 0x140, 0xF0, 0x122, 0x122, 0, 0, menu_ring_color_dark, menu_ring_color_light);
    for (i = 0; i < 15; i++)
        for (j = 0; j < 15; j++)
            for (k = 0; k < 6; k++)
                SetPolyF4(&buf->cell[i][j][k]);
}

#else /* !SHELL_EU */

/* this file's .data (ROM 0x42F10) */
char menu_ring_color_dark[4] = { 0x00, 0x00, 0x20, 0x00 };      /* r, g, b, (code) */
char menu_ring_color_light[12] = { 0x80, 0x80, 0xFF, 0x00 };
extern int shell_is_pal;
extern void gfx_set_hires_flag();
extern void gfx_make_solid_image();
extern void gen_noise_image();
extern void gen_ring_image();
extern void ring_init();
extern void SetBackColor(), SetFarColor(), SetGeomOffset(), SetGeomScreen();
extern void DrawPrim();
extern void PutDrawEnv();
extern void PutDispEnv();
extern void SetDefDrawEnv();
extern void SetDefDispEnv();
extern void SetPolyF4();
extern void menu_init_bg_polygon();

typedef struct {
    char env[0x5C];     /* DRAWENV, clip at +0 */
    char disp[0x14];    /* DISPENV */
    unsigned long ot[0x400];
    char poly[0x2C0];   /* background POLY_F4 and sprite */
} BUF;

#ifdef SHELL_V41ON
extern int shell_screen_height;
extern void dbuf_init_env(), dbuf_draw_background(), dbuf_init_bg_poly(), dbuf_set_bg_color();

/* v4.1 on: the environments and the background drawing are the display-buffer helpers' (dbuf.c),
   sized by the screen height (480, or 512 on PAL) */
void menu_init_display_buffers(buf)
    char *buf;
{
    char col[3];
    char col2[3];

    SetGeomOffset(0x140, shell_screen_height / 2);
    SetGeomScreen(0x200);
    SetBackColor(0, 0, 0);
    SetFarColor(0x80, 0x80, 0xFF);
    dbuf_init_env(buf);
    gen_noise_image(MENU_IMAGES + 0x8800, 0x6C, 0x23, 0xEC);
    gen_noise_image(MENU_IMAGES + 0xA800, 0x6C, 0x23, 0xEC);
    gen_noise_image(MENU_IMAGES + 0xC800, 0x6C, 0x23, 0xEC);
    gen_noise_image(MENU_IMAGES + 0xE800, 0x6C, 0x23, 0xEC);
    gen_noise_image(MENU_IMAGES + 0x10800, 0x6C, 0x23, 0xEC);
    gen_noise_image(MENU_IMAGES + 0x12800, 0x6C, 0x23, 0xEC);
    gen_ring_image(MENU_IMAGES + 0x16800, 0x80, 0x78, 0x78, 0x3C, 0x3C, 0x3B, -0xC, -0xC, menu_ring_color_dark, menu_ring_color_light);
    col[0] = 1; col[1] = 0x1A; col[2] = 0xD;
    col2[0] = 2; col2[1] = 0xFF; col2[2] = 0x8F;
    gen_ring_image(MENU_IMAGES + 0x1E800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, col, col2);
    col[0] = 1; col[1] = 1; col[2] = 0x8C;
    col2[0] = 1; col2[1] = 1; col2[2] = 0xFF;
    gen_ring_image(MENU_IMAGES + 0x20800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, menu_ring_color_dark, menu_ring_color_light);
    col[0] = 0x2D; col[1] = 1; col[2] = 1;
    col2[0] = 0xFF; col2[1] = 1; col2[2] = 1;
    gen_ring_image(MENU_IMAGES + 0x22800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, col, col2);
    col[0] = 0x2D; col[1] = 0x1E; col[2] = 1;
    col2[0] = 0xFF; col2[1] = 0xCC; col2[2] = 1;
    gen_ring_image(MENU_IMAGES + 0x24800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, col, col2);
    col[0] = 0x2D; col[1] = 0x2D; col[2] = 1;
    col2[0] = 0xFF; col2[1] = 0xFF; col2[2] = 1;
    gen_ring_image(MENU_IMAGES + 0x26800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, col, col2);
    col[0] = 0x17; col[1] = 5; col[2] = 0x2D;
    col2[0] = 0x99; col2[1] = 0x25; col2[2] = 0xFF;
    gen_ring_image(MENU_IMAGES + 0x28800, 0x80, 0x58, 0x58, 0x2C, 0x2C, 0x2B, -0xC, -0xC, col, col2);
    col[0] = 0x3E; col[1] = 0x3E; col[2] = 0x8C;
    gfx_make_solid_image(MENU_IMAGES + 0x2CA00, 0x8C, 0x1C, col);
    menu_init_bg_polygon(buf);
    menu_init_bg_polygon(buf + 0x1420);
    dbuf_draw_background(buf);
}
#else
/* Frame: the spilled buf+0x1420 / +0x5C / +0x147C temps are uopt's, not named locals; the dead int fixes the spill parity. */
void menu_init_display_buffers(buf)
    char *buf;
{
    int unused;
    char col[3];
    char col2[3];

    SetGeomOffset(0x140, 0xF0);
    SetGeomScreen(0x200);
    SetBackColor(0, 0, 0);
    SetFarColor(0x80, 0x80, 0xFF);
    gfx_set_hires_flag(1);
    SetDefDrawEnv(buf, 0, 0, 0x280, 0x1E0);
    SetDefDrawEnv(buf + 0x1420, 0, 0, 0x280, 0x1E0);
    SetDefDispEnv(buf + 0x5C, 0, 2, 0x280, 0x1DE);
    SetDefDispEnv(buf + 0x147C, 0, 2, 0x280, 0x1DE);
#ifdef SHELL_V20
    if (shell_is_pal != 0) {            /* (v2.0: the PAL screen two lines higher, height 240) */
        *(short *)(buf + 0x68) = 0;
        *(short *)(buf + 0x1488) = 0;
        *(short *)(buf + 0x64) = 2;
        *(short *)(buf + 0x1484) = 2;
        *(short *)(buf + 0x66) = 0x1C;
        *(short *)(buf + 0x1486) = 0x1C;
        *(short *)(buf + 0x6A) = 0xEF;
        *(short *)(buf + 0x148A) = 0xEF;
        *(char *)(buf + 0x148E) = 1;
        *(char *)(buf + 0x6E) = 1;
    }
    *(char *)(buf + 0x1437) = 1;
    *(char *)(buf + 0x17) = 1;
#else
    if (shell_is_pal != 0) {
        *(short *)(buf + 0x1488) = 0;
        *(short *)(buf + 0x68) = 0;
        *(short *)(buf + 0x1484) = 3;
        *(short *)(buf + 0x64) = 3;
        *(short *)(buf + 0x1486) = 0x1B;
        *(short *)(buf + 0x66) = 0x1B;
        *(char *)(buf + 0x148E) = 1;
        *(char *)(buf + 0x6E) = 1;
    }
    *(char *)(buf + 0x1437) = 1;
    *(short *)(buf + 0x148A) = 0xEF;
    *(short *)(buf + 0x6A) = 0xEF;
    *(char *)(buf + 0x17) = 1;
#endif
    PutDrawEnv(buf);
    PutDrawEnv(buf + 0x1420);
    PutDispEnv(buf + 0x5C);
    PutDispEnv(buf + 0x147C);
#ifdef SHELL_V20
    SetDispMask(1);
#endif
    gen_noise_image(MENU_IMAGES + 0x8800, 0x6C, 0x23, 0xEC);
    gen_noise_image(MENU_IMAGES + 0xA800, 0x6C, 0x23, 0xEC);
    gen_noise_image(MENU_IMAGES + 0xC800, 0x6C, 0x23, 0xEC);
    gen_noise_image(MENU_IMAGES + 0xE800, 0x6C, 0x23, 0xEC);
    gen_noise_image(MENU_IMAGES + 0x10800, 0x6C, 0x23, 0xEC);
    gen_noise_image(MENU_IMAGES + 0x12800, 0x6C, 0x23, 0xEC);
    gen_ring_image(MENU_IMAGES + 0x16800, 0x80, 0x78, 0x78, 0x3C, 0x3C, 0x3B, -0xC, -0xC, menu_ring_color_dark, menu_ring_color_light);
    col[0] = 1; col[1] = 0x1A; col[2] = 0xD;
    col2[0] = 2; col2[1] = 0xFF; col2[2] = 0x8F;
    gen_ring_image(MENU_IMAGES + 0x1E800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, col, col2);
    col[0] = 1; col[1] = 1; col[2] = 0x8C;
    col2[0] = 1; col2[1] = 1; col2[2] = 0xFF;
    gen_ring_image(MENU_IMAGES + 0x20800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, menu_ring_color_dark, menu_ring_color_light);
    col[0] = 0x2D; col[1] = 1; col[2] = 1;
    col2[0] = 0xFF; col2[1] = 1; col2[2] = 1;
    gen_ring_image(MENU_IMAGES + 0x22800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, col, col2);
    col[0] = 0x2D; col[1] = 0x1E; col[2] = 1;
    col2[0] = 0xFF; col2[1] = 0xCC; col2[2] = 1;
    gen_ring_image(MENU_IMAGES + 0x24800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, col, col2);
    col[0] = 0x2D; col[1] = 0x2D; col[2] = 1;
    col2[0] = 0xFF; col2[1] = 0xFF; col2[2] = 1;
    gen_ring_image(MENU_IMAGES + 0x26800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, col, col2);
    col[0] = 0x17; col[1] = 5; col[2] = 0x2D;
    col2[0] = 0x99; col2[1] = 0x25; col2[2] = 0xFF;
    gen_ring_image(MENU_IMAGES + 0x28800, 0x80, 0x58, 0x58, 0x2C, 0x2C, 0x2B, -0xC, -0xC, col, col2);
    col[0] = 0x3E; col[1] = 0x3E; col[2] = 0x8C;
    gfx_make_solid_image(MENU_IMAGES + 0x2CA00, 0x8C, 0x1C, col);
    menu_init_bg_polygon(buf);
    menu_init_bg_polygon(buf + 0x1420);
    PutDrawEnv(buf);
    DrawPrim(buf + 0x1070);
    PutDrawEnv(buf + 0x1420);
    DrawPrim(buf + 0x2490);
    *(char *)(buf + 0x1437) = 0;
    *(char *)(buf + 0x17) = 0;
    PutDrawEnv(buf);
    PutDrawEnv(buf + 0x1420);
}
#endif

typedef struct {
    short x, y, w, h;
} RECT;

typedef struct {
    unsigned long tag;
    unsigned char r0, g0, b0, code;
    short x0, y0, x1, y1, x2, y2, x3, y3;
} POLY4;

#define setXYWH(p, _x0, _y0, _w, _h) \
    (p)->x0 = (_x0), (p)->y0 = (_y0), (p)->x1 = (_x0) + (_w), (p)->y1 = (_y0), \
    (p)->x2 = (_x0), (p)->y2 = (_y0) + (_h), (p)->x3 = (_x0) + (_w), (p)->y3 = (_y0) + (_h)

typedef struct {
    RECT clip;
    char env[0x5C - 8];
    char disp[0x14];
    unsigned long ot[0x400];
    POLY4 bg;
    char sprite[1];
} DBUF;

#ifdef SHELL_V41ON
void menu_init_bg_polygon(buf)
    DBUF *buf;
{
    dbuf_init_bg_poly(buf);
    dbuf_set_bg_color(buf, 0, 0, 0x20);
    if (shell_is_pal == 0) {
        ring_init(buf->sprite, 0x100, 0x140, shell_screen_height / 2, 0x122, 0x122, 0, 0,
                  menu_ring_color_dark, menu_ring_color_light);
    } else {
        ring_init(buf->sprite, 0x100, 0x140, shell_screen_height / 2, shell_screen_height / 2,
                  shell_screen_height / 2, 0, 0, menu_ring_color_dark, menu_ring_color_light);
    }
}
#else
void menu_init_bg_polygon(buf)
    DBUF *buf;
{
    SetPolyF4(&buf->bg);
    buf->bg.b0 = 0x20;
    buf->bg.r0 = 0;
    buf->bg.g0 = 0;
    setXYWH(&buf->bg, buf->clip.x, buf->clip.y, 0x280, 0x1E0);
    ring_init(buf->sprite, 0x100, 0x140, 0xF0, 0x122, 0x122, 0, 0, menu_ring_color_dark, menu_ring_color_light);
}
#endif
#endif
