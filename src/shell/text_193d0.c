/*
 * shell: double-buffered display list handling. gfx_flip_display_buffer flips between two 0x1420-byte
 * display-list buffers, resets them and re-queues the sprites; gfx_submit_buffer passes a 0x70-byte
 * sprite structure by value to gfx_queue_frame.
 */
#include "common.h"

typedef struct {
    int w[0x1C];
} SPRITE;

extern volatile int D_80079E64;
extern int D_800EA7C0;
extern int D_800E6FB4;
extern char D_800DFFB0[];
extern SPRITE D_800E6FB8[][0x40];
extern void func_8004F364(), func_80051834(), ring_add_to_ot(), spr_add_to_ot_by_depth();
extern void gfx_wait_frame_queue(), gfx_queue_frame();

void gfx_flip_display_buffer(cur, pbuf, arg2)
    char *cur;
    char **pbuf;
{
    int i;

    if (cur == *pbuf) {
        *pbuf = cur + 0x1420;
        D_80079E64 = 0;
    } else {
        *pbuf = cur;
        D_80079E64 = 0;
    }
    func_8004F364(*pbuf + 0x70, 0x400);
    func_80051834(*pbuf + 0x106C, *pbuf + 0x1070);
    ring_add_to_ot(*pbuf + 0x1088, *pbuf + 0x1064);
    if (D_800EA7C0 == -1) {
        for (i = 0; i < D_800E6FB4; i++) {
            if (((SPRITE (*)[0x40])D_800DFFB0)[D_80079E64][i].w[0x1C1D] != 0x3FE) {
                spr_add_to_ot_by_depth(*pbuf, &D_800E6FB8[D_80079E64][i]);
            }
        }
    }
}

/* the 0x70-byte block is two by-value arguments: a word-aligned 0x5C-byte part (aligned
 * lw/sw copy) and a char-only 0x14-byte part (lwl/lwr copy) */
typedef struct { long w[0x5C / 4]; } SPRPART_A;
typedef struct { char c[0x14]; } SPRPART_B;
typedef struct { SPRPART_A a; SPRPART_B b; } SPRPARTS;

void gfx_submit_buffer(sp)
    char *sp;
{
    gfx_wait_frame_queue(1);
    gfx_queue_frame(sp + 0x106C, ((SPRPARTS *)sp)->a, ((SPRPARTS *)sp)->b);
}
