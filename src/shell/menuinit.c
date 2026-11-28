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
extern void PutDrawEnv(), PutDispEnv(), SetDefDispEnv(), SetDefDrawEnv();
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
    SetDefDispEnv(buf, 0, 0, 0x280, 0x1E0);
    SetDefDispEnv(buf + BUF_SIZE, 0, 0, 0x280, 0x1E0);
    SetDefDrawEnv(buf + 0x5C, 0, 2, 0x280, 0x1DE);
    SetDefDrawEnv(buf + BUF_SIZE + 0x5C, 0, 2, 0x280, 0x1DE);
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
 */
char menu_ring_color_dark[4] = { 0x00, 0x00, 0x20, 0x00 };      /* r, g, b, (code) */
char menu_ring_color_light[12] = { 0x80, 0x80, 0xFF, 0x00 };
char menu_ring_color_blue[16] = { 0x01, 0x01, 0x8C, 0x00 };    /* (unused) */
extern void gfx_set_hires_flag();
extern void gen_noise_image();
extern void gen_ring_image();
extern void ring_init();
extern void SetBackColor(), SetFarColor(), SetGeomOffset(), SetGeomScreen();
extern void DrawPrim(), StoreImage(), SetDispMask();
extern void PutDrawEnv();
extern void PutDispEnv();
extern void SetDefDispEnv();
extern void SetDefDrawEnv();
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
    menu_init_stub();
    gfx_set_hires_flag(1);
    SetDefDispEnv(buf, 0, 0, 0x280, 0x1E0);
    SetDefDispEnv(buf + BUF_SIZE, 0, 0, 0x280, 0x1E0);
    SetDefDrawEnv(buf + 0x5C, 0, 0, 0x280, 0x1E0);
    SetDefDrawEnv(buf + BUF_SIZE + 0x5C, 0, 0, 0x280, 0x1E0);
    *(char *)(buf + BUF_SIZE + 0x17) = 1;
    *(char *)(buf + 0x17) = 1;
    PutDrawEnv(buf);
    PutDrawEnv(buf + BUF_SIZE);
    PutDispEnv(buf + 0x5C);
    PutDispEnv(buf + BUF_SIZE + 0x5C);
    SetDispMask(1);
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
    SetDefDispEnv(&env, 0, 0, 0x500, 0x1E0);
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

void menu_init_stub()
{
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
extern void SetDefDispEnv();
extern void SetDefDrawEnv();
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
    SetDefDispEnv(buf, 0, 0, 0x280, 0x1E0);
    SetDefDispEnv(buf + 0x1420, 0, 0, 0x280, 0x1E0);
    SetDefDrawEnv(buf + 0x5C, 0, 2, 0x280, 0x1DE);
    SetDefDrawEnv(buf + 0x147C, 0, 2, 0x280, 0x1DE);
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
