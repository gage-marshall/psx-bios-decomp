/*
 * shell/libgpu: sys.c 1.16 (1994) of the v1.x shells. The older library that the sys.c 1.2/1.5
 * (1995) in src/shell/libgpu/sys.c replaced: no function table, a 16-entry command queue
 * (_addque/_exeque) whose image transfers take their RECT from a ring of 16 buffers, a timeout
 * counter instead of the VSync-based one, the ordering-table and environment dumps here (not in
 * otag.c/prim.c), and a fixed horizontal display range in PutDispEnv.
 */
#include "common.h"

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

typedef struct {        /* the display mode of gpu_dispenv_from_mode's argument */
    short x, y;
    short pad[2];
    unsigned short mode;
} DISPMODE;

typedef struct {
    unsigned addr : 24;
    unsigned len : 8;
} P_TAG;

typedef struct {        /* a queued command: called as fn(a1, a2) when the GPU is free */
    int (*fn)();
    int a1, a2;
} QUEUE;

#define getaddr(p)  ((*(unsigned long *)(p) << 8) >> 8)
#define getlen(p)   ((*(unsigned long *)(p) >> 24) & 0xFF)
#define nextPrim(p) ((unsigned long *)(getaddr(p) | 0x80000000))
#define setlen(p, l) (*(unsigned long *)(p) = (*(unsigned long *)(p) & 0xFFFFFF) | ((l) << 24))
#define setaddr(p, a) (((P_TAG *)(p))->addr = (unsigned long)(a))

extern void func_8005A950();    /* printf */
extern void func_8005A990();    /* memcpy */
extern void ResetCallback(), intr_dma2_callback();
extern int CheckPrim();
extern void DumpTPage();
int _reset(), _sync(), gpu_ready(), gpu_vsync(), gpu_check_rect(), _addque(), _exeque();
int _clr(), _dws(), _drs(), _otc(), _param(), _cwb(), gpu_disp_start_x();
int gpu_cmd_drawmode(), gpu_cmd_drawarea_tl(), gpu_cmd_drawarea_br(), gpu_cmd_drawoffset();
int gpu_cmd_texwindow();
void _ctl(), _cwc(), gpu_timeout_dump(), DrawPrim(), DrawOTagIO(), SetDrawMode(), SetDrawEnv();
unsigned long _status();

static char rcsid[] = "$Id: sys.c,v 1.16 1994/08/23 08:30:20 suzu Exp $";
void (*gpu_printf)() = func_8005A950;     /* library printf hook */
int gpu_type = 0;
static int gpu_debug = 0;

/* this file's .bss */
static unsigned long gpu_rect_buf[16][8];   /* the image transfers' RECTs (and MoveImage's packet) */
static DISPENV gpu_disp_tmp;
static DRAWENV gpu_draw_tmp;
static DRAWENV gpu_drawenv_save;
static DISPENV gpu_dispenv_save;
static QUEUE gpu_queue[16];
static unsigned long gpu_clear_pkt[11];

int ResetGraph(mode)
    int mode;
{
    switch (mode & 3) {
    case 0:
        gpu_type = _reset(0);
        ResetCallback();
        intr_dma2_callback(_exeque);
        if (mode & 4)
            _ctl(0x08000080);
        break;
    case 1:
        _reset(1);
        break;
    case 2:
        _reset(1);
        break;
    case 3:
        _reset(1);
        ResetCallback();
        intr_dma2_callback(_exeque);
        break;
    default:
        gpu_printf("ResetGraph: bad mode(%d)\n", mode);
        return -1;
    }
    switch (gpu_type |= mode & 0xC) {
    case 9:
        _ctl(0x20000504);
        break;
    case 13:
        _ctl(0x20000501);
        break;
    }
}

int SetGraphDebug(level)
    int level;
{
    gpu_debug = level;
    gpu_printf("SetGraphDebug:%s \n", rcsid);
    gpu_printf("SetGraphDebug:GPU_debug=%d GPU_type=%d\n", gpu_debug, gpu_type);
}

int GetGraphType()
{
    return gpu_type;
}

int SetDispMask(mask)
    int mask;
{
    switch (mask) {
    case 0:
        _ctl(0x03000001);
        return 0;
    case 1:
        _ctl(0x03000000);
        return 0;
    default:
        gpu_printf("SetDispMask: bad mask(%d)\n", mask);
        return -1;
    }
}

int DrawSync(mode)
    int mode;
{
    switch (mode) {
    case 0:
        _sync(0);
        return (_sync(0) << 4) | gpu_ready(0);
    case 1:
        return (_sync(1) << 4) || gpu_ready(1);
    default:
        gpu_printf("DrawSync: bad mode(%d)\n", mode);
        return -1;
    }
}

int VSync(mode)
    int mode;
{
    return gpu_vsync(mode);
}

static int gpu_rect_idx = 0;

int ClearImage(rect, r, g, b)
    RECT *rect;
    unsigned char r, g, b;
{
    gpu_check_rect("ClearImage", rect);
    func_8005A990(gpu_rect_buf[gpu_rect_idx], rect, 8);
    _addque(_clr, gpu_rect_buf[gpu_rect_idx], (b << 16) | (g << 8) | r);
    return gpu_rect_idx = (gpu_rect_idx + 1) & 0xF;
}

int LoadImage(rect, p)
    RECT *rect;
    unsigned long *p;
{
    gpu_check_rect("LoadImage", rect);
    func_8005A990(gpu_rect_buf[gpu_rect_idx], rect, 8);
    _addque(_dws, gpu_rect_buf[gpu_rect_idx], p);
    return gpu_rect_idx = (gpu_rect_idx + 1) & 0xF;
}

int StoreImage(rect, p)
    RECT *rect;
    unsigned long *p;
{
    int ret;

    ret = gpu_check_rect("StoreImage", rect);
    func_8005A990(gpu_rect_buf[gpu_rect_idx], rect, 8);
    _addque(_drs, gpu_rect_buf[gpu_rect_idx], p);
    gpu_rect_idx = (gpu_rect_idx + 1) & 0xF;
    return ret;
}

int MoveImage(rect, x, y)
    RECT *rect;
    int x, y;
{
    unsigned long *p;
    int ret;

    ret = gpu_check_rect("MoveImage", rect);
    p = gpu_rect_buf[gpu_rect_idx];
    p[0] = 0x04FFFFFF;
    p[1] = 0x80000000;
    p[2] = *(unsigned long *)&rect->x;
    p[3] = (y << 16) | (x & 0xFFFF);
    p[4] = *(unsigned long *)&rect->w;
    _addque(_cwc, p, 0);
    gpu_rect_idx = (gpu_rect_idx + 1) & 0xF;
    return ret;
}

int gpu_check_rect(name, rect)
    char *name;
    RECT *rect;
{
    if (gpu_debug == 1) {
        if (rect->x < 0 || rect->y < 0 || rect->x + rect->w > 0x400 || rect->y + rect->h > 0x200) {
            gpu_printf("%s:bad RECT", name);
            gpu_printf("(%d,%d)-(%d,%d)\n", rect->x, rect->y, rect->w, rect->h);
            return -1;
        }
    }
    if (gpu_debug == 2) {
        gpu_printf("%s:", name);
        gpu_printf("(%d,%d)-(%d,%d)\n", rect->x, rect->y, rect->w, rect->h);
    }
    return 0;
}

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

unsigned long *ClearOTagR(ot, n)
    unsigned long *ot;
    int n;
{
    _otc(ot, n);
    return ot;
}

void DrawPrim(p)
    unsigned long *p;
{
    _sync(0);
    _cwb(p + 1, (*p >> 24) & 0xFF);
}

void DrawOTag(ot)
    unsigned long *ot;
{
    if (gpu_debug != 0) {
        DrawOTagIO(ot);
    } else {
        _addque(_cwc, ot, 0);
    }
}

void DrawOTagIO(ot)
    unsigned long *ot;
{
    while (getaddr(ot) != 0xFFFFFF) {
        if (getlen(ot)) {
            if (gpu_debug)
                CheckPrim("DrawOTagIO", ot);
            DrawPrim(ot);
        }
        ot = nextPrim(ot);
    }
    if (getlen(ot)) {
        if (gpu_debug)
            CheckPrim("DrawOTagIO", ot);
        DrawPrim(ot);
    }
}

void DumpOTag(ot)
    unsigned long *ot;
{
    int n;

    n = 1; gpu_printf("OTag :prim\n%5d:", 0);
    while (getaddr(ot) != 0xFFFFFF) {
        if (getlen(ot) == 0) {
            if (getlen(nextPrim(ot)))
                gpu_printf("\n%5d:", n);
            n++;
        } else {
            gpu_printf("-%02X", ((unsigned char *)ot)[7]);
        }
        ot = nextPrim(ot);
    }
    gpu_printf("-%02X\n", ((unsigned char *)ot)[7]);
}

/* unlink the empty entries of an ordering table */
void gpu_compact_otag(ot)
    unsigned long *ot;
{
    unsigned long *last;

    if (getlen(ot) == 0) ot = nextPrim(ot);
    last = ot;
    while (getaddr(ot) != 0xFFFFFF) {
        if (getlen(ot) == 0)
            setaddr(last, getaddr(ot));
        else
            last = ot;
        ot = nextPrim(ot);
    }
}

static int gpu_mode_w[4] = { 0x100, 0x140, 0x200, 0x280 };
static int gpu_mode_h[3] = { 0xF0, 0xF0, 0x1E0 };
static int gpu_mode_inter[3] = { 0, 1, 1 };

/* a display environment for a display mode */
DISPENV *gpu_dispenv_from_mode(m)
    DISPMODE *m;
{
    gpu_disp_tmp.screen.x = 0;
    gpu_disp_tmp.screen.y = 0;
    gpu_disp_tmp.screen.w = 0;
    gpu_disp_tmp.screen.h = 0;
    gpu_disp_tmp.disp.x = m->x;
    gpu_disp_tmp.disp.y = m->y;
    gpu_disp_tmp.isrgb24 = m->mode / 12;
    gpu_disp_tmp.disp.w = gpu_mode_w[m->mode & 3];
    gpu_disp_tmp.disp.h = gpu_mode_h[m->mode % 3];
    gpu_disp_tmp.isinter = gpu_mode_inter[m->mode % 3];
    return &gpu_disp_tmp;
}

/* a drawing environment whose clip area is given by its corners, as width and height */
DRAWENV *gpu_drawenv_from_corners(env)
    DRAWENV *env;
{
    func_8005A990(&gpu_draw_tmp, env, 0x5C);
    gpu_draw_tmp.clip.w = env->clip.w - env->clip.x + 1;
    gpu_draw_tmp.clip.h = env->clip.h - env->clip.y + 1;
    return &gpu_draw_tmp;
}

DRAWENV *PutDrawEnv(env)
    DRAWENV *env;
{
    SetDrawEnv(env->dr_env, env);
    *env->dr_env = (*env->dr_env & 0xFF000000) | 0xFFFFFF;
    _addque(_cwc, env->dr_env, 0);
    func_8005A990(&gpu_drawenv_save, env, 0x5C);
    return env;
}

DRAWENV *GetDrawEnv(env)
    DRAWENV *env;
{
    func_8005A990(env, &gpu_drawenv_save, 0x5C);
    return env;
}

/* NON_MATCHING: the ROM's frame is 0x40 (ours 0x30) and it keeps the screen width clamp
   (0x100 - x against w, its result unused), which our build drops as dead code */
DISPENV *PutDispEnv(env)
    DISPENV *env;
{
    int mode;
    int sx, sy, sw, sh;

    mode = 0x08000000;
    if (gpu_type & 4)
        mode = 0x08000080;
    if (env->isinter)
        mode |= 0x20;
    if (env->isrgb24)
        mode |= 0x10;
    sx = env->screen.x;
    sy = env->screen.y;
    sw = env->screen.w ? env->screen.w : 0x100;
    sh = env->screen.h ? env->screen.h : 0xF0;
    sx = sx < -6 ? -6 : (sx > 0xFF ? 0xFF : sx);
    sy = sy < -0x10 ? -0x10 : (sy > 0xEF ? 0xEF : sy);
    sw = sw <= 0 ? 1 : (0x100 - sx < sw ? 0x100 - sx : sw);
    sh = sh <= 0 ? 1 : (0xF0 - sy < sh ? 0xF0 - sy : sh);
    if (env->disp.w < 0x119) {
        mode |= 0;
    } else if (env->disp.w < 0x161) {
        mode |= 1;
    } else if (env->disp.w < 0x191) {
        mode |= 0x40;
    } else if (env->disp.w < 0x231) {
        mode |= 2;
    } else {
        mode |= 3;
    }
    if (env->disp.h < 0xF1)
        mode |= 0;
    else
        mode |= 0x24;
    _ctl(mode);
    if (gpu_type != 0)
        _ctl(((env->disp.y & 0xFFF) << 12) | 0x05000000 | (gpu_disp_start_x(env) & 0xFFF));
    else
        _ctl(((env->disp.y & 0x1FF) << 10) | 0x05000000 | (env->disp.x & 0x3FF));
    _ctl(0x06C60260);
    _ctl((((sy + sh + 0x10) & 0x3FF) << 10) | 0x07000000 | ((sy + 0x10) & 0x3FF));
    func_8005A990(&gpu_dispenv_save, env, 0x14);
    return env;
}

DISPENV *GetDispEnv(env)
    DISPENV *env;
{
    func_8005A990(env, &gpu_dispenv_save, 0x14);
    return env;
}

void DumpDrawEnv(env)
    DRAWENV *env;
{
    gpu_printf("clip (%3d,%3d)-(%d,%d)\n", env->clip.x, env->clip.y, env->clip.w, env->clip.h);
    gpu_printf("ofs  (%3d,%3d)\n", env->ofs[0], env->ofs[1]);
    gpu_printf("tw   (%d,%d)-(%d,%d)\n", env->tw.x, env->tw.y, env->tw.w, env->tw.h);
    gpu_printf("dtd   %d\n", env->dtd);
    gpu_printf("dfe   %d\n", env->dfe);
    DumpTPage(env->tpage);
}

void DumpDispEnv(env)
    DISPENV *env;
{
    gpu_printf("disp   (%3d,%3d)-(%d,%d)\n", env->disp.x, env->disp.y, env->disp.w, env->disp.h);
    gpu_printf("screen (%3d,%3d)-(%d,%d)\n", env->screen.x, env->screen.y, env->screen.w, env->screen.h);
    gpu_printf("isinter %d\n", env->isinter);
    gpu_printf("isrgb24 %d\n", env->isrgb24);
}

/* SetDrawMode with the texture window given as a position and a size */
void gpu_set_draw_mode_xy(p, dfe, dtd, tpage, pos, size)
    unsigned long *p;
    int dfe, dtd, tpage;
    unsigned short *pos, *size;
{
    RECT tw;

    tw.x = pos[0];
    tw.y = pos[1];
    tw.w = size[0];
    tw.h = size[1];
    if (pos != 0 && size != 0)
        SetDrawMode(p, dfe, dtd, tpage, &tw);
    else
        SetDrawMode(p, dfe, dtd, tpage, 0);
}

void SetDrawMode(p, dfe, dtd, tpage, tw)
    unsigned long *p;
    int dfe, dtd;
    int tpage;
    RECT *tw;
{
    setlen(p, 2);
    p[1] = gpu_cmd_drawmode(dfe, dtd, tpage & 0xFFFF);
    if (tw == 0)
        p[2] = 0;
    else
        p[2] = gpu_cmd_texwindow(tw);
}

/* NON_MATCHING: as the later library's SetDrawEnv: the ROM keeps env/len/dr in $s0/$s1/$s2 and p in
   $v1 (spilled round each call at 0x2C) with a 0x48 frame; ours spills dr and len */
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
    *p++ = gpu_cmd_drawarea_br(env->clip.w + env->clip.x - 1, env->clip.y + env->clip.h - 1);
    len++;
    *p++ = gpu_cmd_drawoffset(env->ofs[0], env->ofs[1]);
    len++;
    *p++ = gpu_cmd_drawmode(env->dfe, env->dtd, env->tpage);
    len++;
    *p++ = gpu_cmd_texwindow(&env->tw);
    len++;
    if (env->isbg) {
        r.x = env->clip.x;
        r.y = env->clip.y;
        r.w = env->clip.w;
        r.h = env->clip.h;
        r.w = r.w <= 0 ? 1 : (r.w > 0x3FF ? 0x3FF : r.w);
        r.h = r.h <= 0 ? 1 : (r.h > 0x1FF ? 0x1FF : r.h);
        if ((r.x & 0x3F) != 0 || (r.w & 0x3F) != 0) {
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
        } else {
            *p++ = (env->b0 << 16) | 0x02000000 | (env->g0 << 8) | env->r0;
            len++;
            *p++ = *(unsigned long *)&r.x;
            len++;
            *p++ = *(unsigned long *)&r.w;
            len++;
        }
    }
    ((P_TAG *)dr)->len = len - 1;
}

int gpu_cmd_drawmode(dfe, dtd, tpage)
    int dfe, dtd;
    unsigned short tpage;
{
    if (gpu_type != 0) {
        return (dtd ? 0x800 : 0) | 0xE1000000 | (dfe ? 0x1000 : 0) | (tpage & 0x7FF);
    }
    return (dtd ? 0x200 : 0) | 0xE1000000 | (dfe ? 0x400 : 0) | (tpage & 0x1FF);
}

int gpu_cmd_drawarea_tl(x, y)
    short x, y;
{
    x = x < 0 ? 0 : (x > 0x3FF ? 0x3FF : x);
    if (gpu_type != 0) {
        y = y < 0 ? 0 : (y > 0x3FF ? 0x3FF : y);
        return ((y & 0xFFF) << 12) | 0xE3000000 | (x & 0xFFF);
    }
    y = y < 0 ? 0 : (y > 0x1FF ? 0x1FF : y);
    return ((y & 0x3FF) << 10) | 0xE3000000 | (x & 0x3FF);
}

int gpu_cmd_drawarea_br(x, y)
    short x, y;
{
    x = x < 0 ? 0 : (x > 0x3FF ? 0x3FF : x);
    if (gpu_type != 0) {
        y = y < 0 ? 0 : (y > 0x3FF ? 0x3FF : y);
        return ((y & 0xFFF) << 12) | 0xE4000000 | (x & 0xFFF);
    }
    y = y < 0 ? 0 : (y > 0x1FF ? 0x1FF : y);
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

    x = tw->x; w = tw->w; y = tw->y; h = tw->h;
    y = (y & 0xFF) >> 3;
    x = (x & 0xFF) >> 3;
    w = (~(w - 1) & 0xFF) >> 3;
    h = (~(h - 1) & 0xFF) >> 3;
    return (y << 15) | 0xE2000000 | (x << 10) | (h << 5) | w;
}

int gpu_disp_start_x(rect)
    RECT *rect;
{
    switch (gpu_type) {
    case 5:
        return 0x400 - rect->x - rect->w;
    case 13:
        return 0x400 - rect->x - rect->w / 2;
    default:
        return rect->x;
    }
}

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
static volatile unsigned long *gpu_istat_reg = (volatile unsigned long *)0x1F801070;   /* I_STAT */
static volatile unsigned long *gpu_imask_reg = (volatile unsigned long *)0x1F801074;   /* I_MASK */
static int gpu_que_wr = 0, gpu_que_rd = 0;

void gpu_timeout_dump()
{
    unsigned long s;

    s = _status();
    gpu_printf("timeout:QUE=(%2d,%2d),FIFO=%d,IDEL=%d,MODE=%d,DMAC=%08X\n", gpu_que_wr, gpu_que_rd,
               (s & 0x10000000) ? 1 : 0, (s & 0x04000000) ? 1 : 0, (s & 0x60000000) ? 1 : 0,
               *gpu_dma2_chcr_reg);
    _reset(1);
}

int _otc(ot, n)
    unsigned long *ot;
    int n;
{
    int cnt;

    *gpu_dpcr_reg;
    *gpu_dpcr_reg &= ~0x800;
    *gpu_dpcr_reg |= 0x08000000;
    *gpu_dma6_chcr_reg = 0;
    *gpu_dma6_madr_reg = (unsigned long)(ot + n - 1);
    *gpu_dma6_bcr_reg = n;
    *gpu_dma6_chcr_reg = 0x11000002;
    cnt = 0x800000;
    while (*gpu_dma6_chcr_reg & 0x01000000) {
        if (cnt-- == 0) {
            gpu_timeout_dump();
            return -1;
        }
    }
    *gpu_dpcr_reg |= 0x800;
    return n;
}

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
    r.w = r.w <= 0 ? 1 : (r.w > 0x3FF ? 0x3FF : r.w);
    r.h = r.h <= 0 ? 1 : (r.h > 0x1FF ? 0x1FF : r.h);
    if ((r.x & 0x3F) != 0 || (r.w & 0x3F) != 0) {
        m = 0xFFFFFF;
        gpu_clear_pkt[0] = ((unsigned long)&gpu_clear_pkt[7] & m) | 6;
        gpu_clear_pkt[1] = 0xE3000000;
        gpu_clear_pkt[2] = 0xE4FFFFFF;
        gpu_clear_pkt[3] = 0xE5000000;
        gpu_clear_pkt[4] = (rgb & m) | 0x60000000;
        gpu_clear_pkt[5] = *(unsigned long *)&r.x;
        gpu_clear_pkt[6] = *(unsigned long *)&r.w;
        gpu_clear_pkt[7] = 0x03FFFFFF;
        gpu_clear_pkt[8] = _param(3) | 0xE3000000;
        gpu_clear_pkt[9] = _param(4) | 0xE4000000;
        gpu_clear_pkt[10] = _param(5) | 0xE5000000;
    } else {
        m = 0xFFFFFF;
        gpu_clear_pkt[0] = 0x03FFFFFF;
        gpu_clear_pkt[1] = (rgb & m) | 0x02000000;
        gpu_clear_pkt[2] = *(unsigned long *)&r.x;
        gpu_clear_pkt[3] = *(unsigned long *)&r.w;
    }
    _cwc(gpu_clear_pkt);
    return 0;
}

/* NON_MATCHING: register allocation: the ROM has n in $a0 (copied to $v1/$v0 for the loop) and the
   GP1/GP0 pointers in $a2/$a1, the h clamp's temporary in $v0; ours n in $v1, pointers in $a1/$a0 */
int _dws(rect, p)
    RECT *rect;
    unsigned long *p;
{
    int unused[1];
    int cnt;
    int unused2[2];
    int hi;
    RECT r;
    int n;
    int i;

    hi = 0;
    r.x = rect->x;
    r.y = rect->y;
    r.w = rect->w;
    r.h = rect->h;
    i = 0x800000;
    r.w = r.w <= 0 ? 1 : (r.w > 0x3FF ? 0x3FF : r.w);
    r.h = r.h <= 0 ? 1 : (r.h > 0x1FF ? 0x1FF : r.h);
    if (r.x >= 0x400) {
        r.x = (r.x - 0x400) / 2;
        hi = 1;
    }
    cnt = (r.w * r.h + 1) / 2;
    while (!(*gpu_gp1_reg & 0x04000000)) {
        if (i-- == 0)
            gpu_timeout_dump();
    }
    *gpu_gp0_reg = 0x01000000;
    if (hi != 0)
        *gpu_gp0_reg = 0xB0000000;
    else
        *gpu_gp0_reg = 0xA0000000;
    *gpu_gp0_reg = *(unsigned long *)&r.x;
    *gpu_gp0_reg = *(unsigned long *)&r.w;
    n = cnt % 16;
    while (n--)
        *gpu_gp0_reg = *p++;
    if (cnt / 16 != 0) {
        *gpu_gp1_reg = 0x04000002;
        *gpu_dpcr_reg |= 0x800;
        *gpu_dma2_madr_reg = (unsigned long)p;
        *gpu_dma2_bcr_reg = ((cnt / 16) << 16) | 0x10;
        *gpu_dma2_chcr_reg = 0x01000201;
    }
    return 0;
}

/* NON_MATCHING: register allocation, as in _dws (n in $a0, GP1/GP0 pointers in $a2/$a1 in the ROM) */
int _drs(rect, p)
    RECT *rect;
    unsigned long *p;
{
    RECT r;
    int unused[1];
    int cnt;
    int n;
    int i;

    r.x = rect->x;
    r.y = rect->y;
    r.w = rect->w;
    r.h = rect->h;
    i = 0x800000;
    r.w = r.w <= 0 ? 1 : (r.w > 0x3FF ? 0x3FF : r.w);
    r.h = r.h <= 0 ? 1 : (r.h > 0x1FF ? 0x1FF : r.h);
    cnt = (r.w * r.h + 1) / 2;
    if (cnt == 0)
        return -1;
    while (!(*gpu_gp1_reg & 0x04000000)) {
        if (i-- == 0)
            gpu_timeout_dump();
    }
    *gpu_gp0_reg = 0x01000000;
    *gpu_gp0_reg = 0xC0000000;
    *gpu_gp0_reg = *(unsigned long *)&r.x;
    *gpu_gp0_reg = *(unsigned long *)&r.w;
    while (!(*gpu_gp1_reg & 0x08000000))
        ;
    n = cnt % 16;
    while (n--)
        *p++ = *gpu_gp0_reg;
    if (cnt / 16 != 0) {
        *gpu_gp1_reg = 0x04000003;
        *gpu_dpcr_reg |= 0x800;
        *gpu_dma2_madr_reg = (unsigned long)p;
        *gpu_dma2_bcr_reg = ((cnt / 16) << 16) | 0x10;
        *gpu_dma2_chcr_reg = 0x01000200;
    }
    return 0;
}

void _ctl(v)
    unsigned long v;
{
    *gpu_gp1_reg = v;
}

void gpu_nop()
{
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

unsigned long _status()
{
    return *gpu_gp1_reg;
}

int _param(v)
    int v;
{
    *gpu_gp1_reg = v | 0x10000000;
    return *gpu_gp0_reg;
}

int gpu_vsync(mode)
    int mode;
{
    unsigned long s;
    int n;
    int m;

    n = 0;
    s = *gpu_gp1_reg;
    if (mode == 0) {
        if (s & 0x00080000) {
            while (!((s ^ *gpu_gp1_reg) & 0x80000000))
                n++;
        } else {
            m = *gpu_imask_reg;
            *gpu_imask_reg &= ~1;
            m &= 1;
            while (*gpu_istat_reg & 1)
                *gpu_istat_reg &= ~1;
            while (!(*gpu_istat_reg & 1))
                n++;
            *gpu_imask_reg |= m;
        }
        return n;
    }
    return (*gpu_gp1_reg & 0x80000000) ? 1 : 0;
}

int _addque(fn, a1, a2)
    int (*fn)();
    int a1, a2;
{
    int next;
    int cnt;

    next = (gpu_que_wr + 1) & 0xF;
    cnt = 0x800000;
    if (gpu_que_rd == next) {
        do {
            if (!(*gpu_dma2_chcr_reg & 0x01000000))
                _exeque();
            if (cnt-- == 0) {
                gpu_timeout_dump();
                return -1;
            }
        } while (next == gpu_que_rd);
    }
    gpu_queue[gpu_que_wr].fn = fn;
    gpu_queue[gpu_que_wr].a1 = a1;
    gpu_queue[gpu_que_wr].a2 = a2;
    gpu_que_wr = next;
    if (!(*gpu_dma2_chcr_reg & 0x01000000))
        _exeque();
    return gpu_que_wr;
}

static int gpu_in_drain = 0;

int _exeque()
{
    int busy;
    int cnt;

    if (gpu_in_drain != 0)
        return -1;
    gpu_in_drain = 1;
    for (;;) {
        if (*gpu_dma2_chcr_reg & 0x01000000) {
            busy = 1;
            break;
        }
        if (gpu_que_wr == gpu_que_rd) {
            busy = 0;
            break;
        }
        cnt = 0x800000;
        while (!(*gpu_gp1_reg & 0x10000000)) {
            if (cnt-- == 0) {
                gpu_timeout_dump();
                break;
            }
        }
        *gpu_gp1_reg = 0x04000000;
        gpu_queue[gpu_que_rd].fn(gpu_queue[gpu_que_rd].a1, gpu_queue[gpu_que_rd].a2);
        gpu_que_rd = (gpu_que_rd + 1) & 0xF;
    }
    gpu_in_drain = 0;
    return busy;
}

int _reset(mode)
    int mode;
{
    switch (mode) {
    case 0:
        *gpu_dma2_chcr_reg = 0x401;
        *gpu_gp1_reg = 0;
        gpu_que_wr = gpu_que_rd = 0;
        break;
    case 1:
        *gpu_dma2_chcr_reg = 0x401;
        *gpu_gp1_reg = 0x04000000;
        *gpu_gp1_reg = 0x02000000;
        *gpu_gp1_reg = 0x01000000;
        gpu_que_wr = gpu_que_rd = 0;
        break;
    }
    *gpu_gp0_reg = 0xE1001000;
    *gpu_gp0_reg = 0xE1001000;
    *gpu_gp0_reg = 0xE1001000;
    return (*gpu_gp1_reg & 0x1000) ? 1 : 0;
}

int _sync(mode)
    int mode;
{
    int cnt;

    cnt = 0x800000;
    if (mode == 0) {
        while (gpu_que_wr != gpu_que_rd) {
            if (cnt-- == 0) {
                gpu_timeout_dump();
                return -1;
            }
            if (!(*gpu_dma2_chcr_reg & 0x01000000))
                _exeque();
        }
        cnt = 0x800000;
        for (;;) {
            if (cnt-- == 0) {
                gpu_timeout_dump();
                return -1;
            }
            if (!(*gpu_gp1_reg & 0x60000000)) {
                if (*gpu_gp1_reg & 0x10000000)
                    return 0;
                continue;
            }
            if (!(*gpu_dma2_chcr_reg & 0x01000000)) {
                *gpu_gp1_reg = 0x04000000;
                return 0;
            }
        }
    } else {
        if (gpu_que_wr != gpu_que_rd)
            return 2;
        if (!(*gpu_gp1_reg & 0x10000000))
            return 1;
        return 0;
    }
}

/* wait for (mode 0) or test (1) the GPU's ready-for-command flag */
int gpu_ready(mode)
    int mode;
{
    int cnt;

    if (mode != 0)
        return !(*gpu_gp1_reg & 0x04000000) ? 1 : 0;
    cnt = 0x800000;
    while (!(*gpu_gp1_reg & 0x04000000)) {
        if (cnt-- == 0) {
            gpu_timeout_dump();
            return -1;
        }
    }
    return 0;
}
