/*
 * libgpu: Sony's GPU library (ResetGraph, DrawSync, LoadImage/StoreImage, ClearOTag, DrawPrim,
 * PutDrawEnv/PutDispEnv, ...). The GPU is driven through the function table D_8007928C
 * (chosen by the BIOS for the installed GPU type); D_80079294 is the GPU type, D_80079298
 * the "reverse" flag, D_80079290 the debug level.
 */
#include "common.h"

typedef struct {
    char *ver;          /* the library's version string */
    int (*f1)();
    int (*f2)();
    int (*f3)();
    void (*f4)();
    int (*f5)();
    void (*f6)();
    int (*f7)();
    int (*f8)();
    int (*f9)();
    unsigned long (*f10)();
    int (*f11)();
    int (*f12)();
    int (*f13)();
    unsigned long (*f14)();
    int (*f15)();
} GPUFUNCS;

unsigned long _status();
int _otc(), _clr(), _dws(), _drs(), _cwb();
int _param(), _addque2(), _addque(), _exeque(), _reset(), _sync();
void _ctl(), _cwc();
unsigned long _getctl();
extern void func_8005A950();    /* printf */

/* this file's .data (ROM 0x61220) */
static char D_80079220[] = "sys.c,v 1.5 1995/06/02 01:51:14 shima Exp";
static GPUFUNCS D_8007924C = {
    D_80079220, _addque, _addque2, _clr, _ctl, _cwb,
    _cwc, _drs, _dws, _exeque, _getctl, _otc,
    _param, _reset, _status, _sync
};
/* static: file-local (uopt then allocates its loads from $v0; pattern card 9) */
static GPUFUNCS *D_8007928C = &D_8007924C;
int D_80079290 = 0, D_80079294 = 0, D_80079298 = 0;
void (*D_8007929C)() = 0;
char D_800792A0[] = "SetGraphDebug:level:%d,type:%d reverse:%d\n";
char D_800792CC[] = "DrawPrim";
volatile int D_800792D8 = 0, D_800792DC = 0;     /* GPU queue indices, shared with the DMA/interrupt side */
/* GPU / DMA registers (pointers held in variables) */
static volatile unsigned long *D_800792E0 = (volatile unsigned long *)0x1F801810;    /* GP0 */
static volatile unsigned long *D_800792E4 = (volatile unsigned long *)0x1F801814;    /* GP1 / GPUSTAT */
static volatile unsigned long *D_800792E8 = (volatile unsigned long *)0x1F8010A0;    /* DMA2 MADR */
static volatile unsigned long *D_800792EC = (volatile unsigned long *)0x1F8010A4;    /* DMA2 BCR */
static volatile unsigned long *D_800792F0 = (volatile unsigned long *)0x1F8010A8;    /* DMA2 CHCR */
static volatile unsigned long *D_800792F4 = (volatile unsigned long *)0x1F8010E0;    /* DMA6 MADR */
static volatile unsigned long *D_800792F8 = (volatile unsigned long *)0x1F8010E4;    /* DMA6 BCR */
static volatile unsigned long *D_800792FC = (volatile unsigned long *)0x1F8010E8;    /* DMA6 CHCR */
static volatile unsigned long *D_80079300 = (volatile unsigned long *)0x1F8010F0;    /* DPCR */
int D_80079304 = 0;
char D_80079308[] = "GPU timeout:QUE=(%2d,%2d),CODE=(%d,%d,%08X)\n";
void (*D_80079338)() = func_8005A950;    /* library printf hook */
extern char D_800DDE60[], D_800DDEC0[];

extern void func_8005ABB0(), ResetCallback(), DMACallback();
extern void gpu_clear_ctl_shadow(), gpu_copy_bytes(), CheckPrim(), gpu_draw_otag_checked();
extern int gpu_disp_start_x();

void gpu_cw_masked(arg0)
    int arg0;
{
    func_8005ABB0(arg0 & 0xFFFFFF);
}

int ResetGraph(mode)
    int mode;
{
    int v;

    switch (mode & 3) {
    case 0:
        ResetCallback();
        DMACallback(2, D_8007928C->f9);
        gpu_cw_masked(D_8007928C);
        D_80079294 = D_8007928C->f13(0);
        gpu_clear_ctl_shadow();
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

int SetGraphReverse(arg0)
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

int SetGraphDebug(arg0)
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

int GetGraphType()
{
    return D_80079294;
}

int GetGraphDebug()
{
    return D_80079290;
}

void (*DrawSyncCallback(arg0))()
    void (*arg0)();
{
    void (*old)();

    old = D_8007929C;
    D_8007929C = arg0;
    return old;
}

void SetDispMask(arg0)
    int arg0;
{
    D_8007928C->f4(arg0 ? 0x03000000 : 0x03000001);
}

void DrawSync()
{
    D_8007928C->f15();
}

void ClearImage(arg0, r, g, b)
    int arg0;
    unsigned char r, g, b;
{
    D_8007928C->f2(D_8007928C->f3, arg0, 8, (b << 16) | (g << 8) | r);
}

void LoadImage(arg0, arg1)
    int arg0, arg1;
{
    D_8007928C->f2(D_8007928C->f8, arg0, 8, arg1);
}

void StoreImage(arg0, arg1)
    int arg0, arg1;
{
    D_8007928C->f2(D_8007928C->f7, arg0, 8, arg1);
}

void MoveImage(rect, x, y)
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

extern int gpu_cmd_drawarea_tl(), gpu_cmd_drawarea_br(), gpu_cmd_drawoffset(), gpu_cmd_texwindow(), gpu_cmd_drawmode();
extern void SetDrawEnv();

unsigned long *ClearOTag(ot, n)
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

int ClearOTagR(arg0)
    int arg0;
{
    D_8007928C->f11(arg0);
    return arg0;
}

void DrawPrim(p)
    unsigned long *p;
{
    if (D_80079290 != 0) {
        CheckPrim(D_800792CC, p);
    }
    D_8007928C->f15(0);
    D_8007928C->f5(p + 1, (*p >> 24) & 0xFF);
}

void DrawOTag(ot)
    unsigned long *ot;
{
    if (D_80079290 != 0) {
        gpu_draw_otag_checked(ot);
    } else {
        D_8007928C->f1(D_8007928C->f6, ot, 0);
    }
}

DRAWENV *PutDrawEnv(env)
    DRAWENV *env;
{
    SetDrawEnv(env->dr_env, env);
    *env->dr_env = (*env->dr_env & 0xFF000000) | 0xFFFFFF;
    D_8007928C->f1(D_8007928C->f6, env->dr_env, 0);
    gpu_copy_bytes(D_800DDE60, env, 0x5C);
    return env;
}

DRAWENV *GetDrawEnv(env)
    DRAWENV *env;
{
    gpu_copy_bytes(env, D_800DDE60, 0x5C);
    return env;
}

/* GP1(08h) display mode bits */
#define GP1_HRES_256 0
#define GP1_VRES_240 0
#define GP1_VRES_480 0x04
#define GP1_INTERLACE_V 0x20

/* NON_MATCHING: 22 instructions differ, all register choice ($v1 vs $v0 for the clamp/lim temps, y2 spill slot 0x1c vs 0x18); same family as gpu_cmd_drawarea_tl clamp-swap. Tried: dead locals at every position (0-2 ints/arrays), 81 clamp spellings (nested ternary/if-else/reversed per clamp), lim/w/h statement order */
DISPENV *PutDispEnv(env)
    DISPENV *env;
{
    int cmd, c;
    int x1, y1, x2, y2, w, h, lim;

    cmd = 0x08000000;
    if (D_80079294 != 0) {
        c = ((env->disp.y & 0xFFF) << 12) | (gpu_disp_start_x(env) & 0xFFF);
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
    gpu_copy_bytes(D_800DDEC0, env, 0x14);
    return env;
}

DISPENV *GetDispEnv(env)
    DISPENV *env;
{
    gpu_copy_bytes(env, D_800DDEC0, 0x14);
    return env;
}

int GetODE()
{
    return (D_8007928C->f14() & 0x80000000) ? 1 : 0;
}

void SetTexWindow(p, tw)
    unsigned long *p;
    RECT *tw;
{
    setlen(p, 2);
    p[1] = gpu_cmd_texwindow(tw);
    p[2] = 0;
}

void SetDrawArea(p, r)
    unsigned long *p;
    RECT *r;
{
    setlen(p, 2);
    p[1] = gpu_cmd_drawarea_tl(r->x, r->y);
    p[2] = gpu_cmd_drawarea_br(r->x + r->w - 1, r->y + r->h - 1);
}

void SetDrawOffset(p, r)
    unsigned long *p;
    RECT *r;
{
    setlen(p, 2);
    p[1] = gpu_cmd_drawoffset(r->x, r->y);
    p[2] = 0;
}

void SetDrawMask(p, a, b)
    unsigned long *p;
    int a, b;
{
    setlen(p, 2);
    p[1] = (a ? 2 : 0) | 0xE6000000 | (b ? 1 : 0);
    p[2] = 0;
}

void SetDrawMode(p, dfe, dtd, tpage, tw)
    unsigned long *p;
    int dfe, dtd;
    int tpage;
    RECT *tw;
{
    setlen(p, 2);
    p[1] = gpu_cmd_drawmode(dfe, dtd, tpage & 0xFFFF);
    p[2] = gpu_cmd_texwindow(tw);
}

/* NON_MATCHING: 191 diffs; ROM keeps env/len/dr in s0/s1/s2 and p in v1 (spilled round each call at 0x2C), mine spills dr/len/p and takes one saved register (size 0x314 vs 0x304) */
void SetDrawEnv(dr, env)
    unsigned long *dr;
    DRAWENV *env;
{
    unsigned long *p;
    int len;
    RECT r;

    dr[1] = gpu_cmd_drawarea_tl(env->clip.x, env->clip.y);
    len = 2;
    p = dr + len;
    *p++ = gpu_cmd_drawarea_br(env->clip.x + env->clip.w - 1, env->clip.y + env->clip.h - 1);
    len++;
    *p++ = gpu_cmd_drawoffset(env->ofs[0], env->ofs[1]);
    len++;
    *p++ = gpu_cmd_drawmode(env->dfe, env->dtd, env->tpage);
    len++;
    *p++ = gpu_cmd_texwindow(&env->tw);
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

int gpu_cmd_drawmode(dfe, dtd, tpage)
    int dfe, dtd;
    unsigned short tpage;
{
    if (D_80079294 != 0) {
        return (dtd ? 0x800 : 0) | 0xE1000000 | (dfe ? 0x1000 : 0) | (tpage & 0x27FF);
    }
    return (dtd ? 0x200 : 0) | 0xE1000000 | (dfe ? 0x400 : 0) | (tpage & 0x1FF);
}

/* NON_MATCHING: 11 diffs; D_80079294 copied into g first (18 -> 11). Left: ROM's x-clamp temp is v0, y clamp uses lim=v1 and a separate result temp a2, mine v1/a1/v1 */
int gpu_cmd_drawarea_tl(x, y)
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

/* NON_MATCHING: 11 diffs; same residue as gpu_cmd_drawarea_tl (g copy first: 18 -> 11) */
int gpu_cmd_drawarea_br(x, y)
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

int gpu_cmd_drawoffset(x, y)
    short x, y;
{
    if (D_80079294 != 0) {
        return ((y & 0xFFF) << 12) | 0xE5000000 | (x & 0xFFF);
    }
    return ((y & 0x7FF) << 11) | 0xE5000000 | (x & 0x7FF);
}

int gpu_cmd_texwindow(tw)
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

extern int D_80079DDC;
typedef struct { unsigned long a[2], b[2], c, d, e[2], f, g, h, i; } PKT12;
/* this file's .bss (0x800DE9D0); file-local, so as1 shares a lui between the two words of a pair */
static int D_800DE9D0[2];               /* unreferenced */
static PKT12 D_800DE9D8;
static int D_800DEA08[4];               /* unreferenced */
static unsigned long D_800DEA18[33];
static int D_800DEA9C;
extern void func_8005ABC0(), _cwc(), gpu_timeout_arm();
extern int gpu_timeout_check(), _param(), _addque(), _exeque(), _reset();

typedef struct {
    int (*fn)();
    volatile int a1, a2;
    char saved[0x20];   /* 0x2C bytes in all */
} DRAWQ;

extern DRAWQ D_800DDED8[];

int gpu_disp_start_x(rect)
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

unsigned long _status()
{
    return *D_800792E4;
}

int _otc(a, n)
    int a, n;
{
    *D_80079300;
    *D_80079300 |= 0x08000000;
    *D_800792FC = 0;
    *D_800792F4 = a + n * 4 - 4;
    *D_800792F8 = n;
    *D_800792FC = 0x11000002;
    gpu_timeout_arm();
    while (*D_800792FC & 0x01000000) {
        if (gpu_timeout_check()) {
            return -1;
        }
    }
    return n;
}

/* NON_MATCHING: 8 words at +0xb4..+0xe0: the ROM leaves the branch delay slot empty (ours fills it
 * with the lh of the stack copy) and uses $v0/$v1 the other way round there. The buffer is a static struct of word pairs (a, b, e: the lui is shared inside a pair and reloaded between them) and the 0xFFFFFF mask lives in a register (m), loaded once per branch. */
int _clr(rect, rgb)
    RECT *rect;
    int rgb;
{
    RECT r;
    unsigned long m;

    r.x = rect->x;
    r.y = rect->y;
    r.w = rect->w;
    r.h = rect->h;
    r.w = r.w < 0 ? 0 : (r.w > 0x3FF ? 0x3FF : r.w);
    r.h = r.h < 0 ? 0 : ((D_80079294 ? 0x3FF : 0x1FF) < r.h ? (D_80079294 ? 0x3FF : 0x1FF) : r.h);
    if ((r.x & 0x3F) != 0 || (r.w & 0x3F) != 0) {
        m = 0xFFFFFF;
        D_800DE9D8.a[0] = ((unsigned long)&D_800DE9D8.f & m) | 0x07000000;
        D_800DE9D8.a[1] = 0xE3000000;
        D_800DE9D8.b[0] = 0xE4FFFFFF;
        D_800DE9D8.b[1] = 0xE5000000;
        D_800DE9D8.c = 0xE6000000;
        D_800DE9D8.d = (rgb & m) | 0x60000000;
        D_800DE9D8.e[0] = *(unsigned long *)&r.x;
        D_800DE9D8.e[1] = *(unsigned long *)&r.w;
        D_800DE9D8.f = 0x03FFFFFF;
        D_800DE9D8.g = _param(3) | 0xE3000000;
        D_800DE9D8.h = _param(4) | 0xE4000000;
        D_800DE9D8.i = _param(5) | 0xE5000000;
    } else {
        m = 0xFFFFFF;
        D_800DE9D8.a[0] = 0x04FFFFFF;
        D_800DE9D8.a[1] = 0xE6000000;
        D_800DE9D8.b[0] = (rgb & m) | 0x02000000;
        D_800DE9D8.b[1] = *(unsigned long *)&r.x;
        D_800DE9D8.c = *(unsigned long *)&r.w;
    }
    _cwc(&D_800DE9D8);
    return 0;
}

/* NON_MATCHING: 54 diffs; register numbering only (ROM: GP0 pointer a1, count a2, n a0; mine a0/a1/v1) and one saved register fewer (size 0x2ac vs 0x2b0). The -1 is the ROM's `move $3,$n` before the loop test: ROM's n (the cnt % 16 result) is a register candidate in $a0 and the loop copies it, mine keeps n in a temp. Tried: t = n-- copies, k = n copies, `if (n)` after the loop (breaks allocation), for/do-while forms, cnt & 15, cnt - cnt/16*16 */
int _dws(rect, p)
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
    gpu_timeout_arm();
    while (!(*D_800792E4 & 0x04000000)) {
        if (gpu_timeout_check()) {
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

/* NON_MATCHING: 72 diffs; same residue as _dws (n is a register candidate in the ROM, the loop test copies it: size 0x2a4 vs 0x2a8) */
int _drs(rect, p)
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
        if (gpu_timeout_check()) {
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

void gpu_clear_ctl_shadow()
{
    func_8005ABC0(D_800DEA18, 0x84);
}

void _ctl(v)
    unsigned long v;
{
    *D_800792E4 = v;
    D_800DEA18[v >> 24] = v & 0xFFFFFF;
}

unsigned long _getctl(i)
    int i;
{
    return D_800DEA18[i] | (i << 24);
}

int _cwb(p, n)
    unsigned long *p;
    int n;
{
    while (n--)
        *D_800792E0 = *p++;
    return 0;
}

void _cwc(p)
    unsigned long *p;
{
    *D_800792E4 = 0x04000002;
    *D_80079300 |= 0x800;
    *D_800792E8 = (unsigned long)p;
    *D_800792EC = 0;
    *D_800792F0 = 0x01000401;
}

int _param(v)
    int v;
{
    *D_800792E4 = v | 0x10000000;
    return *D_800792E0 & 0xFFFFFF;
}

int _param_dup(v)
    int v;
{
    *D_800792E4 = v | 0x10000000;
    return *D_800792E0 & 0xFFFFFF;
}

void gpu_nop()
{
}

int _addque2(fn, a1, a2, a3)
    int (*fn)();
    int a1, a2, a3;
{
    gpu_copy_bytes(D_800DDED8[D_800792D8].saved, a1, a2);
    _addque(fn, D_800DDED8[D_800792D8].saved, a3);
}

/* NON_MATCHING: 41 diffs, size now equal (0x144): left is the frame, ROM 0x20 vs mine 0x28 (ROM has no stack slot for `next`; nolocal/block-scope forms change the code). The DRAWQ a1/a2 fields are volatile (that is what matched _exeque) */
int _addque(fn, a1, a2)
    int (*fn)();
    int a1, a2;
{
    int next;

    next = (D_800792D8 + 1) & 0x3F;
    gpu_timeout_arm();
    if (next == D_800792DC) {
        while (1) {
            if (gpu_timeout_check()) {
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
        _exeque();
    }
    return (D_800792D8 - D_800792DC) & 0x3F;
}

int _exeque()
{
    int busy;

    if (D_80079304 != 0) {
        return -1;
    }
    D_80079304 = 1;
    gpu_timeout_arm();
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
            if (gpu_timeout_check()) {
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

int _reset(mode)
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

int _sync(mode)
    int mode;
{
    if (mode == 0) {
        gpu_timeout_arm();
        while (D_800792D8 != D_800792DC) {
            if (gpu_timeout_check()) {
                return -1;
            }
            if (!(*D_800792F0 & 0x01000000)) {
                _exeque();
            }
        }
        for (;;) {
            if (gpu_timeout_check()) {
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
            if (gpu_timeout_check()) {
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

void gpu_timeout_arm()
{
    D_800DEA9C = D_80079DDC + 0xF0;
}

int gpu_timeout_check()
{
    unsigned long s;            /* GPU status, read once for the busy flag */

    if (D_800DEA9C < D_80079DDC) {
        s = *D_800792E4;
        func_8005A950(D_80079308, D_800792D8, D_800792DC,
                      (s & 0x04000000) ? 1 : 0,
                      (*D_800792F0 & 0x01000000) ? 1 : 0, *D_800792E8);
        _reset(1);
        return -1;
    }
    return 0;
}

void gpu_copy_bytes(dst, src, n)
    unsigned char *dst, *src;
    int n;
{
    while (n-- != 0)
        *dst++ = *src++;
    return;
}

void gpu_nop2()
{
}
