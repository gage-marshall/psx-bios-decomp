/*
 * shell: 2D sprite helper. A Sprite wraps either a plain SPRT primitive (type 0) or a
 * four-point textured polygon POLY_FT4 (type != 0) plus a DR_MODE primitive; it is built
 * from a TIM image (spr_init_from_tim / spr_init_from_image) and then positioned, scaled, tinted
 * and added to an ordering table (spr_set_position ... spr_add_to_ot_by_depth).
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

#define setXYWH(p, _x0, _y0, _w, _h) ((p)->x0 = (_x0), (p)->y0 = (_y0), (p)->x1 = (_x0) + (_w), (p)->y1 = (_y0), (p)->x2 = (_x0), (p)->y2 = (_y0) + (_h), (p)->x3 = (_x0) + (_w), (p)->y3 = (_y0) + (_h))
#define setUVWH(p, _u0, _v0, _w, _h) ((p)->u0 = (_u0), (p)->v0 = (_v0), (p)->u1 = (_u0) + (_w) - 1, (p)->v1 = (_v0), (p)->u2 = (_u0), (p)->v2 = (_v0) + (_h) - 1, (p)->u3 = (_u0) + (_w) - 1, (p)->v3 = (_v0) + (_h) - 1)
#define setSprtXYWH(p, _x, _y, _w, _h) ((p)->x = (_x), (p)->y = (_y), (p)->w = (_w), (p)->h = (_h))
#define setXY0(p, _x0, _y0) ((p)->x = (_x0), (p)->y = (_y0))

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

extern int gfx_get_hires_flag();
extern int tim_upload_to_vram();
extern void tim_parse_header();
extern void SetDrawMode();
extern int GetClut();
extern void AddPrim();
extern void SetSemiTrans();
extern void SetShadeTex();
extern void SetPolyFT4();
extern void SetSprt();
extern void spr_init_from_image();
extern void spr_set_color();
extern void printf();    /* printf */

void spr_init_from_tim(spr, tim, mode)
    struct Sprite *spr;
    char *tim;
    int mode;
{
    int unused[2];
    struct TimInfo info;
    struct TimImage img;
    unsigned int *p;
    int x, y;

#ifdef SHELL_V4X
    /* (the STP bits are set in the TIM itself, before it is uploaded) */
    if (mode == 2) {
        tim_parse_header(tim + 4, &img);
        p = img.paddr;
        for (y = img.py; y < img.py + img.ph; y++)
            for (x = img.px; x < img.px + img.pw / 2; x++)
                *p++ |= 0x80008000;
    }
    if (tim_upload_to_vram(tim, &img, &info) == 0)
        spr_init_from_image(spr, &img, &info, mode);
#elif defined(SHELL_V1X)
    if (tim_upload_to_vram(tim, &img, &info) != 0) {
        printf("Texture Load Error.\n");    /* printf */
        return;
    }
    if (mode == 2) {
        p = img.paddr;
        for (y = img.py; y < img.py + img.ph; y++)
            for (x = img.px; x < img.px + img.pw / 2; x++)
                *p++ |= 0x80008000;
    }
    spr_init_from_image(spr, &img, &info, mode);
#else
    if (tim_upload_to_vram(tim, &img, &info) == 0) {
        if (mode == 2) {
            p = img.paddr;
            for (y = img.py; y < img.py + img.ph; y++)
                for (x = img.px; x < img.px + img.pw / 2; x++)
                    *p++ |= 0x80008000;
        }
        spr_init_from_image(spr, &img, &info, mode);
    }
#endif
}

#ifdef SHELL_JP10
/* NON_MATCHING: (v1.0 only) the same code with $t9 and $t0 exchanged from the tpage stores on.
 * ugen hands out its temporaries from a queue ($t6 $t7 $t8 $t9 $t0 ...; a freed one goes to
 * the tail). `info = *info_in` takes two: $t9 for &info and an unused scratch $t0. Ours frees
 * $t9 then $t0; the ROM's later order ($t0 before $t9) says it freed the scratch first, and
 * nothing else touches the two before the tpage stores. Every form of the copy tried frees the
 * destination first: *&info, info_in[0], casts, a pointer local on either side, the copy in a
 * comma expression, an if/for/do/block, as the value of an outer expression, a chained
 * `info2 = info = *info_in`, the two copies swapped (changes the code), fields copied one by
 * one (other code); also casts on the stores before it, the tpage stores chained or joined,
 * dead blocks (`if (0) ;` ...) at every position, and uopt's -W options.
 * Also not it: info as a union or an int array, a volatile, global, indexed or conditional
 * source, other sizes (4..16 bytes all free the destination first; above 16 the copy is a loop).
 * Why (ugen 2.11's block move, read from its code and traced with gdb): for a copy of up to 16
 * bytes it evaluates the destination, then the source, releases both, and only then takes and
 * releases the scratch; a temporary is requeued when its use count reaches 0, so the ROM's order
 * needs &info to have a second use still pending after the copy. ugen shares an address within
 * one statement only (the copy empties its table of shared expressions, and a statement must
 * leave the expression stack empty), and every use before the copy is released before it.
 * Edited ucode (alignments, swapped operands, a second copy, &info stored or loaded through
 * first) gives the same order too, so no ucode, hence no C, was found that makes this ugen emit
 * the ROM's order. This is the only copy of 16 bytes or less in the v1.0 image's own code, so
 * no other function shows whether v1.0's ugen behaved differently here. */
#endif
void spr_init_from_image(spr, img_in, info_in, type)
    struct Sprite *spr;
    struct TimImage *img_in;
    struct TimInfo *info_in;
    int type;
{
    int k;
    int d;
    struct TimInfo info;
    struct TimImage img;

    img = *img_in;
    info = *info_in;
    if (img.mode == 0)
        k = 4;
    if (img.mode == 1)
        k = 2;
    if (img.mode == 2)
        k = 1;
    img.pw *= k;
    d = gfx_get_hires_flag() ? 1 : 2;
    spr->type = type;
    spr->depth = 4;
    if (type != 0) {
        SetPolyFT4(&spr->poly);
        spr->x = 0;
        spr->y = 0;
        spr->w = img.pw;
        spr->h = img.ph / d;
        spr->tpage = info.tpage;
        spr->poly.tpage = info.tpage;
        setXYWH(&spr->poly, 0, 0, img.pw, img.ph / d);
        setUVWH(&spr->poly, info.u, info.v, img.pw, img.ph);
        spr->poly.clut = GetClut(img.cx, img.cy);
        spr->ix = img.px;
        spr->iy = img.py;
        spr->iw = img.pw;
        spr->ih = img.ph;
        spr->cx = img.cx;
        spr->cy = img.cy;
        spr->cw = img.cw;
        spr->ch = img.ch;
        spr_set_color(spr, 0x80, 0x80, 0x80);
        spr->hw = spr->w / 2;
        spr->hh = spr->h / 2;
        return;
    }
    SetSprt(&spr->sprt);
    setSprtXYWH(&spr->sprt, 0, 0, img.pw, img.ph);
    spr->x = 0;
    spr->y = 0;
    spr->w = img.pw;
    spr->h = img.ph / d;
    spr->tpage = info.tpage;
    spr->sprt.u = info.u;
    spr->sprt.v = info.v;
    spr->sprt.clut = GetClut(img.cx, img.cy);
    spr->cx = img.cx;
    spr->cy = img.cy;
    spr_set_color(spr, 0x80, 0x80, 0x80);
    spr->hw = spr->w / 2;
    spr->hh = spr->h / 2;
    SetDrawMode(spr->mode, 0, 0, spr->tpage, 0);
}

void spr_set_position(spr, x, y)
    struct Sprite *spr;
    short x;
    short y;
{
    spr->x = x;
    spr->y = y;
    if (spr->type != 0) {
        setXYWH(&spr->poly, x - spr->hw, y - spr->hh, spr->w, spr->h);
    } else {
        setXY0(&spr->sprt, x - spr->hw, y - spr->hh);
    }
}

void spr_set_scale(spr, w, h)
    struct Sprite *spr;
    int w;
    int h;
{
    if (spr->type != 0) {
        w = spr->w * w / 0x1000;
        h = spr->h * h / 0x1000;
        setXYWH(&spr->poly, spr->x - w / 2, spr->y - h / 2, w, h);
    }
}

void spr_set_size(spr, w, h)
    struct Sprite *spr;
    int w;
    int h;
{
    if (spr->type != 0) {
        spr->w = w;
        spr->h = h;
        spr->hw = spr->w / 2;
        spr->hh = spr->h / 2;
        setXYWH(&spr->poly, spr->x - spr->hw, spr->y - spr->hh, w, h);
    }
}

void spr_set_depth(spr, depth)
    struct Sprite *spr;
    int depth;
{
    spr->depth = depth;
}

void spr_set_color(spr, r, g, b)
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

void spr_set_semi_trans(spr)
    struct Sprite *spr;
{
    if (spr->type != 0)
        SetSemiTrans(&spr->poly);
    else
        SetSemiTrans(&spr->sprt);
}

void spr_set_shade_tex(spr)
    struct Sprite *spr;
{
    if (spr->type != 0)
        SetShadeTex(&spr->poly);
    else
        SetShadeTex(&spr->sprt);
}

void spr_add_to_ot(ot, spr)
    int ot;
    struct Sprite *spr;
{
    if (spr->type != 0) {
        AddPrim(ot, &spr->poly);
    } else {
        AddPrim(ot, &spr->sprt);
        AddPrim(ot, spr->mode);
    }
}

void spr_add_to_ot_by_depth(ot, spr)
    char *ot;
    struct Sprite *spr;
{
    if (spr->type != 0) {
        AddPrim(ot + spr->depth * 4 + 0x70, &spr->poly);
    } else {
        AddPrim(ot + spr->depth * 4 + 0x70, &spr->sprt);
        AddPrim(ot + spr->depth * 4 + 0x70, spr->mode);
    }
}
