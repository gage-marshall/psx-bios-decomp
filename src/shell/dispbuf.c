/*
 * shell: double-buffered display list handling. gfx_flip_display_buffer flips between two 0x1420-byte
 * display-list buffers, resets them and re-queues the sprites; gfx_submit_buffer passes a 0x70-byte
 * sprite structure by value to gfx_queue_frame.
 */
#include "common.h"

typedef struct {
    int w[0x1C];
} SPRITE;

extern volatile int disp_buffer_index;
extern int menu_pending_screen;
extern int menu_btn_a_count;
extern char menu_btn_b_sprites[];
extern SPRITE menu_btn_a_sprites[][0x40];
extern void ClearOTagR(), AddPrim(), ring_add_to_ot(), spr_add_to_ot_by_depth();
#if defined(SHELL_EU) || defined(SHELL_PSONE)
extern void grid_add_to_ot();
#define BUF_SIZE 0x20F0         /* (two gouraud quads and two line grids, no ring) */
#elif defined(SHELL_V1X)
#define BUF_SIZE 0x96A8         /* (a grid of quads and 64 lines before the ring) */
extern void DrawSync(), VSync(), PutDrawEnv(), PutDispEnv(), DrawOTag();
#else
#define BUF_SIZE 0x1420
#endif
extern void gfx_wait_frame_queue(), gfx_queue_frame();
#ifdef SHELL_V4X
extern int menu_current_screen;
#endif
#ifdef SHELL_V41ON
extern int shell_is_pal;
extern void dbuf_flip(), dbuf_add_prim(), dbuf_submit();
#endif
#ifdef SHELL_JP
extern SPRITE menu_btn_c_sprites[];
extern void menu_draw_pointer_sprite();
#endif

void gfx_flip_display_buffer(cur, pbuf, arg2)
    char *cur;
    char **pbuf;
{
#ifdef SHELL_V1X
    int unused[12];             /* (dead locals: the v1.x frame is 0x30 bytes bigger) */
    int unused2;
#endif
    int i;

#if defined(SHELL_PSONE)
    dbuf_flip(cur, pbuf);
    disp_buffer_index = 0;
    AddPrim(*pbuf + 0x106C, *pbuf + 0x1088);     /* (the European background) */
    AddPrim(*pbuf + 0x106C, *pbuf + 0x10AC);
    grid_add_to_ot(*pbuf + 0x10D0, *pbuf + 0x1068);
    grid_add_to_ot(*pbuf + 0x18E0, *pbuf + 0x1064);
#elif defined(SHELL_V41ON)
    dbuf_flip(cur, pbuf);
    disp_buffer_index = 0;
    if (shell_is_pal == 0) {
        ring_add_to_ot(*pbuf + 0x1088, *pbuf + 0x1064);
        dbuf_add_prim(*pbuf, 3);
    } else {
        ring_add_to_ot(*pbuf + 0x1088, *pbuf + 0x1064);
        dbuf_add_prim(*pbuf, 3);
    }
#else
    if (cur == *pbuf) {
        *pbuf = cur + BUF_SIZE;
        disp_buffer_index = 0;
    } else {
        *pbuf = cur;
        disp_buffer_index = 0;
    }
    ClearOTagR(*pbuf + 0x70, 0x400);
#ifdef SHELL_EU
    AddPrim(*pbuf + 0x106C, *pbuf + 0x1088);
    AddPrim(*pbuf + 0x106C, *pbuf + 0x10AC);
    grid_add_to_ot(*pbuf + 0x10D0, *pbuf + 0x1068);
    grid_add_to_ot(*pbuf + 0x18E0, *pbuf + 0x1064);
#elif defined(SHELL_V1X)
    AddPrim(*pbuf + 0x106C, *pbuf + 0x1070);
    ring_add_to_ot(*pbuf + 0x8F10, *pbuf + 0x1064);
#elif defined(SHELL_V40)
    ring_add_to_ot(*pbuf + 0x1088, *pbuf + 0x1064);
    AddPrim(*pbuf + 0x1064, *pbuf + 0x1070);
#else
    AddPrim(*pbuf + 0x106C, *pbuf + 0x1070);
    ring_add_to_ot(*pbuf + 0x1088, *pbuf + 0x1064);
#endif
#endif
    if (menu_pending_screen == -1) {
        for (i = 0; i < menu_btn_a_count; i++) {
            if (((SPRITE (*)[0x40])menu_btn_b_sprites)[disp_buffer_index][i].w[0x1C1D] != 0x3FE) {
                spr_add_to_ot_by_depth(*pbuf, &menu_btn_a_sprites[disp_buffer_index][i]);
            }
        }
#ifdef SHELL_JP
        /* (no mouse pointer: the menu cursor is drawn here) */
        menu_draw_pointer_sprite(*pbuf, &menu_btn_c_sprites[disp_buffer_index]);
#endif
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
#if defined(SHELL_V1X)
    /* (v1.x: no frame queue, the buffer is drawn here) */
    DrawSync(0);
    VSync(0);
    PutDrawEnv(sp);
    PutDispEnv(sp + 0x5C);
    DrawOTag(sp + 0x106C);
#elif defined(SHELL_V41ON)
    int mode;

    if (menu_current_screen == 1 || menu_current_screen == -1) {
        mode = 0;
    } else {
        mode = 2;
    }
    gfx_wait_frame_queue(1);
    dbuf_submit(sp, mode);
#elif defined(SHELL_V40)
    int mode;

    gfx_wait_frame_queue(1);
    /* (the menus and the card manager: a plain frame; the CD player's screens: mode 2) */
    if (menu_current_screen == 1 || menu_current_screen == -1) {
        mode = 0;
    } else {
        mode = 2;
    }
    gfx_queue_frame(sp + 0x106C, ((SPRPARTS *)sp)->a, ((SPRPARTS *)sp)->b, mode);
#else
    gfx_wait_frame_queue(1);
    gfx_queue_frame(sp + 0x106C, ((SPRPARTS *)sp)->a, ((SPRPARTS *)sp)->b);
#endif
}
