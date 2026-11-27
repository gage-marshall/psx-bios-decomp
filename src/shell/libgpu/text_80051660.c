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

extern int func_8004F020(void);
extern void (*D_80079338)();    /* library printf hook */
extern char D_8007939C[], D_800793B4[], D_800793CC[], D_800793DC[], D_800793F4[], D_80079404[];
extern char D_8007941C[], D_80079428[], D_80079434[], D_80079450[], D_8007946C[], D_80079488[];
extern char D_800794A4[], D_800794B0[];

#define getaddr(p)      ((*(u32 *)(p) << 8) >> 8)
#define setaddr(p, a)   (*(u32 *)(p) = ((((a) ^ *(u32 *)(p)) << 8) >> 8) ^ *(u32 *)(p))

int func_80051660(int a0, int a1, int a2, int a3)
{
    int v;

    if (func_8004F020() != 0)
        v = ((a0 & 3) << 9) | ((a1 & 3) << 7) | ((a3 & 0x300) >> 3) | ((a2 & 0x3FF) >> 6);
    else
        v = ((a0 & 3) << 7) | ((a1 & 3) << 5) | ((a3 & 0x100) >> 4) | ((a2 & 0x3FF) >> 6);
    return v & 0xFFFF;
}

int func_80051700(int x, int y)
{
    return ((y << 6) | ((x >> 4) & 0x3F)) & 0xFFFF;
}

void func_80051718(u16 t)
{
    if (func_8004F020() != 0)
        D_80079338(D_8007939C, (t >> 9) & 3, (t >> 7) & 3, (t << 6) & 0x7C0, (t << 3) & 0x300);
    else
        D_80079338(D_800793B4, (t >> 7) & 3, (t >> 5) & 3, (t << 6) & 0x7C0, (t << 4) & 0x100);
}

void func_800517C0(u16 c)
{
    D_80079338(D_800793CC, (c & 0x3F) << 4, c >> 6);
}

u32 func_800517FC(u32 *p)
{
    return getaddr(p) | 0x80000000;
}

int func_80051814(u32 *p)
{
    return getaddr(p) == 0xFFFFFF;
}

void func_80051834(u32 *ot, u32 *p)
{
    setaddr(p, getaddr(ot));
    setaddr(ot, (u32)p);
}

void func_80051878(u32 *ot, u32 p, u32 *q)
{
    setaddr(q, getaddr(ot));
    setaddr(ot, p);
}

void func_800518BC(u32 *a, u32 *b)
{
    setaddr(a, getaddr(b));
}

void func_800518E4(u32 *p)
{
    *p = (*p & 0xFF000000) | 0xFFFFFF;
}

/* NON_MATCHING: the clear branch is ROM-compiled as `and` with -3 held in a register (not folded to andi 0xFD) */
void func_80051904(PRIM *p, int on)
{
    on ? (p->code |= 2) : (p->code &= ~2);
}

/* NON_MATCHING: same as func_80051904 (mask -2 not folded to andi 0xFE) */
void func_80051940(PRIM *p, int on)
{
    on ? (p->code |= 1) : (p->code &= ~1);
}

void func_8005197C(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x4000000; p->code = 0x20;
}

void func_800519A4(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x7000000; p->code = 0x24;
}

void func_800519CC(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x6000000; p->code = 0x30;
}

void func_800519F4(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x9000000; p->code = 0x34;
}

void func_80051A1C(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x5000000; p->code = 0x28;
}

void func_80051A44(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x9000000; p->code = 0x2C;
}

void func_80051A6C(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x8000000; p->code = 0x38;
}

void func_80051A94(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0xC000000; p->code = 0x3C;
}

void func_80051ABC(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x3000000; p->code = 0x74;
}

void func_80051AE4(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x3000000; p->code = 0x7C;
}

void func_80051B0C(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x4000000; p->code = 0x64;
}

void func_80051B34(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x2000000; p->code = 0x68;
}

void func_80051B5C(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x2000000; p->code = 0x70;
}

void func_80051B84(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x2000000; p->code = 0x78;
}

void func_80051BAC(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x3000000; p->code = 0x60;
}

void func_80051BD4(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x3000000; p->code = 0x2;
}

void func_80051BFC(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x3000000; p->code = 0x40;
}

void func_80051C24(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x4000000; p->code = 0x50;
}

void func_80051C4C(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x5000000; p->code = 0x48;
}

void func_80051C74(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x7000000; p->code = 0x58; p->w[5] = 0x55555555;
}

void func_80051CA8(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x6000000; p->code = 0x4C; p->w[4] = 0x55555555;
}

void func_80051CDC(PRIM *p)
{
    p->tag = (p->tag & 0xFFFFFF) | 0x9000000; p->code = 0x5C; p->w[7] = 0x55555555;
}

/* NON_MATCHING: register allocation only (la/top/n land in different registers) */
int func_80051D10(u32 *a, u32 *b)
{
    u32 la, top;
    int n;

    la = *a;
    top = la >> 24;
    n = (top & 0xFF) + ((*b >> 24) & 0xFF) + 1;
    if (n > 0x20)
        return -1;
    *a = (((n & 0xFF) ^ top) << 24) ^ la;
    *b = 0;
    return 0;
}

void func_80051D68(DISPENV *e)
{
    u16 t;

    D_80079338(D_800793DC, e->disp.x, e->disp.y, e->disp.w, e->disp.h);
    D_80079338(D_800793F4, e->ox, e->oy);
    D_80079338(D_80079404, e->screen.x, e->screen.y, e->screen.w, e->screen.h);
    D_80079338(D_8007941C, e->isinter);
    D_80079338(D_80079428, e->isrgb24);
    if (func_8004F020() != 0) {
        t = e->tpage;
        D_80079338(D_80079434, (t >> 9) & 3, (t >> 7) & 3, (t << 6) & 0x7C0, (t << 3) & 0x300);
    } else {
        t = e->tpage;
        D_80079338(D_80079450, (t >> 7) & 3, (t >> 5) & 3, (t << 6) & 0x7C0, (t << 4) & 0x100);
    }
}

void func_80051EB4(DRAWENV *e)
{
    D_80079338(D_8007946C, e->clip.x, e->clip.y, e->clip.w, e->clip.h);
    D_80079338(D_80079488, e->tw.x, e->tw.y, e->tw.w, e->tw.h);
    D_80079338(D_800794A4, e->dtd);
    D_80079338(D_800794B0, e->dfe);
}
