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
extern int func_8005AA10();
extern void func_8005AA20();
extern void SYS_ExitCriticalSection();
extern void SYS_EnterCriticalSection();
extern void func_8005AB70();

#ifdef SHELL_FQ_NOFLAG
extern int gfx_queue_event;             /* (v2.2: uninitialised, and no active flag) */
#elif defined(SHELL_VCD22)
extern int gfx_queue_event;
int gfx_queue_stopped = 1;              /* (SCPH-5903: a stopped flag instead of an active one) */
#else
int gfx_queue_event = 0;
int gfx_queue_active = 0;
#endif
extern int shell_is_pal;
extern struct Env1 gfx_queued_draw_env[2];
extern struct Env2 gfx_queued_disp_env[2];
extern volatile short gfx_queue_index;
extern volatile int gfx_queue_pending;
extern int gfx_queue_unused;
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
        DrawOTag(gfx_packet_buffer[gfx_queue_index]);
        gfx_queue_pending--;
    }
}

void gfx_start_frame_queue() {
    SYS_EnterCriticalSection();
    gfx_queue_event = func_8005AA10(0xF2000003, 2, 0x1000, gfx_send_queued_frame);
    func_8005AA20(gfx_queue_event);
    sio_init_port(0xF2000003, 1, 0x1000);
    sio_enable_port(0xF2000003);
#if !defined(SHELL_V20) && !defined(SHELL_V1X)
    sio_init_port(0xF2000002, 0xFFFF, 0x2000);
    sio_enable_port(0xF2000002);
#endif
    SYS_ExitCriticalSection();
    gfx_queue_pending = 0;
    gfx_queue_unused = 0;
    gfx_queue_index = 0;
#ifdef SHELL_VCD22
    gfx_queue_stopped = 0;
#elif !defined(SHELL_FQ_NOFLAG)
    gfx_queue_active = 1;
#endif
}

void gfx_stop_frame_queue() {
#if defined(SHELL_V20) || defined(SHELL_V1X)
    func_8005AB70(gfx_queue_event);
#elif defined(SHELL_FQ_NOFLAG)
    func_8005AB70(gfx_queue_event);
    sio_init_port(0xF2000002, 0, 0x2000);
    sio_disable_port(0xF2000002);
#elif defined(SHELL_VCD22)
    if (gfx_queue_stopped == 0) {
        gfx_queue_stopped = 1;
        func_8005AB70(gfx_queue_event);
        sio_init_port(0xF2000002, 0, 0x2000);
        sio_disable_port(0xF2000002);
    }
#else
    if (gfx_queue_active != 0) {
        func_8005AB70(gfx_queue_event);
        sio_init_port(0xF2000002, 0, 0x2000);
        sio_disable_port(0xF2000002);
        gfx_queue_active = 0;
    }
#endif
}

void gfx_queue_frame(list, env1, env2)
    unsigned *list;
    struct Env1 env1;
    struct Env2 env2;
{
    int i;

    i = gfx_queue_index ^ 1;
    gfx_copy_packet_chain(list, gfx_packet_buffer[i]);
    gfx_queued_draw_env[i] = env1;
    gfx_queued_disp_env[i] = env2;
    gfx_queue_index = i;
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

/* NON_MATCHING: 58/76; $4 = &dst[n] now matches (arg 0 written as &dst[n] after n++); the ROM keeps the length temp in $3 and copies it to $6 for the call, we compute it into $6 directly (one instruction short) */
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
/* NON_MATCHING: the ROM keeps p in $s0 and loads the tag into a temporary; this keeps the tag in $s0 (one more saved register) */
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
