/*
 * shell: double-buffered GPU packet list upload. gfx_copy_packet_chain copies a GPU ordering-table
 * packet chain (tag word = length << 24 | next address) into a buffer, relocating the links;
 * gfx_queue_frame queues a frame (draw env, display env, chain) into the buffer not on screen
 * and gfx_send_queued_frame (a root-counter/event callback) sends it once the counter has passed.
 */
#include "common.h"

struct Env1 { int w[23]; };     /* 0x5C bytes */
struct Env2 { char b[0x14]; };  /* 0x14 bytes, byte-aligned */

extern void gfx_copy_packet_chain();
extern void gfx_copy_words();
extern void DrawOTag();
extern void PutDrawEnv();
extern void PutDispEnv();
extern void sio_init_port();
extern int sio_get_status();
extern void sio_enable_port();
extern void sio_disable_port();
extern void sio_clear_status();
extern int B_OpenEvent();
extern void B_EnableEvent();
extern void SYS_ExitCriticalSection();
extern void SYS_EnterCriticalSection();
extern void B_CloseEvent();

#ifdef SHELL_V4X
extern void ResetGraph();
extern void gfx_capture_spu();
/* v4.0J: the sound scope's SPU capture (a DMA from sound RAM, started with the next frame) */
char *gfx_capture_buf = 0;
int gfx_queue_event = 0;
int gfx_queue_active = 0;
#ifdef SHELL_V41ON
/* (v4.1 on: the registers by their addresses) */
#define gfx_spu_regs    ((volatile unsigned short *)0x1F801C00)
#define gfx_spu_delay   ((volatile unsigned short *)0x1F801014)
#define gfx_dma_dpcr    ((volatile unsigned short *)0x1F8010F0)
#define gfx_dma4_madr   ((volatile int *)0x1F8010C0)
#define gfx_dma4_bcr    ((volatile int *)0x1F8010C4)
#define gfx_dma4_chcr   ((volatile int *)0x1F8010C8)
#else
static volatile unsigned short *gfx_spu_regs = (unsigned short *)0x1F801C00;
static volatile unsigned short *gfx_spu_delay = (unsigned short *)0x1F801014;
static volatile unsigned short *gfx_dma_dpcr = (unsigned short *)0x1F8010F0;
static volatile int *gfx_dma4_madr = (int *)0x1F8010C0;
static volatile int *gfx_dma4_bcr = (int *)0x1F8010C4;
static volatile int *gfx_dma4_chcr = (int *)0x1F8010C8;
#endif
#elif defined(SHELL_FQ_NOFLAG)
extern int gfx_queue_event;             /* (v2.2: uninitialised, and no active flag) */
#elif defined(SHELL_VCD22)
extern int gfx_queue_event;
int gfx_queue_stopped = 1;              /* (SCPH-5903: a stopped flag instead of an active one) */
#else
int gfx_queue_event = 0;
int gfx_queue_active = 0;
#endif
extern int shell_is_pal;
#ifdef SHELL_V4X
/* this file's .bss (0x800B5C50) */
static int gfx_queued_mode[2];          /* bit 0: the list is drawn in place; bit 1: ResetGraph(1) first */
static struct Env1 gfx_queued_draw_env[2];
static struct Env2 gfx_queued_disp_env[2];
static short gfx_queue_index;
static volatile int gfx_queue_pending;
static int gfx_queue_unused;
extern unsigned *gfx_queued_list[2];
#else
extern struct Env1 gfx_queued_draw_env[2];
extern struct Env2 gfx_queued_disp_env[2];
extern volatile short gfx_queue_index;
extern volatile int gfx_queue_pending;
extern int gfx_queue_unused;
#endif
extern char gfx_packet_buffer[2][0x10000];

void gfx_send_queued_frame() {
#ifndef SHELL_V1X
    int n;
#endif

    if (gfx_queue_pending != 0) {
#ifdef SHELL_V1X
        /* (v1.x: root counter 1, a fixed 30 lines) */
        sio_clear_status(0xF2000001);
        sio_enable_port(0xF2000001);
        while (sio_get_status(0xF2000001) < 0x1E)
            ;
        sio_disable_port(0xF2000001);
#elif defined(SHELL_V20)
        /* (v2.0: counted on root counter 1, the line counter) */
        sio_clear_status(0xF2000001);
        sio_enable_port(0xF2000001);
        if (shell_is_pal != 0)
            n = 0x4A;
        else
            n = 0x16;
        while (sio_get_status(0xF2000001) < n)
            ;
        sio_disable_port(0xF2000001);
#elif defined(SHELL_V4X)
        if (shell_is_pal != 0)
            n = 0x4A;
        else
            n = 0x16;
        sio_clear_status(0xF2000002);
        if (gfx_capture_buf != 0)
            gfx_capture_spu();
        while (sio_get_status(0xF2000002) < n * 0x108)
            ;
        if (gfx_queued_mode[gfx_queue_index] & 2)
            ResetGraph(1);
#else
        if (shell_is_pal != 0)
            n = 0x4A;
        else
            n = 0x16;
        sio_clear_status(0xF2000002);
        while (sio_get_status(0xF2000002) < n * 0x108)
            ;
#endif
        PutDrawEnv(&gfx_queued_draw_env[gfx_queue_index]);
        PutDispEnv(&gfx_queued_disp_env[gfx_queue_index]);
#ifdef SHELL_V4X
        if (gfx_queued_mode[gfx_queue_index] & 1)
            DrawOTag(gfx_queued_list[gfx_queue_index]);
        else
#endif
        DrawOTag(gfx_packet_buffer[gfx_queue_index]);
        gfx_queue_pending--;
    }
}

#ifdef SHELL_V41ON
/* v4.1 on: the frame switch on its own, for the sound scope's frames */
void gfx_present_queued_frame() {
    if (gfx_queued_mode[gfx_queue_index] & 2)
        ResetGraph(1);
    PutDrawEnv(&gfx_queued_draw_env[gfx_queue_index]);
    PutDispEnv(&gfx_queued_disp_env[gfx_queue_index]);
    if (gfx_queued_mode[gfx_queue_index] & 1)
        DrawOTag(gfx_queued_list[gfx_queue_index]);
    else
        DrawOTag(gfx_packet_buffer[gfx_queue_index]);
}

void gfx_reset_frame_queue() {
    gfx_queue_pending = 0;
    gfx_queue_unused = 0;
    gfx_queue_index = 0;
    gfx_queued_mode[0] = 0;
    gfx_queued_mode[1] = 0;
}
#endif

void gfx_start_frame_queue() {
    SYS_EnterCriticalSection();
    gfx_queue_event = B_OpenEvent(0xF2000003, 2, 0x1000, gfx_send_queued_frame);
    B_EnableEvent(gfx_queue_event);
    sio_init_port(0xF2000003, 1, 0x1000);
    sio_enable_port(0xF2000003);
#if !defined(SHELL_V20) && !defined(SHELL_V1X)
    sio_init_port(0xF2000002, 0xFFFF, 0x2000);
    sio_enable_port(0xF2000002);
#endif
    SYS_ExitCriticalSection();
#ifdef SHELL_V41ON
    gfx_reset_frame_queue();
#else
    gfx_queue_pending = 0;
    gfx_queue_unused = 0;
    gfx_queue_index = 0;
#ifdef SHELL_V4X
    gfx_queued_mode[0] = 0;
    gfx_queued_mode[1] = 0;
#endif
#endif
#ifdef SHELL_VCD22
    gfx_queue_stopped = 0;
#elif !defined(SHELL_FQ_NOFLAG)
    gfx_queue_active = 1;
#endif
}

void gfx_stop_frame_queue() {
#if defined(SHELL_V20) || defined(SHELL_V1X)
    B_CloseEvent(gfx_queue_event);
#elif defined(SHELL_FQ_NOFLAG)
    B_CloseEvent(gfx_queue_event);
    sio_init_port(0xF2000002, 0, 0x2000);
    sio_disable_port(0xF2000002);
#elif defined(SHELL_VCD22)
    if (gfx_queue_stopped == 0) {
        gfx_queue_stopped = 1;
        B_CloseEvent(gfx_queue_event);
        sio_init_port(0xF2000002, 0, 0x2000);
        sio_disable_port(0xF2000002);
    }
#else
    if (gfx_queue_active != 0) {
        B_CloseEvent(gfx_queue_event);
        sio_init_port(0xF2000002, 0, 0x2000);
        sio_disable_port(0xF2000002);
        gfx_queue_active = 0;
    }
#endif
}

#ifdef SHELL_V4X
void gfx_queue_frame(list, env1, env2, mode)
    unsigned *list;
    struct Env1 env1;
    struct Env2 env2;
    int mode;
{
    int i;

    i = gfx_queue_index ^ 1;
    if (mode & 1)
        gfx_queued_list[i] = list;
    else
        gfx_copy_packet_chain(list, gfx_packet_buffer[i]);
    gfx_queued_mode[i] = mode;
#else
void gfx_queue_frame(list, env1, env2)
    unsigned *list;
    struct Env1 env1;
    struct Env2 env2;
{
    int i;

    i = gfx_queue_index ^ 1;
    gfx_copy_packet_chain(list, gfx_packet_buffer[i]);
#endif
    gfx_queued_draw_env[i] = env1;
    gfx_queued_disp_env[i] = env2;
#ifdef SHELL_V4X
    gfx_queue_index ^= 1;
#else
    gfx_queue_index = i;
#endif
    gfx_queue_pending = 2;
}

int gfx_wait_frame_queue(mode) int mode; {
    if (mode == 1)
        while (gfx_queue_pending >= 2)
            ;
    if (mode == 0)
        while (gfx_queue_pending != 0)
            ;
    return gfx_queue_pending;
}

struct Tag {
    unsigned addr : 24;
    unsigned len : 8;
};

#ifdef SHELL_V4X
/* NON_MATCHING: v4.0J: the word copy written in place, the end tag keeps its length; 65/72
 * instructions: the ROM keeps 0xFFFFFF in $s0 and one more pointer live in the loop (the copy's
 * count goes through three registers, ours two) */
void gfx_copy_packet_chain(src, dst)
    struct Tag *src;
    struct Tag *dst;
{
    unsigned n;
    struct Tag *p;
    int *d, *s;
    int k;

    n = 0;
    p = dst;
    for (;;) {
        if (n + src->len >= 0x4000)
            break;
        p = &dst[n];
        p->len = src->len;
        n++;
        if (src->len != 0) {
            d = (int *)&dst[n];
            s = (int *)(src + 1);
            k = src->len;
            while (k--)
                *d++ = *s++;
            n += src->len;
        }
        if (src->addr == 0xFFFFFF)
            break;
        p->addr = (unsigned)&dst[n];
        src = (struct Tag *)src->addr;
    }
    p->addr = 0xFFFFFF;
}

/* copy the sound scope's 0x800 bytes of SPU capture data to gfx_capture_buf */
void gfx_capture_spu()
{
    *gfx_spu_delay = (*gfx_spu_delay & 0xF0FFFFFF) | 0x22000000;
    *gfx_dma_dpcr = (*gfx_dma_dpcr & 0xFFF0FFFF) | 0x80000;
    gfx_spu_regs[0xD3] = 0;
    while (gfx_spu_regs[0xD3] != 0)
        ;
    gfx_spu_regs[0xD5] |= 0x30;
    while ((gfx_spu_regs[0xD5] & 0x30) != 0x30)
        ;
    *gfx_dma4_madr = (int)gfx_capture_buf;
    *gfx_dma4_bcr = 0x200010;
    *gfx_dma4_chcr = 0x1000200;
    while (*gfx_dma4_chcr & 0x1000000)
        ;
    gfx_spu_regs[0xD3] = 0;
    gfx_spu_regs[0xD5] &= 0xFFCF;
    gfx_capture_buf = 0;
}

void gfx_capture_stub()
{
}

void gfx_set_capture_buf(buf)
    char *buf;
{
    gfx_capture_buf = buf;
}
#else
/* NON_MATCHING: 7 edits, 16 register differences (SCPH-5501). The ROM extracts the packet
 * length into $v1 and copies it to $a2 in the call's delay slot. This draft puts it in $a2
 * directly. Length locals and a separate tag word did not recover that copy. Passing p + 1
 * as the destination moved one instruction into place but made four more register differences. */
void gfx_copy_packet_chain(src, dst)
    struct Tag *src;
    struct Tag *dst;
{
    unsigned n;
    struct Tag *p;

    n = 0;
    p = dst;
    for (;;) {
        if (n + src->len >= 0x4000)
            break;
        p = &dst[n];
        p->len = src->len;
        n++;
        if (src->len != 0) {
            gfx_copy_words(&dst[n], src + 1, src->len);
            n += src->len;
        }
        if (src->addr == 0xFFFFFF)
            break;
        p->addr = (unsigned)&dst[n];
        src = (struct Tag *)src->addr;
    }
    p->len = 0;
    p->addr = 0xFFFFFF;
}

#ifdef SHELL_V1X
extern void FntPrint();

/* (v1.x) debug: print the length and link of each packet in the queued buffer */
/* NON_MATCHING: 3 edits, 30 register differences (v1.1J). The ROM computes the packet's
 * address in $v0, loads the tag once into $v1 for both arguments, and copies the address to
 * $s0 for the test after the call; this keeps the tag in $s0 as well (one more saved
 * register). A volatile cast on one argument's read (1 edit, 4 differences, but two loads) and
 * a word local with the fields shifted out by hand (1 edit, 6) both fix the saved registers;
 * neither gives the `$s0 = $v0` copy. Writing the address twice reloads gfx_queue_index,
 * which is volatile here. */
void gfx_dump_queued_packets()
{
    int i;
    struct Tag *p;

    for (i = 0;; i += p->len + 1) {
        p = (struct Tag *)gfx_packet_buffer[gfx_queue_index] + i;
        FntPrint("NUM=%d, PTR=%x\n", p->len, p->addr);
        if (p->addr == 0xFFFFFF)
            break;
    }
}

#endif
void gfx_copy_words(dst, src, n)
    int *dst;
    int *src;
    int n;
{
    while (n--) {
        *dst++ = *src++;
    }
}
#endif
