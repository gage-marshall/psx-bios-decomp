/*
 * shell: renders small VRAM images on the fly and reads them back into a texture header
 * (a plain filled rectangle, and a rectangle with a vertical gradient and a two-colour
 * bevelled border), using DrawPrim/StoreImage.
 */
#include "common.h"

typedef struct {
    s16 x, y, w, h;
} RECT;

typedef struct {
    RECT disp;
    s16 ox, oy;
    RECT screen;
    u16 tpage;
    u8 isinter;
    u8 isrgb24;
    u8 pad[0x44];
} DISPENV;

typedef struct {
    u32 tag;
    u8 r0, g0, b0, code;
    s16 x0, y0, w, h;
} FILL;

typedef struct {
    u32 tag;
    u8 r0, g0, b0, code;
    s16 x0, y0, x1, y1;
} LINE_F2;

typedef struct {
    u32 tag;
    u8 r0, g0, b0, code;
    s16 x0, y0;
    u8 r1, g1, b1, pad1;
    s16 x1, y1;
    u8 r2, g2, b2, pad2;
    s16 x2, y2;
    u8 r3, g3, b3, pad3;
    s16 x3, y3;
} POLY_G4;

typedef struct {            /* a TIM image: id 0x10, mode 2 (16bpp, no CLUT), the pixel block's
                             * size (0xC header + w*h*2), then dx, dy, w, h and the pixels, as
                             * tim.c's tim_upload_to_vram parses them */
    int id;
    int mode;
    int size;
    s16 dx, dy;
    s16 w, h;
    char data[1];
} IMG;

extern void StoreImage(RECT *rect, void *buf);   /* StoreImage */
extern void DrawPrim(void *prim);              /* DrawPrim */
extern void PutDrawEnv(DISPENV *env);            /* PutDispEnv */
extern DISPENV *SetDefDrawEnv(DISPENV *env, int x, int y, int w, int h);
extern void SetPolyG4(POLY_G4 *p);
extern void SetBlockFill(FILL *p);
extern void SetLineF2(LINE_F2 *p);

void gfx_make_solid_image(img, w, h, color)
    IMG *img;
    int w, h;
    u8 *color;
{
    DISPENV env;
    FILL fill;
    RECT rect;

    SetDefDrawEnv(&env, 0, 0, 0x348, 0x1E0);
    env.isrgb24 = 1;
    PutDrawEnv(&env);
    rect.x = 0x280;
    rect.y = 0;
    rect.w = w;
    rect.h = h;
    SetBlockFill(&fill);
    fill.x0 = rect.x;
    fill.y0 = rect.y;
    fill.w = rect.w;
    fill.h = rect.h;
    fill.r0 = color[0];
    fill.g0 = color[1];
    fill.b0 = color[2];
    DrawPrim(&fill);
    StoreImage(&rect, img->data);
    img->id = 0x10;
    img->mode = 2;
    img->dx = 0;
    img->dy = 0;
    img->w = w;
    img->h = h;
    img->size = w * h * 2 + 0xC;
}

void gfx_make_bevel_image(img, w, h, top, bottom, c1, c2)
    IMG *img;
    int w, h;
    u8 *top, *bottom;
    int c1, c2;
{
    DISPENV env;
    POLY_G4 quad;
    LINE_F2 line;
    RECT rect;

    SetDefDrawEnv(&env, 0, 0, 0x348, 0x1E0);
    env.isrgb24 = 1;
    PutDrawEnv(&env);
    rect.x = 0x280;
    rect.y = 0;
    rect.w = w;
    rect.h = h;
    SetPolyG4(&quad);
    quad.x0 = rect.x, quad.y0 = rect.y, quad.x1 = rect.x + rect.w, quad.y1 = rect.y, quad.x2 = rect.x, quad.y2 = rect.y + rect.h, quad.x3 = rect.x + rect.w, quad.y3 = rect.y + rect.h;
    quad.r0 = top[0];
    quad.g0 = top[1];
    quad.b0 = top[2];
    quad.r1 = top[0];
    quad.g1 = top[1];
    quad.b1 = top[2];
    quad.r2 = bottom[0];
    quad.g2 = bottom[1];
    quad.b2 = bottom[2];
    quad.r3 = bottom[0];
    quad.g3 = bottom[1];
    quad.b3 = bottom[2];
    DrawPrim(&quad);
    SetLineF2(&line);

    /* bevel: top edge */
    line.r0 = c1;
    line.g0 = c1;
    line.b0 = c1;
    line.x0 = rect.x, line.y0 = rect.y, line.x1 = rect.x + w - 1, line.y1 = rect.y;
    DrawPrim(&line);
    line.x0 = rect.x, line.y0 = rect.y + 1, line.x1 = rect.x + w - 1, line.y1 = rect.y + 1;
    DrawPrim(&line);

    /* bottom edge */
    line.r0 = c2;
    line.g0 = c2;
    line.b0 = c2;
    line.x0 = rect.x, line.y0 = rect.y + h - 2, line.x1 = rect.x + w - 1, line.y1 = rect.y + h - 2;
    DrawPrim(&line);
    line.x0 = rect.x, line.y0 = rect.y + h - 3, line.x1 = rect.x + w - 1, line.y1 = rect.y + h - 3;
    DrawPrim(&line);

    /* left edge */
    line.r0 = c1;
    line.g0 = c1;
    line.b0 = c1;
    line.x0 = rect.x, line.y0 = rect.y, line.x1 = rect.x, line.y1 = rect.y + h - 1;
    DrawPrim(&line);
    line.x0 = rect.x + 1, line.y0 = rect.y, line.x1 = rect.x + 1, line.y1 = rect.y + h - 1;
    DrawPrim(&line);

    /* right edge */
    line.r0 = c2;
    line.g0 = c2;
    line.b0 = c2;
    line.x0 = rect.x + w - 2, line.y0 = rect.y, line.x1 = rect.x + w - 2, line.y1 = rect.y + h - 1;
    DrawPrim(&line);
    line.x0 = rect.x + w - 3, line.y0 = rect.y, line.x1 = rect.x + w - 3, line.y1 = rect.y + h - 1;
    DrawPrim(&line);

    StoreImage(&rect, img->data);
    img->id = 0x10;
    img->mode = 2;
    img->dx = 0;
    img->dy = 0;
    img->w = w;
    img->h = h;
    img->size = w * h * 2 + 0xC;
}
