/*
 * shell: CD player screen and audio CD player UI (shell 0x80031640).
 *
 * Screen setup (menu_setup_screen builds the sprites of a screen from the Screen/Btn tables) and
 * the button handlers of the audio CD player (track keys, number pad, program list, shuffle,
 * repeat, time display). The CD-ROM layer that follows in the ROM is its own object, cdctrl.c
 * (the Japanese shells pad this one's text to 16 bytes before it).
 *
 * Probable original file boundaries: screens/sprites (0x31640-0x32e78), CD-player UI state
 * (0x32e78-0x34da0).
 */
#include "common.h"

typedef struct Sprite {
    short f00;
    char pad0[0xE];
    short w0;
    short w1;
    char pad1[0x2C];
    short f40;
    short x;
    short y;
    short w;
    short h;
    short c0;
    short c1;
    short c2;
    short c3;
    short px, py, pw, ph;       /* (the image's place in VRAM) */
    char pad2[0x12];
    int f6C;
} Sprite;

typedef struct { int w[5]; } S14;
typedef struct { int w[10]; } S28;

typedef struct Hook {
    int a;
    int (*f1)();
    int (*f2)();
    int pad;
} Hook;

typedef struct Item {
    int type;
    int id;
#ifdef SHELL_JP11
    char pad[0x2C];
#else
    char pad[0x34];
#endif
} Item;

typedef struct Rect6 {
    short a, b, c, d, e, f;
} Rect6;

typedef struct Btn {
    char *data;
    int x;
    int y;
    int f0C;
    int src;
    int mode;
    int sw;
    int sh;
    int order;
} Btn;

typedef struct Screen {
    Item *items;
    Btn *btnA;
    Btn *btnB;
    Btn *btnC;
    int arg;
    int f14[2];
    int f1C[2];
    Rect6 *rects;
} Screen;

extern char menu_main_image[];
extern char menu_card_image[];
extern char menu_cdp_image[];
extern char menu_nodisc_image[];
#ifdef SHELL_EU
extern char menu_cdp_image_scph1002[];
extern int obj_create_from_tim();
extern void ptr_debug_stub_13(), obj_set_level(), mc_select_entry();
#endif
#if defined(SHELL_EU) || defined(SHELL_PSONE)
#define CDP_REVERB      /* the European CD player's reverb buttons and volume fade-in (also PS one) */
extern void ptr_debug_stub_3(), ptr_debug_stub_4(), audio_set_reverb_mode(), audio_set_master_volume();
#endif
extern Screen menu_screens[];
extern char obj_malloc_fail_hdr_fmt[];
extern char obj_malloc_fail_pixels_fmt[];
extern char menu_button_obj_header[];
extern int menu_card_lib_ready;
/* the track number buttons' sizes: an available track's, a played or missing one's (_MIN: the
   European shells shrink these further) */
#define TRACK_SCALE_OFF 8
#if defined(SHELL_EU) || defined(SHELL_PSONE)
#define TRACK_SCALE_ON  0x2C
#define TRACK_SCALE_MIN 4
#else
#define TRACK_SCALE_ON  0x28
#define TRACK_SCALE_MIN 8
#endif
/* (the CD player's .data is cdctrl.c's) */
extern int cdp_cmd_state;
extern int cdp_play_state;
extern int cdp_cmd_busy;
extern int cdp_report_on;
extern int cdp_rewind_restart;
extern int cdp_track_event_flag;
extern char cdp_controller_version_fmt[];
extern int cdp_prev_abs_sec;
extern int cdp_last_report_track;
extern char cdp_pause_cancelled_msg[];
extern char cdp_gettoc_cancelled_msg[];
extern char cdp_setmode_cancelled_msg[];
extern int mc_last_button;
extern int mc_selected_entry;
extern int cdp_disc_unidentified;
extern int cdp_lid_open;
extern int cdp_licensed_disc;
extern int cdp_audio_disc;
extern int cdp_left_player;
extern int disp_buffer_index;
extern int menu_current_screen;
extern int cdp_just_entered;
extern int menu_disc_poll_counter;
extern int cdp_disc_handled;
extern int cdp_idle_frames;
extern int cdp_skip_dir;
extern int cdp_scan_dir;
extern int cdp_seek_pending;
extern int cdp_requested_state;
extern int cdp_cur_track;
extern int cdp_abs_min;
extern int cdp_abs_sec;
extern int cdp_play_index;
extern int cdp_rel_min;
extern int cdp_rel_sec;
extern int cdp_entered_track;
extern int cdp_saved_time_mode;
extern unsigned char cdp_first_track;
extern unsigned char cdp_last_track;
extern int cdp_play_settle_count;
extern int cdp_ui_ready;
extern int cdp_event_ack;
extern int cdp_event_complete;
extern int cdp_event_report;
extern int cdp_event_data_end;
extern int cdp_event_error;
extern int cdp_event_0200;
extern unsigned char cdp_position_buf[];
extern int cdp_cd_mode;
extern int cdp_track_index;
extern int cdp_error_flag;
extern unsigned char cdp_status_byte;
extern int cdp_play_track_bcd;
extern int cdp_resume_restart;
extern int cdp_fade_level;
extern Hook *cdp_event_hooks;
/* this file's .bss (0x80079FA0; cdctrl.c's follows at 0x80079FF0) */
#ifdef SHELL_V1X
/* (v1.x: another order, and more unreferenced words) */
static int cdp_program_on;
static int cdp_program_count;
static int cdp_highlighted_button;
static int cdp_entry_tens;
static int cdp_entry_ones;
static int cdp_unused_d0;              /* unreferenced */
static int cdp_prev_shuffle_on;
static int cdp_prev_program_on;
static int cdp_prev_repeat_mode;
static int cdp_program_min;
static int cdp_program_sec;
static int cdp_unused_v1a, cdp_unused_v1b, cdp_unused_v1c;  /* unreferenced */
static int cdp_unused_v1d, cdp_unused_v1e, cdp_unused_v1f;
static int cdp_time_mode;
static int cdp_repeat_mode;
static int cdp_last_button;
static int cdp_shuffle_on;
static int cdp_digit_entry_state;
static int cdp_unused_v1g, cdp_unused_v1h;                  /* unreferenced */
#elif defined(SHELL_PSONE)
/* (the PS one shells: the European words, not the unreferenced ones) */
static int cdp_time_mode;
static int cdp_repeat_mode;
static int cdp_last_button;
static int cdp_shuffle_on;
static int cdp_digit_entry_state;
static int cdp_program_on;
static int cdp_program_count;
static int cdp_highlighted_button;
static int cdp_reverb_button;          /* the reverb mode chosen */
static int cdp_entry_tens;
static int cdp_entry_ones;
static int cdp_prev_shuffle_on;
static int cdp_prev_program_on;
static int cdp_prev_repeat_mode;
static int cdp_program_min;
static int cdp_program_sec;
static int cdp_fade_limit;             /* end of the volume fade-in */
#elif defined(SHELL_V41ON)
/* (v4.1 on: without the unreferenced and European-only words) */
static int cdp_time_mode;
static int cdp_repeat_mode;
static int cdp_last_button;
static int cdp_shuffle_on;
static int cdp_digit_entry_state;
static int cdp_program_on;
static int cdp_program_count;
static int cdp_highlighted_button;
static int cdp_entry_tens;
static int cdp_entry_ones;
static int cdp_prev_shuffle_on;
static int cdp_prev_program_on;
static int cdp_prev_repeat_mode;
static int cdp_program_min;
static int cdp_program_sec;
#else
static int cdp_unused_a0;              /* unreferenced */
static int cdp_time_mode;
static int cdp_repeat_mode;
static int cdp_last_button;
static int cdp_shuffle_on;
static int cdp_digit_entry_state;
static int cdp_program_on;
static int cdp_program_count;
static int cdp_highlighted_button;
static int cdp_reverb_button;          /* (European shells) the reverb mode chosen; unreferenced elsewhere */
static int cdp_entry_tens;
static int cdp_entry_ones;
static int cdp_unused_d0;              /* unreferenced */
static int cdp_prev_shuffle_on;
static int cdp_prev_program_on;
static int cdp_prev_repeat_mode;
static int cdp_program_min;
static int cdp_program_sec;
static int cdp_fade_limit;             /* (European shells) end of the volume fade-in; unreferenced elsewhere */
static int cdp_unused_ec;              /* unreferenced */
#endif
extern int menu_btn_b_sprites;
extern char menu_btn_b_sprite_buf0[];
extern char menu_btn_b_sprite_buf1[];
extern int menu_btn_a_count;
extern char menu_btn_a_sprites[];
extern char menu_btn_a_sprite53[];        /* menu_btn_a_sprites[0][53] (+0x1C00: buffer 1) */
extern char menu_btn_a_sprites1[];
extern int menu_button_first;
extern int menu_button_count;
extern int menu_pending_screen;
extern char menu_btn_c_sprites[];
extern char menu_btn_c_sprites1[];
extern int cdp_track_order[];
extern char cdp_test_param[];
extern unsigned char cdp_test_result[];
extern int mc_init_screen();
extern int mc_refresh_cursor();
extern int mc_delete_selected_file();
extern int mc_start_copy_file();
extern int mc_start_copy_all();
extern int mc_stub_b();
extern int ptr_set_position();
extern int ptr_poll_input();
extern int ptr_init_cursor_sprites();
extern int ptr_reset_bounds_full_screen();
extern int ptr_set_bounds_center_panel();
#ifdef SHELL_JP
extern int PadRead();
#endif
extern int util_copy_bytes();
extern int spr_init_from_tim();
extern int spr_set_position();
extern int spr_set_size();
extern int spr_set_depth();
extern int spr_set_color();
extern int spr_set_semi_trans();
extern int spr_set_shade_tex();
extern int spr_add_to_ot_by_depth();
extern int obj_reset_all();
extern int obj_create_from_image();
extern int obj_create_from_sprite();
extern int obj_select();
extern int obj_get_selected_id();
extern int obj_pop_selection();
extern int obj_find_slot_by_id();
extern Sprite *obj_get_sprite();
extern char *obj_get_sprite_by_slot();
extern int vram_init();
extern int CD_init();
extern int cd_cmd_seekp();
extern int cd_cmd_getlocp();
extern int cd_cmd_getstat();
extern int cd_cmd_getparam();
extern int cd_cmd_setmode();
extern int cd_cmd_standby();
extern int cd_cmd_pause();
extern int cd_cmd_resume_read();
extern int cd_cmd_stop();
extern int cd_cmd_demute();
extern int CdGetToc();
extern int cd_cmd_forward();
extern int cd_cmd_backward();
extern int cd_cmd_play();
extern int cd_cmd_getid();
extern int cd_cmd_test();
extern int cd_get_track_range();
extern int cd_get_play_report();
extern int VSync();
extern int A_2F();
extern int printf();
extern char *malloc();
extern int free();
extern int A_memcpy();
extern int B_InitCARD2();
extern int B_StartCARD2();
extern int ChangeClearPAD();
extern void PadInit();
extern int _bu_init();
extern int _card_auto();
extern int C_SysEnqIntRP();
extern int B_OpenEvent();
extern int B_EnableEvent();
extern int C_SysDeqIntRP();
extern int SYS_ExitCriticalSection();
extern void cdp_reset_display_state();
extern void cdp_set_report_mode();
extern void cdp_cycle_time_display();
extern void cdp_clear_play_mode_if_set();
extern void cdp_reset_play_mode();
extern void cdp_reset_program_time();
extern void cdp_enable_shuffle();
extern void cdp_shuffle_tracks();
extern void cdp_stop();
extern void cdp_poll_events();
extern void cdp_get_track_start_time();
extern void cdp_build_time_display();
extern void cdp_start_command();
extern int cdp_check_disc_status();
extern int cdp_read_toc();
extern int cdp_wait_state();
extern void cdp_set_no_disc_state();
extern void cdp_install_event_handlers();
extern void cdp_init_state();
extern int cdp_check_controller_firmware();
extern void cdp_remove_event_handlers();
extern void cdp_set_no_disc_state();
extern int B_TestEvent();
extern int cd_get_error();
extern void cdp_poll_events();
extern void cdc_read_toc();
extern void cdc_set_loc_track();
extern void cdc_set_loc_msf();
extern void cdc_send_cmd_with_ptr();
extern void cdc_pause_after_seek();
extern void cdc_pause();
extern void cdc_unused_cmd();
extern void cdc_stop_cmd();
extern void cdc_play_bcd_track();
extern void cdc_fast_forward();
extern void cdc_rewind();
extern void cdc_set_mode();
extern void cdc_get_status();
extern void cdc_send_cmd_13();
extern void cdc_get_track_range();
extern void cdc_get_media_status();
extern void cdc_get_position();
extern void cdc_send_cmd_23();
extern void cdc_test_command();
extern char cdp_seekp_msf[];
extern char cdp_getlocp_buf[];
extern int cdp_bcd_to_int();
extern int abs();
extern void cdp_handle_pad_buttons();
extern void cdp_toggle_pause();
extern void cdp_next_track();
extern void cdp_prev_track();
extern void cdp_start_fast_forward();
extern void cdp_start_rewind();
extern void cdp_update_time_display();
extern void cdp_enable_program_mode();
extern void cdp_cycle_repeat_mode();
extern void cdp_select_track();
extern void cdp_set_track_button_scale();
extern void cdp_add_track_to_program_time();
extern void cdp_stop();
extern void cdp_play_track();
extern void cdp_queue_play_current();
extern int cd_irq_handler();
extern int cd_dma_irq_handler();
extern int cd_irq_return();
extern int cd_irq_return2();
#ifdef SHELL_V4X
extern void scope_enable(), scope_build_sprites();
/* (no heap: the decoded menu image is built here) */
#ifdef SHELL_PSONE
#define PACKED_TIM      ((char *)0x801C4A00)
#else
#define PACKED_TIM      ((char *)0x801DFA00)
#endif
#endif
#ifdef SHELL_V41ON
extern int shell_is_pal, shell_screen_height;
/* v4.1 on: heights stretched to the PAL screen's 512 lines (from NTSC's 440 visible) */
#ifdef SHELL_PSONE
/* (the PS one shells: the PAL menus have their own layouts, the scale is 1) */
#define PAL_H(h)        (shell_is_pal ? (h) * 1 : (h))
#define PAL_Y(y)        (shell_is_pal ? (y) * 1 : (y))
#else
#define PAL_H(h)        (shell_is_pal ? (h) * 512 / 440 : (h))
#define PAL_Y(y)        (shell_is_pal ? (y) * 512 / 440 - 28 : (y))
#endif
#endif

void menu_draw_pointer_sprite(arg0, arg1)
    int arg0;
    Sprite *arg1;
{
    Sprite *s;

    if (menu_current_screen != 4) {
        s = obj_get_sprite(obj_get_selected_id());
        spr_set_position(arg1, s->x + arg1->w / 2, s->y + arg1->h * 2 / 4);
        spr_add_to_ot_by_depth(arg0, arg1);
    }
}

void menu_set_screen_id(arg0)
    int arg0;
{
    menu_current_screen = arg0;
}

#ifdef SHELL_V4X
/* NON_MATCHING: v4.0J (no heap: the TIM is built in a fixed buffer); same size and flow, but the
 * ROM computes src before the first call and spills it (ours spills spr and adds 0x40 after), so
 * the temporaries are numbered differently throughout */
int obj_init_from_packed_image(dst, spr, mode)
    char *dst;
    char *spr;
    int mode;
{
    char *out;
    char *hdr;
    char *src;
    char *p;
    int n;
    int i;
    int run;

    if (*(short *)(spr + 0x10) == 8 && *(short *)(spr + 0x12) == 8) {
        return 1;
    }
    n = *(int *)(spr + 0x34) & 0xFFF3;
    src = spr + 0x40;
    hdr = PACKED_TIM;
    util_copy_bytes(spr, hdr, 0x44);
    out = hdr + 0x40;
    if (mode != 0) {
        for (i = 0; i < n / 2; i++) {
            out[i * 2] = ((src[i] & 0xC0) >> 2) | ((src[i] & 0x30) >> 4);
            out[i * 2 + 1] = ((src[i] & 0xC) * 4) | (src[i] & 3);
        }
    } else {
        p = src;
        run = *src & 0xF;
        if (run == 0) {
            run = 0x10;
        }
        for (i = 0; i < n; i++) {
            run--;
            out[i] = *p & 0xF0;
            if (run <= 0) {
                run = p[1] & 0xF;
                p++;
                if (run == 0) {
                    run = 0x10;
                }
            }
            run--;
            out[i] |= (*p & 0xF0) >> 4;
            if (run <= 0) {
                run = p[1] & 0xF;
                p++;
                if (run == 0) {
                    run = 0x10;
                }
            }
        }
    }
    spr_init_from_tim(dst, hdr, 1);
    return 0;
}
#elif defined(SHELL_US20) || defined(SHELL_V1X)
/* v1.1J and US v2.0: every packed image is 2bpp (no 8x8 placeholder test, no run-length
 * branch), mode is passed through to spr_init_from_tim and nothing is returned */
int obj_init_from_packed_image(dst, spr, mode)
    char *dst;
    char *spr;
    int mode;
{
    int unused[2];
    int n;
    char *hdr;
    char *src;
    char *out;
    int i;

    n = *(int *)(spr + 0x34) & 0xFFF3;
    src = spr + 0x40;
    hdr = malloc(0x44);
    if (hdr == NULL) {
        printf(obj_malloc_fail_hdr_fmt, 0x44);
    }
    out = malloc(n);
    if (out == NULL) {
        printf(obj_malloc_fail_pixels_fmt, n);
    }
    for (i = 0; i < n / 2; i++) {
        out[i * 2] = ((src[i] & 0xC0) >> 2) | ((src[i] & 0x30) >> 4);
        out[i * 2 + 1] = ((src[i] & 0xC) * 4) | (src[i] & 3);
    }
    util_copy_bytes(spr, hdr, 0x44);
    util_copy_bytes(out, hdr + 0x40, n);
    spr_init_from_tim(dst, hdr, mode);
    free(out);
    free(hdr);
}
#else
/* NON_MATCHING: spr stays in a1 until the first call and lives in its home slot (0x4C) afterwards in the ROM, with only src/n/out in
 * registers and hdr in memory; ours register-allocates spr (move t4,a1; frame 0x40 vs 0x48).
 * A volatile spr parameter adds loads. Computing src first and using it to read the packed
 * length leaves the first-call spill differences. Padding alone gives the ROM's frame size
 * with the same instruction edits. */
int obj_init_from_packed_image(dst, spr, mode)
    char *dst;
    char *spr;
    int mode;
{
    char *hdr;
    char *out;
    char *src;
    char *p;
    int n;
    int i;
    int run;

    if (*(short *)(spr + 0x10) == 8 && *(short *)(spr + 0x12) == 8) {
        return 1;
    }
    n = *(int *)(spr + 0x34) & 0xFFF3;
    src = spr + 0x40;
    hdr = malloc(0x44);
    if (hdr == NULL) {
        printf(obj_malloc_fail_hdr_fmt, 0x44);
    }
    out = malloc(n);
    if (out == NULL) {
        printf(obj_malloc_fail_pixels_fmt, n);
    }
    if (mode != 0) {
        for (i = 0; i < n / 2; i++) {
            out[i * 2] = ((src[i] & 0xC0) >> 2) | ((src[i] & 0x30) >> 4);
            out[i * 2 + 1] = ((src[i] & 0xC) * 4) | (src[i] & 3);
        }
    } else {
        p = src;
        run = *src & 0xF;
        if (run == 0) {
            run = 0x10;
        }
        for (i = 0; i < n; i++) {
            run--;
            out[i] = *p & 0xF0;
            if (run <= 0) {
                run = p[1] & 0xF;
                p++;
                if (run == 0) {
                    run = 0x10;
                }
            }
            run--;
            out[i] |= (*p & 0xF0) >> 4;
            if (run <= 0) {
                run = p[1] & 0xF;
                p++;
                if (run == 0) {
                    run = 0x10;
                }
            }
        }
    }
    util_copy_bytes(spr, hdr, 0x44);
    util_copy_bytes(out, hdr + 0x40, n);
    spr_init_from_tim(dst, hdr, 1);
    free(out);
    free(hdr);
    return 0;
}
#endif

#ifdef SHELL_PSONE
extern char menu_cdp_image_scph1002[], menu_nodisc_image_psone[], menu_nodisc_shadow_psone[];
extern void DrawSync();
extern int obj_create_from_tim();

/*
 * The PS one shells: the European way (one image per item), the no-disc screen cut from a 2bpp
 * sheet by its Rect table like the CD player's (its PAL sheet a taller one), the sound scope's
 * sprites built for the CD player and the scope reset when it is entered.
 */
/* NON_MATCHING: as the European shells' (the decoded-image branch's registers) */
void menu_setup_screen(n)
    int n;
{
    Screen *scr;
    int i;
    Sprite spr;
    Item *it;
    struct {
        short a, b, c, pad;
        int d;
        short e, f, g, h;
        int pad2;
        short i, j, k, l;
    } t;
    Rect6 *r;
    Sprite *s;

    ptr_reset_bounds_full_screen();
    if (n == 3) {
        scope_build_sprites();
    }
    vram_init(menu_screens[n].f14, menu_screens[n].f1C);
    obj_reset_all();
    if (n == 3) {
        obj_init_from_packed_image(&spr, menu_cdp_image_scph1002, 1);
    } else if (n == 4) {
        if (shell_is_pal == 1) {
            obj_init_from_packed_image(&spr, menu_nodisc_shadow_psone, 1);
        } else {
            obj_init_from_packed_image(&spr, menu_nodisc_image_psone, 1);
        }
    }
    scr = &menu_screens[n];
    i = 0;
    if (scr->items->id != 0) {
        it = scr->items;
        do {
            if (n == 3 || n == 4) {
                t.d = 0;
                r = &scr->rects[i];
                t.e = r->a;
                t.f = r->b;
                t.g = r->c / 4;
                t.h = r->d;
                t.i = spr.c0;
                t.j = spr.c1;
                t.k = spr.c2;
                t.l = spr.c3;
                t.a = spr.f40;
                t.b = r->e * 4;
                t.c = r->f;
                obj_create_from_image(it, &t.d, &t);
            } else if (obj_init_from_packed_image(&spr, ((char **)it)[2], 0) != 0) {
                obj_create_from_tim(&scr->items[i]);
            } else {
                t.d = 0;
                t.e = spr.px;
                t.f = spr.py;
                t.h = spr.ph;
                t.i = spr.c0;
                t.j = spr.c1;
                t.k = spr.c2;
                t.l = spr.c3;
                t.a = spr.f40;
                t.g = spr.pw / 4;
                t.b = spr.px % 64;
                t.c = spr.py % 256;
                obj_create_from_image(&scr->items[i], &t.d, &t);
                DrawSync(0);
            }
            it = &scr->items[i];
            if (it->type == 0x64 || it->type >= 0x1F4) {
                disp_buffer_index = disp_buffer_index == 0;
                spr_set_depth(obj_get_sprite(it->id), 0x3FE);
                disp_buffer_index = disp_buffer_index == 0;
                spr_set_depth(obj_get_sprite(scr->items[i].id), 0x3FE);
            }
            it = &scr->items[i];
            i++;
            it++;
        } while (it->id != 0);
    }
    if (n == 1) {
        mc_init_screen(0);
        mc_init_screen(1);
        ptr_set_bounds_center_panel();
    }
    obj_select(scr->arg);
    s = obj_get_sprite(obj_get_selected_id());
    ptr_set_position(s->x - 0xC, s->y - 0xC);
    menu_current_screen = n;
    if (scr == &menu_screens[3]) {
        cdp_ui_ready = 0;
        scope_enable(0);
    }
    menu_btn_a_count = menu_build_buttons(scr->btnA, menu_btn_a_sprites, menu_btn_a_sprites1);
    menu_btn_b_sprites = menu_build_buttons(scr->btnB, menu_btn_b_sprite_buf0, menu_btn_b_sprite_buf1);
    menu_build_buttons(scr->btnC, menu_btn_c_sprites, menu_btn_c_sprites1);
    spr_set_semi_trans(menu_btn_c_sprites, 1);
    spr_set_semi_trans(menu_btn_c_sprites1, 1);
    ptr_init_cursor_sprites();
}
#elif defined(SHELL_EU)
/*
 * The European menus are built from one image per item (the item's w[0]): run-length coded ones
 * are decoded and placed where the image says, plain TIMs made into objects as they are; only
 * the CD player still cuts its items out of one 2bpp sheet by the screen's Rect table.
 */
/* NON_MATCHING: frame, stack layout and the CD player branch match; in the decoded-image branch the
 * ROM keeps spr.px/spr.py in $v0/$v1 and loads spr.pw first (ours: $t0/$t1, spr.pw loaded last) */
void menu_setup_screen(n)
    int n;
{
    Screen *scr;
    int i;
    Sprite spr;
    Item *it;
    struct {
        short a, b, c, pad;
        int d;
        short e, f, g, h;
        int pad2;
        short i, j, k, l;
    } t;
    Rect6 *r;
    Sprite *s;

    ptr_reset_bounds_full_screen();
    vram_init(menu_screens[n].f14, menu_screens[n].f1C);
    obj_reset_all();
    if (n == 3) {
        obj_init_from_packed_image(&spr, menu_cdp_image_scph1002, 1);
    }
    scr = &menu_screens[n];
    i = 0;
    if (scr->items->id != 0) {
        it = scr->items;
        do {
            if (n == 3) {
                t.d = 0;
                r = &scr->rects[i];
                t.e = r->a;
                t.f = r->b;
                t.g = r->c / 4;
                t.h = r->d;
                t.i = spr.c0;
                t.j = spr.c1;
                t.k = spr.c2;
                t.l = spr.c3;
                t.a = spr.f40;
                t.b = r->e * 4;
                t.c = r->f;
                obj_create_from_image(it, &t.d, &t);
            } else if (obj_init_from_packed_image(&spr, ((char **)it)[2], 0) != 0) {
                obj_create_from_tim(&scr->items[i]);
            } else {
                t.d = 0;
                t.e = spr.px;
                t.f = spr.py;
                t.h = spr.ph;
                t.i = spr.c0;
                t.j = spr.c1;
                t.k = spr.c2;
                t.l = spr.c3;
                t.a = spr.f40;
                t.g = spr.pw / 4;
                t.b = spr.px % 64;
                t.c = spr.py % 256;
                obj_create_from_image(&scr->items[i], &t.d, &t);
            }
            it = &scr->items[i];
            if (it->type == 0x64 || it->type >= 0x1F4) {
                disp_buffer_index = disp_buffer_index == 0;
                spr_set_depth(obj_get_sprite(it->id), 0x3FE);
                disp_buffer_index = disp_buffer_index == 0;
                spr_set_depth(obj_get_sprite(scr->items[i].id), 0x3FE);
            }
            it = &scr->items[i];
            i++;
            it++;
        } while (it->id != 0);
    }
    if (n == 1) {
        mc_init_screen(0);
        mc_init_screen(1);
        ptr_set_bounds_center_panel();
    }
    obj_select(scr->arg);
    s = obj_get_sprite(obj_get_selected_id());
    ptr_set_position(s->x - 0xC, s->y - 0xC);
    menu_current_screen = n;
    if (scr == &menu_screens[3]) {
        cdp_ui_ready = 0;
    }
    menu_btn_a_count = menu_build_buttons(scr->btnA, menu_btn_a_sprites, menu_btn_a_sprites1);
    menu_btn_b_sprites = menu_build_buttons(scr->btnB, menu_btn_b_sprite_buf0, menu_btn_b_sprite_buf1);
    menu_build_buttons(scr->btnC, menu_btn_c_sprites, menu_btn_c_sprites1);
    spr_set_semi_trans(menu_btn_c_sprites, 1);
    spr_set_semi_trans(menu_btn_c_sprites1, 1);
    ptr_init_cursor_sprites();
}
#else
#ifdef SHELL_JP11
/* NON_MATCHING: v1.1J uses 0x34-byte items and clears the CD UI flag for screens 2 and 3.
 * The two equality tests become screen-pointer compares in the draft, and a range test
 * gets closer. Both the item loop and the stack layout now follow the ROM. */
#endif
void menu_setup_screen(n)
    int n;
{
    int i;
    Sprite spr;
    Rect6 *r;
    struct {
        short a, b, c, pad;
        int d;
        short e, f, g, h;
        int pad2;
        short i, j, k, l;
    } t;
#ifdef SHELL_JP
#define CURRENT_SCREEN (menu_screens[n])
#else
    Screen *scr;
#define CURRENT_SCREEN (*scr)
#endif
    Item *it;
#ifndef SHELL_JP
    Sprite *s;
#endif

#ifndef SHELL_JP
    ptr_reset_bounds_full_screen();
#endif
#ifdef SHELL_V4X
    if (n == 3) {
        scope_build_sprites();
    }
#endif
    vram_init(menu_screens[n].f14, menu_screens[n].f1C);
    obj_reset_all();
    if (n == 0) {
        obj_init_from_packed_image(&spr, menu_main_image, 1);
    } else if (n == 3) {
        obj_init_from_packed_image(&spr, menu_cdp_image, 1);
    } else if (n == 1) {
        obj_init_from_packed_image(&spr, menu_card_image, 1);
    } else if (n == 4) {
        obj_init_from_packed_image(&spr, menu_nodisc_image, 1);
    }
#ifndef SHELL_JP
    scr = &menu_screens[n];
#endif
    i = 0;
    if (CURRENT_SCREEN.items->id != 0) {
        it = CURRENT_SCREEN.items;
        do {
            t.d = 0;
            r = &CURRENT_SCREEN.rects[i];
            t.e = r->a;
            t.f = r->b;
            t.g = r->c / 4;
            t.h = r->d;
            t.i = spr.c0;
            t.j = spr.c1;
            t.k = spr.c2;
            t.l = spr.c3;
            t.a = spr.f40;
            t.b = r->e * 4;
            t.c = r->f;
            obj_create_from_image(it, &t.d, &t);
            it = &CURRENT_SCREEN.items[i];
            if (it->type == 0x64) {
                disp_buffer_index = disp_buffer_index == 0;
                spr_set_depth(obj_get_sprite(it->id), 0x3FE);
                disp_buffer_index = disp_buffer_index == 0;
                spr_set_depth(obj_get_sprite(CURRENT_SCREEN.items[i].id), 0x3FE);
                it = &CURRENT_SCREEN.items[i];
            }
            i++;
            it++;
        } while (it->id != 0);
    }
    if (n == 1) {
        mc_init_screen(0);
        mc_init_screen(1);
#ifndef SHELL_JP
        ptr_set_bounds_center_panel();
#endif
    }
    obj_select(CURRENT_SCREEN.arg);
#ifndef SHELL_JP
    s = obj_get_sprite(obj_get_selected_id());
    ptr_set_position(s->x - 0xC, s->y - 0xC);
#endif
    menu_current_screen = n;
#if defined(SHELL_JP11)
    if ((unsigned int)n - 2 <= 1) {
#elif defined(SHELL_JP)
    if (&menu_screens[3] == &CURRENT_SCREEN) {
#else
    if (&CURRENT_SCREEN == &menu_screens[3]) {
#endif
        cdp_ui_ready = 0;
#ifdef SHELL_V4X
        scope_enable(0);
#endif
    }
    menu_btn_a_count = menu_build_buttons(CURRENT_SCREEN.btnA, menu_btn_a_sprites, menu_btn_a_sprites1);
    menu_btn_b_sprites = menu_build_buttons(CURRENT_SCREEN.btnB, menu_btn_b_sprite_buf0, menu_btn_b_sprite_buf1);
    menu_build_buttons(CURRENT_SCREEN.btnC, menu_btn_c_sprites, menu_btn_c_sprites1);
    spr_set_semi_trans(menu_btn_c_sprites, 1);
    spr_set_semi_trans(menu_btn_c_sprites1, 1);
#ifndef SHELL_JP
    ptr_init_cursor_sprites();
#endif
}
#undef CURRENT_SCREEN
#endif

int menu_build_buttons(def, buf, save)
    Btn *def;
    char *buf;
    char *save;
{
    Btn *b;
    Sprite *sp;
    char *dst;
    int first;
    int idx;
    int cnt;
#ifndef SHELL_V41ON
    int ret;            /* (v4.1 on: not declared; its stack slot moves the saved registers) */
#endif

    first = 0;
    cnt = -1;
    idx = 0;
    if (def->data != NULL) {
        /* one line: as1 only schedules the hoisted constants before these moves within a line */
        dst = save; sp = (Sprite *)buf; b = def;
        do {
            if (b->src == -1) {
                spr_init_from_tim(sp, b->data, b->mode);
            } else {
                A_memcpy(sp, buf + b->src * 0x70, 0x70);
            }
#ifdef SHELL_V41ON
            spr_set_position(sp, b->x, PAL_Y(b->y));
#else
            spr_set_position(sp, b->x, b->y);
#endif
            spr_set_semi_trans(sp, 0);
            spr_set_shade_tex(sp, 1);
            if (b->mode == 2) {
                spr_set_semi_trans(sp, 1);
            }
            if (b->mode != 0 || b->sw != 0) {
#ifdef SHELL_V41ON
                spr_set_size(sp, b->sw, PAL_H(b->sh));
#else
                spr_set_size(sp, b->sw, b->sh);
#endif
            }
            sp->f6C = b->f0C;
            if (first == 0 && b->order >= 0) {
                cnt = idx;
                first = 1;
            }
            if (first != 0) {
                ((int *)menu_button_obj_header)[1] = b->order;
                obj_create_from_sprite(menu_button_obj_header, sp);
            }
            util_copy_bytes(sp, dst, 0x70);
            idx++;
            b++;
            sp++;
            dst += 0x70;
        } while (b->data != NULL);
    }
    menu_button_first = cnt;
    menu_button_count = idx - cnt;
#ifdef SHELL_V41ON
    return cnt >= 0 ? cnt : idx;
#else
    if (cnt >= 0) {
        ret = cnt;
    } else {
        ret = idx;
    }
    return ret;
#endif
}

void menu_enter_card_manager(arg0)
    int arg0;
{
    if (arg0 & 0xF000F0) {
        menu_screens[1].arg = 3;
        menu_pending_screen = 1;
        if (menu_card_lib_ready == 0) {
            B_InitCARD2(1);
            B_StartCARD2();
#ifdef SHELL_V1X
            PadInit(0);
#else
            ChangeClearPAD(0);
#endif
            _bu_init();
            _card_auto(1);
            menu_card_lib_ready = 1;
        }
    }
}

void menu_enter_cd_player(arg0)
    int arg0;
{
    if (arg0 & 0xF000F0) {
        cdp_check_disc_status(1);
        if (cdp_audio_disc != 0) {
            if (cdp_lid_open == 0 && cdp_disc_unidentified == 0) {
                cdp_read_toc();
            }
        } else {
            cdp_last_track = 0;
            cdp_first_track = 0;
            cdp_cur_track = 0;
        }
        cdp_ui_ready = 0;
        cdp_just_entered = 1;
        cdp_left_player = 0;
        cdp_reset_display_state();
        menu_screens[3].arg = 0xCB;
        menu_pending_screen = 3;
    }
}

void menu_return_to_main(arg0)
    int arg0;
{
    if (arg0 & 0xF000F0) {
        menu_screens[0].arg = 2;
        menu_pending_screen = 0;
        mc_stub_b();
    }
}

void mc_on_copy_button()
{
    mc_start_copy_file();
}

void mc_on_copy_all_button()
{
    mc_start_copy_all();
}

void mc_on_delete_button()
{
    mc_delete_selected_file();
}

void mc_handle_confirm_dialog(arg0)
    int arg0;
{
    int v;

    if (arg0 & 0xF000F0) {
#ifndef SHELL_JP
        ptr_set_bounds_center_panel();
#endif
#ifdef SHELL_PSONE
        /* (the PS one shells: no buttons to hide; with no file chosen, back to the copy button) */
        if (mc_selected_entry == 0) {
            obj_select(4);
            return;
        }
#else
        spr_set_depth(obj_get_sprite(0xA), 0x3FE);
        spr_set_depth(obj_get_sprite(0xB), 0x3FE);
        spr_set_depth(obj_get_sprite(0xC), 0x3FE);
        spr_set_depth(obj_get_sprite(0xD), 0x3FE);
        spr_set_depth(obj_get_sprite(0x6E), 0x3FE);
        spr_set_depth(obj_get_sprite(0x6F), 0x3FE);
#ifdef SHELL_V1X
        spr_set_depth(obj_get_sprite(0x10), 0x3FE);
        spr_set_depth(menu_btn_a_sprite53 + disp_buffer_index * 0x1C00, 0x3FE);
        spr_set_depth(obj_get_sprite(4), 4);
        spr_set_depth(obj_get_sprite(5), 5);
#elif !defined(SHELL_EU)
        spr_set_depth(obj_get_sprite(0x11), 0x3FE);
        spr_set_depth(obj_get_sprite(0x12), 0x3FE);
        spr_set_depth(obj_get_sprite(0x13), 0x3FE);
        spr_set_depth(menu_btn_a_sprite53 + disp_buffer_index * 0x1C00, 0x3FE);
        spr_set_depth(obj_get_sprite(4), 4);
        spr_set_depth(obj_get_sprite(5), 5);
#endif
#endif
        obj_pop_selection();
        v = obj_get_selected_id();
        switch (v) {
        case 0xA:
            switch (mc_last_button) {
            case 4:
                mc_on_copy_button();
#ifdef SHELL_EU
                ptr_debug_stub_13(1);
#endif
                break;
            case 5:
                mc_on_copy_all_button();
#ifdef SHELL_EU
                ptr_debug_stub_13(1);
#endif
                break;
            case 6:
                mc_on_delete_button();
#ifdef SHELL_EU
                ptr_debug_stub_13(1);
#endif
                break;
            }
        case 0xB:
            mc_selected_entry = 0;
            break;
        }
#ifdef SHELL_EU
        /* the button and its two shadow objects back to full brightness */
        obj_set_level(mc_last_button, 0x80);
        obj_set_level(mc_last_button + 10, 0x80);
        obj_set_level(mc_last_button + 20, 0x80);
#endif
        obj_select(mc_last_button);
        while (obj_pop_selection() != -1) {
        }
#ifdef SHELL_EU
        mc_select_entry(1);
        mc_select_entry(0);
#elif defined(SHELL_V1X)
        mc_select_entry(0);
#else
        mc_refresh_cursor(0);
#endif
    }
}

void cdp_reset_display_state()
{
    cdp_time_mode = 0;
    cdp_repeat_mode = 0;
    cdp_last_button = 0x23;
    cdp_shuffle_on = 0;
    cdp_digit_entry_state = 0;
    cdp_program_on = 0;
    cdp_saved_time_mode = 0;
    if (cdp_play_state == 0) {
        cdp_play_state = 0x32;
    }
#if defined(SHELL_PSONE)
    audio_set_reverb_mode(0);
    cdp_fade_level = 0;                 /* (no fade-in) */
    cdp_fade_limit = 0;
    cdp_reverb_button = 0x41;           /* OFF */
    ptr_debug_stub_4(0xA5);
#elif defined(SHELL_EU)
    audio_set_reverb_mode(0);
    cdp_reverb_button = 0x41;           /* OFF */
    ptr_debug_stub_4(0xA5);
#endif
}

void cdp_set_time_mode(arg0)
    int arg0;
{
    cdp_time_mode = arg0;
}

int cdp_get_time_mode()
{
    return cdp_time_mode;
}

#if defined(SHELL_PSONE)
/* (the PS one shells: the European buttons, the others dimmed; the pointer marks the highlighted one) */
void cdp_highlight_transport_button(arg0)
    int arg0;
{
    int i;

    if (arg0 != cdp_highlighted_button || arg0 == 0xCC) {
        i = 0xC9;
        for (;;) {
            if (i != arg0) {
                spr_set_color(obj_get_sprite(i), 0xA, 0xA, 0xA);
                spr_set_size(obj_get_sprite(i + 0x64), 0x30, 0x18);
            }
            i++;
            if (i < 0xD0)
                continue;
            break;
        }
        ptr_debug_stub_3(arg0 + 0x64);
        disp_buffer_index = disp_buffer_index == 0;
        i = 0xC9;
        for (;;) {
            if (i != arg0) {
                spr_set_color(obj_get_sprite(i), 0xA, 0xA, 0xA);
                spr_set_size(obj_get_sprite(i + 0x64), 0x30, 0x18);
            }
            i++;
            if (i < 0xD0)
                continue;
            break;
        }
        disp_buffer_index = disp_buffer_index == 0;
        cdp_highlighted_button = arg0;
    }
}
#elif defined(SHELL_EU)
/* (the European transport buttons have no colour change: the pointer marks the highlighted one) */
void cdp_highlight_transport_button(arg0)
    int arg0;
{
    int i;

    if (arg0 != cdp_highlighted_button || arg0 == 0xCC) {
        i = 0xC9;
        for (;;) {
            if (i != arg0) {
                spr_set_size(obj_get_sprite(i + 0x64), 0x30, 0x18);
            }
            i++;
            if (i < 0xD0)
                continue;
            break;
        }
        ptr_debug_stub_3(arg0 + 0x64);
        disp_buffer_index = disp_buffer_index == 0;
        i = 0xC9;
        for (;;) {
            if (i != arg0) {
                spr_set_size(obj_get_sprite(i + 0x64), 0x30, 0x18);
            }
            i++;
            if (i < 0xD0)
                continue;
            break;
        }
        disp_buffer_index = disp_buffer_index == 0;
        cdp_highlighted_button = arg0;
    }
}
#elif defined(SHELL_V41ON)
/* (v4.1: the button icons stretched to the PAL screen's aspect. The PS one shells take the copy above.) */
void cdp_highlight_transport_button(arg0)
    int arg0;
{
    int i;
    int unused[1];          /* sprite-pointer spill at 0x2C; unused[2] sits at 0x28, frame stays 0x40 */

    if (arg0 != cdp_highlighted_button || arg0 == 0xCC) {
        i = 0xC9;
        for (;;) {
            if (i != arg0) {
                spr_set_color(obj_get_sprite(i), 0xA, 0xA, 0xA);
                spr_set_size(obj_get_sprite(i + 0x64), 0x30, PAL_H(0x30));
            }
            i++;
            if (i < 0xD0)
                continue;
            break;
        }
        spr_set_color(obj_get_sprite(arg0), 0xC8, 0xC8, 0xC8);
        spr_set_size(obj_get_sprite(arg0 + 0x64), 0x3C, PAL_H(0x3C));
        disp_buffer_index = disp_buffer_index == 0;
        i = 0xC9;
        for (;;) {
            if (i != arg0) {
                spr_set_color(obj_get_sprite(i), 0xA, 0xA, 0xA);
                spr_set_size(obj_get_sprite(i + 0x64), 0x30, PAL_H(0x30));
            }
            i++;
            if (i < 0xD0)
                continue;
            break;
        }
        spr_set_color(obj_get_sprite(arg0), 0xC8, 0xC8, 0xC8);
        spr_set_size(obj_get_sprite(arg0 + 0x64), 0x3C, PAL_H(0x3C));
        disp_buffer_index = disp_buffer_index == 0;
        cdp_highlighted_button = arg0;
    }
}
#else
void cdp_highlight_transport_button(arg0)
    int arg0;
{
    int i;
    int unused[2];          /* frame 0x40 */

    if (arg0 != cdp_highlighted_button || arg0 == 0xCC) {
        i = 0xC9;
        for (;;) {
            if (i != arg0) {
                spr_set_color(obj_get_sprite(i), 0xA, 0xA, 0xA);
                spr_set_size(obj_get_sprite(i + 0x64), 0x30, 0x30);
            }
            i++;
            if (i < 0xD0)
                continue;
            break;
        }
        spr_set_color(obj_get_sprite(arg0), 0xC8, 0xC8, 0xC8);
        spr_set_size(obj_get_sprite(arg0 + 0x64), 0x3C, 0x3C);
        disp_buffer_index = disp_buffer_index == 0;
        i = 0xC9;
        for (;;) {
            if (i != arg0) {
                spr_set_color(obj_get_sprite(i), 0xA, 0xA, 0xA);
                spr_set_size(obj_get_sprite(i + 0x64), 0x30, 0x30);
            }
            i++;
            if (i < 0xD0)
                continue;
            break;
        }
        spr_set_color(obj_get_sprite(arg0), 0xC8, 0xC8, 0xC8);
        spr_set_size(obj_get_sprite(arg0 + 0x64), 0x3C, 0x3C);
        disp_buffer_index = disp_buffer_index == 0;
        cdp_highlighted_button = arg0;
    }
}
#endif

void cdp_handle_transport_button(arg0)
    int arg0;
{
    int v;

    cdp_handle_pad_buttons(arg0);
    if (arg0 & 0xF000F0) {
#if defined(SHELL_V20) || defined(SHELL_V1X)
        if (cdp_lid_open == 0 && cdp_disc_unidentified == 0) {
#else
        if (cdp_lid_open == 0 && cdp_disc_unidentified == 0 && cdp_ui_ready != 0) {
#endif
            v = obj_get_selected_id();
            cdp_highlight_transport_button(v);
            switch (v % 100) {
            case 1:
                cdp_next_track();
                break;
            case 2:
                cdp_start_fast_forward();
                break;
            case 3:
                cdp_play_track(0);
                break;
            case 4:
                cdp_stop();
                break;
            case 5:
                cdp_toggle_pause();
                break;
            case 6:
                cdp_start_rewind();
                break;
            case 7:
                cdp_prev_track();
                break;
            }
        }
    }
}

void cdp_set_display_digit(arg0, arg1)
    int arg0;
    int arg1;
{
    Sprite *a;
    Sprite *b;
    Sprite *src;

    disp_buffer_index = disp_buffer_index == 0;
    a = (Sprite *)obj_get_sprite_by_slot(obj_find_slot_by_id(arg0));
    disp_buffer_index = disp_buffer_index == 0;
    b = (Sprite *)obj_get_sprite_by_slot(obj_find_slot_by_id(arg0));
    if (arg0 >= 0x2B && arg0 < 0x2F) {
        if ((cdp_play_state == 0x32 && cdp_time_mode != 3) || cdp_play_settle_count != 0) {
            spr_set_depth(a, 0x3FE);
            spr_set_depth(b, 0x3FE);
            return;
        }
    }
    if (arg1 == 0) {
        arg1 = 0x16;
        if ((cdp_digit_entry_state != 2 && arg0 == 0x29) || arg0 == 0x2B) {
            spr_set_depth(a, 0x3FE);
            spr_set_depth(b, 0x3FE);
            return;
        }
    }
    if (cdp_time_mode == 2 && (arg0 == 0x29 || arg0 == 0x2A)) {
        spr_set_depth(a, 0x3FE);
        spr_set_depth(b, 0x3FE);
        return;
    }
    if (cdp_time_mode == 4 && cdp_digit_entry_state == 2 && arg0 == 0x2A) {
        spr_set_depth(a, 0x3FE);
        spr_set_depth(b, 0x3FE);
        return;
    }
    src = obj_get_sprite(arg1);
    if (a->f00 != 0) {
        *(S28 *)((char *)a + 0x18) = *(S28 *)((char *)src + 0x18);
        *(S28 *)((char *)b + 0x18) = *(S28 *)((char *)src + 0x18);
    } else {
        *(S14 *)((char *)a + 4) = *(S14 *)((char *)src + 4);
        *(S14 *)((char *)b + 4) = *(S14 *)((char *)src + 4);
    }
    spr_set_size(a, src->w, src->h);
    spr_set_position(a, a->x, a->y);
    spr_set_depth(a, 3);
    spr_set_size(b, src->w, src->h);
    spr_set_position(b, b->x, b->y);
    spr_set_depth(b, 3);
}

#ifdef SHELL_V41
/* NON_MATCHING: v4.1: the code matches; the ROM's frame is 0x28 with t at 0x1C, ours 0x30
 * with t at 0x24 (idx's slot; the PS one shells, without idx, match) */
#endif
void cdp_update_time_display()
{
    struct {
        unsigned char f0, f1, f2, f3, f4, pad[3];
        int f8;
    } t;
#ifndef SHELL_PSONE
    int idx;                    /* (unused in the European shells) */
#endif

    if (menu_current_screen == 3) {
        cdp_build_time_display(&t, cdp_time_mode);
#ifndef SHELL_V1X   /* (v1.x: the track number is not range-checked) */
        if ((t.f1 >> 4) >= 0xA) {
            t.f1 &= 0xF;
        }
        if ((t.f1 & 0xF) >= 0xA) {
            t.f1 &= 0xF0;
        }
#endif
        cdp_set_display_digit(0x29, t.f1 >> 4);
        cdp_set_display_digit(0x2A, t.f1 & 0xF);
        cdp_set_display_digit(0x2B, t.f3 >> 4);
        cdp_set_display_digit(0x2C, t.f3 & 0xF);
        cdp_set_display_digit(0x2D, t.f4 >> 4);
        cdp_set_display_digit(0x2E, t.f4 & 0xF);
#if defined(SHELL_EU) || defined(SHELL_PSONE)
        /* the minus sign of a remaining time */
        if (t.f2 == 0) {
            spr_set_depth(obj_get_sprite(0x1E), 3);
            return;
        }
        if (t.f0 != 0) {
            spr_set_depth(obj_get_sprite(0x1E), 3);
            return;
        }
        spr_set_depth(obj_get_sprite(0x1E), 0x3FE);
#elif defined(SHELL_V41ON)
        idx = 0;
        if (menu_current_screen == 3) {
            idx = 2;
        }
        if (t.f2 == 0) {
            spr_set_position(menu_btn_b_sprite_buf0 + disp_buffer_index * 0x3800 + idx * 0x70, 0xB8, PAL_Y(0x5E));
            return;
        }
        if (t.f0 != 0) {
            spr_set_position(menu_btn_b_sprite_buf0 + disp_buffer_index * 0x3800 + idx * 0x70, 0xB8, PAL_Y(0x5E));
            return;
        }
        spr_set_position(menu_btn_b_sprite_buf0 + disp_buffer_index * 0x3800 + idx * 0x70, 0xDA, PAL_Y(0x5E));
#else
        idx = menu_current_screen != 3 ? t.f8 : 2;
        if (t.f2 == 0) {
            spr_set_position(menu_btn_b_sprite_buf0 + disp_buffer_index * 0x3800 + idx * 0x70, 0xB8, 0x5E);
            return;
        }
        if (t.f0 != 0) {
            spr_set_position(menu_btn_b_sprite_buf0 + disp_buffer_index * 0x3800 + idx * 0x70, 0xB8, 0x5E);
            return;
        }
        spr_set_position(menu_btn_b_sprite_buf0 + disp_buffer_index * 0x3800 + idx * 0x70, 0xDA, 0x5E);
#endif
    }
}

#ifdef SHELL_V41ON
/* NON_MATCHING: v4.1 on: the code matches; the ROM has ptr_x/ptr_y/btn at 0x24/0x20/0x18 in a
 * 0x38 frame, ours at 0x28/0x24/0x1C (no declaration order or padding tried gives the ROM's) */
#endif
void cdp_update_transport_highlight()
{
    int sel;
    int pressed;
#if defined(SHELL_JP)
    int btn;
#elif defined(SHELL_V41ON)
    struct { int btn, u0, ptr_y, ptr_x, u1; } v;
#else
    struct { int btn, ptr_y, ptr_x, u1, u2; } v;
#endif

    if (menu_current_screen == 3) {
        sel = 0;
        switch (cdp_play_state) {
        case 0x33:
            sel = 0xCB;
            break;
        case 0x32:
            sel = 0xCC;
            break;
        case 0x34:
            sel = 0xCD;
            break;
        case 0x3A:
        case 0x3B:
            if (cdp_scan_dir == 1) {
                sel = 0xCA;
            } else if (cdp_scan_dir == 2) {
                sel = 0xCE;
            }
            break;
        }
        pressed = 0;
        if (cdp_play_state == 0x3A || cdp_play_state == 0x3B) {
#ifdef SHELL_JP
            btn = PadRead(0);           /* (no mouse pointer: the pad itself) */
            if (cdp_play_state == 0x3A) {
                if (!(btn & 0xF000F0) && !(btn & 0x20002)) {
                    pressed = 1;
                }
            }
            if (cdp_play_state == 0x3B) {
                if (!(btn & 0xF000F0) && !(btn & 0x10001)) {
                    pressed = 1;
                }
            }
#else
            ptr_poll_input(&v.ptr_x, &v.ptr_y, &v.btn);
            if (cdp_play_state == 0x3A) {
                if (!(v.btn & 0xF000F0) && !(v.btn & 0x20002)) {
                    pressed = 1;
                }
            }
            if (cdp_play_state == 0x3B) {
                if (!(v.btn & 0xF000F0) && !(v.btn & 0x10001)) {
                    pressed = 1;
                }
            }
#endif
            if (pressed != 0 && cdp_requested_state == 0x33) {
                cdp_play_state = 0x33;
                cdp_play_track(0);
            }
        }
        if (pressed == 0 && sel != 0) {
            cdp_highlight_transport_button(sel);
        }
    }
}

int cdp_get_repeat_mode()
{
    return cdp_repeat_mode;
}

#ifndef SHELL_V1X
void cdp_cancel_digit_entry()
{
    if (cdp_digit_entry_state == 2) {
        cdp_digit_entry_state = 1;
        cdp_entry_tens = -1;
    }
}
#endif

/*
 * CD player key handler: arg0 is the pad button mask, v the key pressed on the player's number
 * pad (1-20, 0x15 is the number-pad toggle). Digit entry (cdp_digit_entry_state), program list entry
 * (cdp_program_on), plain track select, and the 0x15 button that switches between the track
 * buttons and the digit pad.
 * `buf` is a dead local that only fixes the frame (0xB0). `else ;` marks a compiled-out else
 * branch: it changes uopt's loop test replacement in the program-list loop. `i` is declared
 * before `v` (slot order).
 */
void cdp_handle_number_key(arg0)
    int arg0;
{
    int i;
    int v;
#ifndef SHELL_V41ON
    char buf[0x78];             /* (unused) */
#endif

    cdp_handle_pad_buttons(arg0);
#if defined(SHELL_US20) || defined(SHELL_V1X)
    if (arg0 & 0xF000F0) {
#else
    if ((arg0 & 0xF000F0) && cdp_lid_open == 0 && cdp_disc_unidentified == 0) {
#endif
        v = obj_get_selected_id();
        if (v < 0x15) {
            if (cdp_digit_entry_state != 0) {
#ifdef SHELL_V1X
                if (v >= 0xB) {
                    return;
                }
#else
                if ((cdp_program_on != 0 && cdp_program_count == 0x63) || v >= 0xB) {
                    return;
                }
#endif
                if (v == 0xA) {
                    v = 0;
                }
                if (cdp_entry_tens != -1) {
                    cdp_entry_ones = v;
                    v = cdp_entry_tens * 10 + v;
                    if (cdp_last_track < v) {
                    } else if (v >= cdp_first_track && (cdp_entry_tens != 0 || cdp_entry_ones != 0)) {
                        cdp_entry_tens = -1;
                    }
                } else {
                    cdp_entry_tens = v;
                    if (cdp_last_track < v * 10) {
                        cdp_entry_tens = -1;
                        v = 0;
                    } else {
                        cdp_saved_time_mode = cdp_time_mode;
                        cdp_time_mode = 4;
                        cdp_entered_track = v * 10;
                        cdp_digit_entry_state = 2;
#ifndef SHELL_V1X
                        cdp_update_time_display();
#endif
                    }
                }
            }
            if (cdp_program_on != 0) {
                if (cdp_digit_entry_state == 0) {
                    if (v >= cdp_first_track && v <= cdp_last_track) {
                        if (cdp_program_count == 0) {
                            for (i = cdp_first_track; i <= cdp_last_track; i++) {
                                if (i >= 0x15) {
                                    break;
                                }
                                cdp_set_track_button_scale(i, TRACK_SCALE_OFF);
                            }
                        }
                        if (cdp_program_count < 0x63) {
                            if (v < 0x15) {
                                cdp_set_track_button_scale(v, TRACK_SCALE_ON);
                            }
                            cdp_program_count++;
                            cdp_track_order[cdp_program_count] = v;
                            cdp_add_track_to_program_time(v);
                        }
                    }
                } else if (cdp_digit_entry_state != 0 && cdp_entry_tens == -1) {
                    if (v != 0 && cdp_program_count < 0x63) {
                        cdp_program_count++;
                        cdp_track_order[cdp_program_count] = v;
                        cdp_add_track_to_program_time(v);
#ifdef SHELL_V1X
                        cdp_entered_track = v;
                        cdp_cur_track = v;
#else
                        if (cdp_play_state != 0x34) {
                            cdp_entered_track = v;
                            cdp_cur_track = v;
                        }
#endif
                        cdp_digit_entry_state = 1;
                        cdp_time_mode = cdp_saved_time_mode;
                        cdp_update_time_display();
                    }
                }
            } else if (cdp_shuffle_on == 0 && v >= cdp_first_track && v <= cdp_last_track) {
                if (cdp_digit_entry_state == 0) {
                    i = cdp_first_track;
                    while (i < v) {
                        cdp_set_track_button_scale(i, TRACK_SCALE_OFF);
                        i++;
                    }
                    for (i = v; i <= cdp_last_track; i++) {
                        if (i >= 0x15) {
                            break;
                        }
                        cdp_set_track_button_scale(i, TRACK_SCALE_ON);
                    }
                    cdp_select_track(v);
                    if (cdp_play_state == 0x34) {
                        cdp_play_index = v;
                        cdp_queue_play_current(1);
                    } else {
                        cdp_play_track(cdp_track_order[v]);
                    }
                } else if (cdp_digit_entry_state != 0 && cdp_entry_tens == -1) {
                    cdp_select_track(v);
                    cdp_entered_track = v;
                    cdp_digit_entry_state = 1;
                    cdp_time_mode = cdp_saved_time_mode;
                    if (cdp_play_state == 0x34) {
                        cdp_play_index = v;
                        cdp_queue_play_current(1);
                    } else {
                        cdp_play_track(cdp_track_order[v]);
                    }
                }
            }
        } else if (v == 0x15 && cdp_shuffle_on == 0 && cdp_last_track >= 0x15) {
            if (cdp_digit_entry_state != 0) {
                cdp_digit_entry_state = 0;
                cdp_time_mode = cdp_saved_time_mode;
                cdp_entered_track = 0;
                for (i = 1; i != 0x15; i++) {
                    if (cdp_last_track >= i) {
                        cdp_set_track_button_scale(i, TRACK_SCALE_MIN);
                        spr_set_depth(obj_get_sprite(i), 3);
                    }
                }
                i = 1;
                if (cdp_first_track >= 2) {
                    do {
                        spr_set_depth(obj_get_sprite(i), 0x3FE);
                        i++;
                    } while (i < cdp_first_track);
                }
                if (cdp_program_on != 0) {
                    for (i = cdp_play_index; i < cdp_program_count + 1; i++) {
                        if (cdp_track_order[i] >= 0x15) {
                            ; /* compiled out */
                        } else {
                            cdp_set_track_button_scale(cdp_track_order[i], TRACK_SCALE_ON);
                        }
                    }
                } else {
                    for (i = cdp_play_index; i < cdp_last_track; i++) {
                        if (i < 0x15) {
                            cdp_set_track_button_scale(cdp_track_order[i], TRACK_SCALE_ON);
                        }
                    }
                }
                spr_set_depth(obj_get_sprite(0xA), 3);
                spr_set_depth(obj_get_sprite(0x16), 0x3FE);
            } else {
                cdp_digit_entry_state = 1;
                cdp_entry_tens = -1;
                cdp_entry_ones = 0;
                for (i = 1; i != 0xB; i++) {
                    cdp_set_track_button_scale(i, TRACK_SCALE_ON);
                    spr_set_depth(obj_get_sprite(i), 3);
                }
                for (i = 0xB; i != 0x15; i++) {
                    cdp_set_track_button_scale(i, TRACK_SCALE_MIN);
                    spr_set_depth(obj_get_sprite(i), 0x3FE);
                }
                spr_set_depth(obj_get_sprite(0xA), 0x3FE);
                spr_set_depth(obj_get_sprite(0x16), 3);
            }
        }
    }
}

void cdp_set_track_button_scale(arg0, arg1)
    int arg0;
    int arg1;
{
    if (arg0 < 0x15) {
        if (menu_current_screen == 3) {
#ifdef SHELL_V41ON
            disp_buffer_index = disp_buffer_index == 0;
            spr_set_size(obj_get_sprite(arg0 + 0x64), arg1, PAL_H(arg1));
            disp_buffer_index = disp_buffer_index == 0;
            spr_set_size(obj_get_sprite(arg0 + 0x64), arg1, PAL_H(arg1));
#else
            disp_buffer_index = disp_buffer_index == 0;
            spr_set_size(obj_get_sprite(arg0 + 0x64), arg1, arg1);
            disp_buffer_index = disp_buffer_index == 0;
            spr_set_size(obj_get_sprite(arg0 + 0x64), arg1, arg1);
#endif
        }
    }
}

void cdp_select_track(arg0)
    int arg0;
{
    cdp_play_index = arg0;
    cdp_cur_track = cdp_track_order[arg0];
    cdp_abs_min = 0;
    cdp_abs_sec = 0;
    cdp_rel_min = 0;
    cdp_rel_sec = 0;
    cdp_skip_dir = 0;
    cdp_scan_dir = 0;
    cdp_seek_pending = 0;
}

void cdp_update_ui()
{
    int i;

    if (menu_current_screen == 3) {
        if (cdp_shuffle_on != 0) {
            if (cdp_shuffle_on != cdp_prev_shuffle_on) {
                cdp_set_display_digit(0x33, 0x20);
            }
        } else if (cdp_program_on != 0) {
            if (cdp_program_on != cdp_prev_program_on) {
                cdp_set_display_digit(0x33, 0x21);
            }
        } else if (cdp_shuffle_on != cdp_prev_shuffle_on || cdp_program_on != cdp_prev_program_on) {
            cdp_set_display_digit(0x33, 0x1F);
        }
        if (cdp_repeat_mode != cdp_prev_repeat_mode) {
            switch (cdp_repeat_mode) {
#if defined(SHELL_US20) || defined(SHELL_V1X)
            case 1:
                cdp_set_display_digit(0x34, 0x35);
                break;
            case 2:
                cdp_set_display_digit(0x34, 0x36);
                break;
            case 0:
                cdp_set_display_digit(0x34, 0x32);
                break;
#else
            case 1:
                cdp_set_display_digit(0x34, 0x35);
                cdp_set_display_digit(0x37, 0x22);
                break;
            case 2:
                cdp_set_display_digit(0x34, 0x36);
                cdp_set_display_digit(0x37, 0x22);
                break;
            case 0:
                cdp_set_display_digit(0x34, 0x32);
                cdp_set_display_digit(0x37, 0x32);
                break;
#endif
            }
        }
        cdp_prev_shuffle_on = cdp_shuffle_on;
        cdp_prev_program_on = cdp_program_on;
        cdp_prev_repeat_mode = cdp_repeat_mode;
        if (cdp_idle_frames++ == 0xB4 && cdp_play_state == 0x32) {
            cdp_time_mode = 3;
            cdp_cycle_time_display();
        }
        if (cdp_ui_ready == 0) {
            if (cdp_last_track < 0x15) {
#ifdef SHELL_PSONE
                spr_set_depth(obj_get_sprite(0x79), 0x3FE);
#endif
                spr_set_depth(obj_get_sprite(0x15), 0x3FE);
            } else {
#ifdef SHELL_PSONE
                spr_set_depth(obj_get_sprite(0x79), 3);
#endif
                spr_set_depth(obj_get_sprite(0x15), 3);
            }
            if (cdp_just_entered != 0) {
                cdp_just_entered = 0;
            }
            cdp_set_display_digit(0x33, 0x1F);
            cdp_highlight_transport_button(0xCC);
            cdp_update_transport_highlight();
            cdp_ui_ready = 1;
            cdp_set_report_mode(2);
            if (cdp_lid_open == 0) {
                cdp_play_state = 0x32;
                cdp_cur_track = 0;
                cdp_abs_min = 0;
                cdp_abs_sec = 0;
                cdp_rel_min = 0;
                cdp_rel_sec = 0;
                cdp_time_mode = 3;
                cdp_program_count = 0;
                cdp_play_index = 0;
                cdp_update_time_display();
                cdp_idle_frames = 0;
            }
            for (i = 1; i < cdp_first_track; i++) {
                cdp_set_track_button_scale(i, TRACK_SCALE_MIN);
                spr_set_depth(obj_get_sprite(i), 0x3FE);
            }
            for (i = cdp_first_track; i <= cdp_last_track; i++) {
                if (i >= 0x15) {
                    break;
                }
                cdp_set_track_button_scale(i, TRACK_SCALE_ON);
                spr_set_depth(obj_get_sprite(i), 3);
            }
            for (i = 1; i < cdp_play_index; i++) {
                cdp_set_track_button_scale(cdp_track_order[i], TRACK_SCALE_OFF);
            }
            for (i = cdp_last_track + 1; i < 0x15; i++) {
                cdp_set_track_button_scale(i, TRACK_SCALE_MIN);
                spr_set_depth(obj_get_sprite(i), 0x3FE);
            }
            if (cdp_program_on != 0) {
                for (i = 1; i != 0x15; i++) {
                    cdp_set_track_button_scale(i, TRACK_SCALE_MIN);
                }
                for (i = 1; i < cdp_program_count + 1; i++) {
                    cdp_set_track_button_scale(cdp_track_order[i], TRACK_SCALE_OFF);
                }
                for (i = cdp_play_index; i < cdp_program_count + 1; i++) {
                    cdp_set_track_button_scale(cdp_track_order[i], TRACK_SCALE_ON);
                }
            }
        }
    }
}

int cdp_get_ui_ready()
{
    return cdp_ui_ready;
}

void cdp_set_ui_ready(arg0)
    int arg0;
{
    cdp_ui_ready = arg0;
}

int cdp_get_last_button()
{
    return cdp_last_button;
}

int cdp_get_digit_entry_state()
{
    return cdp_digit_entry_state;
}

void cdp_handle_mode_button(arg0)
    int arg0;
{
    int v;

    cdp_handle_pad_buttons(arg0);
#if defined(SHELL_US20) || defined(SHELL_V1X)
    if (arg0 & 0xF000F0) {
#elif defined(SHELL_EU20)
    if ((arg0 & 0xF000F0) && cdp_lid_open == 0 && cdp_disc_unidentified == 0) {
#else
    if ((arg0 & 0xF000F0) && cdp_lid_open == 0 && cdp_disc_unidentified == 0 && cdp_ui_ready != 0) {
#endif
        v = obj_get_selected_id();
        cdp_last_button = v;
        switch (v) {
        case 0x1F:
            cdp_clear_play_mode_if_set();
            break;
        case 0x20:
            if (cdp_shuffle_on == 0) {
                cdp_digit_entry_state = 0;
                if (cdp_time_mode == 4) {
                    cdp_time_mode = cdp_saved_time_mode;
                }
                cdp_set_report_mode(1);
                cdp_set_display_digit(0x33, v);
                cdp_enable_shuffle();
            }
            break;
        case 0x23:
            cdp_cycle_time_display();
            break;
        case 0x21:
            cdp_set_report_mode(1);
            cdp_set_display_digit(0x33, v);
            cdp_enable_program_mode();
            break;
        case 0x22:
            cdp_cycle_repeat_mode();
            break;
        }
    }
}

void cdp_clear_play_mode_if_set()
{
    if (cdp_shuffle_on != 0 || cdp_program_on != 0) {
#ifndef SHELL_V1X
        if (cdp_time_mode == 4) {
            cdp_time_mode = cdp_saved_time_mode;
        }
#endif
        cdp_reset_play_mode(0);
    }
}

/* arg0 is dead on entry; the original reuses it as the loop counter */
void cdp_reset_play_mode(arg0)
    int arg0;
{
    int *list;

    cdp_set_display_digit(0x33, 0x1F);
    cdp_shuffle_on = 0;
    cdp_program_on = 0;
    cdp_program_count = 0;
    cdp_reset_program_time();
    cdp_digit_entry_state = 0;
    cdp_set_report_mode(0);
    list = cdp_track_order;
    cdp_play_index = list[cdp_play_index];
    for (arg0 = 1; arg0 < cdp_first_track; arg0++) {
        cdp_track_order[arg0] = 0;
        cdp_set_track_button_scale(arg0, TRACK_SCALE_MIN);
        spr_set_depth(obj_get_sprite(arg0), 0x3FE);
    }
    for (arg0 = cdp_first_track; arg0 <= cdp_last_track; arg0++) {
        cdp_track_order[arg0] = arg0;
        if (arg0 < 0x15) {
            cdp_set_track_button_scale(arg0, TRACK_SCALE_ON);
            spr_set_depth(obj_get_sprite(arg0), 3);
        }
        spr_set_depth(obj_get_sprite(0x16), 0x3FE);
    }
    if (cdp_play_state == 0x33 || cdp_play_state == 0x34) {
        for (arg0 = 1; arg0 < cdp_play_index; arg0++) {
            if (arg0 >= 0x15) {
                break;
            }
            cdp_set_track_button_scale(cdp_track_order[arg0], TRACK_SCALE_OFF);
        }
    } else {
        cdp_play_index = 0;
    }
    cdp_update_time_display();
}

void cdp_enable_shuffle()
{
    cdp_shuffle_on = 1;
    if (cdp_repeat_mode != 2) {
        cdp_repeat_mode = 0;
    }
    if (cdp_time_mode == 2) {
        cdp_time_mode = 0;
    }
    if (cdp_program_on != 0) {
        cdp_program_on = 0;
    }
    cdp_shuffle_tracks(0);
}

/* NON_MATCHING: 193 vs 199 instructions on SCPH-5501. Reading the endpoints after the
 * random calls removes spills. The ROM still assigns i and the track-order walker
 * to opposite saved registers. Unsigned counts change the loop tests and leave the
 * saved-register differences. */
/* shuffle the program list between the first and last track: random keys, then selection */
#ifdef SHELL_V41ON
/* (v4.1 on: the track range read where it is used, not kept in locals) */
/* NON_MATCHING: the ROM keeps n in $a0 (not live across the call) and saves $s1 only around the
 * three loops that use it; ours keeps n in $s1, saved for the whole function */
void cdp_shuffle_tracks(arg0)
    int arg0;
{
    int rnd[100];
    int out[100];
    int i;
    int j;
    int best;
    unsigned int n;

    for (i = 1; i < cdp_first_track; i++) {
        cdp_track_order[i] = 0;
        cdp_set_track_button_scale(i, TRACK_SCALE_MIN);
        spr_set_depth(obj_get_sprite(i), 0x3FE);
    }
    for (i = cdp_first_track; i <= cdp_last_track; i++) {
        cdp_track_order[i] = i;
        if (i < 0x15) {
            cdp_set_track_button_scale(i, TRACK_SCALE_ON);
            spr_set_depth(obj_get_sprite(i), 3);
        }
    }
    spr_set_depth(obj_get_sprite(0x16), 0x3FE);
    n = cdp_last_track - cdp_first_track + 1;
    for (i = 0; i < n; i++) {
        rnd[i] = A_2F(n);
        n = cdp_last_track - cdp_first_track + 1;
    }
    for (j = cdp_first_track; j <= cdp_last_track; j++) {
        best = 0;
        for (i = 1; i < n; i++) {
            if (rnd[i] - rnd[best] > 0) {
                best = i;
            }
        }
        out[j] = cdp_track_order[best + cdp_first_track];
        rnd[best] = 0;
    }
    if (arg0 == 0 && (cdp_play_state == 0x33 || cdp_play_state == 0x34)) {
        for (i = cdp_first_track; i <= cdp_last_track; i++) {
            if (cdp_cur_track == out[i]) {
                out[i] = out[cdp_first_track];
                out[cdp_first_track] = cdp_cur_track;
                break;
            }
        }
        cdp_play_index = cdp_first_track;
    } else {
        cdp_play_index = 0;
    }
    for (i = cdp_first_track; i <= cdp_last_track; i++) {
        cdp_track_order[i] = out[i];
    }
    cdp_update_time_display();
}
#else
void cdp_shuffle_tracks(arg0)
    int arg0;
{
    int out[100];
    int rnd[100];
    int i;
    int j;
    int k;
    int best;
    int lo;
    int hi;
    int n;

    for (i = 1; i < cdp_first_track; i++) {
        cdp_track_order[i] = 0;
        cdp_set_track_button_scale(i, TRACK_SCALE_MIN);
        spr_set_depth(obj_get_sprite(i), 0x3FE);
    }
    for (i = cdp_first_track; i <= cdp_last_track; i++) {
        cdp_track_order[i] = i;
        if (i < 0x15) {
            cdp_set_track_button_scale(i, TRACK_SCALE_ON);
            spr_set_depth(obj_get_sprite(i), 3);
        }
    }
    spr_set_depth(obj_get_sprite(0x16), 0x3FE);
    n = cdp_last_track - cdp_first_track + 1;
    for (i = 0; i < n; i++) {
        rnd[i] = A_2F(n);
        n = cdp_last_track - cdp_first_track + 1;
    }
    lo = cdp_first_track;
    hi = cdp_last_track;
    for (j = lo; j <= hi; j++) {
        best = 0;
        for (k = 1; k < n; k++) {
            if (rnd[k] - rnd[best] > 0) {
                best = k;
            }
        }
        out[j] = cdp_track_order[best + lo];
        rnd[best] = 0;
    }
    if (arg0 == 0 && (cdp_play_state == 0x33 || cdp_play_state == 0x34)) {
        for (j = lo; j <= hi; j++) {
            if (cdp_cur_track == out[j]) {
                out[j] = out[lo];
                out[lo] = cdp_cur_track;
                break;
            }
        }
        cdp_play_index = lo;
    } else {
        cdp_play_index = 0;
    }
    for (j = lo; j <= hi; j++) {
        cdp_track_order[j] = out[j];
    }
    cdp_update_time_display();
}
#endif

void cdp_cycle_time_display()
{
    if (cdp_play_state == 0x32) {
        if (cdp_time_mode == 3) {
            cdp_cur_track = 0;
            cdp_time_mode = 0;
            cdp_update_time_display();
        } else {
            cdp_time_mode = 3;
            cdp_update_time_display();
        }
    } else {
        switch (++cdp_time_mode) {
        case 1:
            break;
        case 2:
            if (cdp_shuffle_on != 0) {
                cdp_time_mode = 0;
            }
            break;
        case 0:
        default:
            cdp_time_mode = 0;
            break;
        }
        if (cdp_play_state == 0x34) {
            cdp_update_time_display();
        }
    }
}

void cdp_enable_program_mode()
{
    int i;
    int sel;

    cdp_shuffle_on = 0;
    if (cdp_repeat_mode != 2) {
        cdp_repeat_mode = 0;
    }
    if (cdp_time_mode == 4) {
        cdp_time_mode = cdp_saved_time_mode;
    }
    if (cdp_program_on == 0) {
        cdp_program_on = 1;
        cdp_program_count = 0;
        cdp_reset_program_time();
        if (cdp_play_index == 0) {
            sel = cdp_first_track;
        } else {
            sel = cdp_track_order[cdp_play_index];
        }
        cdp_play_index = 1;
        for (i = 0; i < 100; i++) {
            cdp_track_order[i] = 0;
        }
        if (cdp_play_state == 0x33 || cdp_play_state == 0x34) {
            cdp_add_track_to_program_time(sel);
            if (cdp_digit_entry_state == 0) {
                for (i = cdp_first_track; i <= cdp_last_track; i++) {
                    if (i >= 0x15) {
                        break;
                    }
                    cdp_set_track_button_scale(i, TRACK_SCALE_OFF);
                }
                cdp_set_track_button_scale(sel, TRACK_SCALE_ON);
            }
            cdp_program_count++;
            cdp_track_order[cdp_program_count] = sel;
        }
    }
    cdp_update_time_display();
}

void cdp_cycle_repeat_mode()
{
    switch (++cdp_repeat_mode) {
    case 1:
        if (cdp_shuffle_on != 0 || cdp_program_on != 0) {
            cdp_set_display_digit(0x34, 0x36);
#if !defined(SHELL_US20) && !defined(SHELL_V1X)     /* (the repeat icon, 0x37, came after v2.0) */
            cdp_set_display_digit(0x37, 0x22);
#endif
            cdp_repeat_mode = 2;
        } else {
            cdp_set_display_digit(0x34, 0x35);
#if !defined(SHELL_US20) && !defined(SHELL_V1X)
            cdp_set_display_digit(0x37, 0x22);
#endif
        }
        cdp_set_report_mode(1);
        break;
    case 2:
        if (cdp_program_on == 0 && cdp_shuffle_on == 0) {
            cdp_set_report_mode(0);
        }
        cdp_set_display_digit(0x34, 0x36);
#if !defined(SHELL_US20) && !defined(SHELL_V1X)
        cdp_set_display_digit(0x37, 0x22);
#endif
        break;
    case 0:
    default:
        cdp_repeat_mode = 0;
        if (cdp_program_on == 0 && cdp_shuffle_on == 0) {
            cdp_set_report_mode(0);
        }
        cdp_set_display_digit(0x34, 0x32);
#if !defined(SHELL_US20) && !defined(SHELL_V1X)
        cdp_set_display_digit(0x37, 0x32);
#endif
        break;
    }
}

void cdp_exit_to_main_menu(arg0)
    int arg0;
{
    cdp_handle_pad_buttons(arg0);
    if (arg0 & 0xF000F0) {
        menu_screens[0].arg = 3;
        menu_pending_screen = 0;
        cdp_stop();
        cdp_poll_events();
        cdp_cmd_state = 0x32;
        cdp_play_state = 0x32;
        cdp_disc_handled = 0;
        cdp_left_player = 1;
    }
}

int cdp_get_shuffle_flag()
{
    return cdp_shuffle_on;
}

int cdp_get_program_flag()
{
    return cdp_program_on;
}

int cdp_get_program_count()
{
    return cdp_program_count;
}

void cdp_set_program_count(arg0)
    int arg0;
{
    cdp_program_count = arg0;
}

#ifdef SHELL_V1X
extern int cdp_recheck_disc();

void cdp_handle_pad_buttons(arg0)
    int arg0;
{
    if (cdp_lid_open == 0) {
        if (cdp_disc_unidentified == 0) {
            /* (v1.x: a stopped player looks at the disc again first) */
            if (menu_current_screen == 3 && cdp_play_state == 0x32) {
                if (cdp_recheck_disc() < 0)
                    cdp_recheck_disc();
            }
            if (arg0 & 0x08000800) {
                if (cdp_play_state == 0x33) {
                    cdp_toggle_pause();
                } else {
                    cdp_play_track(0);
                }
            } else if (arg0 & 0x01000100) {
                cdp_stop();
            } else if (arg0 & 0x80008) {
                cdp_next_track();
            } else if (arg0 & 0x40004) {
                cdp_prev_track();
            } else if (arg0 & 0x20002) {
                cdp_start_fast_forward();
            } else if (arg0 & 0x10001) {
                cdp_start_rewind();
            }
        }
    }
}

/* (v1.x) after the lid was opened: read the disc's status and TOC again and refresh the player */
/* NON_MATCHING: the ROM keeps r in $v1 and saves it around the calls at 0x1C($sp); this homes r at 0x24($sp) right away (frame 0x28 instead of 0x20) */
int cdp_recheck_disc()
{
    int r;

    if (cdp_lid_open != 0) {
        r = cdp_check_disc_status(1);
        if (r < 0)
            return r;
        if (cdp_licensed_disc != 0 || cdp_audio_disc != 0) {
            if (cdp_lid_open == 0 && cdp_disc_unidentified != 0)
                return -1;
            if (cdp_read_toc() != 0) {
                cdp_ui_ready = 0;
                cdp_just_entered = 1;
                cdp_lid_open = 0;
                cdp_update_ui();
            }
        }
    }
    return r;
}
#else
void cdp_handle_pad_buttons(arg0)
    int arg0;
{
    if (cdp_lid_open == 0) {
        if (cdp_disc_unidentified == 0) {
#if !defined(SHELL_V20) && !defined(SHELL_V1X)
            if (cdp_ui_ready != 0) {
#endif
                if (arg0 & 0x08000800) {
                    if (cdp_play_state == 0x33) {
                        cdp_toggle_pause();
                    } else {
                        cdp_play_track(0);
                    }
#ifdef SHELL_V4X
                } else if (arg0 & 0x01000100) {     /* (SELECT: the sound scope) */
                    if (menu_current_screen == 3) {
                        scope_enable(1);
                    }
#else
                } else if (arg0 & 0x01000100) {
                    cdp_stop();
#endif
#ifdef SHELL_EU20
                /* (a direction counts only when pressed alone) */
                } else if ((arg0 & 0x80008) && !(arg0 & 0x40004) && !(arg0 & 0x20002) && !(arg0 & 0x10001)) {
                    cdp_next_track();
                } else if ((arg0 & 0x40004) && !(arg0 & 0x80008) && !(arg0 & 0x20002) && !(arg0 & 0x10001)) {
                    cdp_prev_track();
                } else if ((arg0 & 0x20002) && !(arg0 & 0x80008) && !(arg0 & 0x40004) && !(arg0 & 0x10001)) {
                    cdp_start_fast_forward();
                } else if ((arg0 & 0x10001) && !(arg0 & 0x80008) && !(arg0 & 0x20002) && !(arg0 & 0x40004)) {
                    cdp_start_rewind();
                }
#else
                } else if (arg0 & 0x80008) {
                    cdp_next_track();
                } else if (arg0 & 0x40004) {
                    cdp_prev_track();
                } else if (arg0 & 0x20002) {
                    cdp_start_fast_forward();
                } else if (arg0 & 0x10001) {
                    cdp_start_rewind();
                }
#endif
#if !defined(SHELL_V20) && !defined(SHELL_V1X)
            }
#endif
        }
    }
}
#endif

void cdp_reset_ui_for_no_disc()
{
    int i;

    if (menu_current_screen == 3) {
        cdp_last_track = 0;
        cdp_first_track = 0;
        for (i = 1; i != 0x15; i++) {
            cdp_set_track_button_scale(i, TRACK_SCALE_MIN);
            spr_set_depth(obj_get_sprite(i), 0x3FE);
        }
#ifdef SHELL_PSONE
        spr_set_depth(obj_get_sprite(0x79), 0x3FE);    /* (track 21's button) */
#endif
        spr_set_depth(obj_get_sprite(0x15), 0x3FE);
        spr_set_depth(obj_get_sprite(0x16), 0x3FE);
#if defined(SHELL_US20) || defined(SHELL_V1X)
    }
    cdp_play_index = 0;
    cdp_reset_display_state();
    cdp_update_time_display();
#else
        cdp_play_index = 0;
        cdp_reset_display_state();
        cdp_update_time_display();
    }
#endif
}

/* Adjusts the time-display offsets cdp_program_min/FE4 by the difference between track arg0 and
 * its successor; the offsets are updated in place (uopt promotes them to a0/a1). */
void cdp_add_track_to_program_time(arg0)
    unsigned int arg0;
{
    struct {
        unsigned char f0, f1, f2, f3, f4;
    } t;
    int mins;
    int secs;

    if (arg0 == cdp_last_track) {
        cdp_get_track_start_time(&t, 0);
    } else {
        cdp_get_track_start_time(&t, arg0 + 1);
    }
    mins = (t.f3 >> 4) * 10 + (t.f3 & 0xF);
    secs = (t.f4 >> 4) * 10 + (t.f4 & 0xF);
    cdp_get_track_start_time(&t, arg0);
    mins -= (t.f3 >> 4) * 10 + (t.f3 & 0xF);
    secs -= (t.f4 >> 4) * 10 + (t.f4 & 0xF);
    if (secs < 0) {
        secs += 0x3C;
        mins -= 1;
    }
    cdp_program_sec += secs;
    cdp_program_min += mins;
    if (cdp_program_sec >= 0x3C) {
        cdp_program_sec -= 0x3C;
        cdp_program_min += 1;
    }
    if (cdp_play_state != 0x32) {
        return;
    }
    if (cdp_digit_entry_state == 2) {
        return;
    }
    cdp_cur_track = arg0;
    cdp_rel_min = cdp_program_min;
    cdp_rel_sec = cdp_program_sec;
    cdp_update_time_display();
}

void cdp_reset_program_time()
{
    cdp_program_min = 0;
    cdp_program_sec = 0;
    if (cdp_play_state != 0x34) {
        cdp_cur_track = 0;
    }
}

int cdp_get_program_minutes()
{
    return cdp_program_min;
}

int cdp_get_program_seconds()
{
    return cdp_program_sec;
}

#ifdef CDP_REVERB
/*
 * The European CD player's reverb buttons (DOME, HALL, CHURCH, STUDIO, OFF: item ids 0x3D-0x41).
 * Choosing one restarts the volume fade-in (cdp_fade_volume_step), done by cdp_fade_level.
 */
void cdp_handle_reverb_button(pad)
    int pad;
{
    int id;

    cdp_handle_pad_buttons(pad);
    if ((pad & 0xF000F0) && cdp_lid_open == 0 && cdp_disc_unidentified == 0) {
        id = obj_get_selected_id();
        if (id != cdp_reverb_button) {
            cdp_fade_level = 1;
            cdp_fade_limit = 0x7F;
            ptr_debug_stub_4(id + 0x64);
            switch (id) {
            case 0x3D:
                audio_set_reverb_mode(5);
                break;
            case 0x3E:
                audio_set_reverb_mode(4);
                break;
            case 0x3F:
                audio_set_reverb_mode(3);
                break;
            case 0x40:
                audio_set_reverb_mode(1);
                break;
            case 0x41:
                cdp_fade_level = 0;
                audio_set_reverb_mode(0);
                cdp_fade_limit = 0;
                break;
            }
            cdp_reverb_button = id;
        }
    }
}

int cdp_fade_volume_step()
{
    if (cdp_play_state != 0x32 && cdp_play_state != 0x34) {
        cdp_fade_level += 4;
    }
    if (cdp_fade_level > cdp_fade_limit + 0x28) {
        return 0;
    }
    if (cdp_fade_level > 0x28) {
        audio_set_master_volume(cdp_fade_level - 0x28);
    }
    return cdp_fade_level;
}
#endif
