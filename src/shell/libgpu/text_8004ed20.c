/*
 * libgpu: Sony's GPU library (ResetGraph, DrawSync, LoadImage/StoreImage, ClearOTag, DrawPrim,
 * PutDrawEnv/PutDispEnv, ...). The GPU is driven through the function table D_8007928C
 * (chosen by the BIOS for the installed GPU type); D_80079294 is the GPU type, D_80079298
 * the "reverse" flag, D_80079290 the debug level.
 */
#include "common.h"

typedef struct {
    int (*f0)();
    void (*f1)();
    void (*f2)();
    int f3;
    void (*f4)();
    int (*f5)();
    int f6, f7, f8;
    int (*f9)();
    int (*f10)();
    int (*f11)();
    int (*f12)();
    int (*f13)();
    int (*f14)();
    void (*f15)();
} GPUFUNCS;

/* static: file-local (uopt then allocates its loads from $v0; pattern card 9) */
static GPUFUNCS *D_8007928C;
extern int D_80079290, D_80079294, D_80079298;
extern void (*D_8007929C)();
extern char D_800792A0[], D_800792CC[];
extern void (*D_80079338)();
extern char D_800DDE60[], D_800DDEC0[];

extern void func_8005ABB0(), func_8005A090(), func_8005A0F0();
extern void func_80050AAC(), func_800513FC(), func_80052258(), func_80052014();
extern int func_80050138();

void func_8004ED20(arg0)
    int arg0;
{
    func_8005ABB0(arg0 & 0xFFFFFF);
}

int func_8004ED4C(mode)
    int mode;
{
    int v;

    switch (mode & 3) {
    case 0:
        func_8005A090();
        func_8005A0F0(2, D_8007928C->f9);
        func_8004ED20(D_8007928C);
        D_80079294 = D_8007928C->f13(0);
        func_80050AAC();
        break;
    case 1:
    case 2:
        D_80079294 = D_8007928C->f13(1);
        break;
    case 3:
        D_80079294 = D_8007928C->f13(1);
        break;
    }
    v = D_80079298 ? 0x80 : 0;
    D_8007928C->f4(v | D_8007928C->f10(8) | 0x08000000);
    if (mode & 8) {
        D_80079294 = 2;
        D_8007928C->f4(D_80079298 ? 0x20000501 : 0x20000504);
    }
}

int func_8004EEF0(arg0)
    int arg0;
{
    int old, v;

    old = D_80079298;
    D_80079298 = arg0;
    v = arg0 ? 0x80 : 0;
    D_8007928C->f4(v | D_8007928C->f10(8) | 0x08000000);
    if (D_80079294 == 2) {
        v = D_80079298 ? 0x20000501 : 0x20000504;
        D_8007928C->f4(v);
    }
    return old;
}

int func_8004EFC0(arg0)
    int arg0;
{
    int old;

    old = D_80079290;
    D_80079290 = arg0;
    if (arg0 != 0) {
        D_80079338(D_800792A0, arg0, D_80079294, D_80079298);
    }
    return old;
}

int func_8004F020()
{
    return D_80079294;
}

int func_8004F030()
{
    return D_80079290;
}

void (*func_8004F040(arg0))()
    void (*arg0)();
{
    void (*old)();

    old = D_8007929C;
    D_8007929C = arg0;
    return old;
}

void func_8004F058(arg0)
    int arg0;
{
    D_8007928C->f4(arg0 ? 0x03000000 : 0x03000001);
}

void func_8004F0A0()
{
    D_8007928C->f15();
}

/* NON_MATCHING: register choice only (9 diffs): ROM keeps the function-table pointer D_8007928C in v0 and the call target in t9, mine uses t6/t2; r/g/b as unsigned char parameters reproduce the ROM's entry masking */
void func_8004F0D0(arg0, r, g, b)
    int arg0;
    unsigned char r, g, b;
{
    D_8007928C->f2(D_8007928C->f3, arg0, 8, (b << 16) | (g << 8) | r);
}

/* NON_MATCHING: register choice only: ROM loads the function-table pointer D_8007928C into v0, mine into a temp (5 diffs) */
void func_8004F124(arg0, arg1)
    int arg0, arg1;
{
    D_8007928C->f2(D_8007928C->f8, arg0, 8, arg1);
}

/* NON_MATCHING: register choice only: ROM loads the function-table pointer D_8007928C into v0, mine into a temp (5 diffs) */
void func_8004F160(arg0, arg1)
    int arg0, arg1;
{
    D_8007928C->f2(D_8007928C->f7, arg0, 8, arg1);
}

/* NON_MATCHING: register choice only (5 diffs): ROM loads the function-table pointer D_8007928C into v0, mine into a temp */
void func_8004F19C(rect, x, y)
    int *rect;
    int x, y;
{
    int cmd[5];

    cmd[0] = 0x04FFFFFF;
    cmd[1] = 0x80000000;
    cmd[2] = rect[0];
    cmd[3] = (y << 16) | (x & 0xFFFF);
    cmd[4] = rect[1];
    D_8007928C->f2(D_8007928C->f6, cmd, 0x14, 0);
}

typedef struct {
    unsigned addr : 24;
    unsigned len : 8;
} P_TAG;

#define setaddr(p, a) (((P_TAG *)(p))->addr = (unsigned long)(a))
#define setlen(p, l) (*(unsigned long *)(p) = (*(unsigned long *)(p) & 0xFFFFFF) | ((l) << 24))

typedef struct {
    short x, y, w, h;
} RECT;

typedef struct {
    RECT disp;
    RECT screen;
    unsigned char isinter, isrgb24, pad0, pad1;
} DISPENV;

typedef struct {
    RECT clip;
    short ofs[2];
    RECT tw;
    unsigned short tpage;
    unsigned char dtd, dfe, isbg, r0, g0, b0;
    unsigned long dr_env[0x10];
} DRAWENV;

extern int func_8004FE90(), func_8004FF7C(), func_80050068(), func_800500C0(), func_8004FDF8();
extern void func_8004FAF4();

unsigned long *func_8004F214(ot, n)
    unsigned long *ot;
    int n;
{
    n--;
    while (n != 0) {
        setlen(ot, 0);
        setaddr(ot, ot + 1);
        ot++;
        n--;
    }
    *ot = 0xFFFFFF;
    return ot;
}

int func_8004F364(arg0)
    int arg0;
{
    D_8007928C->f11(arg0);
    return arg0;
}

void func_8004F398(p)
    unsigned long *p;
{
    if (D_80079290 != 0) {
        func_80052258(D_800792CC, p);
    }
    D_8007928C->f15(0);
    D_8007928C->f5(p + 1, (*p >> 24) & 0xFF);
}

void func_8004F410(ot)
    unsigned long *ot;
{
    if (D_80079290 != 0) {
        func_80052014(ot);
    } else {
        D_8007928C->f1(D_8007928C->f6, ot, 0);
    }
}

/* NON_MATCHING: register choice only: ROM loads the function-table pointer D_8007928C into v0, mine into a temp (11 diffs) */
DRAWENV *func_8004F464(env)
    DRAWENV *env;
{
    func_8004FAF4(env->dr_env, env);
    *env->dr_env = (*env->dr_env & 0xFF000000) | 0xFFFFFF;
    D_8007928C->f1(D_8007928C->f6, env->dr_env, 0);
    func_800513FC(D_800DDE60, env, 0x5C);
    return env;
}

DRAWENV *func_8004F4EC(env)
    DRAWENV *env;
{
    func_800513FC(env, D_800DDE60, 0x5C);
    return env;
}

/* NON_MATCHING: 22 instructions differ, all register choice ($v1 vs $v0 for the clamp/lim temps, y2 spill slot 0x1c vs 0x18); same family as func_8004FE90 clamp-swap. Tried: dead locals at every position (0-2 ints/arrays), 81 clamp spellings (nested ternary/if-else/reversed per clamp), lim/w/h statement order */
/* GP1(08h) display mode bits */
#define GP1_HRES_256 0
#define GP1_VRES_240 0
#define GP1_VRES_480 0x04
#define GP1_INTERLACE_V 0x20

DISPENV *func_8004F51C(env)
    DISPENV *env;
{
    int cmd, c;
    int x1, y1, x2, y2, w, h, lim;

    cmd = 0x08000000;
    if (D_80079294 != 0) {
        c = ((env->disp.y & 0xFFF) << 12) | (func_80050138(env) & 0xFFF);
    } else {
        c = ((env->disp.y & 0x1FF) << 10) | (env->disp.x & 0x3FF);
    }
    D_8007928C->f4(c | 0x05000000);
    x1 = env->screen.x * 10 + 0x260;
    y1 = env->screen.y + 0x10;
    w = env->screen.w ? env->screen.w : 0x100;
    x2 = x1 + w * 10;
    h = env->screen.h ? env->screen.h : 0xF0;
    y2 = y1 + h;
    x1 = x1 < 0x1F4 ? 0x1F4 : (x1 > 0xCDA ? 0xCDA : x1);
    x2 = x2 < x1 + 0x50 ? x1 + 0x50 : (x2 > 0xCDA ? 0xCDA : x2);
    y1 = y1 < 0 ? 0 : (y1 > 0x137 ? 0x137 : y1);
    y2 = y2 < y1 ? y1 : (y2 > 0x137 ? 0x137 : y2);
    D_8007928C->f4(((x2 & 0xFFF) << 12) | 0x06000000 | (x1 & 0xFFF));
    D_8007928C->f4(((y2 & 0x3FF) << 10) | 0x07000000 | (y1 & 0x3FF));
    if (env->pad0 == 1) {
        cmd = 0x08000008;
    }
    if (env->isrgb24) {
        cmd |= 0x10;
    }
    if (env->isinter) {
        cmd |= 0x20;
    }
    if (D_80079298) {
        cmd |= 0x80;
    }
    if (env->disp.w < 0x119) {
        cmd |= GP1_HRES_256;
    } else if (env->disp.w < 0x161) {
        cmd |= 1;
    } else if (env->disp.w < 0x191) {
        cmd |= 0x40;
    } else if (env->disp.w < 0x231) {
        cmd |= 2;
    } else {
        cmd |= 3;
    }
    lim = env->pad0 ? 0x120 : 0x100;
    if (lim >= env->disp.h) cmd |= GP1_VRES_240; else cmd |= GP1_VRES_480 | GP1_INTERLACE_V;
    D_8007928C->f4(cmd);
    func_800513FC(D_800DDEC0, env, 0x14);
    return env;
}

DISPENV *func_8004F868(env)
    DISPENV *env;
{
    func_800513FC(env, D_800DDEC0, 0x14);
    return env;
}

int func_8004F898()
{
    return (D_8007928C->f14() & 0x80000000) ? 1 : 0;
}

void func_8004F8E4(p, tw)
    unsigned long *p;
    RECT *tw;
{
    setlen(p, 2);
    p[1] = func_800500C0(tw);
    p[2] = 0;
}

void func_8004F938(p, r)
    unsigned long *p;
    RECT *r;
{
    setlen(p, 2);
    p[1] = func_8004FE90(r->x, r->y);
    p[2] = func_8004FF7C(r->x + r->w - 1, r->y + r->h - 1);
}

void func_8004F9C8(p, r)
    unsigned long *p;
    RECT *r;
{
    setlen(p, 2);
    p[1] = func_80050068(r->x, r->y);
    p[2] = 0;
}

void func_8004FA24(p, a, b)
    unsigned long *p;
    int a, b;
{
    setlen(p, 2);
    p[1] = (a ? 2 : 0) | 0xE6000000 | (b ? 1 : 0);
    p[2] = 0;
}

void func_8004FA7C(p, dfe, dtd, tpage, tw)
    unsigned long *p;
    int dfe, dtd;
    int tpage;
    RECT *tw;
{
    setlen(p, 2);
    p[1] = func_8004FDF8(dfe, dtd, tpage & 0xFFFF);
    p[2] = func_800500C0(tw);
}

/* NON_MATCHING: 191 diffs; ROM keeps env/len/dr in s0/s1/s2 and p in v1 (spilled round each call at 0x2C), mine spills dr/len/p and takes one saved register (size 0x314 vs 0x304) */
void func_8004FAF4(dr, env)
    unsigned long *dr;
    DRAWENV *env;
{
    unsigned long *p;
    int len;
    RECT r;

    dr[1] = func_8004FE90(env->clip.x, env->clip.y);
    len = 2;
    p = dr + len;
    *p++ = func_8004FF7C(env->clip.x + env->clip.w - 1, env->clip.y + env->clip.h - 1);
    len++;
    *p++ = func_80050068(env->ofs[0], env->ofs[1]);
    len++;
    *p++ = func_8004FDF8(env->dfe, env->dtd, env->tpage);
    len++;
    *p++ = func_800500C0(&env->tw);
    len++;
    *p++ = 0xE6000000;
    len++;
    len++;
    if (env->isbg) {
        r.x = env->clip.x;
        r.y = env->clip.y;
        r.w = env->clip.w;
        r.h = env->clip.h;
        r.w = r.w < 0 ? 0 : (r.w > 0x3FF ? 0x3FF : r.w);
        r.h = r.h < 0 ? 0 : ((D_80079294 ? 0x3FF : 0x1FF) < r.h ? (D_80079294 ? 0x3FF : 0x1FF) : r.h);
        if ((r.x & 0x3F) == 0 && (r.w & 0x3F) == 0) {
            *p++ = (env->b0 << 16) | 0x02000000 | (env->g0 << 8) | env->r0;
            len++;
            *p++ = *(unsigned long *)&r.x;
            len++;
            *p++ = *(unsigned long *)&r.w;
            len++;
        } else {
            r.x -= env->ofs[0];
            r.y -= env->ofs[1];
            *p++ = (env->b0 << 16) | 0x60000000 | (env->g0 << 8) | env->r0;
            len++;
            *p++ = *(unsigned long *)&r.x;
            len++;
            *p++ = *(unsigned long *)&r.w;
            r.x += env->ofs[0];
            len++;
            r.y += env->ofs[1];
            len++;
        }
    }
    setlen(dr, len - 1);
}

int func_8004FDF8(dfe, dtd, tpage)
    int dfe, dtd;
    unsigned short tpage;
{
    if (D_80079294 != 0) {
        return (dtd ? 0x800 : 0) | 0xE1000000 | (dfe ? 0x1000 : 0) | (tpage & 0x27FF);
    }
    return (dtd ? 0x200 : 0) | 0xE1000000 | (dfe ? 0x400 : 0) | (tpage & 0x1FF);
}

/* NON_MATCHING: 11 diffs; D_80079294 copied into g first (18 -> 11). Left: ROM's x-clamp temp is v0, y clamp uses lim=v1 and a separate result temp a2, mine v1/a1/v1 */
int func_8004FE90(x, y)
    short x, y;
{
    int g;

    g = D_80079294;
    x = x < 0 ? 0 : (x > 0x3FF ? 0x3FF : x);
    y = y < 0 ? 0 : ((g ? 0x3FF : 0x1FF) < y ? (g ? 0x3FF : 0x1FF) : y);
    if (g != 0) {
        return ((y & 0xFFF) << 12) | 0xE3000000 | (x & 0xFFF);
    }
    return ((y & 0x3FF) << 10) | 0xE3000000 | (x & 0x3FF);
}

/* NON_MATCHING: 11 diffs; same residue as func_8004FE90 (g copy first: 18 -> 11) */
int func_8004FF7C(x, y)
    short x, y;
{
    int g;

    g = D_80079294;
    x = x < 0 ? 0 : (x > 0x3FF ? 0x3FF : x);
    y = y < 0 ? 0 : ((g ? 0x3FF : 0x1FF) < y ? (g ? 0x3FF : 0x1FF) : y);
    if (g != 0) {
        return ((y & 0xFFF) << 12) | 0xE4000000 | (x & 0xFFF);
    }
    return ((y & 0x1FF) << 10) | 0xE4000000 | (x & 0x3FF);
}

int func_80050068(x, y)
    short x, y;
{
    if (D_80079294 != 0) {
        return ((y & 0xFFF) << 12) | 0xE5000000 | (x & 0xFFF);
    }
    return ((y & 0x7FF) << 11) | 0xE5000000 | (x & 0x7FF);
}

int func_800500C0(tw)
    RECT *tw;
{
    int x, y, w, h;
    if (tw != NULL) {
        x = tw->x; w = tw->w; y = tw->y; h = tw->h;
        y = (y & 0xFF) >> 3;
        x = (x & 0xFF) >> 3;
        w = (~(w - 1) & 0xFF) >> 3;
        h = (~(h - 1) & 0xFF) >> 3;
        return (y << 15) | 0xE2000000 | (x << 10) | (h << 5) | w;
    }
    return 0;
}

/* GPU / DMA registers (pointers held in variables) */
static volatile unsigned long *D_800792E0;     /* GP0 */
static volatile unsigned long *D_800792E4;     /* GP1 / GPUSTAT */
static volatile unsigned long *D_800792E8;     /* DMA2 MADR */
static volatile unsigned long *D_800792EC;     /* DMA2 BCR */
static volatile unsigned long *D_800792F0;     /* DMA2 CHCR */
static volatile unsigned long *D_800792F4;     /* DMA6 MADR */
static volatile unsigned long *D_800792F8;     /* DMA6 BCR */
static volatile unsigned long *D_800792FC;     /* DMA6 CHCR */
static volatile unsigned long *D_80079300;     /* DPCR */
extern volatile int D_800792D8, D_800792DC;      /* GPU queue indices, shared with the DMA/interrupt side */
extern int D_80079304, D_80079DDC;
extern int D_800DEA9C;
extern unsigned long D_800DEA18[];
unsigned long D_800DE9D8[12] = { 0 };
extern char D_80079308[];
extern void func_8005ABC0(), func_80050B58(), func_80051318();
extern int func_80051330(), func_80050BB0(), func_80050C98(), func_80050DDC(), func_80050FBC();

typedef struct {
    int (*fn)();
    volatile int a1, a2;
    char saved[0x20];   /* 0x2C bytes in all */
} DRAWQ;

extern DRAWQ D_800DDED8[];

int func_80050138(rect)
    RECT *rect;
{
    switch (D_80079294) {
    case 0:
        return rect->x;
    case 1:
        return D_80079298 ? 0x400 - rect->x - rect->w : rect->x;
    case 2:
        return D_80079298 ? 0x400 - rect->x - rect->w / 2 : rect->x / 2;
    }
}

unsigned long func_8005021C()
{
    return *D_800792E4;
}

int func_80050234(a, n)
    int a, n;
{
    *D_80079300;
    *D_80079300 |= 0x08000000;
    *D_800792FC = 0;
    *D_800792F4 = a + n * 4 - 4;
    *D_800792F8 = n;
    *D_800792FC = 0x11000002;
    func_80051318();
    while (*D_800792FC & 0x01000000) {
        if (func_80051330() != 0) {
            return -1;
        }
    }
    return n;
}

/* NON_MATCHING: 40 diffs; structure matches (nested-ternary clamps, defined D_800DE9D8 shares one lui); ROM shares the lui only between stores that are adjacent in the instruction stream, h clamp temp uses v1 vs v0 */
int func_80050310(rect, rgb)
    RECT *rect;
    int rgb;
{
    RECT r;

    r.x = rect->x;
    r.y = rect->y;
    r.w = rect->w;
    r.h = rect->h;
    r.w = r.w < 0 ? 0 : (r.w > 0x3FF ? 0x3FF : r.w);
    r.h = r.h < 0 ? 0 : ((D_80079294 ? 0x3FF : 0x1FF) < r.h ? (D_80079294 ? 0x3FF : 0x1FF) : r.h);
    if ((r.x & 0x3F) != 0 || (r.w & 0x3F) != 0) {
        D_800DE9D8[0] = ((unsigned long)&D_800DE9D8[8] & 0xFFFFFF) | 0x07000000;
        D_800DE9D8[1] = 0xE3000000;
        D_800DE9D8[2] = 0xE4FFFFFF;
        D_800DE9D8[3] = 0xE5000000;
        D_800DE9D8[4] = 0xE6000000;
        D_800DE9D8[5] = (rgb & 0xFFFFFF) | 0x60000000;
        D_800DE9D8[6] = *(unsigned long *)&r.x;
        D_800DE9D8[7] = *(unsigned long *)&r.w;
        D_800DE9D8[8] = 0x03FFFFFF;
        D_800DE9D8[9] = func_80050BB0(3) | 0xE3000000;
        D_800DE9D8[10] = func_80050BB0(4) | 0xE4000000;
        D_800DE9D8[11] = func_80050BB0(5) | 0xE5000000;
    } else {
        D_800DE9D8[0] = 0x04FFFFFF;
        D_800DE9D8[1] = 0xE6000000;
        D_800DE9D8[2] = (rgb & 0xFFFFFF) | 0x02000000;
        D_800DE9D8[3] = *(unsigned long *)&r.x;
        D_800DE9D8[4] = *(unsigned long *)&r.w;
    }
    func_80050B58(D_800DE9D8);
    return 0;
}

/* NON_MATCHING: 54 diffs; register numbering only (ROM: GP0 pointer a1, count a2, n a0; mine a0/a1/v1) and one saved register fewer (size 0x2ac vs 0x2b0) */
int func_80050554(rect, p)
    RECT *rect;
    unsigned long *p;
{
    int cnt;
    int unused[2];
    int hi;
    RECT r;
    int n;

    hi = 0;
    r.x = rect->x;
    r.y = rect->y;
    r.w = rect->w;
    r.h = rect->h;
    r.w = r.w < 0 ? 0 : (r.w > 0x3FF ? 0x3FF : r.w);
    r.h = r.h < 0 ? 0 : ((D_80079294 ? 0x3FF : 0x1FF) < r.h ? (D_80079294 ? 0x3FF : 0x1FF) : r.h);
    if (r.x >= 0x400) {
        r.x = (r.x - 0x400) / 2;
        hi = 1;
    }
    cnt = (r.w * r.h + 1) / 2;
    func_80051318();
    while (!(*D_800792E4 & 0x04000000)) {
        if (func_80051330() != 0) {
            break;
        }
    }
    *D_800792E0 = 0x01000000;
    if (hi != 0) {
        *D_800792E0 = 0xB0000000;
    } else {
        *D_800792E0 = 0xA0000000;
    }
    *D_800792E0 = *(unsigned long *)&r.x;
    *D_800792E0 = *(unsigned long *)&r.w;
    n = cnt % 16;
    while (n--) {
        *D_800792E0 = *p++;
    }
    if (cnt / 16 != 0) {
        *D_800792E4 = 0x04000002;
        *D_80079300 |= 0x800;
        *D_800792E8 = (unsigned long)p;
        *D_800792EC = ((cnt / 16) << 16) | 0x10;
        *D_800792F0 = 0x01000201;
    }
    return 0;
}

/* NON_MATCHING: 72 diffs; same register-numbering residue as func_80050554 (size 0x2a4 vs 0x2a8) */
int func_80050804(rect, p)
    RECT *rect;
    unsigned long *p;
{
    RECT r;
    int cnt;
    int unused[2];
    int n;

    r.x = rect->x;
    r.y = rect->y;
    r.w = rect->w;
    r.h = rect->h;
    r.w = r.w < 0 ? 0 : (r.w > 0x3FF ? 0x3FF : r.w);
    r.h = r.h < 0 ? 0 : ((D_80079294 ? 0x3FF : 0x1FF) < r.h ? (D_80079294 ? 0x3FF : 0x1FF) : r.h);
    cnt = (r.w * r.h + 1) / 2;
    if (cnt == 0) {
        return -1;
    }
    while (!(*D_800792E4 & 0x04000000)) {
        if (func_80051330() != 0) {
            break;
        }
    }
    *D_800792E0 = 0x01000000;
    *D_800792E0 = 0xC0000000;
    *D_800792E0 = *(unsigned long *)&r.x;
    *D_800792E0 = *(unsigned long *)&r.w;
    while (!(*D_800792E4 & 0x08000000)) {
    }
    n = cnt % 16;
    while (n--) {
        *p++ = *D_800792E0;
    }
    if (cnt / 16 != 0) {
        *D_800792E4 = 0x04000003;
        *D_80079300 |= 0x800;
        *D_800792E8 = (unsigned long)p;
        *D_800792EC = ((cnt / 16) << 16) | 0x10;
        *D_800792F0 = 0x01000200;
    }
    return 0;
}

void func_80050AAC()
{
    func_8005ABC0(D_800DEA18, 0x84);
}

void func_80050AD4(v)
    unsigned long v;
{
    *D_800792E4 = v;
    D_800DEA18[v >> 24] = v & 0xFFFFFF;
}

unsigned long func_80050B04(i)
    int i;
{
    return D_800DEA18[i] | (i << 24);
}

int func_80050B20(p, n)
    unsigned long *p;
    int n;
{
    while (n--)
        *D_800792E0 = *p++;
    return 0;
}

/* NON_MATCHING: 21 diffs; ROM loads all the register pointers up front, mine loads each before its store */
void func_80050B58(p)
    unsigned long *p;
{
    *D_800792E4 = 0x04000002;
    *D_80079300 |= 0x800;
    *D_800792E8 = (unsigned long)p;
    *D_800792EC = 0;
    *D_800792F0 = 0x01000401;
}

int func_80050BB0(v)
    int v;
{
    *D_800792E4 = v | 0x10000000;
    return *D_800792E0 & 0xFFFFFF;
}

int func_80050BE0(v)
    int v;
{
    *D_800792E4 = v | 0x10000000;
    return *D_800792E0 & 0xFFFFFF;
}

void func_80050C10()
{
}

int func_80050C18(fn, a1, a2, a3)
    int (*fn)();
    int a1, a2, a3;
{
    func_800513FC(D_800DDED8[D_800792D8].saved, a1, a2);
    func_80050C98(fn, D_800DDED8[D_800792D8].saved, a3);
}

/* NON_MATCHING: 47 diffs; ring-buffer wait loop shape differs (size 0x104 vs 0x144) */
int func_80050C98(fn, a1, a2)
    int (*fn)();
    int a1, a2;
{
    int next;

    next = (D_800792D8 + 1) & 0x3F;
    func_80051318();
    if (next == D_800792DC) {
        while (1) {
            if (func_80051330() != 0) {
                return -1;
            }
            if (next != D_800792DC) {
                break;
            }
        }
    }
    D_800DDED8[D_800792D8].fn = fn;
    D_800DDED8[D_800792D8].a1 = a1;
    D_800DDED8[D_800792D8].a2 = a2;
    D_800792D8 = next;
    if (!(*D_800792F0 & 0x01000000)) {
        func_80050DDC();
    }
    return (D_800792D8 - D_800792DC) & 0x3F;
}

/* NON_MATCHING: 55 diffs; same logic and size within 2 insns (0x1d8 vs 0x1e0): as1 hoists the three
   volatile reloads of D_800792DC above the entry loads, ROM keeps them interleaved. The queue
   indices D_800792D8/D_800792DC are volatile (shared with the DMA/IRQ side). */
int func_80050DDC()
{
    int busy;

    if (D_80079304 != 0) {
        return -1;
    }
    D_80079304 = 1;
    func_80051318();
    for (;;) {
        if (*D_800792F0 & 0x01000000) {
            busy = 1;
            break;
        }
        if (D_800792D8 == D_800792DC) {
            busy = 0;
            break;
        }
        while (!(*D_800792E4 & 0x10000000)) {
            if (func_80051330() != 0) {
                break;
            }
        }
        *D_800792E4 = 0x04000000;
        D_800DDED8[D_800792DC].fn(D_800DDED8[D_800792DC].a1, D_800DDED8[D_800792DC].a2);
        D_800792DC = (D_800792DC + 1) & 0x3F;
    }
    D_80079304 = 0;
    if (busy == 0 && D_8007929C != NULL) {
        D_8007929C();
    }
    return busy;
}

/* NON_MATCHING: 55 diffs; switch lowering differs (size 0x100 vs 0xf4) */
int func_80050FBC(mode)
    int mode;
{
    switch (mode) {
    case 0:
        *D_800792F0 = 0x401;
        *D_800792E4 = 0;
        D_800792DC = 0;
        D_800792D8 = D_800792DC;
        break;
    case 1:
        *D_800792F0 = 0x401;
        *D_800792E4 = 0x04000000;
        *D_800792E4 = 0x02000000;
        *D_800792E4 = 0x01000000;
        D_800792DC = 0;
        D_800792D8 = D_800792DC;
        break;
    }
    *D_800792E0 = (*D_800792E4 & 0x3FFF) | 0xE1001000;
    *D_800792E0;
    return (*D_800792E4 & 0x1000) ? 1 : 0;
}

/* NON_MATCHING: size now equal (0x268): the ROM falls off the end of the mode == 0 branch (no `return 0`, v0 is left holding the GPUSTAT pointer), so the rest is an else. Left: the 3 saved-register slots sit 4 bytes lower than the ROM's (ROM has a 4-byte hole at sp+24, same frame 0x28). A dead local gives the ROM's slots but frame 0x30; ?: tails, block-scope dead locals, call-result locals tried */
int func_800510B0(mode)
    int mode;
{
    if (mode == 0) {
        func_80051318();
        while (D_800792D8 != D_800792DC) {
            if (func_80051330() != 0) {
                return -1;
            }
            if (!(*D_800792F0 & 0x01000000)) {
                func_80050DDC();
            }
        }
        for (;;) {
            if (func_80051330() != 0) {
                return -1;
            }
            if (!(*D_800792E4 & 0x60000000)) {
                if (*D_800792E4 & 0x10000000) {
                    break;
                }
                continue;
            }
            if (!(*D_800792F0 & 0x01000000)) {
                *D_800792E4 = 0x04000000;
                break;
            }
        }
        while (!(*D_800792E4 & 0x04000000)) {
            if (func_80051330() != 0) {
                return -1;
            }
        }
    } else {
        if (D_800792D8 != D_800792DC) {
            return (D_800792D8 - D_800792DC) & 0x3F;
        }
        if (!(*D_800792E4 & 0x10000000)) {
            return 1;
        }
        if (*D_800792E4 & 0x04000000) {
            return 1;
        }
        return 0;
    }
}

void func_80051318()
{
    D_800DEA9C = D_80079DDC + 0xF0;
}

int func_80051330()
{
    unsigned long s;            /* GPU status, read once for the busy flag */

    if (D_800DEA9C < D_80079DDC) {
        s = *D_800792E4;
        func_8005A950(D_80079308, D_800792D8, D_800792DC,
                      (s & 0x04000000) ? 1 : 0,
                      (*D_800792F0 & 0x01000000) ? 1 : 0, *D_800792E8);
        func_80050FBC(1);
        return -1;
    }
    return 0;
}

void func_800513FC(dst, src, n)
    unsigned char *dst, *src;
    int n;
{
    while (n-- != 0)
        *dst++ = *src++;
    return;
}

void func_8005142C()
{
}
