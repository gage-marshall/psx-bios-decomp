/*
 * shell (v4.x): the CD player's sound scope (SELECT in the CD player). Its graphics are PsyQ
 * code (the sgfx_* functions, a listing: docs/shell.md "PsyQ-built code stays a listing"); this
 * is the control part: the scope's own frame loop (scope_update, called by the shell's frame loop
 * while scope_active), the pad (the shoulder buttons and START still drive the CD player, the
 * others the graphics), four pulsing corner markers, and a recorder: the pad changes can be
 * recorded (CROSS+R1), played back (CROSS+L1) and saved to or loaded from a memory card
 * (CROSS+R2 / CROSS+L2: the file "BPLAYSTATION", whose icon is the three wave tiles).
 * All names are ours.
 */
#include "common.h"

typedef unsigned char u_char;

#define ABS(a) ((a) < 0 ? -(a) : (a))
#define setRECT(r, _x, _y, _w, _h) ((r)->x = (_x), (r)->y = (_y), (r)->w = (_w), (r)->h = (_h))

typedef struct {
    short x, y, w, h;
} RECT;

typedef struct {                /* sprite.c's TimImage */
    int mode;
    short px, py;
    unsigned short pw, ph;
    unsigned int *paddr;
    short cx, cy;
    unsigned short cw, ch;
    unsigned int *caddr;
} TIMIMAGE;

typedef struct {                /* sprite.c's TimInfo */
    short tpage;
    short u, v;
} TIMINFO;

typedef struct {                /* a 16-bit TIM: header, pixels */
    long id, flag, bnum;
    short x, y, w, h;
    unsigned short data[1];
} TIM16;

typedef struct {
    int w[0x1C];                /* sprite.c's Sprite */
} SPRITE;

typedef struct {                /* a recorded pad state */
    unsigned long time;         /* scope_tick when it started */
    unsigned short len;         /* (frames - 1) it lasted */
    unsigned short pad;         /* the buttons */
} SCOPEEVENT;

typedef struct {                /* the memory card file (0x1E80 bytes): its header */
    char magic[2];              /* "SC" */
    char type;                  /* 0x11 or 0x13 (see scope_card_save) */
    char blocks;
    char title[0x5C];           /* Shift-JIS */
    char clut[0x20];            /* the icon */
    char icon[3][0x80];
    long version;               /* 0x10000 */
    long sum;                   /* scope_checksum */
    unsigned long count;        /* events recorded */
    int param_a, param_b;       /* the graphics' settings when recording started */
    char unused[0x4C];
} SCOPESAVE;                    /* followed by scope_events */

/* the environment pair passed by value (see dbuf.c) */
typedef struct { long w[0x5C / 4]; } ENVPART_A;
typedef struct { char c[0x14]; } ENVPART_B;
typedef struct { ENVPART_A a; ENVPART_B b; } ENVPARTS;

extern int A_2F(), ptr_poll_input(), tim_upload_to_vram();
extern void A_memcpy(), A_strcpy(), ClearOTagR(), VSync(), printf();
extern short GetTPage();
extern void MemCardAccept(), MemCardEnd(), MemCardInit(), MemCardReadFile(), MemCardStart();
extern void MemCardStop(), MemCardWriteFile();
extern int MemCardCreateFile(), MemCardFormat(), MemCardSync();
extern void gen_ring_image(), gfx_queue_frame(), gfx_set_capture_buf(), gfx_wait_frame_queue();
extern void ptr_get_motion(), ptr_set_position();
extern void spr_add_to_ot(), spr_init_from_image(), spr_set_color(), spr_set_position();
extern void spr_set_semi_trans(), spr_set_shade_tex(), spr_set_size(), vram_mark_pixel_rect();
extern void cdp_check_disc_status(), cdp_next_track(), cdp_play_track(), cdp_poll_events();
extern void cdp_prev_track(), cdp_start_fast_forward(), cdp_start_rewind(), cdp_toggle_pause();
/* the scope's graphics (PsyQ code) */
extern void sgfx_start(), sgfx_set_work_area(), sgfx_draw(), sgfx_step();
extern int sgfx_pattern_count(), sgfx_get_pattern(), sgfx_get_param_a(), sgfx_get_param_b();
extern int sgfx_get_blend();
extern void sgfx_set_pattern(), sgfx_key_right(), sgfx_key_left(), sgfx_set_param_b(), sgfx_key_down();
extern void sgfx_key_up(), sgfx_set_hold(), sgfx_set_level(), sgfx_key_square(), sgfx_set_param_a();
extern void sgfx_key_up_cross(), sgfx_key_down_cross(), sgfx_set_auto(), sgfx_key_circle();

extern int menu_pad, menu_prev_pad, cdp_play_state, cdp_lid_open, shell_strict_license_check;
extern int shell_is_pal, shell_screen_height;
extern char *disp_cur_buffer;
extern char disp_buffers[], disp_buffer1[];
extern int scope_active;        /* the scope runs (main.c's frame loop calls scope_update) */
extern int scope_frame_count;   /* frames before it was first started: random numbers to skip */
extern int scope_mode;          /* 0, 1 recording, 2 playing, 5/6 recording armed, 7 playback armed */
extern unsigned long scope_play_index;
extern unsigned long scope_rec_index;
extern int scope_started, scope_pattern_count, scope_pattern;
extern unsigned long scope_tick;
extern int scope_play_delay;
extern int scope_play_pad;
extern int scope_level;
extern SCOPESAVE scope_save;
extern SCOPEEVENT scope_events[900];   /* (the file's data, right after scope_save) */

/* The shared work area begins at the menu's B sprite list. The scope recording
   follows both double-buffered lists, the menu selection and the scope state. */
extern struct {
    int count_b;
    SPRITE buttons_b[2][128];
    int count_a;
    SPRITE buttons_a[2][64];
    int first_button, button_count, pending_screen;
    int active, mode;
    unsigned long play_index, rec_index;
    int frame_count, started, pattern_count, pattern;
    unsigned long tick;
    int play_delay, play_pad, level;
    SCOPESAVE save;
    SCOPEEVENT events[900];
} menu_btn_b_sprites;


void scope_enable();
int scope_poll_pad();
int scope_record_key();
void scope_clear_recording();
int scope_check_play_end();
void scope_stop();
void scope_rewind();
void scope_card_access();
int scope_card_save();
int scope_card_load();
void scope_checksum();
void scope_make_sprite();
void scope_draw_marker();
int scope_card_frame();
int scope_marker();

/* the memory card icon: three 16x16 4-bit frames (src/shell/assets/) */
unsigned long scope_icon_tim_0[] = {
#include "assets/menu_wave_tile_0.h"
};
unsigned long scope_icon_tim_1[] = {
#include "assets/menu_wave_tile_1.h"
};
unsigned long scope_icon_tim_2[] = {
#include "assets/menu_wave_tile_2.h"
};
int scope_buffer_index = 0;     /* which half of scope_markers is drawn */
int scope_last_x = 0;
int scope_last_y = 0;

static SPRITE scope_markers[2][4];      /* the corner markers, per display buffer */
static int scope_marker_phase[4];
static int scope_hold_frames;

void scope_enable(on)
    int on;
{
    int i;

    if (on == 0) {
        menu_btn_b_sprites.active = 0;
        menu_btn_b_sprites.pattern = sgfx_get_pattern();
        return;
    }
#ifdef SHELL_V41ON
    sgfx_start(shell_is_pal);
#else
    sgfx_start();
#endif
    menu_btn_b_sprites.active = 1;
    scope_stop();
    menu_btn_b_sprites.play_index = 0;
    scope_hold_frames = 1;
    if (menu_btn_b_sprites.started == 0) {
#ifdef SHELL_PSONE
        for (i = 0; i < (menu_btn_b_sprites.frame_count & 0xFF); i++)
#else
        for (i = 0; (u_char)(i < menu_btn_b_sprites.frame_count); i++)
#endif
            A_2F();
        sgfx_set_pattern(ABS(A_2F() % menu_btn_b_sprites.pattern_count));
        menu_btn_b_sprites.started++;
    } else {
        sgfx_set_pattern(menu_btn_b_sprites.pattern);
    }
    scope_marker(0, 3);
    scope_marker(1, 3);
    scope_marker(2, 3);
    scope_marker(3, 3);
}

/* one frame of the scope (in place of the shell's frame loop) */
void scope_update()
{
    int x, y, dx, dy, kind;
    unsigned pad;

    pad = scope_poll_pad(&x, &y, &dx, &dy, &kind);
    if (kind == 0x10) {                 /* the mouse */
        if (menu_prev_pad != menu_pad && (pad & 0x20)) {
            sgfx_key_circle();
            scope_stop();
        }
        if (dx != 0) {
            scope_stop();
            scope_level += dx * 64;
            if (scope_level >= 0x10000)
                scope_level = 0;
            else if (scope_level < 0)
                scope_level = 0xFFFF;
            sgfx_set_level(scope_level);
        }
        if (y != scope_last_y) {
            scope_stop();
#ifdef SHELL_V41ON
            sgfx_set_param_b(y * 8 / (shell_screen_height - 1));
#else
            sgfx_set_param_b(y * 8 / 479);
#endif
        }
    }
    if (kind != -1) {
        if (menu_prev_pad != menu_pad) {
            if (pad & 0x8000) {
                sgfx_key_left();
                scope_record_key(0x8000, kind);
            } else if (pad & 0x2000) {
                sgfx_key_right();
                scope_record_key(0x2000, kind);
            } else if ((pad & 0x1000) && !(pad & 0x40) && (menu_prev_pad & 0x1040) != 0x1040) {
                sgfx_key_up();
                scope_record_key(0x1000, kind);
            } else if ((pad & 0x4000) && !(pad & 0x40) && (menu_prev_pad & 0x4040) != 0x4040) {
                sgfx_key_down();
                scope_record_key(0x4000, kind);
            } else if (pad & 0x20) {
                sgfx_key_circle();
                scope_record_key(0x20, kind);
            } else if (pad == 8 && menu_prev_pad != 0x48) {
                cdp_next_track();
            } else if (pad == 4 && menu_prev_pad != 0x44) {
                cdp_prev_track();
            } else if (pad == 2) {
                cdp_start_fast_forward();
            } else if (pad == 1) {
                cdp_start_rewind();
            } else if (pad == 0x42) {
                if (scope_save.count != 0) {
                    scope_card_access(3);
                    scope_stop();
                }
            } else if (pad == 0x41) {
                if (scope_mode != 1 && scope_mode != 5 && scope_mode != 6) {
                    scope_card_access(4);
                    scope_stop();
                }
            } else if (pad == 0x800) {
                if (cdp_play_state == 0x33)
                    cdp_toggle_pause();
                else
                    cdp_play_track(0);
            } else {
                scope_record_key(0, kind);
            }
        }
        if (pad & 0x80) {
            sgfx_key_square();
            scope_record_key(0x80, kind);
        }
        if (pad & 0x10) {
            sgfx_set_hold(1);
            scope_record_key(0x10, kind);
        } else {
            sgfx_set_hold(0);
        }
        if ((pad & 0x4040) == 0x4040) {
            if (scope_mode != 2 && scope_mode != 7)
                sgfx_set_auto(1);
            sgfx_key_down_cross();
            scope_record_key(0x4040, kind);
        } else if ((pad & 0x1040) == 0x1040) {
            if (scope_mode != 2 && scope_mode != 7)
                sgfx_set_auto(1);
            sgfx_key_up_cross();
            scope_record_key(0x1040, kind);
        }
    }
    if (scope_hold_frames > 0) {
        sgfx_set_hold(1);
        scope_hold_frames--;
    }
    if (disp_cur_buffer == disp_buffers)
        disp_cur_buffer = disp_buffer1;
    else
        disp_cur_buffer = disp_buffers;
    scope_buffer_index ^= 1;
    ClearOTagR(disp_cur_buffer + 0x70, 0x400);
    sgfx_draw(disp_cur_buffer + 0x106C);
    switch (scope_mode) {
    case 5:
    case 6:
        scope_marker(3, 0);
        scope_draw_marker(3);
        break;
    case 1:
        scope_marker(3, 1);
        scope_draw_marker(3);
        break;
    case 2:
        if (scope_play_delay != 0) {
            scope_marker(2, 0);
            scope_play_delay--;
        } else {
            scope_marker(2, 1);
        }
        scope_draw_marker(2);
        break;
    }
    if (scope_marker(1, 2))
        scope_draw_marker(1);
    if (scope_marker(0, 2))
        scope_draw_marker(0);
    gfx_wait_frame_queue(1);
    gfx_queue_frame(disp_cur_buffer + 0x106C, ((ENVPARTS *)disp_cur_buffer)->a,
                    ((ENVPARTS *)disp_cur_buffer)->b, 3);
    cdp_poll_events();
    if (cdp_play_state == 0x32)
        cdp_check_disc_status(0);
    if (cdp_lid_open)
        scope_enable(0);
    scope_last_x = x;
    scope_last_y = y;
    menu_prev_pad = menu_pad;
    scope_tick++;
}

/* the pad (or the recording being played back) */
/* NON_MATCHING: 19 edits, 27 register differences on every v4.x shell (was 96/131).
 * What moved it: no element pointer and no index local in the playback block. A named
 * `e = &scope_events[i]` (any dereference of a pointer local) stops uopt keeping pad, whose
 * address is taken, in a register; with the events indexed by the global directly, pad lives in
 * $a3, reloaded after each call and stored back before the *pkind reads, as in the ROM. The tick
 * is a local copy (lw $t9; move $a0) reloaded after scope_rewind under the struct's name: read
 * as scope_tick again, uopt makes the copy the global itself and loads it afresh after the join.
 * What is left, all in the playback block:
 * - the ROM stores scope_play_index before the scope_rewind call and at the head of BOTH arms
 *   of the `tick < time` test; this C stores it right after the increment. uopt stores a kept
 *   global where its live range ends: an empty `if (scope_play_index) ;` after the inner if moves
 *   the store there, and a use in the first arm puts it in both arms (but leaves a branch).
 * - the ROM recomputes &scope_events[scope_play_index] (lui/addiu/sll/addu) at the join after
 *   the inner if, on both paths; this C adds 8 to the old pointer on the path without the call.
 *   An index local `i` (++i, scope_play_index = i in both arms, i = scope_play_index after the
 *   call) gives the ROM's stores and the recompute (2 edits), but uopt then keeps the global and
 *   i in two registers (addiu $a0,$a2,1 where the ROM has addiu $a2,$a2,1) and pad drops to $t0
 *   (140+ register differences); with scope_play_index volatile the load and the increment are
 *   in place but the +8 comes back. Types of i/t change nothing, nor does static.
 * - $a0/$a1/$a2 are rotated (ROM: tick $a0, key $a1, play index $a2); one more use of
 *   scope_play_index gives the ROM's order.
 * - the temps of `*pkind == 0x10` after the block are $t9/$t3 in the ROM, $t3/$t9 here. */
int scope_poll_pad(px, py, pdx, pdy, pkind)
    int *px, *py, *pdx, *pdy, *pkind;
{
    int pad;
    int u1, u2, u3, u4;
    unsigned long t;
    int key;

    *pkind = ptr_poll_input(px, py, &pad);
    ptr_get_motion(pdx, pdy);
    if (*pkind == -1) {
        scope_stop();
        menu_pad = 0;
        return 0;
    }
    if (scope_mode == 5 && pad == 0) {
        scope_mode = 6;
    } else if (scope_mode == 6 && pad != 0 && !(pad & 0x80F) && pad != 0x40) {
        scope_mode = 1;
        scope_tick = 0;
        scope_marker(3, 1);
        scope_clear_recording();
        scope_save.param_a = sgfx_get_param_a();
        scope_save.param_b = sgfx_get_param_b();
    } else if (scope_mode == 7 && (pad == 0 || pad == 0x40 || pad == 4)) {
        scope_mode = 2;
        scope_tick = 0;
    }
    if (scope_mode == 2 && pad != 0x44) {
        if (pad != menu_prev_pad && ((*pkind == 0x10 && pad == 0x1000100) || (*pkind != 0x10 && pad == 0x100))) {
            scope_stop();
        } else {
            t = scope_tick;
            if (t >= scope_events[scope_play_index].time) {
                key = pad;
                if (scope_events[scope_play_index].time + scope_events[scope_play_index].len < t) {
                    if (++scope_play_index >= scope_save.count) {
                        scope_rewind();
                        t = menu_btn_b_sprites.tick;
                    }
                }
                if (t >= scope_events[scope_play_index].time) {
                    if (scope_events[scope_play_index].time + scope_events[scope_play_index].len >= t)
                        pad = scope_events[scope_play_index].pad;
                }
                if (key & 0x80F) {
                    pad = key;
                    scope_play_pad = key;
                } else if (key != 0 && key != 0x40) {
                    pad = key;
                    scope_play_pad = 0;
                } else if (pad != 0) {
                    scope_play_pad = pad;
                }
            } else if (pad != 0 && pad != 0x40 && !(pad & 0x80F)) {
                scope_play_pad = 0;
            }
        }
    }
    if (pad != menu_prev_pad) {
        if (*pkind == 0x10) {
            if (pad == 0x1000100) {
                scope_enable(0);
#ifdef SHELL_V41ON
                ptr_set_position(0x140, shell_screen_height / 2);
#else
                ptr_set_position(0x140, 0xF0);
#endif
            }
        } else if (pad == 0x100) {
            scope_enable(0);
        } else if (pad == 0x48) {
            if (scope_mode == 1 || scope_mode == 5 || scope_mode == 6) {
                scope_mode = 1;
                scope_record_key(0x100, *pkind);
            } else {
                scope_mode = 5;
                scope_marker(3, 1);
                scope_clear_recording();
                scope_save.param_a = sgfx_get_param_a();
                scope_save.param_b = sgfx_get_param_b();
            }
        } else if (pad == 0x44) {
            if (scope_mode == 2 || scope_mode == 7) {
                scope_stop();
            } else if (scope_save.count != 0) {
                scope_mode = 7;
                scope_marker(2, 1);
                scope_rewind();
                sgfx_set_auto(0);
            }
        }
    }
    menu_pad = pad;
    return pad;
}

/* record a button press (0x100: the end of the recording) */
int scope_record_key(key, kind)
    unsigned long key;
    int kind;
{
    unsigned long n;

    if (scope_check_play_end())
        return 0;
    if (scope_mode != 1 || kind == 0x10)
        return 0;
    n = scope_rec_index;
    if (scope_tick != scope_events[n].time) {
        n++;
        if (n != 0 && scope_events[n - 1].pad == 0)
            n--;
        if (n >= 2 &&
            scope_events[n - 2].pad == scope_events[n - 1].pad &&
            scope_events[n - 2].time + scope_events[n - 2].len + 1 == scope_events[n - 1].time &&
            scope_events[n - 2].len < 0xFFFF) {
            scope_events[n - 2].len++;
            n--;
        }
#ifndef SHELL_V41ON
        if (n >= 900) {
            scope_stop();
            return 0;
        }
#endif
        scope_events[n].time = scope_tick;
        scope_events[n].pad = 0;
        scope_events[n].len = 0;
        scope_rec_index = n;
    }
#ifdef SHELL_V41ON
    if (key == 0x100 || n >= 900) {
#else
    if (key == 0x100) {
#endif
        if (scope_rec_index != 0) {
            scope_save.count = ++scope_rec_index;
            scope_rec_index = 0;
        }
        scope_stop();
    } else {
        scope_events[n].pad |= key;
    }
    return 0;
}

void scope_clear_recording()
{
    scope_rec_index = 0;
    scope_save.count = 0;
    scope_events[0].time = 0;
    scope_events[0].pad = 0;
    scope_events[0].len = 0;
}

/* playing back, and the pad let go of: stop */
int scope_check_play_end()
{
    if (scope_mode == 2 && scope_play_pad == 0) {
        scope_stop();
        return 1;
    }
    return 0;
}

void scope_stop()
{
    scope_mode = 0;
}

void scope_rewind()
{
    menu_btn_b_sprites.play_index = 0;
    menu_btn_b_sprites.play_delay = 0xAC;
    sgfx_set_param_a(menu_btn_b_sprites.save.param_a);
    sgfx_set_param_b(menu_btn_b_sprites.save.param_b);
    menu_btn_b_sprites.tick = 0;
}

void scope_init()
{
    sgfx_set_work_area(0x80167000);
    scope_pattern_count = sgfx_pattern_count();
    scope_started = 0;
    scope_frame_count = A_2F();
    scope_clear_recording();
    scope_play_index = 0;
    scope_level = 0;
}

/* save (3) or load (4) the recording, card 1 first */
void scope_card_access(op)
    int op;
{
    if (scope_mode == 0) {
        scope_card_frame(op, 1);
        MemCardInit(1);
        MemCardStart();
        if (op == 3) {
            if (scope_card_save(0) != 0)
                scope_card_save(0x10);
        } else {
            if (scope_card_load(0) != 0)
                scope_card_load(0x10);
        }
        MemCardStop();
        MemCardEnd();
    }
}

int scope_card_save(port)
    int port;
{
    long result;
    int formats;
    int u1, u2;

    gfx_set_capture_buf(0);
    formats = 0;
    do {
        MemCardAccept(port);
        while (MemCardSync(1, 0, &result) == 0)
            scope_card_frame(3, 0);
        if (result == 4) {          /* unformatted */
            result = MemCardFormat(port);
            if (++formats >= 3)
                break;
        } else {
            formats = 0;
        }
    } while (formats != 0);
    if (result != 0 && result != 3)
        return result;
    result = MemCardCreateFile(port, "BPLAYSTATION", 1);
    if (result == 6)                /* (the file exists: a compiled-out message?) */
        ;
    if (result == 0 || result == 6) {
        scope_save.magic[0] = 'S';
        scope_save.magic[1] = 'C';
#ifdef SHELL_V41ON
        if (shell_is_pal != 0)          /* (v4.1 on: by the video mode) */
            scope_save.type = 0x11;
        else
            scope_save.type = 0x13;
#else
        if (shell_strict_license_check != 0)
            scope_save.type = 0x13;
        else
            scope_save.type = 0x11;
#endif
        scope_save.blocks = 1;
        A_strcpy(scope_save.title, "\202\162\202\217\202\225\202\216\202\204\202\162\202\203\202\217\202\220\202\205");
        A_memcpy(scope_save.clut, (char *)scope_icon_tim_0 + 0x14, 0x20);
        A_memcpy(scope_save.icon[0], (char *)scope_icon_tim_0 + 0x40, 0x80);
        A_memcpy(scope_save.icon[1], (char *)scope_icon_tim_1 + 0x40, 0x80);
        A_memcpy(scope_save.icon[2], (char *)scope_icon_tim_2 + 0x40, 0x80);
        scope_save.version = 0x10000;
        scope_checksum(&scope_save.sum);
        MemCardWriteFile(port, "BPLAYSTATION", &scope_save, 0, sizeof(scope_save) + sizeof(scope_events));
        while (MemCardSync(1, 0, &result) == 0)
            scope_card_frame(3, 1);
    }
    return result;
}

int scope_card_load(port)
    int port;
{
    long result;
    long sum;

    gfx_set_capture_buf(0);
    MemCardAccept(port);
    while (MemCardSync(1, 0, &result) == 0)
        scope_card_frame(4, 0);
    if (result != 0 && result != 3)
        return result;
        MemCardReadFile(port, "BPLAYSTATION", &scope_save, 0, sizeof(scope_save) + sizeof(scope_events));
        while (MemCardSync(1, 0, &result) == 0)
            scope_card_frame(4, 1);
        if (result != 0 && result != 5)
            scope_clear_recording();
        if (scope_save.version != 0x10000)
            scope_clear_recording();
        scope_checksum(&sum);
        if (scope_save.sum != sum)
            scope_clear_recording();

    return result;
}

void scope_checksum(sum)
    long *sum;
{
    long s;
    int i;

    s = 0;
    for (i = 0; i < 900; i++)
        s += menu_btn_b_sprites.events[i].time, s += menu_btn_b_sprites.events[i].pad;
    *sum = s;
}

void scope_nop()
{
}

#ifdef SHELL_PSONE
#define RING_TIM 0x801C4A00     /* where a ring is rendered to */
#else
#define RING_TIM 0x801DFA00
#endif
#if defined(SHELL_V44) || defined(SHELL_V45)
#define RING_SYNC() VSync(0)    /* (v4.4 on: a frame between the rings) */
#else
#define RING_SYNC()
#endif

/* the four corner markers: gradient rings rendered off screen, made sprites */
void scope_build_sprites()
{
    unsigned char c1[3];
    unsigned char c2[3];
    int unused;
    RECT r;

    setRECT(&r, 0x280, 0, 0x180, 0x100);
    vram_mark_pixel_rect(&r);
    c1[0] = 0x2D; c1[1] = 0x1E; c1[2] = 1;
    c2[0] = 0xFF; c2[1] = 0xCC; c2[2] = 1;
    RING_SYNC();
    gen_ring_image(RING_TIM, 0x100, 0x30, 0x30, 0x18, 0x18, 0x17, -8, -8, c1, c2);
    scope_make_sprite(RING_TIM, &scope_markers[0][0]);
    spr_set_position(&scope_markers[0][0], 0x32, 0x36);
    scope_markers[1][0] = scope_markers[0][0];
    c1[0] = 0x2D; c1[1] = 0x2D; c1[2] = 1;
    c2[0] = 0xFF; c2[1] = 0xFF; c2[2] = 1;
    RING_SYNC();
    gen_ring_image(RING_TIM, 0x100, 0x30, 0x30, 0x18, 0x18, 0x17, -8, -8, c1, c2);
    scope_make_sprite(RING_TIM, &scope_markers[0][1]);
    spr_set_position(&scope_markers[0][1], 0x24E, 0x36);
    scope_markers[1][1] = scope_markers[0][1];
    c1[0] = 1; c1[1] = 0x1A; c1[2] = 0xD;
    c2[0] = 2; c2[1] = 0xFF; c2[2] = 0x8F;
    RING_SYNC();
    gen_ring_image(RING_TIM, 0x100, 0x30, 0x30, 0x18, 0x18, 0x17, -8, -8, c1, c2);
    scope_make_sprite(RING_TIM, &scope_markers[0][2]);
#ifdef SHELL_V41ON
    spr_set_position(&scope_markers[0][2], 0x32, shell_screen_height - 0x32);
#else
    spr_set_position(&scope_markers[0][2], 0x32, 0x1AE);
#endif
    scope_markers[1][2] = scope_markers[0][2];
    c1[0] = 0x2D; c1[1] = 1; c1[2] = 1;
    c2[0] = 0xFF; c2[1] = 1; c2[2] = 1;
    RING_SYNC();
    gen_ring_image(RING_TIM, 0x100, 0x30, 0x30, 0x18, 0x18, 0x17, -8, -8, c1, c2);
    scope_make_sprite(RING_TIM, &scope_markers[0][3]);
#ifdef SHELL_V41ON
    spr_set_position(&scope_markers[0][3], 0x24E, shell_screen_height - 0x32);
#else
    spr_set_position(&scope_markers[0][3], 0x24E, 0x1AE);
#endif
    scope_markers[1][3] = scope_markers[0][3];
}

/* a sprite from a 16-bit image (black stays transparent) */
void scope_make_sprite(tim, spr)
    TIM16 *tim;
    SPRITE *spr;
{
    unsigned short *p;
    short w, h;
    TIMINFO info;
    TIMIMAGE img;
    int x, y;
    int unused;

    h = tim->h;
    w = tim->w;
    p = tim->data;
    for (y = 0; y < h; y++)
        for (x = 0; x < w; x++, p++)
            if (*p != 0)
                *p |= 0x8000;
    if (tim_upload_to_vram(tim, &img, &info) != 0) {
        printf("error PSXload\n");
        return;
    }
    info.tpage = GetTPage(img.mode & 7, 1, img.px, img.py);
    spr_init_from_image(spr, &img, &info, 0);
    spr_set_shade_tex(spr, 0);
    spr_set_size(spr, img.pw, img.ph);
}

void scope_draw_marker(i)
    int i;
{
    SPRITE *spr;

    spr = &scope_markers[scope_buffer_index][i];
    spr_set_semi_trans(spr, sgfx_get_blend() ^ 1);
    spr_add_to_ot(disp_cur_buffer + 0x1068, spr);
}

/* a frame while the memory card is accessed (op: the marker to show) */
int scope_card_frame(op, wait)
    int op, wait;
{
    sgfx_set_hold(0);
    if (disp_cur_buffer == disp_buffers)
        disp_cur_buffer = disp_buffer1;
    else
        disp_cur_buffer = disp_buffers;
    scope_buffer_index ^= 1;
    ClearOTagR(disp_cur_buffer + 0x70, 0x400);
    if (wait != 0) {
        sgfx_draw(disp_cur_buffer + 0x106C);
    } else {
        sgfx_step();
        sgfx_draw(disp_cur_buffer + 0x106C);
        sgfx_step();
    }
    if (op == 3) {
        scope_marker(1, 1);
        scope_draw_marker(1);
        VSync(4);
    } else {
        scope_marker(0, 1);
        scope_draw_marker(0);
        VSync(4);
    }
    gfx_wait_frame_queue(1);
    gfx_queue_frame(disp_cur_buffer + 0x106C, ((ENVPARTS *)disp_cur_buffer)->a,
                    ((ENVPARTS *)disp_cur_buffer)->b, 3);
    return 0;
}

/* a marker's brightness: half a sine wave */
int scope_pulse[86] = {
    0x00, 0x04, 0x09, 0x0D, 0x12, 0x17, 0x1B, 0x20, 0x24, 0x29, 0x2D, 0x32, 0x36, 0x3A, 0x3E, 0x42,
    0x46, 0x4A, 0x4E, 0x51, 0x55, 0x58, 0x5B, 0x5F, 0x62, 0x65, 0x67, 0x6A, 0x6C, 0x6F, 0x71, 0x73,
    0x75, 0x77, 0x78, 0x79, 0x7B, 0x7C, 0x7D, 0x7D, 0x7E, 0x7E, 0x7E, 0x7F, 0x7E, 0x7E, 0x7E, 0x7D,
    0x7C, 0x7B, 0x7A, 0x79, 0x77, 0x75, 0x74, 0x72, 0x6F, 0x6D, 0x6B, 0x68, 0x65, 0x63, 0x60, 0x5C,
    0x59, 0x56, 0x52, 0x4F, 0x4B, 0x47, 0x43, 0x3F, 0x3B, 0x37, 0x33, 0x2E, 0x2A, 0x26, 0x21, 0x1D,
    0x18, 0x13, 0x0F, 0x0A, 0x06, 0x01,
};

/* step marker i: 0 pulse, 1 bright, 2 fade out, 3 off; returns its brightness */
int scope_marker(i, op)
    int i, op;
{
    int v;

    switch (op) {
    case 0:
        v = scope_pulse[scope_marker_phase[i]++];
        if (scope_marker_phase[i] >= sizeof(scope_pulse) / sizeof(scope_pulse[0]))
            scope_marker_phase[i] = 0;
        break;
    case 1:
        scope_marker_phase[i] = 0x33; v = scope_pulse[0x33];
        break;
    case 2:
        if (scope_marker_phase[i] > 0)
            v = scope_pulse[scope_marker_phase[i]--];
        else
            v = 0;
        break;
    case 3:
    default:
        scope_marker_phase[i] = 0;
        v = 0;
        break;
    }
    spr_set_color(&scope_markers[scope_buffer_index][i], v, v, v);
    return v;
}
