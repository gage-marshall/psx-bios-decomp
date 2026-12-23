/*
 * shell (v1.0J): the menu screens and the audio CD player's UI, the v1.0 shell's own revision of
 * cdplayer.c (see src/shell/cdplayer.c for the later shells'). Screen setup (menu_setup_screen
 * builds a screen's sprites from the Screen/Btn tables) and the CD player's button handlers
 * (track keys, number pad, program list, shuffle, repeat, time display).
 *
 * v1.0 differences: the file starts with the menu background's motion step (menu_bg_step,
 * unused); the screen changes also switch the menu background (menu_work.bg_mode/bg_phase,
 * menu_cube_shown) and SetGraphDebug; the handlers write status-line messages
 * (cdp_show_message, empty here; the texts are menudata.c's) and the program step
 * (cdp_show_program_step); Items are 0x34 bytes; obj_init_from_packed_image only expands 2-bit
 * images; a scan started from pause pauses again; several empty functions (left-overs) and
 * an own byte copy (menu_copy_bytes) at the end.
 */
#include "common.h"

typedef struct {                /* libgte */
    short m[3][3];
    long t[3];
} MATRIX;

typedef struct {
    long vx, vy, vz, pad;
} VECTOR;

typedef struct {
    short vx, vy, vz, pad;
} SVECTOR;

typedef struct {
    unsigned char r, g, b, cd;
} CVECTOR;

typedef struct {                /* a cube: main.c sets up its corners and face normals */
    SVECTOR verts[8];
    SVECTOR normals[6];
    SVECTOR f70[14];
    CVECTOR colors[6];          /* its faces' colours */
    char fF8[0xC];
} CUBE;

typedef struct {                /* a background animation (anim.c) */
    int active, loop, count, step, timer;
} ANIM;

typedef struct {
    int w[0x1C];
} SPRITE70;

typedef struct {
    int count;
    SPRITE70 spr[2][0x80];
} SPRLIST;

/* the menu's work area: the lit background grid's state, then the B buttons' sprites */
typedef struct {
    MATRIX unused0;             /* 0x000 */
    MATRIX rot;                 /* 0x020: the grid's rotation and translation */
    MATRIX world;               /* 0x040 */
    MATRIX light;               /* 0x060: the light directions */
    MATRIX color;               /* 0x080: the light colours */
    long wave_x[15][15];        /* 0x0A0: per grid point, the wave's amplitude */
    long wave_y[15][15];        /* 0x424 */
    VECTOR scale;               /* 0x7A8 */
    long ofs_x, ofs_y;          /* 0x7B8 */
    SVECTOR pos;                /* 0x7C0 */
    SVECTOR f7C8;               /* 0x7C8 */
    SVECTOR f7D0;               /* 0x7D0 */
    int cube_angle_x;           /* 0x7D8 */
    int cube_angle_y;           /* 0x7DC */
    CUBE cube;                  /* 0x7E0 */
    SVECTOR angle;              /* 0x8E4: the grid's rotation angles */
    VECTOR trans;               /* 0x8EC: and its position */
    int f8FC;                   /* 0x8FC */
    int lit;                    /* 0x900: 1: depth-cue the cell colours */
    int fog_far;                /* 0x904 */
    int f908;                   /* 0x908 */
    int f90C;                   /* 0x90C */
    int f910;                   /* 0x910 */
    int f914;                   /* 0x914 */
    int f918;                   /* 0x918 */
    int f91C;                   /* 0x91C */
    int bg_mode;                /* 0x920 */
    int f924;                   /* 0x924 */
    int f928;                   /* 0x928 */
    int bg_phase;               /* 0x92C */
    int f930;                   /* 0x930 */
    int f934;                   /* 0x934 */
    int f938;                   /* 0x938 */
    CVECTOR grid_color[15][15]; /* 0x93C */
    ANIM anim;                  /* 0xCC0 */
    SPRLIST btn_b;              /* 0xCD4 */
    char f7CD8[0x3814];         /* 0x7CD8: menu_btn_a_count .. menu_button_count (other files' names) */
    int frame_count;            /* 0xB4EC: menu_frame_count; see menu_bg_step */
} MENUWORK;

extern MENUWORK menu_work;
extern int menu_cube_shown;
extern void SetGraphDebug(), jingle_set_flag(), cdp_handle_pad_buttons();
extern void cdp_show_message(), cdp_clear_flags();
void cdp_track_button_pad();
extern void cdp_show_program_step();
/* the CD player's status messages (menudata.c) */
extern char cdp_msg_blank_top[], cdp_msg_blank_bottom[], cdp_msg_track_entry_top[], cdp_msg_track_entry_bottom[];
extern char cdp_msg_shuffle_top[], cdp_msg_shuffle_bottom[], cdp_msg_stop_track_time_top[], cdp_msg_stop_track_time_bottom[], cdp_msg_stop_disc_time_top[], cdp_msg_stop_disc_time_bottom[];
extern char cdp_msg_track_remaining_top[], cdp_msg_track_remaining_bottom[], cdp_msg_shuffle_elapsed_top[], cdp_msg_shuffle_elapsed_bottom[], cdp_msg_disc_remaining_top[], cdp_msg_disc_remaining_bottom[];
extern char cdp_msg_track_elapsed_top[], cdp_msg_track_elapsed_bottom[], cdp_msg_show_mode_alt_top[], cdp_msg_show_mode_alt_bottom[];
extern char menu_shell_open_fmt[];
extern char cdp_msg_prog_track_label[], cdp_msg_prog_count_label[], cdp_msg_prog_top_newline[], cdp_msg_step_track_label[], cdp_msg_step_index_label[], cdp_msg_prog_bottom_newline[];
extern char *strcat(), *A_strcpy();
extern char cdp_msg_normal_order_top[], cdp_msg_normal_order_bottom[];
extern char cdp_msg_cd_changed_top[], cdp_msg_cd_changed_bottom[], cdp_msg_show_mode_top[], cdp_msg_show_mode_bottom[];
extern char cdp_msg_repeat_all_alt_top[], cdp_msg_repeat_all_alt_bottom[], cdp_msg_repeat_one_top[], cdp_msg_repeat_one_bottom[], cdp_msg_repeat_all_top[], cdp_msg_repeat_all_bottom[];
extern char cdp_msg_repeat_off_top[], cdp_msg_repeat_off_bottom[], cdp_msg_program_edit_top[], cdp_msg_program_edit_bottom[];
extern long rsin();
extern void RotMatrix(), TransMatrix();

/* (unused) one step of the background grid's motion: -1 once it has settled */
/*
 * (the frame count is read as a member of menu_work, not as the separate menu_frame_count the
 * other files use: only then does as1 see its load and the store to trans.vy as possibly
 * overlapping and keep the ROM's order)
 */
int menu_bg_step()
{
    menu_work.trans.vy = (rsin(menu_work.frame_count) * -500 >> 12) + 0xF0;
    if (menu_work.frame_count <= 0x400 && menu_work.trans.vy >= 0) {
        return -1;
    }
    if (menu_work.frame_count >= 0) {
        menu_work.angle.vx += 0x20;
        menu_work.angle.vy += 0x20;
        menu_work.angle.vz += 0x20;
        menu_work.frame_count -= 0x18;
    }
    RotMatrix(&menu_work.angle, &menu_work.rot);
    TransMatrix(&menu_work.rot, &menu_work.trans);
    return 0;
}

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

typedef struct Item {            /* (v1.0: 0x34 bytes) */
    int type;
    int id;
    char pad[0x2C];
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
extern Screen menu_screens[];
extern char obj_malloc_fail_hdr_fmt[];
extern char obj_malloc_fail_pixels_fmt[];
extern char menu_button_obj_header[];
extern int menu_card_lib_ready;
/* the track number buttons' sizes: an available track's, a played or missing one's (_MIN: the
   European shells shrink these further) */
#define TRACK_SCALE_OFF 8
#define TRACK_SCALE_ON  0x28
#define TRACK_SCALE_MIN 8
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
/* this file's .bss (0x8007CD70; cdctrl.c's follows at 0x8007CDD0) */
static int cdp_unused_70;               /* (cleared, never read) */
static int cdp_time_mode;
static int cdp_repeat_mode;
static int cdp_last_button;
static int cdp_shuffle_on;
static int cdp_digit_entry_state;
static int cdp_program_on;
static int cdp_program_count;
static int cdp_unused_90;               /* unreferenced */
static int cdp_highlighted_button;
static int cdp_entry_tens;
static int cdp_entry_ones;
static int cdp_unused_a0;               /* unreferenced */
static int cdp_prev_shuffle_on;
static int cdp_prev_program_on;
static int cdp_prev_repeat_mode;
static int cdp_program_min;
static int cdp_program_sec;
static int menu_selected_id;            /* the object selected when the screen was set up */
static int cdp_unused_bc, cdp_unused_c0, cdp_unused_c4, cdp_unused_c8, cdp_unused_cc;
extern int menu_btn_a_count;
extern char menu_btn_a_sprites[];
extern char menu_btn_a_save[], menu_btn_b_save[], menu_btn_c_save[];   /* (menu_build_buttons' copies) */
extern int menu_button_first;
extern int menu_button_count;
extern int menu_pending_screen;
extern char menu_btn_c_sprites[];
extern int cdp_track_order[];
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
extern int PadRead();
extern void menu_copy_bytes();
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
extern volatile unsigned char cdp_getlocp_buf[];   /* (written by the CD interrupt side) */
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

/* v1.0: only the 2-bit expansion (no 8x8 shortcut, no run-length mode), no return value */
void obj_init_from_packed_image(dst, spr, mode)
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
    menu_copy_bytes(spr, hdr, 0x44);
    menu_copy_bytes(out, hdr + 0x40, n);
    spr_init_from_tim(dst, hdr, mode);
    free(out);
    free(hdr);
}

/* v1.0 (Items of 0x34 bytes): no pointer to the screen's entry (the compiler makes $s2 of
   menu_screens[n] itself, and the stack frame has no slot for one) */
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
    Item *it;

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
    i = 0;
    if (menu_screens[n].items->id != 0) {
        it = menu_screens[n].items;
        do {
            t.d = 0;
            r = &menu_screens[n].rects[i];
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
            it = &menu_screens[n].items[i];
            if (it->type == 0x64) {
                disp_buffer_index = disp_buffer_index == 0;
                spr_set_depth(obj_get_sprite(it->id), 0x3FE);
                disp_buffer_index = disp_buffer_index == 0;
                spr_set_depth(obj_get_sprite(menu_screens[n].items[i].id), 0x3FE);
                it = &menu_screens[n].items[i];
            }
            i++;
            it++;
        } while (it->id != 0);
    }
    if (n == 1) {
        mc_init_screen(0);
        mc_init_screen(1);
    }
    obj_select(menu_screens[n].arg);
    menu_selected_id = obj_get_selected_id();
    menu_current_screen = n;
    if (menu_current_screen == 3 || menu_current_screen == 2) {
        cdp_ui_ready = 0;
    }
    menu_btn_a_count = menu_build_buttons(menu_screens[n].btnA, menu_btn_a_sprites, menu_btn_a_save);
    menu_work.btn_b.count = menu_build_buttons(menu_screens[n].btnB, menu_work.btn_b.spr, menu_btn_b_save);
    menu_build_buttons(menu_screens[n].btnC, menu_btn_c_sprites, menu_btn_c_save);
    spr_set_semi_trans(menu_btn_c_sprites, 1);
    spr_set_semi_trans(menu_btn_c_save, 1);
}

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
                A_memcpy(sp, buf + b->src * 0x70, 0x70);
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
            menu_copy_bytes(sp, dst, 0x70);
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

/* (empty) */
void menu_stub_a()
{
}

void menu_enter_card_manager(arg0)
    int arg0;
{
    if (arg0 & 0xF000F0) {
        SetGraphDebug(1);
        menu_screens[1].arg = 3;
        menu_pending_screen = 1;
        menu_cube_shown = 0;
        menu_work.bg_phase = 0;
        menu_work.bg_mode = 0;
        jingle_set_flag(1);
        if (menu_card_lib_ready == 0) {
            B_InitCARD2(1);
            B_StartCARD2();
            _bu_init();
            _card_auto(1);
            menu_card_lib_ready = 1;
        }
    }
}

void menu_enter_cd_player(arg0)
    int arg0;
{
    cdp_handle_pad_buttons(arg0);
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
        SetGraphDebug(1);
        menu_screens[3].arg = 0xCB;
        menu_pending_screen = 3;
        menu_cube_shown = 0;
        menu_work.bg_phase = 0;
        menu_work.bg_mode = 3;
    }
}

/* (empty) */
void menu_stub_b()
{
}

void menu_return_to_main(arg0)
    int arg0;
{
    if (arg0 & 0xF000F0) {
        SetGraphDebug(0);
        menu_screens[0].arg = 2;
        menu_pending_screen = 0;
        menu_cube_shown = 0;
        menu_work.bg_phase = 0;
        menu_work.bg_mode = 0;
        jingle_set_flag(0);
        mc_stub_b();
    }
    cdp_handle_pad_buttons(arg0);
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
        spr_set_depth(obj_get_sprite(0xA), 0x3FE);
        spr_set_depth(obj_get_sprite(0xB), 0x3FE);
        spr_set_depth(obj_get_sprite(0xC), 0x3FE);
        spr_set_depth(obj_get_sprite(0xD), 0x3FE);
        spr_set_depth(obj_get_sprite(0x6E), 0x3FE);
        spr_set_depth(obj_get_sprite(0x6F), 0x3FE);
        spr_set_depth(obj_get_sprite(0x10), 0x3FE);
        spr_set_depth(menu_btn_a_sprites + 53 * 0x70 + disp_buffer_index * 0x1C00, 0x3FE);
        spr_set_depth(obj_get_sprite(4), 4);
        spr_set_depth(obj_get_sprite(5), 5);
        obj_pop_selection();
        v = obj_get_selected_id();
        switch (v) {
        case 0xA:
            switch (mc_last_button) {
            case 4:
                mc_on_copy_button();
                break;
            case 5:
                mc_on_copy_all_button();
                break;
            case 6:
                mc_on_delete_button();
                break;
            }
        case 0xB:
            mc_selected_entry = 0;
            break;
        }
        obj_select(mc_last_button);
        while (obj_pop_selection() != -1) {
        }
        mc_select_entry(0);
    }
}

void cdp_reset_display_state()
{
    cdp_unused_70 = 0;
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

void cdp_handle_transport_button(arg0)
    int arg0;
{
    int v;

    cdp_handle_pad_buttons(arg0);
    if (arg0 & 0xF000F0) {
        if (cdp_lid_open == 0 && cdp_disc_unidentified == 0) {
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
                cdp_clear_flags();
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

/* the track button held (menu.c): the pad as for the other buttons */
void cdp_hold_track_button(pad)
    int pad;
{
    cdp_track_button_pad(pad);
}

void cdp_track_button_pad(pad)
    int pad;
{
    cdp_handle_pad_buttons(pad);
}

/* (empty) */
void cdp_stub_c()
{
}

/* (empty) */
void cdp_stub_d()
{
}

void cdp_set_display_digit(arg0, arg1)
    int arg0;
    int arg1;
{
    Sprite *a;
    Sprite *b;
    Sprite *src;

    if (arg0 == 0x27) {
        return;
    }
    disp_buffer_index = disp_buffer_index == 0;
    a = (Sprite *)obj_get_sprite_by_slot(obj_find_slot_by_id(arg0));
    disp_buffer_index = disp_buffer_index == 0;
    b = (Sprite *)obj_get_sprite_by_slot(obj_find_slot_by_id(arg0));
    if (cdp_program_on == 0 && ((cdp_play_state == 0x32 && cdp_time_mode != 3) || cdp_play_settle_count != 0)
        && arg0 >= 0x2B && arg0 < 0x2F) {
        spr_set_depth(a, 0x3FE);
        spr_set_depth(b, 0x3FE);
        return;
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
    if (menu_current_screen == 2) {
        spr_set_depth(src, 0x3FE);
    }
}

/* (empty) */
void cdp_stub_e()
{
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
        cdp_set_display_digit(0x29, t.f1 >> 4);
        cdp_set_display_digit(0x2A, t.f1 & 0xF);
        cdp_set_display_digit(0x2B, t.f3 >> 4);
        cdp_set_display_digit(0x2C, t.f3 & 0xF);
        cdp_set_display_digit(0x2D, t.f4 >> 4);
        cdp_set_display_digit(0x2E, t.f4 & 0xF);
        idx = menu_current_screen != 3 ? t.f8 : 2;
        if (t.f2 == 0) {
            spr_set_position((char *)menu_work.btn_b.spr + disp_buffer_index * 0x3800 + idx * 0x70, 0xB8, 0x5E);
            return;
        }
        if (t.f0 != 0) {
            spr_set_position((char *)menu_work.btn_b.spr + disp_buffer_index * 0x3800 + idx * 0x70, 0xB8, 0x5E);
            return;
        }
        spr_set_position((char *)menu_work.btn_b.spr + disp_buffer_index * 0x3800 + idx * 0x70, 0xDA, 0x5E);
    }
}

void cdp_update_transport_highlight()
{
    int sel;
    int pressed;
    int btn;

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
            if (pressed != 0) {
                /* (v1.0: a scan from pause pauses again and shows where it stopped) */
                if (cdp_requested_state == 0x34) {
                    cdp_toggle_pause();
                    if (cdp_play_state == 0x34) {
                        cdp_getlocp_buf[0] = 0xFF;
                        do {
                            cdc_send_cmd_with_ptr(cdp_getlocp_buf);
                        } while (cdp_getlocp_buf[0] == 0xFF);
                        cdp_cur_track = cdp_bcd_to_int(cdp_getlocp_buf[0]);
                        cdp_track_index = cdp_bcd_to_int(cdp_getlocp_buf[1]);
                        cdp_rel_min = cdp_bcd_to_int(cdp_getlocp_buf[2]);
                        cdp_rel_sec = cdp_bcd_to_int(cdp_getlocp_buf[3]);
                        cdp_abs_min = cdp_bcd_to_int(cdp_getlocp_buf[5]);
                        cdp_abs_sec = cdp_bcd_to_int(cdp_getlocp_buf[6]);
                        if (cdp_cur_track == 0) {
                            cdp_cur_track = 1;
                            cdp_track_index = 0;
                            cdp_abs_min = 0;
                            cdp_abs_sec = 1;
                            cdp_rel_min = 0;
                            cdp_rel_sec = 1;
                        }
                        cdp_update_time_display();
                    }
                } else if (cdp_requested_state == 0x33) {
                    cdp_play_state = 0x33;
                    cdp_play_track(0);
                }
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


/*
 * Debug messages that were compiled out of the release build. Nothing of them is in the ROM but
 * their traces: cdp_handle_number_key's unused 0x78-byte `buf`, and conditionals whose bodies are
 * empty. The compiler deletes an empty conditional's test, but its basic block still counts in
 * uopt's cost of a callee-saved register: cdp_handle_number_key matches only with at least four
 * more (empty) blocks than its live code has, and then keeps `v` in $v1, saved to its home around
 * every call, where it would otherwise use $s1.
 *
 * WHICH conditionals carried messages is NOT recoverable (any four or more dead blocks anywhere
 * in the function give the ROM's code): the four `else` branches below that hold nothing but
 * CDP_DEBUG_PRINT stand in for unknown compiled-out code, on the error paths where a message is
 * likeliest. (The empty `>= 0x15` branch in the program loop is real: the later shells keep the same shape.)
 */
#define CDP_DEBUG_PRINT(args)

void cdp_handle_number_key(arg0)
    int arg0;
{
    int i;
    int v;
    char buf[0x78];             /* (unused: the debug messages' buffer) */

    cdp_handle_pad_buttons(arg0);
    if (arg0 & 0xF000F0) {
        v = obj_get_selected_id();
        if (v < 0x15) {
            if (cdp_digit_entry_state != 0) {
                if (v >= 0xA) {
                    v = 0;
                }
                if (cdp_entry_tens != -1) {
                    cdp_entry_ones = v;
                    v = cdp_entry_tens * 10 + v;
                    if (v <= cdp_last_track) {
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
                            } else {
                                CDP_DEBUG_PRINT((buf));
                            }
                            cdp_track_order[++cdp_program_count] = v;
                            if (cdp_play_state == 0x32) {
                                cdp_add_track_to_program_time(v);
                            }
                            cdp_show_program_step(cdp_program_count);
                        } else {
                            CDP_DEBUG_PRINT((buf));
                        }
                    }
                } else if (cdp_digit_entry_state != 0 && cdp_entry_tens == -1 && cdp_program_count < 0x63) {
                    cdp_track_order[++cdp_program_count] = v;
                    if (cdp_play_state == 0x32) {
                        cdp_add_track_to_program_time(v);
                    }
                    cdp_entered_track = v;
                    cdp_cur_track = v;
                    cdp_digit_entry_state = 1;
                    cdp_time_mode = cdp_saved_time_mode;
                    cdp_update_time_display();
                    cdp_show_program_step(cdp_program_count);
                } else {
                    CDP_DEBUG_PRINT((buf));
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
                if (cdp_program_on != 0) {
                    cdp_show_program_step(cdp_play_index);
                } else {
                    cdp_show_message(cdp_msg_blank_top, cdp_msg_blank_bottom, 0, 0x28);
                }
                for (i = 1; i != 0x15; i++) {
                    if (cdp_last_track >= i) {
                        cdp_set_track_button_scale(i, TRACK_SCALE_MIN);
                        spr_set_depth(obj_get_sprite(i), 3);
                    }
                }
                if (cdp_program_on != 0) {
                    for (i = cdp_play_index; i < cdp_program_count + 1; i++) {
                        if (cdp_track_order[i] >= 0x15) {
                            CDP_DEBUG_PRINT((buf));
                        } else {
                            cdp_set_track_button_scale(cdp_track_order[i], TRACK_SCALE_ON);
                        }
                    }
                } else {
                    for (i = cdp_play_index; i < cdp_last_track; i++) {
                        if (i < 0x15) {
                            cdp_set_track_button_scale(cdp_track_order[i], TRACK_SCALE_ON);
                        } else {
                            CDP_DEBUG_PRINT((buf));
                        }
                    }
                }
                spr_set_depth(obj_get_sprite(0xA), 3);
                spr_set_depth(obj_get_sprite(0x16), 0x3FE);
            } else {
                cdp_digit_entry_state = 1;
                cdp_entry_tens = -1;
                cdp_entry_ones = 0;
                cdp_set_display_digit(0x27, 0x32);
                cdp_show_message(cdp_msg_track_entry_top, cdp_msg_track_entry_bottom, 0, 0x28);
                for (i = 1; i != 0xB; i++) {
                    cdp_set_track_button_scale(i, TRACK_SCALE_ON);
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
        } else {
            cdp_set_display_digit(0x33, 0x1F);
        }
        if (cdp_repeat_mode != cdp_prev_repeat_mode) {
            switch (cdp_repeat_mode) {
            case 1:
                cdp_set_display_digit(0x34, 0x35);
                break;
            case 2:
                cdp_set_display_digit(0x34, 0x36);
                break;
            case 0:
                cdp_set_display_digit(0x34, 0x32);
                break;
            }
        }
        cdp_prev_shuffle_on = cdp_shuffle_on;
        cdp_prev_program_on = cdp_program_on;
        cdp_prev_repeat_mode = cdp_repeat_mode;
        if (cdp_idle_frames++ == 0xB4 && cdp_play_state == 0x32) {
            cdp_cycle_time_display();
        }
        if (cdp_ui_ready == 0) {
            if (cdp_last_track < 0x15) {
                spr_set_depth(obj_get_sprite(0x15), 0x3FE);
            } else {
                spr_set_depth(obj_get_sprite(0x15), 3);
            }
            if (cdp_just_entered != 0) {
                cdp_show_message(cdp_msg_cd_changed_top, cdp_msg_cd_changed_bottom, 0, 0x28);
                cdp_just_entered = 0;
            } else {
                cdp_show_message(cdp_msg_show_mode_top, cdp_msg_show_mode_bottom, 0, 0x28);
            }
            cdp_highlight_transport_button(0xCC);
            cdp_update_transport_highlight();
            cdp_ui_ready = 1;
            cdp_set_report_mode(2);
            if (cdp_lid_open == 0 && cdp_disc_unidentified == 0) {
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

/* (empty) */
void cdp_stub_a()
{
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
    if (arg0 & 0xF000F0) {
        v = obj_get_selected_id();
        cdp_set_display_digit(0x27, v);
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
        default:
            cdp_show_message(cdp_msg_show_mode_alt_top, cdp_msg_show_mode_alt_bottom, 0, 0x28);
            break;
        }
    }
}

void cdp_clear_play_mode_if_set()
{
    if (cdp_shuffle_on != 0 || cdp_program_on != 0) {
        cdp_reset_play_mode(0);
    }
}

void cdp_reset_play_mode(arg0)
    int arg0;
{
    int i;

    if (arg0 != 0) {
        cdp_set_display_digit(0x27, 0x32);
    }
    cdp_set_display_digit(0x33, 0x1F);
    cdp_shuffle_on = 0;
    cdp_program_on = 0;
    cdp_program_count = 0;
    cdp_reset_program_time();
    cdp_digit_entry_state = 0;
    cdp_time_mode = cdp_saved_time_mode;
    cdp_set_report_mode(0);
    cdp_show_message(cdp_msg_normal_order_top, cdp_msg_normal_order_bottom, 0, 0x28);
    cdp_play_index = cdp_track_order[cdp_play_index];
    for (i = cdp_first_track; i <= cdp_last_track; i++) {
        cdp_track_order[i] = i;
        if (i < 0x15) {
            cdp_set_track_button_scale(i, TRACK_SCALE_ON);
            spr_set_depth(obj_get_sprite(i), 3);
        }
        spr_set_depth(obj_get_sprite(0x16), 0x3FE);
    }
    if (cdp_play_state == 0x33) {
        for (i = 1; i < cdp_play_index; i++) {
            if (i >= 0x15) {
                break;
            }
            cdp_set_track_button_scale(cdp_track_order[i], TRACK_SCALE_OFF);
        }
    } else {
        cdp_play_index = 0;
    }
    cdp_update_time_display();
}

void cdp_enable_shuffle()
{
    cdp_show_message(cdp_msg_shuffle_top, cdp_msg_shuffle_bottom, 0, 0x28);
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
    cdp_shuffle_tracks();
}

/* shuffle the program list between the first and last track: random keys, then selection */
void cdp_shuffle_tracks()
{
    int i;
    int j;
    int best;
    int rnd[100];
    int out[100];
    int unused[2];

    for (i = cdp_first_track; i <= cdp_last_track; i++) {
        cdp_track_order[i] = i;
        if (i < 0x15) {
            cdp_set_track_button_scale(i, TRACK_SCALE_ON);
            spr_set_depth(obj_get_sprite(i), 3);
        }
    }
    spr_set_depth(obj_get_sprite(0x16), 0x3FE);
    for (i = 0; (unsigned int)i < (unsigned int)(cdp_last_track - cdp_first_track + 1); i++) {
        rnd[i] = A_2F();
    }
    for (j = cdp_first_track; j <= cdp_last_track; j++) {
        for (i = 1, best = 0; (unsigned int)i < (unsigned int)(cdp_last_track - cdp_first_track + 1); i++) {
            if (rnd[i] - rnd[best] > 0) {
                best = i;
            }
        }
        out[j] = cdp_track_order[best + cdp_first_track];
        rnd[best] = 0;
    }
    if (cdp_play_state == 0x33 && cdp_repeat_mode != 2) {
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
}

void cdp_cycle_time_display()
{
    if (cdp_play_state == 0x32) {
        if (cdp_time_mode == 3) {
            cdp_show_message(cdp_msg_stop_track_time_top, cdp_msg_stop_track_time_bottom, 0, 0x28);
            cdp_cur_track = 0;
            cdp_time_mode = 0;
            cdp_update_time_display();
        } else {
            cdp_show_message(cdp_msg_stop_disc_time_top, cdp_msg_stop_disc_time_bottom, 0, 0x28);
            cdp_time_mode = 3;
            cdp_update_time_display();
        }
    } else {
        switch (++cdp_time_mode) {
        case 1:
            cdp_show_message(cdp_msg_track_remaining_top, cdp_msg_track_remaining_bottom, 0, 0x28);
            break;
        case 2:
            if (cdp_shuffle_on != 0) {
                cdp_show_message(cdp_msg_shuffle_elapsed_top, cdp_msg_shuffle_elapsed_bottom, 0, 0x28);
                cdp_time_mode = 0;
            } else {
                cdp_show_message(cdp_msg_disc_remaining_top, cdp_msg_disc_remaining_bottom, 0, 0x28);
            }
            break;
        case 0:
        default:
            cdp_show_message(cdp_msg_track_elapsed_top, cdp_msg_track_elapsed_bottom, 0, 0x28);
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
    cdp_show_message(cdp_msg_program_edit_top, cdp_msg_program_edit_bottom, 0, 0x28);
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
        if (cdp_play_state == 0x33) {
            if (cdp_digit_entry_state == 0) {
                for (i = cdp_first_track; i <= cdp_last_track; i++) {
                    if (i >= 0x15) {
                        break;
                    }
                    cdp_set_track_button_scale(i, TRACK_SCALE_OFF);
                }
                cdp_set_track_button_scale(sel, TRACK_SCALE_ON);
            }
            cdp_track_order[++cdp_program_count] = sel;
            cdp_show_program_step(cdp_program_count);
        }
    }
    cdp_update_time_display();
}

/* (v1.0) the program step on the status line: "track nn, step nn" and the step played */
void cdp_show_program_step(step)
    int step;
{
    char num[4];
    char top[32];
    char bottom[32];

    num[3] = 0;
    num[0] = ' ';
    num[1] = cdp_track_order[cdp_program_count] / 10 + '0';
    num[2] = cdp_track_order[cdp_program_count] % 10 + '0';
    A_strcpy(top, cdp_msg_prog_track_label);
    strcat(top, num);
    num[0] = ' ';
    num[1] = cdp_program_count / 10 + '0';
    num[2] = cdp_program_count % 10 + '0';
    strcat(top, cdp_msg_prog_count_label);
    strcat(top, num);
    strcat(top, cdp_msg_prog_top_newline);
    num[3] = 0;
    num[0] = ' ';
    num[1] = cdp_track_order[step] / 10 + '0';
    num[2] = cdp_track_order[step] % 10 + '0';
    A_strcpy(bottom, cdp_msg_step_track_label);
    strcat(bottom, num);
    num[0] = ' ';
    num[1] = step / 10 + '0';
    num[2] = step % 10 + '0';
    strcat(bottom, cdp_msg_step_index_label);
    strcat(bottom, num);
    strcat(bottom, cdp_msg_prog_bottom_newline);
    cdp_show_message(top, bottom, 0, 0x28);
}

void cdp_cycle_repeat_mode()
{
    switch (++cdp_repeat_mode) {
    case 1:
        if (cdp_shuffle_on != 0 || cdp_program_on != 0) {
            cdp_show_message(cdp_msg_repeat_all_alt_top, cdp_msg_repeat_all_alt_bottom, 0, 0x28);
            cdp_set_display_digit(0x34, 0x36);
            cdp_repeat_mode = 2;
        } else {
            cdp_show_message(cdp_msg_repeat_one_top, cdp_msg_repeat_one_bottom, 0, 0x28);
            cdp_set_display_digit(0x34, 0x35);
        }
        cdp_set_report_mode(1);
        break;
    case 2:
        cdp_show_message(cdp_msg_repeat_all_top, cdp_msg_repeat_all_bottom, 0, 0x28);
        if (cdp_program_on == 0 && cdp_shuffle_on == 0) {
            cdp_set_report_mode(0);
        }
        cdp_set_display_digit(0x34, 0x36);
        break;
    case 0:
    default:
        cdp_show_message(cdp_msg_repeat_off_top, cdp_msg_repeat_off_bottom, 0, 0x28);
        cdp_repeat_mode = 0;
        if (cdp_program_on == 0 && cdp_shuffle_on == 0) {
            cdp_set_report_mode(0);
        }
        cdp_set_display_digit(0x34, 0x32);
        break;
    }
}

void cdp_exit_to_main_menu(arg0)
    int arg0;
{
    cdp_handle_pad_buttons(arg0);
    if (arg0 & 0xF000F0) {
        SetGraphDebug(1);
        menu_screens[0].arg = 3;
        menu_pending_screen = 0;
        menu_cube_shown = 1;
        menu_work.bg_phase = 0;
        menu_work.bg_mode = 0;
        cdp_stop();
        cdp_poll_events();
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

/* (empty) */
void cdp_stub_b()
{
}

extern int cdp_recheck_disc();

void cdp_handle_pad_buttons(arg0)
    int arg0;
{
    if (cdp_lid_open == 0) {
        if (cdp_disc_unidentified == 0) {
            /* (v1.x: a stopped player looks at the disc again first) */
            if ((menu_current_screen == 2 || menu_current_screen == 3) && *(volatile int *)&cdp_play_state == 0x32 &&
                cdp_recheck_disc() < 0) {
                cdp_recheck_disc();
            }
            if (arg0 & 0x08000800) {
                if (*(volatile int *)&cdp_play_state == 0x33) {
                    cdp_toggle_pause();
                } else if (*(volatile int *)&cdp_play_state != 0x33) {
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
int cdp_recheck_disc()
{
    int r;

    if (cdp_lid_open != 0) {
        r = cdp_check_disc_status(1);
        printf(menu_shell_open_fmt, cdp_lid_open, cdp_disc_unidentified, cdp_licensed_disc, cdp_audio_disc);
        if (r < 0)
            return r;
        if (cdp_licensed_disc != 0 || cdp_audio_disc != 0) {
            if (cdp_lid_open != 0 || cdp_disc_unidentified != 0)
                return -1;
            if (cdp_read_toc() != 0) {
                cdp_ui_ready = 0;
                cdp_just_entered = 1;
                cdp_lid_open = 0;
                cdp_update_ui();
            }
        }
        return r;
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
    }
    cdp_play_index = 0;
    cdp_reset_display_state();
    cdp_update_time_display();
}

/* (v1.0, unused) back to the main menu */
void cdp_goto_main_menu(arg0)
    int arg0;
{
    SetGraphDebug(0);
    menu_screens[0].arg = arg0;
    menu_pending_screen = 0;
    menu_cube_shown = 1;
    menu_work.bg_phase = 1;
    menu_work.bg_mode = 0;
    cdp_reset_display_state();
}

/* (v1.0, unused) to the CD player */
void cdp_goto_cd_player(arg0)
    int arg0;
{
    SetGraphDebug(1);
    menu_screens[3].arg = arg0;
    menu_pending_screen = 3;
    menu_cube_shown = 0;
    menu_work.bg_mode = 3;
    cdp_reset_display_state();
}

/* the status line's two rows (empty in v1.0) */
void cdp_show_message(top, bottom, x, y)
    char *top, *bottom;
    int x, y;
{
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
    cdp_cur_track = 0;
}

void menu_copy_bytes(src, dst, n)
    char *src, *dst;
    int n;
{
    while (n--) {
        *dst++ = *src++;
    }
}
