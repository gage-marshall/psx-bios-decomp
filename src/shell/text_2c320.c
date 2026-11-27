/*
 * shell: 2D sprite helper. A Sprite wraps either a plain SPRT primitive (type 0) or a
 * four-point textured polygon POLY_FT4 (type != 0) plus a DR_MODE primitive; it is built
 * from a TIM image (func_80044320 / func_80044410) and then positioned, scaled, tinted
 * and added to an ordering table (func_80044824 ... func_80044BB0).
 */
#include "common.h"

struct TimImage {
    int mode;
    short px, py;
    unsigned short pw, ph;
    unsigned int *paddr;
    short cx, cy;
    unsigned short cw, ch;
    unsigned int *caddr;
};

struct TimInfo {
    short tpage;
    short u, v;
};

struct Sprt {
    unsigned int tag;
    unsigned char r, g, b, code;
    short x, y;
    unsigned char u, v;
    unsigned short clut;
    short w, h;
};

struct PolyFt4 {
    unsigned int tag;
    unsigned char r, g, b, code;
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
};

struct Sprite {
    short type;                 /* 0: SPRT, else POLY_FT4 */
    short pad;
    struct Sprt sprt;           /* 0x04 */
    struct PolyFt4 poly;        /* 0x18 */
    short tpage;                /* 0x40 */
    short x, y;                 /* 0x42 */
    short w, h;                 /* 0x46 */
    short cx, cy, cw, ch;       /* 0x4A clut rect */
    short ix, iy, iw, ih;       /* 0x52 image rect */
    short hw, hh;               /* 0x5A half size */
    short pad2;
    char mode[0xC];             /* 0x60 DR_MODE */
    int depth;                  /* 0x6C */
};

extern int func_80043F30();
extern int func_80043FA4();
extern void func_8004FA7C();
extern int func_80051700();
extern void func_80051834();
extern void func_80051904();
extern void func_80051940();
extern void func_80051A44();
extern void func_80051B0C();
extern void func_80044410();
extern void func_80044A88();

void func_80044320(spr, tim, mode)
    struct Sprite *spr;
    char *tim;
    int mode;
{
    int unused[2];
    struct TimInfo info;
    struct TimImage img;
    unsigned int *p;
    int x, y;

    if (func_80043FA4(tim, &img, &info) == 0) {
        if (mode == 2) {
            p = img.paddr;
            for (y = img.py; y < img.py + img.ph; y++)
                for (x = img.px; x < img.px + img.pw / 2; x++)
                    *p++ |= 0x80008000;
        }
        func_80044410(spr, &img, &info, mode);
    }
}

/* NON_MATCHING: the scale factor lives in $v1 in the ROM, $v0 here (shifts later instructions by 4 bytes); poly u1 store has an extra andi 0xFF */
void func_80044410(spr, img_in, info_in, type)
    struct Sprite *spr;
    struct TimImage *img_in;
    struct TimInfo *info_in;
    int type;
{
    int k;
    int d;
    struct TimInfo info;
    struct TimImage img;
    int unused[6];

    img = *img_in;
    info = *info_in;
    if (img.mode == 0)
        k = 4;
    if (img.mode == 1)
        k = 2;
    if (img.mode == 2)
        k = 1;
    img.pw *= k;
    d = func_80043F30() ? 1 : 2;
    spr->type = type;
    spr->depth = 4;
    if (type != 0) {
        func_80051A44(&spr->poly);
        spr->x = 0;
        spr->y = 0;
        spr->w = img.pw;
        spr->h = img.ph / d;
        spr->tpage = info.tpage;
        spr->poly.y0 = 0;
        spr->poly.x0 = 0;
        spr->poly.tpage = info.tpage;
        spr->poly.x2 = 0;
        spr->poly.y1 = 0;
        spr->poly.x1 = img.pw;
        spr->poly.y2 = img.ph / d;
        spr->poly.x3 = img.pw;
        spr->poly.y3 = img.ph / d;
        spr->poly.u0 = info.u;
        spr->poly.v0 = info.v;
        spr->poly.u1 = info.u + img.pw - 1;
        spr->poly.v1 = info.v;
        spr->poly.u2 = info.u;
        spr->poly.v2 = info.v + img.ph - 1;
        spr->poly.u3 = info.u + img.pw - 1;
        spr->poly.v3 = info.v + img.ph - 1;
        spr->poly.clut = func_80051700(img.cx, img.cy);
        spr->ix = img.px;
        spr->iy = img.py;
        spr->iw = img.pw;
        spr->ih = img.ph;
        spr->cx = img.cx;
        spr->cy = img.cy;
        spr->cw = img.cw;
        spr->ch = img.ch;
        func_80044A88(spr, 0x80, 0x80, 0x80);
        spr->hw = spr->w / 2;
        spr->hh = spr->h / 2;
        return;
    }
    func_80051B0C(&spr->sprt);
    spr->sprt.y = 0;
    spr->sprt.x = 0;
    spr->sprt.w = img.pw;
    spr->x = 0;
    spr->y = 0;
    spr->sprt.h = img.ph;
    spr->w = img.pw;
    spr->h = img.ph / d;
    spr->tpage = info.tpage;
    spr->sprt.u = info.u;
    spr->sprt.v = info.v;
    spr->sprt.clut = func_80051700(img.cx, img.cy);
    spr->cx = img.cx;
    spr->cy = img.cy;
    func_80044A88(spr, 0x80, 0x80, 0x80);
    spr->hw = spr->w / 2;
    spr->hh = spr->h / 2;
    func_8004FA7C(spr->mode, 0, 0, spr->tpage, 0);
}

/* NON_MATCHING: instruction scheduling/short normalisation of the temporaries differs */
void func_80044824(spr, x, y)
    struct Sprite *spr;
    short x;
    short y;
{
    short top, left, bottom, right;

    spr->x = x;
    spr->y = y;
    if (spr->type != 0) {
        top = y - spr->hh;
        spr->poly.y1 = top;
        bottom = top + spr->h;
        left = x - spr->hw;
        spr->poly.x0 = left;
        right = left + spr->w;
        spr->poly.x3 = right;
        spr->poly.y0 = top;
        spr->poly.x2 = left;
        spr->poly.y3 = bottom;
        spr->poly.y2 = bottom;
        spr->poly.x1 = right;
    } else {
        spr->sprt.x = x - spr->hw;
        spr->sprt.y = y - spr->hh;
    }
}

/* NON_MATCHING: ROM keeps extra sign-normalised copies of the short temporaries (sll/sra + move) */
void func_800448D8(spr, sx, sy)
    struct Sprite *spr;
    int sx;
    int sy;
{
    int w, h;
    short top, left, bottom, right;

    if (spr->type != 0) {
        w = spr->w * sx / 0x1000;
        h = spr->h * sy / 0x1000;
        left = spr->x - w / 2;
        spr->poly.x0 = left;
        top = spr->y - h / 2;
        spr->poly.y1 = top;
        bottom = top + h;
        right = left + w;
        spr->poly.y0 = top;
        spr->poly.x2 = left;
        spr->poly.y3 = bottom;
        spr->poly.x1 = right;
        spr->poly.y2 = bottom;
        spr->poly.x3 = right;
    }
}

/* NON_MATCHING: ROM keeps extra sign-normalised copies of the short temporaries (sll/sra + move) */
void func_800449B8(spr, w, h)
    struct Sprite *spr;
    short w;
    short h;
{
    short top, left, bottom, right;

    if (spr->type != 0) {
        spr->w = w;
        spr->h = h;
        spr->hw = spr->w / 2;
        spr->hh = spr->h / 2;
        left = spr->x - spr->hw;
        spr->poly.x0 = left;
        top = spr->y - spr->hh;
        spr->poly.y1 = top;
        bottom = top + h;
        right = left + w;
        spr->poly.y0 = top;
        spr->poly.x2 = left;
        spr->poly.x3 = right;
        spr->poly.x1 = right;
        spr->poly.y3 = bottom;
        spr->poly.y2 = bottom;
    }
}

void func_80044A80(spr, depth)
    struct Sprite *spr;
    int depth;
{
    spr->depth = depth;
}

void func_80044A88(spr, r, g, b)
    struct Sprite *spr;
    short r, g, b;
{
    if (spr->type != 0) {
        spr->poly.r = r;
        spr->poly.g = g;
        spr->poly.b = b;
    } else {
        spr->sprt.r = r;
        spr->sprt.g = g;
        spr->sprt.b = b;
    }
}

void func_80044ACC(spr)
    struct Sprite *spr;
{
    if (spr->type != 0)
        func_80051904(&spr->poly);
    else
        func_80051904(&spr->sprt);
}

void func_80044B10(spr)
    struct Sprite *spr;
{
    if (spr->type != 0)
        func_80051940(&spr->poly);
    else
        func_80051940(&spr->sprt);
}

void func_80044B54(ot, spr)
    int ot;
    struct Sprite *spr;
{
    if (spr->type != 0) {
        func_80051834(ot, &spr->poly);
    } else {
        func_80051834(ot, &spr->sprt);
        func_80051834(ot, spr->mode);
    }
}

void func_80044BB0(ot, spr)
    char *ot;
    struct Sprite *spr;
{
    if (spr->type != 0) {
        func_80051834(ot + spr->depth * 4 + 0x70, &spr->poly);
    } else {
        func_80051834(ot + spr->depth * 4 + 0x70, &spr->sprt);
        func_80051834(ot + spr->depth * 4 + 0x70, spr->mode);
    }
}
