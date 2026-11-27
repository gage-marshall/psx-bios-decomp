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

extern GPUFUNCS *D_8007928C;
extern int D_80079290, D_80079294, D_80079298;
extern void (*D_8007929C)();
extern char D_800792A0[], D_800792CC[];
extern void (*D_80079338)();
extern char D_800DDE60[], D_800DDEC0[];

extern void func_8005ABB0(), func_8005A090(), func_8005A0F0();
extern void func_80050AAC(), func_800513FC(), func_80052258(), func_80052014();
extern short func_80050138();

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

/* NON_MATCHING: register choice only: ROM loads the function-table pointer D_8007928C into v0, mine into a temp (6 diffs) */
int func_8004EEF0(arg0)
    int arg0;
{
    int old, v;

    old = D_80079298;
    D_80079298 = arg0;
    v = arg0 ? 0x80 : 0;
    D_8007928C->f4(v | D_8007928C->f10(8) | 0x08000000);
    if (D_80079294 == 2) {
        D_8007928C->f4(D_80079298 ? 0x20000501 : 0x20000504);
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

/* NON_MATCHING: register choice only: ROM loads the function-table pointer D_8007928C into v0, mine into a temp (21 diffs); also arg masking order */
void func_8004F0D0(arg0, arg1, arg2, arg3)
    int arg0, arg1, arg2, arg3;
{
    D_8007928C->f2(D_8007928C->f3, arg0, 8, ((arg3 & 0xFF) << 16) | ((arg2 & 0xFF) << 8) | (arg1 & 0xFF));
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

/* NON_MATCHING: register choice only: ROM loads the function-table pointer D_8007928C into v0, mine into a temp (21 diffs); ROM builds the packet in a different order */
void func_8004F19C(rect, x, y)
    int *rect;
    int x, y;
{
    int cmd[5];

    cmd[0] = 0x04FFFFFF;
    cmd[1] = 0x80000000;
    cmd[3] = (y << 16) | (x & 0xFFFF);
    cmd[2] = rect[0];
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

/* NON_MATCHING: register choice only: ROM loads the function-table pointer D_8007928C into v0, mine into a temp (17 diffs) (ROM also hoists ot into a1 before the branch) */
void func_8004F410(ot)
    unsigned long *ot;
{
    if (D_80079290 != 0) {
        func_80052014(ot, ot);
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

/* NON_MATCHING: 200 diffs; PutDispEnv recovered from asm, clamp/limit code not reproduced exactly (size 0x334 vs 0x34c) */
DISPENV *func_8004F51C(env)
    DISPENV *env;
{
    int cmd, c;
    int x1, y1, x2, y2, w, h, lim;

    if (D_80079294 != 0) {
        cmd = 0x08000000;
        c = ((env->disp.y & 0xFFF) << 12) | (func_80050138(env) & 0xFFF);
    } else {
        c = ((env->disp.y & 0x1FF) << 10) | (env->disp.x & 0x3FF);
    }
    cmd = 0x08000000;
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
    if (env->disp.w <= 0x118) {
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
    if (lim >= env->disp.h) {
    } else {
        cmd |= 0x24;
    }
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

/* NON_MATCHING: 189 diffs; SetDrawEnv recovered from asm, ROM keeps the length counter/pointer differently (size 0x318 vs 0x304) */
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
        r = env->clip;
        if (r.w < 0) {
            r.w = 0;
        } else {
            r.w = r.w >= 0x400 ? 0x3FF : r.w;
        }
        if (r.h < 0) {
            r.h = 0;
        } else {
            r.h = r.h > (D_80079294 ? 0x3FF : 0x1FF) ? (D_80079294 ? 0x3FF : 0x1FF) : r.h;
        }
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

/* NON_MATCHING: 18 diffs; register allocation of the clamp temporaries (ROM clamps y through a separate temp) */
int func_8004FE90(x, y)
    short x, y;
{
    x = x < 0 ? 0 : (x > 0x3FF ? 0x3FF : x);
    y = y < 0 ? 0 : ((D_80079294 ? 0x3FF : 0x1FF) < y ? (D_80079294 ? 0x3FF : 0x1FF) : y);
    if (D_80079294 != 0) {
        return ((y & 0xFFF) << 12) | 0xE3000000 | (x & 0xFFF);
    }
    return ((y & 0x3FF) << 10) | 0xE3000000 | (x & 0x3FF);
}

/* NON_MATCHING: 18 diffs; register allocation of the clamp temporaries (ROM clamps y through a separate temp) */
int func_8004FF7C(x, y)
    short x, y;
{
    x = x < 0 ? 0 : (x > 0x3FF ? 0x3FF : x);
    y = y < 0 ? 0 : ((D_80079294 ? 0x3FF : 0x1FF) < y ? (D_80079294 ? 0x3FF : 0x1FF) : y);
    if (D_80079294 != 0) {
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

/* NON_MATCHING: 24 diffs; ROM loads the four RECT fields in order y,h,x,w and schedules the masks differently */
int func_800500C0(tw)
    RECT *tw;
{
    if (tw != NULL) {
        return (((tw->y & 0xFF) >> 3) << 15) | 0xE2000000 | (((tw->x & 0xFF) >> 3) << 10)
            | (((~(tw->h - 1) & 0xFF) >> 3) << 5) | ((~(tw->w - 1) & 0xFF) >> 3);
    }
    return 0;
}

/* GPU / DMA registers (pointers held in variables) */
extern volatile unsigned long *D_800792E0;     /* GP0 */
extern volatile unsigned long *D_800792E4;     /* GP1 / GPUSTAT */
extern volatile unsigned long *D_800792E8;     /* DMA2 MADR */
extern volatile unsigned long *D_800792EC;     /* DMA2 BCR */
extern volatile unsigned long *D_800792F0;     /* DMA2 CHCR */
extern volatile unsigned long *D_800792F4;     /* DMA6 MADR */
extern volatile unsigned long *D_800792F8;     /* DMA6 BCR */
extern volatile unsigned long *D_800792FC;     /* DMA6 CHCR */
extern volatile unsigned long *D_80079300;     /* DPCR */
extern int D_800792D8, D_800792DC, D_80079304, D_80079DDC;
extern int D_800DEA9C;
extern unsigned long D_800DEA18[];
extern unsigned long D_800DE9D8[];
extern char D_80079308[];
extern void func_8005ABC0(), func_80050B58(), func_80051318();
extern int func_80051330(), func_80050BB0(), func_80050C98(), func_80050DDC(), func_80050FBC();

typedef struct {
    int (*fn)();
    int a1, a2;
    char saved[0x20];   /* 0x2C bytes in all */
} DRAWQ;

extern DRAWQ D_800DDED8[];

/* NON_MATCHING: 59 diffs; switch/ternary shape differs (size 0xf4 vs 0xe4) */
short func_80050138(rect)
    RECT *rect;
{
    switch (D_80079294) {
    case 0:
        return rect->x;
    case 1:
        if (D_80079298 != 0) {
            return -rect->x - rect->w + 0x400;
        }
        return rect->x;
    case 2:
        if (D_80079298 != 0) {
            return -rect->x - rect->w / 2 + 0x400;
        }
        return rect->x / 2;
    default:
        return D_80079294;
    }
}

unsigned long func_8005021C()
{
    return *D_800792E4;
}

/* NON_MATCHING: 51 diffs; volatile register pointers are reloaded differently (size 0xe4 vs 0xdc) */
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

/* NON_MATCHING: 128 diffs; packet-building order and hoisting of the register pointers differ (size 0x264 vs 0x244) */
int func_80050310(rect, rgb)
    RECT *rect;
    int rgb;
{
    RECT r;

    r.x = rect->x;
    r.y = rect->y;
    r.w = rect->w;
    r.h = rect->h;
    if (r.w < 0) {
        r.w = 0;
    } else {
        r.w = r.w >= 0x400 ? 0x3FF : r.w;
    }
    if (r.h < 0) {
        r.h = 0;
    } else {
        r.h = r.h > (D_80079294 ? 0x3FF : 0x1FF) ? (D_80079294 ? 0x3FF : 0x1FF) : r.h;
    }
    if ((r.x & 0x3F) == 0 && (r.w & 0x3F) == 0) {
        D_800DE9D8[0] = 0x04FFFFFF;
        D_800DE9D8[1] = 0xE6000000;
        D_800DE9D8[2] = (rgb & 0xFFFFFF) | 0x02000000;
        D_800DE9D8[3] = *(unsigned long *)&r.x;
        D_800DE9D8[4] = *(unsigned long *)&r.w;
    } else {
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
    }
    func_80050B58(D_800DE9D8);
    return 0;
}

/* NON_MATCHING: 208 diffs; ROM keeps the data pointer and the 0x04000000 constant in s1/s0 across the loops, mine spills (size 0x340 vs 0x2b0) */
int func_80050554(rect, p)
    RECT *rect;
    unsigned long *p;
{
    RECT r;
    int hi, cnt, n;

    hi = 0;
    r.x = rect->x;
    r.y = rect->y;
    r.w = rect->w;
    r.h = rect->h;
    if (r.w < 0) {
        r.w = 0;
    } else {
        r.w = r.w >= 0x400 ? 0x3FF : r.w;
    }
    if (r.h < 0) {
        r.h = 0;
    } else {
        r.h = r.h > (D_80079294 ? 0x3FF : 0x1FF) ? (D_80079294 ? 0x3FF : 0x1FF) : r.h;
    }
    if (r.x >= 0x400) {
        r.x = (r.x - 0x400) / 2;
        hi = 1;
    }
    cnt = (r.w * r.h + 1) / 2;
    func_80051318(hi);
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
    for (n = cnt % 16; n != 0; n--) {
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

/* NON_MATCHING: 182 diffs; same as func_80050554 (size 0x340 vs 0x2a8) */
int func_80050804(rect, p)
    RECT *rect;
    unsigned long *p;
{
    RECT r;
    int cnt, n;

    r.x = rect->x;
    r.y = rect->y;
    r.w = rect->w;
    r.h = rect->h;
    if (r.w < 0) {
        r.w = 0;
    } else {
        r.w = r.w >= 0x400 ? 0x3FF : r.w;
    }
    if (r.h < 0) {
        r.h = 0;
    } else {
        r.h = r.h > (D_80079294 ? 0x3FF : 0x1FF) ? (D_80079294 ? 0x3FF : 0x1FF) : r.h;
    }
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
    for (n = cnt % 16; n != 0; n--) {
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

/* NON_MATCHING: 10 diffs; ROM hoists the GP0 pointer load and has a second epilogue (size 0x34 vs 0x38) */
int func_80050B20(p, n)
    unsigned long *p;
    int n;
{
    while (n-- != 0) {
        *D_800792E0 = *p++;
    }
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

/* NON_MATCHING: 48 diffs; loop/exit structure differs (size 0x19c vs 0x1e0) */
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

/* NON_MATCHING: 141 diffs; DrawSync wait loops use different branch layout (size 0x254 vs 0x268) */
int func_800510B0(mode)
    int mode;
{
    volatile unsigned long *stat;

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
            stat = D_800792E4;
            if (!(*stat & 0x60000000)) {
                if (*stat & 0x10000000) {
                    break;
                }
                continue;
            }
            if (!(*D_800792F0 & 0x01000000)) {
                *stat = 0x04000000;
                break;
            }
        }
        while (!(*stat & 0x04000000)) {
            if (func_80051330() != 0) {
                return -1;
            }
        }
        return 0;
    }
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

void func_80051318()
{
    D_800DEA9C = D_80079DDC + 0xF0;
}

/* NON_MATCHING: 17 diffs; ROM loads all register pointers up front */
int func_80051330()
{
    if (D_800DEA9C < D_80079DDC) {
        func_8005A950(D_80079308, D_800792D8, D_800792DC,
                      (*D_800792E4 & 0x04000000) ? 1 : 0,
                      (*D_800792F0 & 0x01000000) ? 1 : 0, *D_800792E8);
        func_80050FBC(1);
        return -1;
    }
    return 0;
}

/* NON_MATCHING: 2 diffs; ROM runs the loop test (n--) before the pointer increments, plus a second return (size 0x30 vs 0x38) */
void func_800513FC(dst, src, n)
    unsigned char *dst, *src;
    int n;
{
    while (n-- != 0) {
        *dst = *src;
        dst++;
        src++;
    }
}
