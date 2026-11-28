/*
 * shell: CD player screen and CD-ROM layer (shell 0x80031640).
 *
 * Screen setup (menu_setup_screen builds the sprites of a screen from the Screen/Btn tables),
 * the button handlers of the audio CD player (track keys, number pad, program list, shuffle,
 * repeat, time display), the CD event poller (cdp_poll_events, cdp_start_command starts a command)
 * and the retry wrappers around the libcd primitives (cdc_read_toc.. : up to 10 attempts).
 *
 * Probable original file boundaries: screens/sprites (0x31640-0x32e78), CD-player UI state
 * (0x32e78-0x35990), CD-ROM init/events (0x35990-0x37d28), CD command wrappers (0x38c44-0x39454).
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
    char pad[0x34];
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
#ifdef SHELL_EU
#define TRACK_SCALE_ON  0x2C
#define TRACK_SCALE_MIN 4
#else
#define TRACK_SCALE_ON  0x28
#define TRACK_SCALE_MIN 8
#endif
/* this file's .data (ROM 0x4E970) */
int cdp_cmd_state = 50;
static int cdp_next_cmd = 0;
int cdp_play_state = 0;
static int cdp_queue_len = 0;
int cdp_cmd_busy = 0;
int cdp_report_on = 0;
int cdp_rewind_restart = 0;
int cdp_track_event_flag = 0;
char cdp_controller_version_fmt[] = "System Controller ROM Version %02x/%02x/%02x %02x\n";
int cdp_prev_abs_sec = 0;
int cdp_last_report_track = 1;
char cdp_pause_cancelled_msg[] = "<<cdPause() is Cancelled.>>\n";
char cdp_gettoc_cancelled_msg[] = "CdGetToc() is Cancelled !!\n";
char cdp_setmode_cancelled_msg[] = "CdSetMode() is Cancelled !!\n";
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
extern int cdp_unused_f00;
extern Hook *cdp_event_hooks;
/* this file's .bss (0x80079FA0) */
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
static unsigned char cdp_toc[101][3];
static unsigned char cdp_cmd_queue[32];
static unsigned char cdp_getid_result[8];
/* static: the two byte stores in cdp_init_state share one lui */
static char cdp_getid_status[2];
static int cdp_prog_cache_index;
static volatile int cdp_prog_elapsed_min;     /* volatile: reloaded after every call in cdp_build_time_display */
static volatile int cdp_prog_elapsed_sec;
extern int menu_btn_b_sprites;
extern char D_800DFFB4[];
extern char D_800E37B4[];
extern int menu_btn_a_count;
extern char menu_btn_a_sprites[];
extern char D_800E86E8[];
extern char D_800E8BB8[];
extern int menu_button_first;
extern int menu_button_count;
extern int menu_pending_screen;
extern char menu_btn_c_sprites[];
extern char D_800EA834[];
extern char D_800ED12C;
extern int cdp_track_order[];
extern int D_800ED134;
extern char cdp_test_param[];
extern char D_800ED2C1;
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
extern int func_8005A930();
extern int func_8005A950();
extern char *func_8005A970();
extern int func_8005A980();
extern int func_8005A990();
extern int func_8005A9A0();
extern int func_8005A9B0();
extern int func_8005A9C0();
extern int func_8005A9D0();
extern int func_8005A9E0();
extern int func_8005AA00();
extern int func_8005AA10();
extern int func_8005AA20();
extern int func_8005AA30();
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
extern int func_8005AA40();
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
extern int func_8005A9F0();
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

/* NON_MATCHING: spr stays in a1 until the first call and lives in its home slot (0x4C) afterwards in the ROM, with only src/n/out in
 * registers and hdr in memory; ours register-allocates spr (move t4,a1; frame 0x40 vs 0x48). 5040 declaration permutations: no change. */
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
    hdr = func_8005A970(0x44);
    if (hdr == NULL) {
        func_8005A950(obj_malloc_fail_hdr_fmt, 0x44);
    }
    out = func_8005A970(n);
    if (out == NULL) {
        func_8005A950(obj_malloc_fail_pixels_fmt, n);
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
    func_8005A980(out);
    func_8005A980(hdr);
    return 0;
}

#ifdef SHELL_EU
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
    menu_btn_a_count = menu_build_buttons(scr->btnA, menu_btn_a_sprites, D_800E8BB8);
    menu_btn_b_sprites = menu_build_buttons(scr->btnB, D_800DFFB4, D_800E37B4);
    menu_build_buttons(scr->btnC, menu_btn_c_sprites, D_800EA834);
    spr_set_semi_trans(menu_btn_c_sprites, 1);
    spr_set_semi_trans(D_800EA834, 1);
    ptr_init_cursor_sprites();
}
#else
/* NON_MATCHING: stack layout now matches (t/spr at 0x40/0x64 from the declaration order below: one local above spr,
 * one between spr and t). Remaining: the ROM stores t.i..t.l/t.a after the t.g division branch, ours hoists them
 * above it (joining statements on one line, any of 512 join patterns, did not change it). */
void menu_setup_screen(n)
    int n;
{
    Sprite spr;
    struct {
        short a, b, c, pad;
        int d;
        short e, f, g, h;
        int pad2;
        short i, j, k, l;
    } t;
    Screen *scr;
    Item *it;
    Rect6 *r;
    Sprite *s;
    int i;

    ptr_reset_bounds_full_screen();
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
    scr = &menu_screens[n];
    i = 0;
    if (scr->items->id != 0) {
        it = scr->items;
        do {
            t.d = 0;
            r = &scr->rects[i];
            t.e = r->a;
            t.f = r->b;
            t.g = r->c / 4;
            t.i = spr.c0;
            t.j = spr.c1;
            t.k = spr.c2;
            t.l = spr.c3;
            t.a = spr.f40;
            t.h = r->d;
            t.b = r->e * 4;
            t.c = r->f;
            obj_create_from_image(it, &t.d, &t);
            it = &scr->items[i];
            if (it->type == 0x64) {
                disp_buffer_index = disp_buffer_index == 0;
                spr_set_depth(obj_get_sprite(it->id), 0x3FE);
                disp_buffer_index = disp_buffer_index == 0;
                spr_set_depth(obj_get_sprite(scr->items[i].id), 0x3FE);
                it = &scr->items[i];
            }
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
    menu_btn_a_count = menu_build_buttons(scr->btnA, menu_btn_a_sprites, D_800E8BB8);
    menu_btn_b_sprites = menu_build_buttons(scr->btnB, D_800DFFB4, D_800E37B4);
    menu_build_buttons(scr->btnC, menu_btn_c_sprites, D_800EA834);
    spr_set_semi_trans(menu_btn_c_sprites, 1);
    spr_set_semi_trans(D_800EA834, 1);
    ptr_init_cursor_sprites();
}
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
    int ret;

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
                func_8005A990(sp, buf + b->src * 0x70, 0x70);
            }
            spr_set_position(sp, b->x, b->y);
            spr_set_semi_trans(sp, 0);
            spr_set_shade_tex(sp, 1);
            if (b->mode == 2) {
                spr_set_semi_trans(sp, 1);
            }
            if (b->mode != 0 || b->sw != 0) {
                spr_set_size(sp, b->sw, b->sh);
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
    if (cnt >= 0) {
        ret = cnt;
    } else {
        ret = idx;
    }
    return ret;
}

void menu_enter_card_manager(arg0)
    int arg0;
{
    if (arg0 & 0xF000F0) {
        menu_screens[1].arg = 3;
        menu_pending_screen = 1;
        if (menu_card_lib_ready == 0) {
            func_8005A9A0(1);
            func_8005A9B0();
            func_8005A9C0(0);
            func_8005A9D0();
            func_8005A9E0(1);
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
        ptr_set_bounds_center_panel();
        spr_set_depth(obj_get_sprite(0xA), 0x3FE);
        spr_set_depth(obj_get_sprite(0xB), 0x3FE);
        spr_set_depth(obj_get_sprite(0xC), 0x3FE);
        spr_set_depth(obj_get_sprite(0xD), 0x3FE);
        spr_set_depth(obj_get_sprite(0x6E), 0x3FE);
        spr_set_depth(obj_get_sprite(0x6F), 0x3FE);
#ifndef SHELL_EU
        spr_set_depth(obj_get_sprite(0x11), 0x3FE);
        spr_set_depth(obj_get_sprite(0x12), 0x3FE);
        spr_set_depth(obj_get_sprite(0x13), 0x3FE);
        spr_set_depth(D_800E86E8 + disp_buffer_index * 0x1C00, 0x3FE);
        spr_set_depth(obj_get_sprite(4), 4);
        spr_set_depth(obj_get_sprite(5), 5);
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
#ifdef SHELL_EU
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

#ifdef SHELL_EU
/* (the European transport buttons have no colour change: the pointer marks the highlighted one) */
/* NON_MATCHING: as SCPH-5501's: the ROM keeps the `slti i,208` loop tests, ours become `bne i,s1`
 * against a hoisted 0xD0 (an extra saved register, frame 0x28 vs 0x20) */
void cdp_highlight_transport_button(arg0)
    int arg0;
{
    int i;

    if (arg0 != cdp_highlighted_button || arg0 == 0xCC) {
        for (i = 0xC9; i < 0xD0; i++) {
            if (i != arg0) {
                spr_set_size(obj_get_sprite(i + 0x64), 0x30, 0x18);
            }
        }
        ptr_debug_stub_3(arg0 + 0x64);
        disp_buffer_index = disp_buffer_index == 0;
        for (i = 0xC9; i < 0xD0; i++) {
            if (i != arg0) {
                spr_set_size(obj_get_sprite(i + 0x64), 0x30, 0x18);
            }
        }
        disp_buffer_index = disp_buffer_index == 0;
        cdp_highlighted_button = arg0;
    }
}
#else
/* NON_MATCHING: 10 non-offset diffs (was 18); registers and frame now match. Only the loop test differs: the ROM keeps `slti i,208`
 * in both loops, uopt still strength-reduces it to `bne i,s2` against a hoisted 0xD0 (size +1). A trailing compiled-out
 * `if (i != 0xD0) ;` after the second loop keeps `i` live and makes the saved registers (s0/s1 only) match; the same check
 * after the first loop, `i == 0`, or storing i do nothing. Tried: for/while/do forms, <=, !=, ++i, continue, `if (i == arg0) ;
 * else`, int/char/short/unsigned i, register i, a separate counter per loop, an outer 2-iteration loop, a `break`; the dead
 * `unused[2]` is needed for the frame (0x40). */
void cdp_highlight_transport_button(arg0)
    int arg0;
{
    int i;
    int unused[2];

    if (arg0 != cdp_highlighted_button || arg0 == 0xCC) {
        for (i = 0xC9; i < 0xD0; i++) {
            if (i != arg0) {
                spr_set_color(obj_get_sprite(i), 0xA, 0xA, 0xA);
                spr_set_size(obj_get_sprite(i + 0x64), 0x30, 0x30);
            }
        }
        spr_set_color(obj_get_sprite(arg0), 0xC8, 0xC8, 0xC8);
        spr_set_size(obj_get_sprite(arg0 + 0x64), 0x3C, 0x3C);
        disp_buffer_index = disp_buffer_index == 0;
        for (i = 0xC9; i < 0xD0; i++) {
            if (i != arg0) {
                spr_set_color(obj_get_sprite(i), 0xA, 0xA, 0xA);
                spr_set_size(obj_get_sprite(i + 0x64), 0x30, 0x30);
            }
        }
        spr_set_color(obj_get_sprite(arg0), 0xC8, 0xC8, 0xC8);
        spr_set_size(obj_get_sprite(arg0 + 0x64), 0x3C, 0x3C);
        disp_buffer_index = disp_buffer_index == 0;
        cdp_highlighted_button = arg0;
        if (i != 0xD0) ;
    }
}
#endif

void cdp_handle_transport_button(arg0)
    int arg0;
{
    int v;

    cdp_handle_pad_buttons(arg0);
    if (arg0 & 0xF000F0) {
        if (cdp_lid_open == 0 && cdp_disc_unidentified == 0 && cdp_ui_ready != 0) {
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

void cdp_update_time_display()
{
    struct {
        unsigned char f0, f1, f2, f3, f4, pad[3];
        int f8;
    } t;
    int idx;                    /* (unused in the European shells) */

    if (menu_current_screen == 3) {
        cdp_build_time_display(&t, cdp_time_mode);
        if ((t.f1 >> 4) >= 0xA) {
            t.f1 &= 0xF;
        }
        if ((t.f1 & 0xF) >= 0xA) {
            t.f1 &= 0xF0;
        }
        cdp_set_display_digit(0x29, t.f1 >> 4);
        cdp_set_display_digit(0x2A, t.f1 & 0xF);
        cdp_set_display_digit(0x2B, t.f3 >> 4);
        cdp_set_display_digit(0x2C, t.f3 & 0xF);
        cdp_set_display_digit(0x2D, t.f4 >> 4);
        cdp_set_display_digit(0x2E, t.f4 & 0xF);
#ifdef SHELL_EU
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
#else
        idx = menu_current_screen != 3 ? t.f8 : 2;
        if (t.f2 == 0) {
            spr_set_position(D_800DFFB4 + disp_buffer_index * 0x3800 + idx * 0x70, 0xB8, 0x5E);
            return;
        }
        if (t.f0 != 0) {
            spr_set_position(D_800DFFB4 + disp_buffer_index * 0x3800 + idx * 0x70, 0xB8, 0x5E);
            return;
        }
        spr_set_position(D_800DFFB4 + disp_buffer_index * 0x3800 + idx * 0x70, 0xDA, 0x5E);
#endif
    }
}

void cdp_update_transport_highlight()
{
    int sel;
    int pressed;
    struct { int btn, ptr_y, ptr_x, u1, u2; } v;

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

void cdp_cancel_digit_entry()
{
    if (cdp_digit_entry_state == 2) {
        cdp_digit_entry_state = 1;
        cdp_entry_tens = -1;
    }
}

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
    char buf[0x78];

    cdp_handle_pad_buttons(arg0);
    if ((arg0 & 0xF000F0) && cdp_lid_open == 0 && cdp_disc_unidentified == 0) {
        v = obj_get_selected_id();
        if (v < 0x15) {
            if (cdp_digit_entry_state != 0) {
                if ((cdp_program_on != 0 && cdp_program_count == 0x63) || v >= 0xB) {
                    return;
                }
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
                        cdp_update_time_display();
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
                        if (cdp_play_state != 0x34) {
                            cdp_entered_track = v;
                            cdp_cur_track = v;
                        }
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
            disp_buffer_index = disp_buffer_index == 0;
            spr_set_size(obj_get_sprite(arg0 + 0x64), arg1, arg1);
            disp_buffer_index = disp_buffer_index == 0;
            spr_set_size(obj_get_sprite(arg0 + 0x64), arg1, arg1);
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
                spr_set_depth(obj_get_sprite(0x15), 0x3FE);
            } else {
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
    if ((arg0 & 0xF000F0) && cdp_lid_open == 0 && cdp_disc_unidentified == 0 && cdp_ui_ready != 0) {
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
        if (cdp_time_mode == 4) {
            cdp_time_mode = cdp_saved_time_mode;
        }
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

/* NON_MATCHING: 183/199 insns; the ROM gives i to s0 and the strength-reduced cdp_track_order walker to s1 (ours the reverse) and
 * saves s1 lazily; declaration order of the scalars makes no difference (500 random permutations). size 0x314 vs 0x31c */
/* shuffle the program list between the first and last track: random keys, then selection */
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
    lo = cdp_first_track;
    hi = cdp_last_track;
    n = hi - lo + 1;
    for (i = 0; i < n; i++) {
        rnd[i] = func_8005A930(n);
        n = cdp_last_track - cdp_first_track + 1;
    }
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
            cdp_set_display_digit(0x37, 0x22);
            cdp_repeat_mode = 2;
        } else {
            cdp_set_display_digit(0x34, 0x35);
            cdp_set_display_digit(0x37, 0x22);
        }
        cdp_set_report_mode(1);
        break;
    case 2:
        if (cdp_program_on == 0 && cdp_shuffle_on == 0) {
            cdp_set_report_mode(0);
        }
        cdp_set_display_digit(0x34, 0x36);
        cdp_set_display_digit(0x37, 0x22);
        break;
    case 0:
    default:
        cdp_repeat_mode = 0;
        if (cdp_program_on == 0 && cdp_shuffle_on == 0) {
            cdp_set_report_mode(0);
        }
        cdp_set_display_digit(0x34, 0x32);
        cdp_set_display_digit(0x37, 0x32);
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

void cdp_handle_pad_buttons(arg0)
    int arg0;
{
    if (cdp_lid_open == 0) {
        if (cdp_disc_unidentified == 0) {
            if (cdp_ui_ready != 0) {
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
}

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
        spr_set_depth(obj_get_sprite(0x15), 0x3FE);
        spr_set_depth(obj_get_sprite(0x16), 0x3FE);
        cdp_play_index = 0;
        cdp_reset_display_state();
        cdp_update_time_display();
    }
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

#ifdef SHELL_EU
/*
 * The European CD player's reverb buttons (DOME, HALL, CHURCH, STUDIO, OFF: item ids 0x3D-0x41).
 * Choosing one restarts the volume fade-in (cdp_fade_volume_step), done by cdp_unused_f00.
 */
void cdp_handle_reverb_button(pad)
    int pad;
{
    int id;

    cdp_handle_pad_buttons(pad);
    if ((pad & 0xF000F0) && cdp_lid_open == 0 && cdp_disc_unidentified == 0) {
        id = obj_get_selected_id();
        if (id != cdp_reverb_button) {
            cdp_unused_f00 = 1;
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
                cdp_unused_f00 = 0;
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
        cdp_unused_f00 += 4;
    }
    if (cdp_unused_f00 > cdp_fade_limit + 0x28) {
        return 0;
    }
    if (cdp_unused_f00 > 0x28) {
        audio_set_master_volume(cdp_unused_f00 - 0x28);
    }
    return cdp_unused_f00;
}
#endif

void cdp_get_track_start_time(buf, idx)
    char *buf;
    int idx;
{
    buf[1] = ((idx / 10) << 4) | (idx % 10);
    buf[3] = cdp_toc[idx][0];
    buf[4] = cdp_toc[idx][1];
}

/*
 * Build the BCD time display {mode, track, index, minutes, seconds} into buf for the given
 * display mode (0 track elapsed, 1 track remaining, 2 total elapsed, 3 total remaining, 4 other).
 */
#ifdef SHELL_EU
/* RDATA_PAD 4: (the European shells: 4 zero bytes, again up to a 16-byte boundary) */
#else
/* RDATA_PAD 8: the ROM has 8 zero bytes in .rdata before this function's jump table (it starts
   16-aligned), which no source construct found so far explains (an object boundary?) */
#endif
void cdp_build_time_display(buf, mode)
    unsigned char *buf;
    unsigned int mode;
{
    int track;
    int idx;
    int mins;
    int secs;

    if (cdp_lid_open != 0 || cdp_disc_unidentified != 0) {
        buf[1] = 0;
        buf[2] = 1;
        buf[0] = 0;
        buf[3] = 0;
        buf[4] = 0;
        return;
    }
    switch (mode) {
    case 0:
        if (cdp_play_state == 0x33 || cdp_play_state == 0x3A || cdp_play_state == 0x3B || cdp_play_state == 0x34 ||
            cdp_play_state == 0xA) {
            idx = cdp_track_index;
            track = cdp_cur_track;
            if (cdp_skip_dir != 0) {
                mins = 0;
                secs = 0;
                if (cdp_play_state == 0x34) {
                    cdp_rel_min = 0;
                    cdp_rel_sec = 0;
                }
            } else {
                mins = cdp_rel_min;
                secs = cdp_rel_sec;
            }
            if (idx == 0) {
                secs += 1;
            }
        } else if (cdp_get_program_flag() != 0 && cdp_play_state == 0x32) {
            idx = cdp_track_index;
            track = cdp_cur_track;
            mins = cdp_rel_min;
            secs = cdp_rel_sec;
        } else if (cdp_get_shuffle_flag() != 0 && cdp_play_state == 0x32) {
            cdp_abs_min = 0;
            cdp_abs_sec = 0;
            cdp_cur_track = 0;
            track = 0;
            cdp_track_index = 1;
            idx = 1;
            mins = 0;
            secs = 0;
        } else {
            if (cdp_play_index == 0) {
                track = 0;
            } else {
                track = cdp_track_order[cdp_play_index];
            }
            idx = 1;
            mins = 0;
            secs = 0;
        }
        buf[0] = 0;
        break;
    case 1:
        idx = cdp_track_index;
        track = cdp_cur_track;
        if (cdp_play_state == 0x34) {
            if (cdp_skip_dir != 0) {
                cdp_rel_min = 0;
                mins = 0;
                secs = 0;
                cdp_rel_sec = 0;
            } else if (track == cdp_last_track) {
                mins = cdp_bcd_to_int(cdp_toc[0][0]) - cdp_abs_min;
                secs = cdp_bcd_to_int(cdp_toc[0][1]) - cdp_abs_sec;
            } else {
                mins = cdp_bcd_to_int(cdp_toc[cdp_track_order[cdp_play_index] + 1][0]) - cdp_abs_min;
                secs = cdp_bcd_to_int(cdp_toc[cdp_track_order[cdp_play_index] + 1][1]) - cdp_abs_sec;
            }
        } else if (track == cdp_last_track) {
            mins = cdp_bcd_to_int(cdp_toc[0][0]) - cdp_abs_min;
            secs = cdp_bcd_to_int(cdp_toc[0][1]) - cdp_abs_sec;
        } else {
            if (cdp_play_index == 0 || cdp_play_settle_count != 0) {
                mins = 0;
                secs = 0;
            } else {
                mins = cdp_bcd_to_int(cdp_toc[cdp_track_order[cdp_play_index] + 1][0]) - cdp_abs_min;
                secs = cdp_bcd_to_int(cdp_toc[cdp_track_order[cdp_play_index] + 1][1]) - cdp_abs_sec;
            }
        }
        buf[0] = 1;
        break;
    case 2: {
        int i;
        idx = cdp_track_index;
        track = cdp_cur_track;
        if (cdp_get_program_flag() != 0) {
            secs = 0;
            mins = 0;
            if (cdp_prog_cache_index != cdp_play_index) {
                cdp_prog_cache_index = cdp_play_index;
                cdp_prog_elapsed_sec = 0;
                cdp_prog_elapsed_min = 0;
                for (i = 1; i < cdp_play_index; i++) {
                    if (cdp_last_track == cdp_track_order[i]) {
                        cdp_prog_elapsed_min = cdp_prog_elapsed_min + cdp_bcd_to_int(cdp_toc[0][0])
                                - cdp_bcd_to_int(cdp_toc[cdp_track_order[i]][0]);
                        cdp_prog_elapsed_sec = cdp_prog_elapsed_sec + cdp_bcd_to_int(cdp_toc[0][1])
                                - cdp_bcd_to_int(cdp_toc[cdp_track_order[i]][1]);
                    } else {
                        cdp_prog_elapsed_min = cdp_prog_elapsed_min + cdp_bcd_to_int(cdp_toc[cdp_track_order[i] + 1][0])
                                - cdp_bcd_to_int(cdp_toc[cdp_track_order[i]][0]);
                        cdp_prog_elapsed_sec = cdp_prog_elapsed_sec + cdp_bcd_to_int(cdp_toc[cdp_track_order[i] + 1][1])
                                - cdp_bcd_to_int(cdp_toc[cdp_track_order[i]][1]);
                    }
                }
            }
            if (cdp_skip_dir == 0) {
                mins = cdp_get_program_minutes() - cdp_prog_elapsed_min;
                secs = cdp_get_program_seconds() - cdp_prog_elapsed_sec;
                mins = mins - cdp_abs_min + cdp_bcd_to_int(cdp_toc[cdp_track_order[cdp_play_index]][0]);
                secs = secs - cdp_abs_sec + cdp_bcd_to_int(cdp_toc[cdp_track_order[cdp_play_index]][1]);
            }
        } else if (cdp_play_state == 0x34 && cdp_skip_dir != 0) {
            mins = cdp_bcd_to_int(cdp_toc[0][0])
                    - cdp_bcd_to_int(cdp_toc[cdp_track_order[cdp_play_index]][0]);
            secs = cdp_bcd_to_int(cdp_toc[0][1])
                    - cdp_bcd_to_int(cdp_toc[cdp_track_order[cdp_play_index]][1]);
        } else {
            mins = cdp_bcd_to_int(cdp_toc[0][0]) - cdp_abs_min;
            secs = cdp_bcd_to_int(cdp_toc[0][1]) - cdp_abs_sec;
        }
        buf[0] = 1;
        break;
    }
    case 3: {
        int j;
        if (cdp_get_program_flag() != 0) {
            track = cdp_get_program_count();
            secs = 0;
            mins = 0;
            idx = cdp_track_index;
            for (j = 1; j <= cdp_get_program_count(); j++) {
                if (cdp_last_track == cdp_track_order[j]) {
                    mins = mins + cdp_bcd_to_int(cdp_toc[0][0])
                            - cdp_bcd_to_int(cdp_toc[cdp_track_order[j]][0]);
                    secs = secs + cdp_bcd_to_int(cdp_toc[0][1])
                            - cdp_bcd_to_int(cdp_toc[cdp_track_order[j]][1]);
                } else {
                    mins = mins + cdp_bcd_to_int(cdp_toc[cdp_track_order[j] + 1][0])
                            - cdp_bcd_to_int(cdp_toc[cdp_track_order[j]][0]);
                    secs = secs + cdp_bcd_to_int(cdp_toc[cdp_track_order[j] + 1][1])
                            - cdp_bcd_to_int(cdp_toc[cdp_track_order[j]][1]);
                }
            }
        } else {
            track = cdp_last_track - cdp_first_track + 1;
            idx = cdp_track_index;
            mins = cdp_bcd_to_int(cdp_toc[0][0]);
            secs = cdp_bcd_to_int(cdp_toc[0][1]);
        }
        buf[0] = 0;
        break;
    }
    case 4:
        track = cdp_entered_track;
        idx = cdp_track_index;
        mins = 0;
        secs = 0;
        buf[0] = 0;
        break;
    default:
        buf[0] = 0;
        break;
    }
    if (secs < 0) {
        mins -= (func_8005A9F0(secs) + 0x3C) / 60;
        secs = secs % 60 + 0x3C;
    }
    if (secs >= 0x3C) {
        mins += secs / 60;
        secs = secs % 60;
    }
    if (mins < 0) {
        mins = 0;
    }
    if (mins >= 0x64) {
        mins = mins % 100;
    }
    buf[1] = ((track / 10) << 4) | (track % 10);
    buf[2] = ((idx / 10) << 4) | (idx % 10);
    buf[3] = ((mins / 10) << 4) | (mins % 10);
    buf[4] = ((secs / 10) << 4) | (secs % 10);
}

void cdp_set_no_disc_state()
{
    cdp_lid_open = 1;
    cdp_disc_unidentified = 1;
    cdp_licensed_disc = 0;
    cdp_audio_disc = 0;
    cdp_disc_handled = 0;
    cdp_left_player = 0;
    cdp_unused_f00 = 0;
}

int cdp_check_disc_status(arg0)
    int arg0;
{
    cdp_error_flag = 0;
    cdp_cmd_state = 0;
    cdp_next_cmd = 5;
    if (cdp_wait_state(0x37, 6) == 0) {
        cdp_set_no_disc_state();
        cdp_reset_ui_for_no_disc();
        return 0;
    }
    if (cdp_status_byte & 0x10) {
        cdp_set_no_disc_state();
        cdp_reset_ui_for_no_disc();
        cdp_cmd_state = 0;
        cdp_next_cmd = 5;
        if (cdp_wait_state(0x37, 6) == 0) {
            cdp_set_no_disc_state();
            return 0;
        }
        if (cdp_status_byte & 0x10) {
            cdp_set_no_disc_state();
        } else {
            cdp_lid_open = 0;
        }
    } else {
        cdp_lid_open = 0;
    }
    if (arg0 != 0) {
        if (cdp_lid_open == 0) {
            cdp_cmd_state = 0;
            cdp_next_cmd = 0x16;
            if (cdp_wait_state(0x38, 0x2D0) == 0) {
                cdp_set_no_disc_state();
                return 0;
            }
            if (cdp_error_flag == 0 && !(cdp_getid_result[1] & 0x80)) {
                cdp_licensed_disc = 1;
                cdp_disc_unidentified = 0;
            } else if (cdp_error_flag != 0) {
                cdp_error_flag = 0;
            }
            if (cdp_getid_result[0] & 8) {
                if (cdp_getid_result[1] & 0x40) {
                    cdp_disc_unidentified = 1;
                } else if (cdp_getid_result[1] & 0x80) {
                    cdp_disc_unidentified = 0;
                    cdp_licensed_disc = 0;
                }
                if (cdp_getid_result[1] & 0x10) {
                    cdp_disc_unidentified = 0;
                    cdp_audio_disc = 1;
                }
            }
        }
    }
    return 1;
}

/* (matched only when compiled alone until the file's other functions settled: uopt CSE'd
 * cdp_event_hooks after the ++ in the joined file, where the ROM reloads it) */
void cdp_install_event_handlers()
{
    cdp_event_hooks = (Hook *)func_8005A970(0x20);
    if (cdp_event_hooks != NULL) {
        cdp_event_hooks->a = 0;
        cdp_event_hooks->f1 = cd_irq_return;
        cdp_event_hooks->f2 = cd_irq_handler;
        func_8005AA00(0, cdp_event_hooks);
        cdp_event_hooks++;
        cdp_event_hooks->a = 0;
        cdp_event_hooks->f1 = cd_irq_return2;
        cdp_event_hooks->f2 = cd_dma_irq_handler;
        func_8005AA00(0, cdp_event_hooks);
#if !defined(SHELL_US21) && !defined(SHELL_EU21)
        cdp_event_hooks++;
#endif
        cdp_event_ack = func_8005AA10(0xF0000003, 0x10, 0x2000, 0);
        cdp_event_complete = func_8005AA10(0xF0000003, 0x20, 0x2000, 0);
        cdp_event_report = func_8005AA10(0xF0000003, 0x40, 0x2000, 0);
        cdp_event_data_end = func_8005AA10(0xF0000003, 0x80, 0x2000, 0);
        cdp_event_error = func_8005AA10(0xF0000003, 0x8000, 0x2000, 0);
        cdp_event_0200 = func_8005AA10(0xF0000003, 0x200, 0x2000, 0);
        func_8005AA20(cdp_event_ack);
        func_8005AA20(cdp_event_complete);
        func_8005AA20(cdp_event_report);
        func_8005AA20(cdp_event_data_end);
        func_8005AA20(cdp_event_error);
        func_8005AA20(cdp_event_0200);
        CD_init();
    }
}

void cdp_init_state()
{
    int i;

    cdp_cd_mode = 0x25;
    menu_set_screen_id(0);
    cdp_play_settle_count = 0;
    cdp_resume_restart = 0;
    cdp_cmd_busy = 0;
    cdp_just_entered = 0;
    menu_disc_poll_counter = 0;
    cdp_disc_handled = 0;
    cdp_play_index = 0;
    cdp_first_track = 0;
    cdp_last_track = 0;
    cdp_set_program_count(0);
    cdp_track_event_flag = 0;
    cdp_cmd_state = 0x32;
    cdp_play_state = 0x32;
    for (i = 0; i < 8; i++) {
        cdp_position_buf[i] = 0;
    }
    cdp_queue_len = 0;
    for (i = 0; i < 0x20; i++) {
        cdp_cmd_queue[i] = 0;
    }
    for (i = 0; i < 8; i++) {
        cdp_getid_result[i] = 0;
    }
    cdp_getid_status[1] = 0;
    cdp_getid_status[0] = 0;
    cdp_report_on = 0;
    cdp_abs_min = 0;
    cdp_abs_sec = 0;
    cdp_rel_min = 0;
    cdp_rel_sec = 0;
    cdp_prog_elapsed_sec = 0;
    cdp_prog_elapsed_min = 0;
    cdp_prog_cache_index = 0;
    cdp_unused_f00 = 0;
}

/* check the CD-ROM controller firmware date; returns -1 for a version older than 95/07/06 */
int cdp_check_controller_firmware()
{
    int i;

    *(int *)0xA000DFFC = 0;
    cdp_test_param[0] = 0x20;
    cdp_test_param[1] = 0;
    cdp_test_result[0] = 0;
    cdp_test_result[1] = 4;
    for (i = 0; i < cdp_test_result[1]; i++) {
        cdp_test_result[i + 2] = 0;
    }
    do {
        cdp_cmd_state = 0;
        cdp_next_cmd = 0x19;
        if (cdp_wait_state(0x3D, 0x3C) == 0) {
            continue;
        }
        if (cdp_error_flag != 0) {
            cdp_error_flag = 0;
            continue;
        }
        break;
    } while (1);
    func_8005A950(cdp_controller_version_fmt, cdp_test_result[0], cdp_test_result[2], cdp_test_result[3], cdp_test_result[4]);
    if (cdp_test_result[0] < 0x95) {
        return -1;
    }
    if (cdp_test_result[0] == 0x95) {
        if (cdp_test_result[2] < 7) {
            return -1;
        }
        if (cdp_test_result[2] == 7 && cdp_test_result[3] < 6) {
            return -1;
        }
    }
    *(int *)0xA000DFFC = 1;
    return 0;
}

void cdp_remove_event_handlers()
{
#if defined(SHELL_US21) || defined(SHELL_EU21)
    /* (the hooks pointer was advanced once in cdp_install_event_handlers: it ends on the second) */
    func_8005AA30(0, cdp_event_hooks);
    cdp_event_hooks++;
    func_8005AA30(0, cdp_event_hooks);
#else
    cdp_event_hooks--;
    func_8005AA30(0, cdp_event_hooks);
    cdp_event_hooks--;
    func_8005AA30(0, cdp_event_hooks);
#endif
}

void cdp_set_report_mode(arg0)
    int arg0;
{
    int save;

    if (arg0 == 0) {
        cdp_cd_mode = 0x25;
        cdp_report_on = 0;
    } else if (arg0 == 1) {
        cdp_cd_mode = 0x27;
        cdp_report_on = 1;
        cdp_track_event_flag = 1;
    }
    save = cdp_cmd_state;
    cdp_cmd_state = 0;
    cdp_next_cmd = 0x11;
    if (cdp_wait_state(0x3E, 0xB4) == 0) {
        cdp_stop();
    }
    if (cdp_error_flag != 0) {
        cdp_error_flag = 0;
    }
    cdp_cmd_state = save;
}

/* start the CD command for CD-ROM state `arg0` (retry wrappers below) */
void cdp_start_command(arg0)
    int arg0;
{
    cdp_cmd_state = arg0;
    switch (arg0) {
    case 15:
        cdc_read_toc();
        return;
    case 20:
        cdc_play_bcd_track((unsigned char)cdp_play_track_bcd);
        cdp_play_state = 0x33;
        cdp_cmd_state = 0x33;
        cdp_play_settle_count = 2;
        cdp_seek_pending = 0;
        cdp_cmd_busy = 0;
        return;
    case 18:
        cdc_fast_forward();
        cdp_play_state = 0x3A;
        cdp_cmd_state = 0x3A;
        cdp_cmd_busy = 0;
        return;
    case 19:
        cdc_rewind();
        cdp_play_state = 0x3B;
        cdp_cmd_state = 0x3B;
        cdp_cmd_busy = 0;
        return;
    case 11:
        cdc_stop_cmd();
        cdp_play_state = 0xB;
        return;
    case 10:
        cdc_pause();
        return;
    case 2:
        cdc_set_loc_track(cdp_track_order[cdp_play_index]);
        return;
    case 24:
        cdc_set_loc_msf(cdp_seekp_msf);
        return;
    case 13:
        cdc_send_cmd_13();
        return;
    case 17:
        cdc_set_mode(cdp_cd_mode);
        return;
    case 5:
        cdc_get_status(&cdp_status_byte);
        return;
    case 22:
        cdc_get_media_status(cdp_getid_result, cdp_getid_status);
        return;
    case 23:
        cdc_send_cmd_23();
        return;
    case 9:
        cdc_pause_after_seek();
        cdp_cmd_busy = 0;
        return;
    case 4:
        cdc_send_cmd_with_ptr(cdp_getlocp_buf);
        return;
    case 25:
        cdc_test_command();
        return;
    }
}

/*
 * CD-ROM / event poller, run once per frame: handles the five libcd events (command complete,
 * data ready, end of track, error, ...), updates the position and track state, pops the
 * command queue cdp_cmd_queue and refreshes the display.
 * NON_MATCHING: 5/1219 words. The frame now matches (st/fl are declared in the `func_8005AA40(cdp_event_error)`
 * block, which puts them below the function-scope slots as in the ROM). What is left: the ROM has
 * `li v0,0x3A` in the delay slot of the cdp_reset_ui_for_no_disc() call that ends the `st & 0x10` branch (a
 * dead write before the call; `return 0x3A` with an int return type puts it after the call, in the
 * delay slot of the branch to the epilogue, and a dead `a = 0x3A` is removed by uopt). `a`, `save`
 * and `unused[2]` are dead/spill locals that only fix the frame; `j` is a separate block-scope
 * variable for each queue loop so it gets a temp register instead of s1; cdp_queue_len/cdp_next_cmd are
 * static (promoted in the tail, loop unrolled with the `<`-test) and cdp_cmd_state is extern.
 */
/* NON_MATCHING: 5/1219: one `li $v0,0x3A` in a jal delay slot (probably an as1 difference, docs/toolchain.md) */
void cdp_poll_events()
{
    int found;
    int unused[2];
    int a;
    int save;
    int i;
    int n;

    if (func_8005AA40(cdp_event_complete) == 1) {
        cdp_cmd_busy = 0;
        switch (cdp_cmd_state) {
        case 11:
            cdp_play_state = 0x32;
            cdp_cmd_state = 0x32;
            cdp_update_time_display();
            break;
        case 9:
        case 10:
            cdp_play_state = 0x34;
            cdp_cmd_state = 0x34;
            cdp_skip_dir = 0;
            cdp_update_time_display();
            break;
        case 15:
            cdp_cmd_state = 0x36;
            break;
        case 2:
        case 24:
            cdp_seek_pending = 0;
            cdp_cmd_state = 0x35;
            cdp_skip_dir = 0;
            switch (cdp_requested_state) {
            case 0x32:
                cdp_next_cmd = 0xB;
                break;
            case 0x34:
                cdp_cmd_state = 0x34;
                cdp_play_state = 0x34;
                break;
            case 0x33:
                cdp_next_cmd = 0x14;
                break;
            case 0x3A:
                cdp_next_cmd = 0x12;
                break;
            case 0x3B:
                cdp_next_cmd = 0x13;
                break;
            }
            break;
        case 5:
            cdp_cmd_state = 0x37;
            break;
        case 22:
            cdp_cmd_state = 0x38;
            break;
        case 25:
            cdp_cmd_state = 0x3D;
            break;
        case 4:
        case 13:
        case 17:
        case 23:
            cdp_cmd_state = 0x3E;
            break;
        }
        if (cdp_queue_len != 0) {
            int j;

            cdp_cmd_busy = 1;
            cdp_start_command(cdp_cmd_queue[0]);
            for (j = 0; j < cdp_queue_len; j++) {
                cdp_cmd_queue[j] = cdp_cmd_queue[j + 1];
            }
            cdp_queue_len -= 1;
        }
    }
    if (func_8005AA40(cdp_event_report) == 1) {
        SYS_ExitCriticalSection();
        if (cdp_play_state != 0x34) {
            if (cdp_play_settle_count != 0) {
                cdp_play_settle_count -= 1;
            }
            cdc_get_position(cdp_position_buf);
            cdp_cur_track = cdp_bcd_to_int(cdp_position_buf[1]);
            cdp_track_index = cdp_bcd_to_int(cdp_position_buf[2]);
            if (cdp_position_buf[4] & 0x80) {
                cdp_rel_min = cdp_bcd_to_int(cdp_position_buf[3]);
                cdp_rel_sec = cdp_bcd_to_int(cdp_position_buf[4] & 0x7F);
            } else {
                cdp_abs_min = cdp_bcd_to_int(cdp_position_buf[3]);
                cdp_abs_sec = cdp_bcd_to_int(cdp_position_buf[4] & 0x7F);
            }
            if (cdp_cur_track == 0) {
                cdp_track_index = 0;
                cdp_abs_min = 0;
                cdp_abs_sec = 1;
                cdp_rel_min = 0;
                cdp_cur_track = 1;
                cdp_rel_sec = 1;
            }
            if (cdp_cur_track != cdp_last_report_track && cdp_get_program_flag() == 0 && cdp_get_shuffle_flag() == 0 && cdp_get_repeat_mode() != 1) {
                cdp_play_index = cdp_cur_track;
                if (cdp_get_digit_entry_state() == 0) {
                    for (i = cdp_first_track; i < cdp_cur_track; i++) {
                        cdp_set_track_button_scale(i, TRACK_SCALE_OFF);
                    }
                    for (i = cdp_cur_track; i < cdp_last_track; i++) {
                        cdp_set_track_button_scale(i, TRACK_SCALE_ON);
                    }
                }
            }
            if (cdp_get_time_mode() == 4 && cdp_entered_track % 10 != 0) {
                cdp_set_time_mode(cdp_saved_time_mode);
            }
            cdp_last_report_track = cdp_cur_track;
            cdp_prev_abs_sec = cdp_abs_sec;
        }
    }
    if (func_8005AA40(cdp_event_data_end) == 1) {
        if (cdp_get_repeat_mode() == 1) {
            if (cdp_requested_state == 0x34) {
                cdp_queue_play_current(1);
                cdp_rel_min = 0;
                cdp_rel_sec = 0;
                cdp_update_time_display();
            } else {
                cdp_play_track(cdp_track_order[cdp_play_index]);
            }
        } else if (cdp_get_program_flag() != 0 && cdp_play_index >= cdp_get_program_count()) {
            if (cdp_scan_dir == 2 || cdp_cmd_state == 0x3B) {
                if (cdp_play_state == 0x34) {
                    cdp_queue_play_current(1);
                } else {
                    cdp_play_track(cdp_track_order[cdp_play_index]);
                }
            } else if (cdp_get_repeat_mode() == 2) {
                if (cdp_get_digit_entry_state() == 0) {
                    for (i = 1, n = cdp_get_program_count(); i <= n; i++) {
                        cdp_set_track_button_scale(cdp_track_order[i], TRACK_SCALE_ON);
                    }
                }
                cdp_play_index = 1;
                if (cdp_play_state == 0x34) {
                    cdp_queue_play_current(1);
                } else {
                    cdp_play_track(cdp_track_order[1]);
                }
            } else if (cdp_play_index == cdp_get_program_count()) {
                cdp_stop();
            }
            if (cdp_get_digit_entry_state() == 0) {
                if (cdp_scan_dir == 1) {
                    for (i = 1, n = cdp_get_program_count(); i <= n; i++) {
                        cdp_set_track_button_scale(cdp_track_order[i], TRACK_SCALE_ON);
                    }
                }
            }
        } else if (cdp_play_index >= cdp_last_track && cdp_get_program_flag() == 0) {
            if (cdp_get_repeat_mode() == 2) {
                if (cdp_get_shuffle_flag() != 0) {
                    if (cdp_scan_dir != 2 && cdp_cmd_state != 0x3B) {
                        save = cdp_play_state;
                        cdp_shuffle_tracks(1);
                        cdp_play_index = cdp_first_track;
                        if (save == 0x34) {
                            cdp_queue_play_current(1);
                        } else {
                            cdp_play_track(cdp_track_order[cdp_play_index]);
                        }
                    } else {
                        cdp_play_track(cdp_track_order[cdp_play_index]);
                    }
                } else {
                    cdp_play_index = cdp_first_track;
                    if (cdp_play_state == 0x34) {
                        cdp_queue_play_current(1);
                    } else {
                        cdp_play_track(cdp_track_order[cdp_play_index]);
                        if (cdp_get_digit_entry_state() == 0) {
                            for (i = cdp_first_track; i <= cdp_last_track; i++) {
                                cdp_set_track_button_scale(cdp_track_order[i], TRACK_SCALE_ON);
                            }
                        }
                    }
                }
            } else if (cdp_get_shuffle_flag() != 0 && cdp_scan_dir == 2 && cdp_cmd_state == 0x3B) {
                cdp_queue_play_current(1);
            } else {
                cdp_stop();
            }
            if (cdp_get_digit_entry_state() == 0) {
                if (cdp_scan_dir == 1) {
                    for (i = cdp_first_track; i <= cdp_last_track; i++) {
                        cdp_set_track_button_scale(cdp_track_order[i], TRACK_SCALE_ON);
                    }
                }
            }
        } else {
            if (cdp_get_shuffle_flag() != 0 || cdp_get_program_flag() != 0) {
                if (cdp_scan_dir == 2 || cdp_cmd_state == 0x3B) {
                    if (cdp_requested_state == 0x34) {
                        cdp_queue_play_current(1);
                    } else {
                        cdp_play_track(cdp_track_order[cdp_play_index]);
                    }
                } else {
                    if (cdp_get_digit_entry_state() == 0 && cdp_play_index != cdp_get_program_count()) {
                        for (i = cdp_play_index + 1; i <= cdp_get_program_count(); i++) {
                            found = 0;
                            if (cdp_track_order[i] == cdp_track_order[cdp_play_index]) {
                                found = 1;
                                break;
                            }
                        }
                        if (found == 0) {
                            if (cdp_track_order[cdp_play_index] < 0x15) {
                                cdp_set_track_button_scale(cdp_track_order[cdp_play_index], TRACK_SCALE_OFF);
                            }
                        }
                    }
                    if (cdp_get_shuffle_flag() != 0) {
                        cdp_set_track_button_scale(cdp_track_order[cdp_play_index], TRACK_SCALE_OFF);
                    }
                    cdp_play_index += 1;
                    if (cdp_requested_state == 0x34) {
                        cdp_queue_play_current(1);
                    } else {
                        cdp_play_track(cdp_track_order[cdp_play_index]);
                    }
                }
            } else if (cdp_scan_dir == 1) {
                cdp_play_index += 1;
                cdp_start_fast_forward();
            } else if (cdp_scan_dir == 2 || cdp_cmd_state == 0x3B) {
                if (cdp_play_index == 1) {
                    if (cdp_requested_state == 0x34) {
                        cdp_queue_play_current(1);
                        cdp_rewind_restart = 1;
                    } else {
                        cdp_play_track(0);
                    }
                } else {
                    cdp_play_index -= 1;
                    cdp_start_rewind();
                }
            } else {
                cdp_set_track_button_scale(cdp_track_order[cdp_play_index], TRACK_SCALE_OFF);
                cdp_play_index += 1;
                cdc_play_bcd_track(0);
            }
        }
        cdp_track_event_flag = 1;
    }
    if (func_8005AA40(cdp_event_error) == 1) {
        unsigned char st;
        unsigned char fl;

        cd_get_error(&st, &fl);
        cdp_error_flag = 1;
        if (st & 0x10) {
            cdp_set_no_disc_state();
            cdp_cmd_busy = 0;
            cdp_queue_len = 0;
            if (cdp_cmd_state == 0x16) {
                cdp_cmd_state = 0x38;
            }
            if (cdp_cmd_state == 0xF) {
                cdp_cmd_state = 0x37;
            }
            if (cdp_cmd_state == 0xB) {
                cdp_play_state = 0x32;
            }
            if (cdp_cmd_state == 0x33) {
                cdp_play_state = 0x32;
            }
            cdp_reset_ui_for_no_disc();
            return;
        }
        if (st & 8) {
            if (cdp_cmd_state == 0x16) {
                cdp_cmd_state = 0x38;
                cdp_cmd_busy = 0;
            }
            if (fl & 0x80) {
                cdp_disc_unidentified = 0;
                cdp_licensed_disc = 0;
            }
            if (fl & 0x40) {
                cdp_disc_unidentified = 1;
            }
            if (fl & 0x10) {
                cdp_disc_unidentified = 0;
                cdp_audio_disc = 1;
            }
        }
        if (st & 4) {
            cdp_cmd_busy = 0;
            if (fl & 8) {
                cdp_set_no_disc_state();
                cdp_queue_len = 0;
                if (cdp_cmd_state == 0x16) {
                    cdp_cmd_state = 0x38;
                } else if (cdp_cmd_state == 0xF) {
                    cdp_cmd_state = 0x37;
                } else if (cdp_play_state != 0x32) {
                    cdp_reset_ui_for_no_disc();
                    cdp_cmd_state = 0x32;
                    cdp_play_state = 0x32;
                }
            } else if ((fl & 0x40) || (fl & 0x20) || (fl & 0x10)) {
                cdp_stop();
            }
        }
        if (st & 1) {
            cdp_cmd_busy = 0;
            if (fl & 0x80) {
                if (cdp_cmd_state == 0xA) {
                    cdp_next_cmd = 0xA;
                } else if (cdp_cmd_state == 0xB) {
                    cdp_next_cmd = 0xB;
                } else if (cdp_cmd_state == 0x3A && cdp_play_state == 0x3A) {
                    cdp_next_cmd = 0x12;
                } else if (cdp_cmd_state == 0x3B && cdp_play_state == 0x3B) {
                    cdp_next_cmd = 0x13;
                } else if (cdp_cmd_state == 0x16) {
                    cdp_error_flag = 0;
                    cdp_next_cmd = 0x16;
                }
            } else if (cdp_cmd_state == 0x33) {
                cdp_next_cmd = 0x14;
            }
        }
    }
    if (func_8005AA40(cdp_event_0200) == 1) {
        cdp_cmd_busy = 0;
    }
    if (cdp_cmd_busy == 0 && cdp_queue_len != 0) {
        int j;

        cdp_cmd_busy = 1;
        cdp_start_command(cdp_cmd_queue[0]);
        for (j = 0; j < cdp_queue_len; j++) {
            cdp_cmd_queue[j] = cdp_cmd_queue[j + 1];
        }
        cdp_queue_len -= 1;
    }
    if (cdp_next_cmd != 0) {
        if (cdp_cmd_busy != 0) {
            cdp_cmd_queue[cdp_queue_len] = cdp_next_cmd & 0xFF;
            cdp_queue_len += 1;
        } else {
            cdp_cmd_busy = 1;
            cdp_start_command(cdp_next_cmd);
        }
        cdp_next_cmd = 0;
    }
    cdp_update_transport_highlight();
    cdp_update_ui();
    if ((cdp_play_state == 0x33 || cdp_play_state == 0x34) && cdp_lid_open != 0) {
        cdp_stop();
    }
    if (cdp_get_time_mode() == 4) {
        if (cdp_play_state == 0x32 || cdp_play_state == 0x33) {
            cdp_update_time_display();
        }
    } else if (cdp_play_state != 0x32) {
        cdp_update_time_display();
    }
#ifdef SHELL_EU
    if (cdp_unused_f00 != 0) {
        cdp_unused_f00 = cdp_fade_volume_step();
    }
#endif
}

void cdp_queue_play_current(arg0)
    int arg0;
{
    if (cdp_play_state == 0x34) {
        cdp_resume_restart = 1;
        cdp_abs_min = cdp_bcd_to_int(cdp_toc[cdp_track_order[cdp_play_index]][0]);
        cdp_abs_sec = cdp_bcd_to_int(cdp_toc[cdp_track_order[cdp_play_index]][1]);
        cdp_rel_min = 0;
        cdp_rel_sec = 0;
    }
    cdp_seek_pending = 1;
    cdp_next_cmd = 2;
}

/* read the table of contents; returns 1 when the disc was read, 0 on timeout/error */
int cdp_read_toc()
{
    int unused;
    int i;
    unsigned char first;
    unsigned char last;

    cdp_skip_dir = 0;
    cdp_scan_dir = 0;
    cdp_seek_pending = 0;
    cdp_requested_state = 0;
    cdp_play_track_bcd = 0;
    cdp_play_settle_count = 0;
    cdp_reset_display_state();
    cdp_cmd_state = 0;
    cdp_next_cmd = 0xF;
    if (cdp_wait_state(0x36, 0x258) == 0) {
        return 0;
    }
    if (cdp_error_flag != 0) {
        cdp_error_flag = 0;
        return 0;
    }
    cdp_disc_handled = 1;
    cdp_lid_open = 0;
    cdc_get_track_range(&first, &last);
    cdp_first_track = first;
    cdp_last_track = last;
    for (i = 0; i != 100; i++) {
        if (i < first || last < i) {
            cdp_track_order[i] = 0;
        } else {
            cdp_track_order[i] = i;
        }
    }
    cdp_play_index = 0;
    cdp_cur_track = 0;
    cdp_track_index = 1;
    cdp_rel_min = 0;
    cdp_rel_sec = 0;
    cdp_update_time_display();
    cdp_cd_mode = 0x25;
    cdp_cmd_state = 0;
    cdp_next_cmd = 0x11;
    if (cdp_wait_state(0x3E, 0xB4) == 0) {
        cdp_stop();
    }
    if (cdp_error_flag != 0) {
        cdp_error_flag = 0;
        return 0;
    }
    cdp_cmd_state = 0;
    cdp_next_cmd = 0xB;
    if (cdp_wait_state(0x32, 0xB4) == 0) {
        cdp_stop();
    }
    if (cdp_error_flag != 0) {
        cdp_error_flag = 0;
        return 0;
    }
    cdp_cmd_state = 0x32;
    cdp_play_state = 0x32;
    return 1;
}

void cdp_toggle_pause()
{
    if (cdp_play_state == 0x33) {
        cdp_requested_state = 0x34;
        cdp_next_cmd = 0xA;
        if (cdp_wait_state(0x34, 0x78) == 0) {
            func_8005A950(cdp_pause_cancelled_msg);
            cdp_stop();
        } else {
            if (cdp_error_flag != 0) {
                cdp_error_flag = 0;
            }
            if (cdp_play_index == 0) {
                if (cdp_get_program_flag() != 0) {
                    cdp_play_index = 1;
                } else if (cdp_get_shuffle_flag() != 0) {
                    cdp_play_index = cdp_first_track;
                } else {
                    cdp_play_index = cdp_first_track;
                }
                cdp_cur_track = cdp_track_order[cdp_play_index];
                cdp_set_time_mode(0);
                cdp_queue_play_current(1);
            }
        }
    } else if (cdp_play_state == 0x34 || cdp_cmd_state == 9) {
        if (cdp_resume_restart != 0) {
            cdp_play_track(cdp_track_order[cdp_play_index]);
            cdp_resume_restart = 0;
        } else if (cdp_scan_dir != 0 || cdp_requested_state == 0x34) {
            cdp_play_track(0);
        } else {
            cdp_play_track(cdp_track_order[cdp_play_index]);
        }
    } else if (cdp_play_state == 0x3A || cdp_play_state == 0x3B) {
        cdp_requested_state = 0x34;
        cdp_skip_dir = 0;
        cdp_next_cmd = 0xA;
    } else if (cdp_play_state == 0x32) {
        if (cdp_get_program_flag() != 0 && cdp_get_program_count() == 0) {
            cdp_reset_play_mode(1);
        }
        cdp_requested_state = 0x34;
        cdp_next_cmd = 9;
        if (cdp_wait_state(0x34, 0xB4) == 0) {
            cdp_stop();
            if (cdp_error_flag != 0) {
                cdp_error_flag = 0;
            }
        } else {
            if (cdp_play_index == 0) {
                if (cdp_get_program_flag() != 0) {
                    cdp_play_index = 1;
                } else if (cdp_get_shuffle_flag() != 0) {
                    cdp_play_index = cdp_first_track;
                } else {
                    cdp_play_index = cdp_first_track;
                }
                cdp_cur_track = cdp_track_order[cdp_play_index];
                cdp_set_time_mode(0);
            }
            cdp_queue_play_current(1);
            cdp_poll_events();
            cdp_cur_track = cdp_track_order[cdp_play_index];
            cdp_update_time_display();
        }
    }
}

void cdp_stop()
{
    int unused[2];
    int i;

    cdp_play_index = 0;
    cdp_cur_track = 0;
    cdp_abs_min = 0;
    cdp_abs_sec = 0;
    cdp_rel_min = 0;
    cdp_rel_sec = 0;
    cdp_update_time_display();
    cdp_set_time_mode(0);
    if (cdp_get_program_flag() != 0) {
        cdp_set_time_mode(0);
    } else {
        cdp_set_program_count(0);
    }
    if (cdp_get_program_flag() != 0) {
        if (cdp_get_digit_entry_state() == 0) {
            for (i = 1; i <= cdp_get_program_count(); i++) {
                cdp_set_track_button_scale(cdp_track_order[i], TRACK_SCALE_ON);
            }
        }
        if (cdp_play_state == 0x32) {
            if (cdp_get_digit_entry_state() == 0) {
                for (i = 1; i != 0x15; i++) {
                    if (cdp_last_track < i) {
                        break;
                    }
                    cdp_set_track_button_scale(i, TRACK_SCALE_ON);
                }
            }
            cdp_set_program_count(0);
            cdp_reset_program_time();
        }
    } else if (cdp_get_shuffle_flag() != 0) {
        if (cdp_play_state == 0x32) {
            for (i = cdp_first_track; i < cdp_last_track; i++) {
                if (i >= 0x15) {
                    break;
                }
                cdp_set_track_button_scale(i, TRACK_SCALE_ON);
            }
        }
        cdp_shuffle_tracks(1);
        cdp_play_index = 0;
        cdp_cur_track = 0;
    } else if (cdp_get_digit_entry_state() == 0) {
        for (i = cdp_first_track; i <= cdp_last_track; i++) {
            if (i >= 0x15) {
                break;
            }
            cdp_set_track_button_scale(cdp_track_order[i], TRACK_SCALE_ON);
        }
    }
    cdp_skip_dir = 0;
    cdp_scan_dir = 0;
    cdp_seek_pending = 0;
    cdp_play_settle_count = 0;
    cdp_cancel_digit_entry();
    cdp_requested_state = 0x32;
    cdp_next_cmd = 0xB;
}

void cdp_play_track(arg0)
    unsigned int arg0;
{
    int v;
    int i;

    if (cdp_play_state == 0x34 && cdp_resume_restart != 0) {
        arg0 = cdp_track_order[cdp_play_index];
        cdp_resume_restart = 0;
    }
    if (arg0 != 0) {
        cdp_rel_min = 0;
        cdp_rel_sec = 0;
    }
    cdp_play_track_bcd = arg0;
    if (arg0 == 0) {
        if (cdp_get_program_flag() != 0) {
            if (cdp_play_state == 0x32 || cdp_play_state == 0xB) {
                cdp_play_track_bcd = cdp_track_order[1];
                cdp_play_index = 1;
                if (cdp_get_program_count() == 0) {
                    cdp_reset_play_mode(1);
                    cdp_play_track_bcd = cdp_track_order[1];
                    cdp_play_index = 1;
                }
            } else if (cdp_play_state == 0x34 && cdp_skip_dir != 0) {
                cdp_play_track_bcd = cdp_track_order[cdp_play_index];
            }
        } else if (cdp_get_shuffle_flag() != 0) {
            if (cdp_play_state == 0x32 || cdp_play_state == 0xB) {
                if (cdp_play_index == 0) {
                    cdp_play_index = cdp_first_track;
                }
                cdp_play_track_bcd = cdp_track_order[cdp_play_index];
            } else if (cdp_play_state == 0x34 && cdp_skip_dir != 0) {
                cdp_play_track_bcd = cdp_track_order[cdp_play_index];
            }
        } else if (cdp_play_state == 0x32 || cdp_play_state == 0xB) {
            if (cdp_play_index == 0) {
                cdp_play_index = cdp_first_track;
            }
            cdp_play_track_bcd = cdp_track_order[cdp_play_index];
            if (cdp_get_digit_entry_state() == 0) {
                for (i = cdp_first_track; i < cdp_play_index; i++) {
                    cdp_set_track_button_scale(i, TRACK_SCALE_OFF);
                }
            }
        } else if (cdp_play_state == 0x34 && cdp_skip_dir != 0) {
            cdp_play_track_bcd = cdp_track_order[cdp_play_index];
        }
    } else if (cdp_report_on != 0) {
        cdp_track_event_flag = 1;
    }
    if (cdp_play_state == 0x32) {
        cdp_set_time_mode(0);
    }
    cdp_seek_pending = 0;
    cdp_scan_dir = 0;
    cdp_requested_state = 0x33;
    cdp_skip_dir = 0;
    cdp_play_track_bcd = ((cdp_play_track_bcd / 10) << 4) | (cdp_play_track_bcd % 10);
    cdp_next_cmd = 0x14;
}

/* the condition spans two lines: as1 then keeps the lbu before the lw as in the ROM */
void cdp_prev_track()
{
    int unused[3];
    int i;

    if (cdp_get_program_flag() != 0) {
        if (cdp_play_index > 0) {
            if (cdp_play_state == 0x32 || (cdp_play_state != 0x32 && cdp_rel_sec == 0)) {
                if (cdp_get_repeat_mode() == 2 && cdp_play_index == 1) {
                    cdp_play_index = cdp_get_program_count();
                    if (cdp_get_digit_entry_state() == 0) {
                        for (i = 1; i < cdp_get_program_count(); i++) {
                            cdp_set_track_button_scale(cdp_track_order[i], TRACK_SCALE_MIN);
                        }
                    }
                } else if (cdp_play_index != 1) {
                    cdp_play_index -= 1;
                }
            }
            if (cdp_get_digit_entry_state() == 0) {
                cdp_set_track_button_scale(cdp_track_order[cdp_play_index], TRACK_SCALE_ON);
            }
            cdp_skip_dir = 2;
        }
    } else if (cdp_get_shuffle_flag() != 0) {
        if (cdp_play_state == 0x34) {
            cdp_skip_dir = 2;
            cdp_queue_play_current(1);
        }
    } else if (cdp_first_track <
               cdp_play_index) {
        if (cdp_play_state == 0x32) {
            cdp_play_index -= 1;
        } else if (cdp_rel_sec == 0) {
            cdp_play_index -= 1;
        }
        if (cdp_get_digit_entry_state() == 0) {
            cdp_set_track_button_scale(cdp_track_order[cdp_play_index], TRACK_SCALE_ON);
        }
        cdp_skip_dir = 2;
    } else if (cdp_play_index == cdp_first_track) {
        if (cdp_play_state == 0x32) {
            cdp_play_index = 0;
        } else {
            cdp_skip_dir = 2;
        }
    }
    if (cdp_play_state == 0x32) {
        if (cdp_get_program_flag() == 0 && cdp_get_shuffle_flag() == 0) {
            cdp_set_time_mode(0);
            cdp_update_time_display();
        }
    } else if (cdp_play_state == 0x34) {
        cdp_queue_play_current(1);
    } else if (cdp_play_state == 0x33) {
        cdp_play_track(cdp_track_order[cdp_play_index]);
    }
    cdp_cur_track = cdp_track_order[cdp_play_index];
}

/* CD player: step to the next track (forward), repeating/looping as needed.
 * found is only set inside the duplicate-scan loop (its `found = 0` is hoisted by uopt, so
 * when the loop doesn't run it is read uninitialised, as in the ROM). */
void cdp_next_track()
{
    int i;
    int moved;

    moved = 0;
    if (cdp_get_program_flag() != 0) {
        if (cdp_play_state != 0x32 && cdp_get_program_count() >= cdp_play_index) {
            if (cdp_get_repeat_mode() == 2 && cdp_play_index == cdp_get_program_count()) {
                cdp_play_index = 1;
                if (cdp_get_digit_entry_state() == 0) {
                    for (i = 1; i <= cdp_get_program_count(); i++) {
                        cdp_set_track_button_scale(cdp_track_order[i], TRACK_SCALE_ON);
                    }
                }
            } else if (cdp_play_index != cdp_get_program_count()) {
                cdp_play_index += 1;
                moved = 1;
            }
            if (cdp_get_digit_entry_state() == 0 && cdp_play_index != cdp_get_program_count() + 1) {
                int found;

                i = cdp_play_index;
                for (; i <= cdp_get_program_count(); i++) {
                    found = 0;
                    if (cdp_track_order[i] == cdp_track_order[cdp_play_index - 1]) {
                        found = 1;
                        break;
                    }
                }
                if (found == 0) {
                    if (cdp_track_order[cdp_play_index - 1] < 0x15) {
                        cdp_set_track_button_scale(cdp_track_order[cdp_play_index - 1], TRACK_SCALE_OFF);
                    }
                }
            }
            cdp_skip_dir = 1;
            if (cdp_play_state == 0x33) {
                if (cdp_cur_track == cdp_track_order[cdp_play_index] && moved == 0) {
                    cdp_skip_dir = 0;
                } else {
                    cdp_play_track(cdp_track_order[cdp_play_index]);
                }
            } else if (cdp_play_state == 0x34) {
                cdp_queue_play_current(1);
                cdp_rel_sec = 0;
            }
        }
    } else {
        if (cdp_get_shuffle_flag() != 0) {
            if (cdp_play_state != 0x32 && cdp_play_index < cdp_last_track) {
                cdp_set_track_button_scale(cdp_track_order[cdp_play_index], TRACK_SCALE_OFF);
                cdp_play_index += 1;
                cdp_skip_dir = 1;
                if (cdp_play_state == 0x33) {
                    cdp_play_track(cdp_track_order[cdp_play_index]);
                } else if (cdp_play_state == 0x34) {
                    cdp_queue_play_current(1);
                }
            }
        } else if (cdp_play_index < cdp_last_track) {
            if (cdp_get_digit_entry_state() == 0 && cdp_play_index != 0) {
                cdp_set_track_button_scale(cdp_track_order[cdp_play_index], TRACK_SCALE_OFF);
            }
            cdp_play_index += 1;
            cdp_skip_dir = 1;
            if (cdp_play_state == 0x33) {
                cdp_play_track(cdp_track_order[cdp_play_index]);
            } else if (cdp_play_state == 0x34) {
                cdp_queue_play_current(1);
                cdp_update_time_display();
            } else if (cdp_play_state == 0x32) {
                cdp_set_time_mode(0);
                cdp_update_time_display();
            }
        }
    }
    cdp_cur_track = cdp_track_order[cdp_play_index];
}

void cdp_start_fast_forward()
{
    if (cdp_play_state != 0x34 && cdp_play_state == 0x33) {
        cdp_scan_dir = 1;
        cdp_next_cmd = 0x12;
    }
}

void cdp_start_rewind()
{
    if (cdp_play_state != 0x34 && cdp_play_state == 0x33) {
        cdp_requested_state = 0x33;
        cdp_scan_dir = 2;
        cdp_next_cmd = 0x13;
    }
}

void cdc_read_toc()
{
    int i;

    i = 0x19;
    SYS_ExitCriticalSection();
    while (--i > 0 && CdGetToc(cdp_toc) == 0) {
    }
    if (i == 0) {
        func_8005A950(cdp_gettoc_cancelled_msg);
    }
}

void cdc_set_loc_track(arg0)
    int arg0;
{
    int i;

    i = 0xa;
    SYS_ExitCriticalSection();
    while (--i > 0 && cd_cmd_seekp(cdp_toc[arg0]) == 0) {
    }
}

void cdc_set_loc_msf(arg0)
    char *arg0;
{
    int i;

    i = 0xa;
    SYS_ExitCriticalSection();
    while (--i > 0 && cd_cmd_seekp(arg0) == 0) {
    }
}

void cdc_send_cmd_with_ptr(arg0)
    char *arg0;
{
    int i;

    i = 0xa;
    SYS_ExitCriticalSection();
    while (--i > 0 && cd_cmd_getlocp(arg0) == 0) {
    }
}

void cdc_pause_after_seek()
{
    int i;

    i = 0xa;
    SYS_ExitCriticalSection();
    while (--i > 0 && cd_cmd_standby() == 0) {
    }
}

void cdc_pause()
{
    int i;

    i = 0xa;
    SYS_ExitCriticalSection();
    while (--i > 0 && cd_cmd_pause() == 0) {
    }
}

void cdc_unused_cmd()
{
    int i;

    i = 0xa;
    SYS_ExitCriticalSection();
    while (--i > 0 && cd_cmd_resume_read() == 0) {
    }
}

void cdc_stop_cmd()
{
    int i;

    i = 0xa;
    SYS_ExitCriticalSection();
    while (--i > 0 && cd_cmd_stop() == 0) {
    }
}

void cdc_play_bcd_track(arg0)
    unsigned char arg0;
{
    int i;

    i = 0xa;
    SYS_ExitCriticalSection();
    while (--i > 0 && cd_cmd_play(arg0) == 0) {
    }
}

void cdc_fast_forward()
{
    int i;

    i = 0xa;
    SYS_ExitCriticalSection();
    while (--i > 0 && cd_cmd_forward() == 0) {
    }
}

void cdc_rewind()
{
    int i;

    i = 0xa;
    SYS_ExitCriticalSection();
    while (--i > 0 && cd_cmd_backward() == 0) {
    }
}

void cdc_set_mode(arg0)
    int arg0;
{
    int i;

    i = 0xa;
    SYS_ExitCriticalSection();
    while (--i > 0 && cd_cmd_setmode(arg0) == 0) {
    }
    if (i == 0) {
        func_8005A950(cdp_setmode_cancelled_msg);
    }
}

void cdc_get_status(arg0)
    char *arg0;
{
    int i;

    i = 0xa;
    SYS_ExitCriticalSection();
    while (--i > 0 && cd_cmd_getstat(arg0) == 0) {
    }
}

void cdc_send_cmd_13()
{
    int i;

    i = 0xa;
    SYS_ExitCriticalSection();
    while (--i > 0 && cd_cmd_demute() == 0) {
    }
}

void cdc_get_track_range(arg0, arg1)
    char *arg0;
    char *arg1;
{
    int i;

    i = 0xa;
    SYS_ExitCriticalSection();
    while (--i > 0 && cd_get_track_range(arg0, arg1) == 0) {
    }
}

void cdc_get_media_status(arg0, arg1)
    char *arg0;
    char *arg1;
{
    int i;

    i = 0x14;
    SYS_ExitCriticalSection();
    do {
        i--;
    } while (i > 0 && cd_cmd_getid(arg0, arg1) == 0);
}

void cdc_get_position(arg0)
    char *arg0;
{
    int i;

    i = 0xa;
    SYS_ExitCriticalSection();
    while (--i > 0 && cd_get_play_report(arg0) == 0) {
    }
}

void cdc_send_cmd_23()
{
    int i;

    i = 0xa;
    SYS_ExitCriticalSection();
    while (--i > 0 && cd_cmd_getparam() == 0) {
    }
}

void cdc_test_command()
{
    int i;

    i = 0xa;
    SYS_ExitCriticalSection();
    while (--i > 0 && cd_cmd_test(cdp_test_param, cdp_test_result) == 0) {
    }
}

int cdp_bcd_to_int(arg0)
    unsigned char arg0;
{
    int hi;

    hi = cdp_bcd_low_digit(arg0 >> 4);
    return hi * 10 + cdp_bcd_low_digit(arg0);
}

int cdp_bcd_low_digit(arg0)
    unsigned char arg0;
{
    return arg0 & 0xF;
}

void cdp_noop()
{
}

/* run the poller until the CD state reaches `want` or an error flag is set; 0 on timeout */
int cdp_wait_state(want, limit)
    int want;
    int limit;
{
    int i;

    cdp_error_flag = 0;
    for (i = 0; i < limit; i++) {
        cdp_poll_events();
        VSync(0);
        if (cdp_cmd_state == want || cdp_error_flag != 0) {
            break;
        }
    }
    if (i >= limit) {
        cdp_cmd_busy = 0;
        cdp_error_flag = 0;
        return 0;
    }
    return 1;
}
