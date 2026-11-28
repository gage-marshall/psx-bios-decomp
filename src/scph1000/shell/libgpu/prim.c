/*
 * shell/libgpu: prim.c 1.15 (1994) of the v1.x shells: GetTPage/GetClut, the TPage/CLUT dumps,
 * ordering-table linking and the primitive initialisers, as in the prim.c 1.1 (1995) of
 * src/shell/libgpu/prim.c, plus CheckPrim (the packet length check for each GP0 code; the
 * later library has it in otag.c). The environment dumps are in sys.c here.
 */
#include "common.h"

/* generic GPU primitive header: tag word (len in the top byte), colour, GP0 code */
typedef struct {
    u32 tag;
    u8 r0, g0, b0, code;
    u32 w[10];
} PRIM;

extern int GetGraphType(void);
extern void (*gpu_printf)();    /* library printf hook */
static char rcsid[] = "$Id: prim.c,v 1.15 1994/08/23 08:30:18 suzu Exp $";

#define getaddr(p)      ((*(u32 *)(p) << 8) >> 8)
#define setaddr(p, a)   (*(u32 *)(p) = ((((a) ^ *(u32 *)(p)) << 8) >> 8) ^ *(u32 *)(p))
#define getlen(p)       (u8)(*(u32 *)(p) >> 24)
#define getcode(p)      (((u8 *)(p))[7])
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
        gpu_printf("tpage: (%d,%d,%d,%d)\n", (t >> 9) & 3, (t >> 7) & 3, (t << 6) & 0x3FF, (t << 2) & 0x300);
    else
        gpu_printf("tpage: (%d,%d,%d,%d)\n", (t >> 7) & 3, (t >> 5) & 3, (t << 6) & 0x3FF, (t << 3) & 0x100);
}

void DumpClut(u16 c)
{
    gpu_printf("clut: (%d,%d)\n", (c & 0x3F) << 4, c >> 6);
}

u32 nextPrim(u32 *p)
{
    return getaddr(p) | 0x80000000;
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
    on ? (p->code = (u8)p->code | 2) : (p->code = (u8)p->code & ~2);
}

void SetShadeTex(PRIM *p, int on)
{
    on ? (p->code = (u8)p->code | 1) : (p->code = (u8)p->code & ~1);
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

/* the packet length each GP0 code needs (a primitive in an ordering table, a drawing
   environment command); prints and returns -1 for a bad one */
int CheckPrim(s, p)
    char *s;
    u32 *p;
{
    switch (getcode(p) & 0xE0) {
    case 0x00:
        switch (getcode(p)) {
        case 0x02:
            if (getlen(p) == 3) return 0;
        }
    case 0xE0:
        switch (getcode(p)) {
        case 0xE1:
            if (getlen(p) == 2) return 0;
        case 0xE3:
            if (getlen(p) == 8 || getlen(p) == 5) return 0;
        }
    default:
        switch (getcode(p) & 0xFC) {
        case 0x20: if (getlen(p) == 4) return 0;
        case 0x24: if (getlen(p) == 7) return 0;
        case 0x30: if (getlen(p) == 6) return 0;
        case 0x34: if (getlen(p) == 9) return 0;
        case 0x28: if (getlen(p) == 5) return 0;
        case 0x2C: if (getlen(p) == 9) return 0;
        case 0x38: if (getlen(p) == 8) return 0;
        case 0x3C: if (getlen(p) == 12) return 0;
        case 0x40: if (getlen(p) == 3) return 0;
        case 0x48: if (getlen(p) == 5) return 0;
        case 0x4C: if (getlen(p) == 6) return 0;
        case 0x50: if (getlen(p) == 4) return 0;
        case 0x58: if (getlen(p) == 7) return 0;
        case 0x5C: if (getlen(p) == 9) return 0;
        case 0x60: if (getlen(p) == 3) return 0;
        case 0x64: if (getlen(p) == 4) return 0;
        case 0x68: if (getlen(p) == 2) return 0;
        case 0x70: if (getlen(p) == 2) return 0;
        case 0x74: if (getlen(p) == 3) return 0;
        case 0x78: if (getlen(p) == 2) return 0;
        case 0x7C: if (getlen(p) == 3) return 0;
        }
    }
    gpu_printf("%s: bad primitive:addr=%08X,code=%02X,len=%d\n", s, p, getcode(p), getlen(p));
    return -1;
}
