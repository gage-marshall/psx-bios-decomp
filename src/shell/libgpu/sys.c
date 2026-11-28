/*
 * libgpu: Sony's GPU library (ResetGraph, DrawSync, LoadImage/StoreImage, ClearOTag, DrawPrim,
 * PutDrawEnv/PutDispEnv, ...). The GPU is driven through the function table gpu_funcs
 * (chosen by the BIOS for the installed GPU type); gpu_type is the GPU type, gpu_reverse
 * the "reverse" flag, gpu_debug_level the debug level.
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
#ifdef SHELL_US20
static char gpu_sys_rcsid[] = "sys.c,v 1.2 1995/03/10 11:38:53 shima Exp";
#else
static char gpu_sys_rcsid[] = "sys.c,v 1.5 1995/06/02 01:51:14 shima Exp";
#endif
static GPUFUNCS gpu_funcs_default = {
    gpu_sys_rcsid, _addque, _addque2, _clr, _ctl, _cwb,
    _cwc, _drs, _dws, _exeque, _getctl, _otc,
    _param, _reset, _status, _sync
};
/* static: file-local (uopt then allocates its loads from $v0; pattern card 9) */
static GPUFUNCS *gpu_funcs = &gpu_funcs_default;
int gpu_debug_level = 0, gpu_type = 0, gpu_reverse = 0;
void (*gpu_drawsync_callback)() = 0;
char gpu_setgraphdebug_fmt[] = "SetGraphDebug:level:%d,type:%d reverse:%d\n";
char gpu_drawprim_name[] = "DrawPrim";
volatile int gpu_que_wr = 0, gpu_que_rd = 0;     /* GPU queue indices, shared with the DMA/interrupt side */
/* GPU / DMA registers (pointers held in variables) */
static volatile unsigned long *gpu_gp0_reg = (volatile unsigned long *)0x1F801810;    /* GP0 */
static volatile unsigned long *gpu_gp1_reg = (volatile unsigned long *)0x1F801814;    /* GP1 / GPUSTAT */
static volatile unsigned long *gpu_dma2_madr_reg = (volatile unsigned long *)0x1F8010A0;    /* DMA2 MADR */
static volatile unsigned long *gpu_dma2_bcr_reg = (volatile unsigned long *)0x1F8010A4;    /* DMA2 BCR */
static volatile unsigned long *gpu_dma2_chcr_reg = (volatile unsigned long *)0x1F8010A8;    /* DMA2 CHCR */
static volatile unsigned long *gpu_dma6_madr_reg = (volatile unsigned long *)0x1F8010E0;    /* DMA6 MADR */
static volatile unsigned long *gpu_dma6_bcr_reg = (volatile unsigned long *)0x1F8010E4;    /* DMA6 BCR */
static volatile unsigned long *gpu_dma6_chcr_reg = (volatile unsigned long *)0x1F8010E8;    /* DMA6 CHCR */
static volatile unsigned long *gpu_dpcr_reg = (volatile unsigned long *)0x1F8010F0;    /* DPCR */
int gpu_in_drain = 0;
char gpu_timeout_fmt[] = "GPU timeout:QUE=(%2d,%2d),CODE=(%d,%d,%08X)\n";
void (*gpu_printf)() = func_8005A950;    /* library printf hook */
extern char gpu_drawenv_save[], gpu_dispenv_save[];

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
        DMACallback(2, gpu_funcs->f9);
        gpu_cw_masked(gpu_funcs);
        gpu_type = gpu_funcs->f13(0);
#ifndef SHELL_US20
        gpu_clear_ctl_shadow();
#endif
        break;
    case 1:
    case 2:
        gpu_type = gpu_funcs->f13(1);
        break;
    case 3:
        gpu_type = gpu_funcs->f13(1);
#ifdef SHELL_US20
        DMACallback(2, gpu_funcs->f9);  /* (v2.0) */
#endif
        break;
    }
    v = gpu_reverse ? 0x80 : 0;
    gpu_funcs->f4(v | gpu_funcs->f10(8) | 0x08000000);
    if (mode & 8) {
        gpu_type = 2;
        gpu_funcs->f4(gpu_reverse ? 0x20000501 : 0x20000504);
    }
}

int SetGraphReverse(arg0)
    int arg0;
{
    int old, v;

    old = gpu_reverse;
    gpu_reverse = arg0;
    v = arg0 ? 0x80 : 0;
    gpu_funcs->f4(v | gpu_funcs->f10(8) | 0x08000000);
    if (gpu_type == 2) {
        v = gpu_reverse ? 0x20000501 : 0x20000504;
        gpu_funcs->f4(v);
    }
    return old;
}

int SetGraphDebug(arg0)
    int arg0;
{
    int old;

    old = gpu_debug_level;
    gpu_debug_level = arg0;
    if (arg0 != 0) {
        gpu_printf(gpu_setgraphdebug_fmt, arg0, gpu_type, gpu_reverse);
    }
    return old;
}

int GetGraphType()
{
    return gpu_type;
}

int GetGraphDebug()
{
    return gpu_debug_level;
}

void (*DrawSyncCallback(arg0))()
    void (*arg0)();
{
    void (*old)();

    old = gpu_drawsync_callback;
    gpu_drawsync_callback = arg0;
    return old;
}

void SetDispMask(arg0)
    int arg0;
{
    gpu_funcs->f4(arg0 ? 0x03000000 : 0x03000001);
}

void DrawSync()
{
    gpu_funcs->f15();
}

void ClearImage(arg0, r, g, b)
    int arg0;
    unsigned char r, g, b;
{
    gpu_funcs->f2(gpu_funcs->f3, arg0, 8, (b << 16) | (g << 8) | r);
}

void LoadImage(arg0, arg1)
    int arg0, arg1;
{
    gpu_funcs->f2(gpu_funcs->f8, arg0, 8, arg1);
}

void StoreImage(arg0, arg1)
    int arg0, arg1;
{
    gpu_funcs->f2(gpu_funcs->f7, arg0, 8, arg1);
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
    gpu_funcs->f2(gpu_funcs->f6, cmd, 0x14, 0);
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
    gpu_funcs->f11(arg0);
    return arg0;
}

void DrawPrim(p)
    unsigned long *p;
{
    if (gpu_debug_level != 0) {
        CheckPrim(gpu_drawprim_name, p);
    }
    gpu_funcs->f15(0);
    gpu_funcs->f5(p + 1, (*p >> 24) & 0xFF);
}

void DrawOTag(ot)
    unsigned long *ot;
{
    if (gpu_debug_level != 0) {
        gpu_draw_otag_checked(ot);
    } else {
        gpu_funcs->f1(gpu_funcs->f6, ot, 0);
    }
}

DRAWENV *PutDrawEnv(env)
    DRAWENV *env;
{
    SetDrawEnv(env->dr_env, env);
    *env->dr_env = (*env->dr_env & 0xFF000000) | 0xFFFFFF;
    gpu_funcs->f1(gpu_funcs->f6, env->dr_env, 0);
    gpu_copy_bytes(gpu_drawenv_save, env, 0x5C);
    return env;
}

DRAWENV *GetDrawEnv(env)
    DRAWENV *env;
{
    gpu_copy_bytes(env, gpu_drawenv_save, 0x5C);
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
    if (gpu_type != 0) {
        c = ((env->disp.y & 0xFFF) << 12) | (gpu_disp_start_x(env) & 0xFFF);
    } else {
        c = ((env->disp.y & 0x1FF) << 10) | (env->disp.x & 0x3FF);
    }
    gpu_funcs->f4(c | 0x05000000);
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
    gpu_funcs->f4(((x2 & 0xFFF) << 12) | 0x06000000 | (x1 & 0xFFF));
    gpu_funcs->f4(((y2 & 0x3FF) << 10) | 0x07000000 | (y1 & 0x3FF));
    if (env->pad0 == 1) {
        cmd = 0x08000008;
    }
    if (env->isrgb24) {
        cmd |= 0x10;
    }
    if (env->isinter) {
        cmd |= 0x20;
    }
    if (gpu_reverse) {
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
    gpu_funcs->f4(cmd);
    gpu_copy_bytes(gpu_dispenv_save, env, 0x14);
    return env;
}

DISPENV *GetDispEnv(env)
    DISPENV *env;
{
    gpu_copy_bytes(env, gpu_dispenv_save, 0x14);
    return env;
}

#ifndef SHELL_US20     /* (not in the v2.0 shell's libgpu) */
int GetODE()
{
    return (gpu_funcs->f14() & 0x80000000) ? 1 : 0;
}
#endif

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
    if (env->isbg) {
        r.x = env->clip.x;
        r.y = env->clip.y;
        r.w = env->clip.w;
        r.h = env->clip.h;
        r.w = r.w < 0 ? 0 : (r.w > 0x3FF ? 0x3FF : r.w);
        r.h = r.h < 0 ? 0 : ((gpu_type ? 0x3FF : 0x1FF) < r.h ? (gpu_type ? 0x3FF : 0x1FF) : r.h);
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
            len++;
            r.x += env->ofs[0];
            r.y += env->ofs[1];
        }
    }
    setlen(dr, len - 1);
}

int gpu_cmd_drawmode(dfe, dtd, tpage)
    int dfe, dtd;
    unsigned short tpage;
{
    if (gpu_type != 0) {
        return (dtd ? 0x800 : 0) | 0xE1000000 | (dfe ? 0x1000 : 0) | (tpage & 0x27FF);
    }
    return (dtd ? 0x200 : 0) | 0xE1000000 | (dfe ? 0x400 : 0) | (tpage & 0x1FF);
}

/* NON_MATCHING: 11 diffs; gpu_type copied into g first (18 -> 11). Left: ROM's x-clamp temp is v0, y clamp uses lim=v1 and a separate result temp a2, mine v1/a1/v1 */
int gpu_cmd_drawarea_tl(x, y)
    short x, y;
{
    int g;

    g = gpu_type;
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

    g = gpu_type;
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
    if (gpu_type != 0) {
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

extern int vsync_count;
typedef struct { unsigned long a[2], b[2], c, d, e[2], f, g, h, i; } PKT12;
/* this file's .bss (0x800DE9D0); file-local, so as1 shares a lui between the two words of a pair */
static int gpu_unused_800de9d0[2];               /* unreferenced */
static PKT12 gpu_clear_pkt;
static int gpu_unused_800dea08[4];               /* unreferenced */
static unsigned long gpu_param_cache[33];
static int gpu_timeout_limit;
extern void func_8005ABC0(), _cwc(), gpu_timeout_arm();
extern int gpu_timeout_check(), _param(), _addque(), _exeque(), _reset();

typedef struct {
    int (*fn)();
    volatile int a1, a2;
    char saved[0x20];   /* 0x2C bytes in all */
} DRAWQ;

extern DRAWQ gpu_drawq[];

int gpu_disp_start_x(rect)
    RECT *rect;
{
    switch (gpu_type) {
    case 0:
        return rect->x;
    case 1:
        return gpu_reverse ? 0x400 - rect->x - rect->w : rect->x;
    case 2:
        return gpu_reverse ? 0x400 - rect->x - rect->w / 2 : rect->x / 2;
    }
}

unsigned long _status()
{
    return *gpu_gp1_reg;
}

int _otc(a, n)
    int a, n;
{
    *gpu_dpcr_reg;
    *gpu_dpcr_reg |= 0x08000000;
    *gpu_dma6_chcr_reg = 0;
    *gpu_dma6_madr_reg = a + n * 4 - 4;
    *gpu_dma6_bcr_reg = n;
    *gpu_dma6_chcr_reg = 0x11000002;
    gpu_timeout_arm();
    while (*gpu_dma6_chcr_reg & 0x01000000) {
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
    r.h = r.h < 0 ? 0 : ((gpu_type ? 0x3FF : 0x1FF) < r.h ? (gpu_type ? 0x3FF : 0x1FF) : r.h);
    if ((r.x & 0x3F) != 0 || (r.w & 0x3F) != 0) {
        m = 0xFFFFFF;
        gpu_clear_pkt.a[0] = ((unsigned long)&gpu_clear_pkt.f & m) | 0x07000000;
        gpu_clear_pkt.a[1] = 0xE3000000;
        gpu_clear_pkt.b[0] = 0xE4FFFFFF;
        gpu_clear_pkt.b[1] = 0xE5000000;
        gpu_clear_pkt.c = 0xE6000000;
        gpu_clear_pkt.d = (rgb & m) | 0x60000000;
        gpu_clear_pkt.e[0] = *(unsigned long *)&r.x;
        gpu_clear_pkt.e[1] = *(unsigned long *)&r.w;
        gpu_clear_pkt.f = 0x03FFFFFF;
        gpu_clear_pkt.g = _param(3) | 0xE3000000;
        gpu_clear_pkt.h = _param(4) | 0xE4000000;
        gpu_clear_pkt.i = _param(5) | 0xE5000000;
    } else {
        m = 0xFFFFFF;
        gpu_clear_pkt.a[0] = 0x04FFFFFF;
        gpu_clear_pkt.a[1] = 0xE6000000;
        gpu_clear_pkt.b[0] = (rgb & m) | 0x02000000;
        gpu_clear_pkt.b[1] = *(unsigned long *)&r.x;
        gpu_clear_pkt.c = *(unsigned long *)&r.w;
    }
    _cwc(&gpu_clear_pkt);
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
    r.h = r.h < 0 ? 0 : ((gpu_type ? 0x3FF : 0x1FF) < r.h ? (gpu_type ? 0x3FF : 0x1FF) : r.h);
    if (r.x >= 0x400) {
        r.x = (r.x - 0x400) / 2;
        hi = 1;
    }
    cnt = (r.w * r.h + 1) / 2;
    gpu_timeout_arm();
    while (!(*gpu_gp1_reg & 0x04000000)) {
        if (gpu_timeout_check()) {
            break;
        }
    }
    *gpu_gp0_reg = 0x01000000;
    if (hi != 0) {
        *gpu_gp0_reg = 0xB0000000;
    } else {
        *gpu_gp0_reg = 0xA0000000;
    }
    *gpu_gp0_reg = *(unsigned long *)&r.x;
    *gpu_gp0_reg = *(unsigned long *)&r.w;
    n = cnt % 16;
    while (n--) {
        *gpu_gp0_reg = *p++;
    }
    if (cnt / 16 != 0) {
        *gpu_gp1_reg = 0x04000002;
        *gpu_dpcr_reg |= 0x800;
        *gpu_dma2_madr_reg = (unsigned long)p;
        *gpu_dma2_bcr_reg = ((cnt / 16) << 16) | 0x10;
        *gpu_dma2_chcr_reg = 0x01000201;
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
    r.h = r.h < 0 ? 0 : ((gpu_type ? 0x3FF : 0x1FF) < r.h ? (gpu_type ? 0x3FF : 0x1FF) : r.h);
    cnt = (r.w * r.h + 1) / 2;
    if (cnt == 0) {
        return -1;
    }
    while (!(*gpu_gp1_reg & 0x04000000)) {
        if (gpu_timeout_check()) {
            break;
        }
    }
    *gpu_gp0_reg = 0x01000000;
    *gpu_gp0_reg = 0xC0000000;
    *gpu_gp0_reg = *(unsigned long *)&r.x;
    *gpu_gp0_reg = *(unsigned long *)&r.w;
    while (!(*gpu_gp1_reg & 0x08000000)) {
    }
    n = cnt % 16;
    while (n--) {
        *p++ = *gpu_gp0_reg;
    }
    if (cnt / 16 != 0) {
        *gpu_gp1_reg = 0x04000003;
        *gpu_dpcr_reg |= 0x800;
        *gpu_dma2_madr_reg = (unsigned long)p;
        *gpu_dma2_bcr_reg = ((cnt / 16) << 16) | 0x10;
        *gpu_dma2_chcr_reg = 0x01000200;
    }
    return 0;
}

#ifndef SHELL_US20     /* (not in the v2.0 shell's libgpu) */
void gpu_clear_ctl_shadow()
{
    func_8005ABC0(gpu_param_cache, 0x84);
}
#endif

void _ctl(v)
    unsigned long v;
{
    *gpu_gp1_reg = v;
    gpu_param_cache[v >> 24] = v & 0xFFFFFF;
}

unsigned long _getctl(i)
    int i;
{
    return gpu_param_cache[i] | (i << 24);
}

int _cwb(p, n)
    unsigned long *p;
    int n;
{
    while (n--)
        *gpu_gp0_reg = *p++;
    return 0;
}

void _cwc(p)
    unsigned long *p;
{
    *gpu_gp1_reg = 0x04000002;
    *gpu_dpcr_reg |= 0x800;
    *gpu_dma2_madr_reg = (unsigned long)p;
    *gpu_dma2_bcr_reg = 0;
    *gpu_dma2_chcr_reg = 0x01000401;
}

int _param(v)
    int v;
{
    *gpu_gp1_reg = v | 0x10000000;
    return *gpu_gp0_reg & 0xFFFFFF;
}

int _param_dup(v)
    int v;
{
    *gpu_gp1_reg = v | 0x10000000;
    return *gpu_gp0_reg & 0xFFFFFF;
}

void gpu_nop()
{
}

int _addque2(fn, a1, a2, a3)
    int (*fn)();
    int a1, a2, a3;
{
    gpu_copy_bytes(gpu_drawq[gpu_que_wr].saved, a1, a2);
    _addque(fn, gpu_drawq[gpu_que_wr].saved, a3);
}

/* NON_MATCHING: 41 diffs, size now equal (0x144): left is the frame, ROM 0x20 vs mine 0x28 (ROM has no stack slot for `next`; nolocal/block-scope forms change the code). The DRAWQ a1/a2 fields are volatile (that is what matched _exeque) */
int _addque(fn, a1, a2)
    int (*fn)();
    int a1, a2;
{
    int next;

    next = (gpu_que_wr + 1) & 0x3F;
    gpu_timeout_arm();
    if (next == gpu_que_rd) {
        while (1) {
            if (gpu_timeout_check()) {
                return -1;
            }
            if (next != gpu_que_rd) {
                break;
            }
        }
    }
    gpu_drawq[gpu_que_wr].fn = fn;
    gpu_drawq[gpu_que_wr].a1 = a1;
    gpu_drawq[gpu_que_wr].a2 = a2;
    gpu_que_wr = next;
    if (!(*gpu_dma2_chcr_reg & 0x01000000)) {
        _exeque();
    }
    return (gpu_que_wr - gpu_que_rd) & 0x3F;
}

int _exeque()
{
    int busy;

    if (gpu_in_drain != 0) {
        return -1;
    }
    gpu_in_drain = 1;
    gpu_timeout_arm();
    for (;;) {
        if (*gpu_dma2_chcr_reg & 0x01000000) {
            busy = 1;
            break;
        }
        if (gpu_que_wr == gpu_que_rd) {
            busy = 0;
            break;
        }
        while (!(*gpu_gp1_reg & 0x10000000)) {
            if (gpu_timeout_check()) {
                break;
            }
        }
        *gpu_gp1_reg = 0x04000000;
        gpu_drawq[gpu_que_rd].fn(gpu_drawq[gpu_que_rd].a1, gpu_drawq[gpu_que_rd].a2);
        gpu_que_rd = (gpu_que_rd + 1) & 0x3F;
    }
    gpu_in_drain = 0;
    if (busy == 0 && gpu_drawsync_callback != NULL) {
        gpu_drawsync_callback();
    }
    return busy;
}

int _reset(mode)
    int mode;
{
    switch (mode) {
    case 0:
        *gpu_dma2_chcr_reg = 0x401;
        *gpu_gp1_reg = 0;
        gpu_que_rd = 0;
        gpu_que_wr = gpu_que_rd;
        break;
    case 1:
        *gpu_dma2_chcr_reg = 0x401;
        *gpu_gp1_reg = 0x04000000;
        *gpu_gp1_reg = 0x02000000;
        *gpu_gp1_reg = 0x01000000;
        gpu_que_rd = 0;
        gpu_que_wr = gpu_que_rd;
        break;
    }
    *gpu_gp0_reg = (*gpu_gp1_reg & 0x3FFF) | 0xE1001000;
    *gpu_gp0_reg;
    return (*gpu_gp1_reg & 0x1000) ? 1 : 0;
}

int _sync(mode)
    int mode;
{
    if (mode == 0) {
        gpu_timeout_arm();
        while (gpu_que_wr != gpu_que_rd) {
            if (gpu_timeout_check()) {
                return -1;
            }
            if (!(*gpu_dma2_chcr_reg & 0x01000000)) {
                _exeque();
            }
        }
        for (;;) {
            if (gpu_timeout_check()) {
                return -1;
            }
            if (!(*gpu_gp1_reg & 0x60000000)) {
                if (*gpu_gp1_reg & 0x10000000) {
                    break;
                }
                continue;
            }
            if (!(*gpu_dma2_chcr_reg & 0x01000000)) {
                *gpu_gp1_reg = 0x04000000;
                break;
            }
        }
        while (!(*gpu_gp1_reg & 0x04000000)) {
            if (gpu_timeout_check()) {
                return -1;
            }
        }
    } else {
        if (gpu_que_wr != gpu_que_rd) {
            return (gpu_que_wr - gpu_que_rd) & 0x3F;
        }
        if (!(*gpu_gp1_reg & 0x10000000)) {
            return 1;
        }
        if (*gpu_gp1_reg & 0x04000000) {
            return 1;
        }
        return 0;
    }
}

void gpu_timeout_arm()
{
    gpu_timeout_limit = vsync_count + 0xF0;
}

int gpu_timeout_check()
{
    unsigned long s;            /* GPU status, read once for the busy flag */

    if (gpu_timeout_limit < vsync_count) {
        s = *gpu_gp1_reg;
        func_8005A950(gpu_timeout_fmt, gpu_que_wr, gpu_que_rd,
                      (s & 0x04000000) ? 1 : 0,
                      (*gpu_dma2_chcr_reg & 0x01000000) ? 1 : 0, *gpu_dma2_madr_reg);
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
