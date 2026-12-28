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
/* NON_MATCHING: (v1.0 only) the same code with $t9 and $t0 exchanged from the tpage stores on
 * (0 edits, 23 register differences).
 * Where it comes from. ugen hands out its temporaries from a queue ($t6 $t7 $t8 $t9 $t0 ...
 * $t5; a register goes to the tail when its use count reaches 0). Followed through the ROM from
 * the entry: the `img` copy takes $t6-$t8 and requeues $t7 $t8 $t6; then exactly three more are
 * taken before the first branch: $t9 (&info), $t0 (no instruction uses it) and $t1 (img.mode),
 * and the ROM requeues them $t0, $t9, $t1 where ours gives $t9, $t0, $t1. Nothing else can sit
 * in that window (one more temporary would move img.mode to $t2), and nothing after it takes a
 * temporary out of turn, so the whole difference is the order in which `info = *info_in`
 * releases &info and its scratch. The swap does not start earlier or later than this copy.
 * Why ours is the other way round (ugen 2.11's block move, read from its code; the routine is
 * eval_mov in the IDO 5.3 source): for 16 bytes or less it evaluates the destination and the
 * source, releases both, and only then takes and at once releases a scratch register that it
 * never uses (the data goes through $at). The ROM's order needs &info to keep a second use
 * until after that. ugen does share an address or a stored value with an EARLIER statement
 * (its table of common expressions lives until the next copy, call or label), but never with a
 * later one: the copy empties the table once its operands are translated, a value left on the
 * expression stack across a copy is an internal error, and an earlier statement sharing &info
 * has used its share up before the copy. Checked on edited ucode as well: &info stored or
 * popped before/after the copy, DUP across it, alignments, swapped operands, a second copy.
 * Other ugen builds, run on our ucode: MIPS 2.10's and IDO 4.0.1's order is ours. MIPS 2.0's
 * is the ROM's (it holds the scratch during the copy and releases it first), and with it every
 * register agrees, but 2.0 moves the last halfword through the scratch (`lhu $t0`) where the
 * ROM and 2.11 use $at, so no ugen at hand produces the ROM's words (2.0 for the whole file:
 * 30 edits, and four other functions break).
 * C tried, all with our order or other code: the copy as *&info, info_in[0], with casts, a
 * pointer local on either side, in a comma expression, an if/for/do/switch/block, behind a
 * label or goto, as the value of an outer expression, `(info = *info_in).tpage`, a conditional
 * source, chained `info2 = info = *info_in`; the two copies swapped or joined; fields copied one
 * by one; info as a union, an int array, volatile or global; sizes 4..16 (above 16 the copy is
 * a loop); the mode tests as else-if, `!img.mode`, `0 == img.mode`, braced or on one line;
 * every declaration order with and without dead locals; dead statements (`;`, `if (0) ;`,
 * `while (0) ;`, `info;`, `&info;` ...) at every position; uopt's and ugen's options. A random
 * search over some 3,000 combinations of these found none with the ROM's order at the ROM's length.
 * This is the only copy of 16 bytes or less in the v1.0 image's own code. */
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
