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
#ifdef SHELL_EU
extern void grid_add_to_ot();
#define BUF_SIZE 0x20F0         /* (two gouraud quads and two line grids, no ring) */
#else
#define BUF_SIZE 0x1420
#endif
extern void gfx_wait_frame_queue(), gfx_queue_frame();
#ifdef SHELL_V40
extern int menu_current_screen;
#endif
#ifdef SHELL_JP
extern SPRITE menu_btn_c_sprites[];
extern void menu_draw_pointer_sprite();
#endif

void gfx_flip_display_buffer(cur, pbuf, arg2)
    char *cur;
    char **pbuf;
{
    int i;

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
#elif defined(SHELL_V40)
    ring_add_to_ot(*pbuf + 0x1088, *pbuf + 0x1064);
    AddPrim(*pbuf + 0x1064, *pbuf + 0x1070);
#else
    AddPrim(*pbuf + 0x106C, *pbuf + 0x1070);
    ring_add_to_ot(*pbuf + 0x1088, *pbuf + 0x1064);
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
#ifdef SHELL_V40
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
