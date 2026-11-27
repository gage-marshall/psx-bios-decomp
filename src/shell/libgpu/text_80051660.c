/*
 * libgpu: low-level GPU helpers (GetTPage/GetClut and their inverses, ordering-table linking,
 * primitive initialisers SetPoly*, SetLine*, SetSprt*, SetTile*, and TPage/CLUT/draw
 * environment dumps through the library's debug printf hook).
 */
#include "common.h"

typedef struct {
    s16 x, y, w, h;
} RECT;

typedef struct {
    RECT disp;      /* 0x00 */
    s16 ox, oy;     /* 0x08 */
    RECT screen;    /* 0x0C */
    u16 tpage;      /* 0x14 */
    u8 isinter;     /* 0x16 */
    u8 isrgb24;     /* 0x17 */
} DISPENV;

typedef struct {
    RECT clip;      /* 0x00 */
    RECT tw;        /* 0x08 */
    u8 dtd;         /* 0x10 */
    u8 dfe;         /* 0x11 */
} DRAWENV;

/* generic GPU primitive header: tag word (len in the top byte), colour, GP0 code */
typedef struct {
    u32 tag;
    u8 r0, g0, b0, code;
    u32 w[10];
} PRIM;

extern int GetGraphType(void);
extern void (*D_80079338)();    /* library printf hook */
extern char D_8007939C[], D_800793B4[], D_800793CC[], D_800793DC[], D_800793F4[], D_80079404[];
extern char D_8007941C[], D_80079428[], D_80079434[], D_80079450[], D_8007946C[], D_80079488[];
extern char D_800794A4[], D_800794B0[];

#define getaddr(p)      ((*(u32 *)(p) << 8) >> 8)
#define setaddr(p, a)   (*(u32 *)(p) = ((((a) ^ *(u32 *)(p)) << 8) >> 8) ^ *(u32 *)(p))
#define getlen(p)       (u8)(*(u32 *)(p) >> 24)
#define setlen(p, l)    (*(u32 *)(p) = (((((u8)(l) ^ (*(u32 *)(p) >> 24)) << 24))) ^ *(u32 *)(p))

int GetTPage(int a0, int a1, int a2, int a3)
{
    int v;

    if (GetGraphType() != 0)
        v = ((a0 & 3) << 9) | ((a1 & 3) << 7) | ((a3 & 0x300) >> 3) | ((a2 & 0x3FF) >> 6);
    else
        v = ((a0 & 3) << 7) | ((a1 & 3) << 5) | ((a3 & 0x100) >> 4) | ((a2 & 0x3FF) >> 6);
    return v & 0xFFFF;
}

int GetClut(int x, int y)
{
    return ((y << 6) | ((x >> 4) & 0x3F)) & 0xFFFF;
}

void DumpTPage(u16 t)
{
    if (GetGraphType() != 0)
        D_80079338(D_8007939C, (t >> 9) & 3, (t >> 7) & 3, (t << 6) & 0x7C0, (t << 3) & 0x300);
    else
        D_80079338(D_800793B4, (t >> 7) & 3, (t >> 5) & 3, (t << 6) & 0x7C0, (t << 4) & 0x100);
}

void DumpClut(u16 c)
{
    D_80079338(D_800793CC, (c & 0x3F) << 4, c >> 6);
}

u32 nextPrim(u32 *p)
{
    return getaddr(p) | 0x80000000;
}

int isendprim(u32 *p)
{
    return getaddr(p) == 0xFFFFFF;
}

void AddPrim(u32 *ot, u32 *p)
{
    setaddr(p, getaddr(ot));
    setaddr(ot, (u32)p);
}

void AddPrims(u32 *ot, u32 p, u32 *q)
{
    setaddr(q, getaddr(ot));
    setaddr(ot, p);
}

void CatPrim(u32 *a, u32 *b)
{
    setaddr(a, getaddr(b));
}

void TermPrim(u32 *p)
{
    *p = (*p & 0xFF000000) | 0xFFFFFF;
}

void SetSemiTrans(PRIM *p, int on)
{
    p->code = on ? (p->code | 2) : (p->code & ~2);
}

void SetShadeTex(PRIM *p, int on)
{
    p->code = on ? (p->code | 1) : (p->code & ~1);
}

void SetPolyF3(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x4000000; p->code = 0x20;
}

void SetPolyFT3(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x7000000; p->code = 0x24;
}

void SetPolyG3(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x6000000; p->code = 0x30;
}

void SetPolyGT3(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x9000000; p->code = 0x34;
}

void SetPolyF4(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x5000000; p->code = 0x28;
}

void SetPolyFT4(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x9000000; p->code = 0x2C;
}

void SetPolyG4(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x8000000; p->code = 0x38;
}

void SetPolyGT4(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0xC000000; p->code = 0x3C;
}

void SetSprt8(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x3000000; p->code = 0x74;
}

void SetSprt16(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x3000000; p->code = 0x7C;
}

void SetSprt(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x4000000; p->code = 0x64;
}

void SetTile1(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x2000000; p->code = 0x68;
}

void SetTile8(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x2000000; p->code = 0x70;
}

void SetTile16(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x2000000; p->code = 0x78;
}

void SetTile(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x3000000; p->code = 0x60;
}

void SetBlockFill(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x3000000; p->code = 0x2;
}

void SetLineF2(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x3000000; p->code = 0x40;
}

void SetLineG2(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x4000000; p->code = 0x50;
}

void SetLineF3(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x5000000; p->code = 0x48;
}

void SetLineG3(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x7000000; p->code = 0x58; p->w[5] = 0x55555555;
}

void SetLineF4(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x6000000; p->code = 0x4C; p->w[4] = 0x55555555;
}

void SetLineG4(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x9000000; p->code = 0x5C; p->w[7] = 0x55555555;
}

int MargePrim(u32 *a, u32 *b)
{
    int n;

    n = getlen(a) + getlen(b) + 1;
    if (n > 0x20)
        return -1;
    setlen(a, n);
    *b = 0;
    return 0;
}

void DumpDispEnv(DISPENV *e)
{
    u16 t;

    D_80079338(D_800793DC, e->disp.x, e->disp.y, e->disp.w, e->disp.h);
    D_80079338(D_800793F4, e->ox, e->oy);
    D_80079338(D_80079404, e->screen.x, e->screen.y, e->screen.w, e->screen.h);
    D_80079338(D_8007941C, e->isinter);
    D_80079338(D_80079428, e->isrgb24);
    if (GetGraphType() != 0) {
        t = e->tpage;
        D_80079338(D_80079434, (t >> 9) & 3, (t >> 7) & 3, (t << 6) & 0x7C0, (t << 3) & 0x300);
    } else {
        t = e->tpage;
        D_80079338(D_80079450, (t >> 7) & 3, (t >> 5) & 3, (t << 6) & 0x7C0, (t << 4) & 0x100);
    }
}

void DumpDrawEnv(DRAWENV *e)
{
    D_80079338(D_8007946C, e->clip.x, e->clip.y, e->clip.w, e->clip.h);
    D_80079338(D_80079488, e->tw.x, e->tw.y, e->tw.w, e->tw.h);
    D_80079338(D_800794A4, e->dtd);
    D_80079338(D_800794B0, e->dfe);
}
