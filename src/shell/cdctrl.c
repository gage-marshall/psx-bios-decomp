/*
 * shell: the CD player's CD-ROM layer (shell 0x80034DA0 in SCPH-5501): track times and the time
 * display, disc status, the CD event poller (cdp_poll_events, cdp_start_command starts a command)
 * and the retry wrappers around the libcd primitives (cdc_read_toc.. : up to 10 attempts). Its own
 * object after cdplayer.c: it owns the CD player's .data and the second part of its .bss.
 *
 * Probable original file boundaries: CD-ROM init/events (0x35990-0x37d28), CD command wrappers
 * (0x38c44-0x39454).
 */
#include "common.h"

/* the track number buttons' sizes: an available track's, a played or missing one's (_MIN: the
   European and PS one shells shrink these further) */
#define TRACK_SCALE_OFF 8
#if defined(SHELL_EU) || defined(SHELL_PSONE)
#define TRACK_SCALE_ON  0x2C
#define TRACK_SCALE_MIN 4
#else
#define TRACK_SCALE_ON  0x28
#define TRACK_SCALE_MIN 8
#endif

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
    char pad2[0x1A];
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
extern Screen menu_screens[];
extern char obj_malloc_fail_hdr_fmt[];
extern char obj_malloc_fail_pixels_fmt[];
extern char menu_button_obj_header[];
extern int menu_card_lib_ready;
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
#ifdef SHELL_V1X
/* (v1.x: five unreferenced words and the card manager's button names live here, not in memcard.c) */
int cdp_unused_v1a = 0, cdp_unused_v1b = 0, cdp_unused_v1c = 0, cdp_unused_v1d = 0, cdp_unused_v1e = 0;
char *mc_button_labels[4] = { "EXIT", "COPY", "COPY ALL", "DELETE" };    /* (not read) */
#endif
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
#ifndef SHELL_V4X
extern int cdp_event_ack;
#endif
extern int cdp_event_complete;
#ifndef SHELL_V4X
extern int cdp_event_report;
#endif
extern int cdp_event_data_end;
extern int cdp_event_error;
#ifndef SHELL_V4X
extern int cdp_event_0200;
#endif
extern unsigned char cdp_position_buf[];
extern int cdp_cd_mode;
extern int cdp_track_index;
extern int cdp_error_flag;
extern unsigned char cdp_status_byte;
extern int cdp_play_track_bcd;
extern int cdp_resume_restart;
extern int cdp_fade_level;
#ifndef SHELL_V4X
extern Hook *cdp_event_hooks;
#endif
#if defined(SHELL_EU) || defined(SHELL_PSONE)
extern int cdp_fade_volume_step();
#endif
#ifdef SHELL_V4X
/* this file's .bss (0x8008BF70): v4.0J keeps the events and the command buffers here */
static int cdp_event_ack;
static int cdp_event_report;
static int cdp_event_0200;
static unsigned char cdp_toc[100][3];
static char cdp_seekp_msf[4];
static char cdp_test_param[16];
static unsigned char cdp_test_result[16];
static char cdp_getlocp_buf[8];
#else
/* this file's .bss (0x80079FF0) */
static unsigned char cdp_toc[101][3];
#endif
static unsigned char cdp_cmd_queue[32];
static unsigned char cdp_getid_result[8];
/* static: the two byte stores in cdp_init_state share one lui */
static char cdp_getid_status[2];
static int cdp_prog_cache_index;
static volatile int cdp_prog_elapsed_min;     /* volatile: reloaded after every call in cdp_build_time_display */
static volatile int cdp_prog_elapsed_sec;
extern int menu_btn_b_sprites;
extern char menu_btn_b_sprite_buf0[];
extern char menu_btn_b_sprite_buf1[];
extern int menu_btn_a_count;
extern char menu_btn_a_sprites[];
extern char menu_btn_a_sprite53[];
extern char menu_btn_a_sprites1[];
extern int menu_button_first;
extern int menu_button_count;
extern int menu_pending_screen;
extern char menu_btn_c_sprites[];
extern char menu_btn_c_sprites1[];
extern int cdp_track_order[];
#ifndef SHELL_V4X
extern char cdp_test_param[];
extern unsigned char cdp_test_result[];
#endif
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
#ifndef SHELL_V4X
extern char cdp_seekp_msf[];
extern char cdp_getlocp_buf[];
#endif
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
        mins -= (abs(secs) + 0x3C) / 60;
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
#if !defined(SHELL_US20) && !defined(SHELL_V1X)
    cdp_fade_level = 0;
#endif
}

#ifdef SHELL_V1X
#define CDP_STAT_WAIT 600       /* frames to wait for the drive status (v1.x: 10 s) */
#else
#define CDP_STAT_WAIT 6
#endif
int cdp_check_disc_status(arg0)
    int arg0;
{
    cdp_error_flag = 0;
    cdp_cmd_state = 0;
    cdp_next_cmd = 5;
    if (cdp_wait_state(0x37, CDP_STAT_WAIT) == 0) {
        cdp_set_no_disc_state();
        cdp_reset_ui_for_no_disc();
        return 0;
    }
    if (cdp_status_byte & 0x10) {
        cdp_set_no_disc_state();
        cdp_reset_ui_for_no_disc();
        cdp_cmd_state = 0;
        cdp_next_cmd = 5;
        if (cdp_wait_state(0x37, CDP_STAT_WAIT) == 0) {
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
#ifdef SHELL_V4X
/* (no heap: the caller passes the two hooks) */
void cdp_install_event_handlers(hooks)
    Hook *hooks;
{
    hooks->a = 0;
    hooks->f1 = cd_irq_return;
    hooks->f2 = cd_irq_handler;
    C_SysEnqIntRP(0, hooks);
    hooks++;
    hooks->a = 0;
    hooks->f1 = cd_irq_return2;
    hooks->f2 = cd_dma_irq_handler;
    C_SysEnqIntRP(0, hooks);
    cdp_event_ack = B_OpenEvent(0xF0000003, 0x10, 0x2000, 0);
    cdp_event_complete = B_OpenEvent(0xF0000003, 0x20, 0x2000, 0);
    cdp_event_report = B_OpenEvent(0xF0000003, 0x40, 0x2000, 0);
    cdp_event_data_end = B_OpenEvent(0xF0000003, 0x80, 0x2000, 0);
    cdp_event_error = B_OpenEvent(0xF0000003, 0x8000, 0x2000, 0);
    cdp_event_0200 = B_OpenEvent(0xF0000003, 0x200, 0x2000, 0);
    B_EnableEvent(cdp_event_ack);
    B_EnableEvent(cdp_event_complete);
    B_EnableEvent(cdp_event_report);
    B_EnableEvent(cdp_event_data_end);
    B_EnableEvent(cdp_event_error);
    B_EnableEvent(cdp_event_0200);
    CD_init();
}
#else
void cdp_install_event_handlers()
{
    cdp_event_hooks = (Hook *)malloc(0x20);
    if (cdp_event_hooks != NULL) {
        cdp_event_hooks->a = 0;
        cdp_event_hooks->f1 = cd_irq_return;
        cdp_event_hooks->f2 = cd_irq_handler;
        C_SysEnqIntRP(0, cdp_event_hooks);
        cdp_event_hooks++;
        cdp_event_hooks->a = 0;
        cdp_event_hooks->f1 = cd_irq_return2;
        cdp_event_hooks->f2 = cd_dma_irq_handler;
        C_SysEnqIntRP(0, cdp_event_hooks);
#ifdef SHELL_VCD22
        cdp_event_hooks--;              /* (back on the first, as cdp_run_vcd_helper wants it) */
#elif !defined(SHELL_CDHOOKS_ONCE)
        cdp_event_hooks++;
#endif
        cdp_event_ack = B_OpenEvent(0xF0000003, 0x10, 0x2000, 0);
        cdp_event_complete = B_OpenEvent(0xF0000003, 0x20, 0x2000, 0);
        cdp_event_report = B_OpenEvent(0xF0000003, 0x40, 0x2000, 0);
        cdp_event_data_end = B_OpenEvent(0xF0000003, 0x80, 0x2000, 0);
        cdp_event_error = B_OpenEvent(0xF0000003, 0x8000, 0x2000, 0);
        cdp_event_0200 = B_OpenEvent(0xF0000003, 0x200, 0x2000, 0);
        B_EnableEvent(cdp_event_ack);
        B_EnableEvent(cdp_event_complete);
        B_EnableEvent(cdp_event_report);
        B_EnableEvent(cdp_event_data_end);
        B_EnableEvent(cdp_event_error);
        B_EnableEvent(cdp_event_0200);
        CD_init();
    }
}
#endif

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
#ifndef SHELL_V1X
    cdp_fade_level = 0;
#endif
}

/* check the CD-ROM controller firmware date; returns -1 for a version older than 95/07/06 */
int cdp_check_controller_firmware()
{
    int i;

#if !defined(SHELL_V20) && !defined(SHELL_V1X)
    *(int *)0xA000DFFC = 0;
#endif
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
    printf(cdp_controller_version_fmt, cdp_test_result[0], cdp_test_result[2], cdp_test_result[3], cdp_test_result[4]);
#if defined(SHELL_V20) || defined(SHELL_V1X)
    return 0;                           /* (v2.0 and older: any controller version will do) */
#else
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
#endif
}

#ifdef SHELL_V4X
void cdp_remove_event_handlers(hooks)
    Hook *hooks;
{
    C_SysDeqIntRP(0, hooks + 1);
    C_SysDeqIntRP(0, hooks);
}
#else
void cdp_remove_event_handlers()
{
#if defined(SHELL_CDHOOKS_ONCE) || defined(SHELL_VCD22)
    /* (the hooks pointer was advanced once in cdp_install_event_handlers: it ends on the second) */
    C_SysDeqIntRP(0, cdp_event_hooks);
    cdp_event_hooks++;
    C_SysDeqIntRP(0, cdp_event_hooks);
#else
    cdp_event_hooks--;
    C_SysDeqIntRP(0, cdp_event_hooks);
    cdp_event_hooks--;
    C_SysDeqIntRP(0, cdp_event_hooks);
#endif
}
#endif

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

/* scanning backwards: v1.x looks at the scan direction only, later shells also at a rewind
 * command in progress */
#ifdef SHELL_V1X
#define CDP_SCANNING_BACK()     (cdp_scan_dir == 2)
#define CDP_SCANNING_BACK_ALL() (cdp_scan_dir == 2)
#else
#define CDP_SCANNING_BACK()     (cdp_scan_dir == 2 || cdp_cmd_state == 0x3B)
#define CDP_SCANNING_BACK_ALL() (cdp_scan_dir == 2 && cdp_cmd_state == 0x3B)
#endif

/*
 * CD-ROM / event poller, run once per frame: handles the five libcd events (command complete,
 * data ready, end of track, error, ...), updates the position and track state, pops the
 * command queue cdp_cmd_queue and refreshes the display.
 * NON_MATCHING: 5/1219 words. The frame now matches (st/fl are declared in the `B_TestEvent(cdp_event_error)`
 * block, which puts them below the function-scope slots as in the ROM). What is left: the ROM has
 * `li v0,0x3A` in the delay slot of the cdp_reset_ui_for_no_disc() call that ends the `st & 0x10` branch (a
 * dead write before the call; `return 0x3A` with an int return type puts it after the call, in the
 * delay slot of the branch to the epilogue, and a dead `a = 0x3A` is removed by uopt). `a`, `save`
 * and `unused[2]` are dead/spill locals that only fix the frame; `j` is a separate block-scope
 * variable for each queue loop so it gets a temp register instead of s1; cdp_queue_len/cdp_next_cmd are
 * static (promoted in the tail, loop unrolled with the `<`-test) and cdp_cmd_state is extern.
 */
/* NON_MATCHING: SCPH-5501 differs at the unused `li $v0,0x3A` in the no-disc call's delay
 * slot and at the four accesses to the found spill (ROM sp+0x54, draft sp+0x74). v1.1J has
 * only the four spill offsets (ROM sp+0x4C, draft sp+0x68). Local types, declaration orders,
 * block scope and dead reassignments left the v1.1J spill unresolved. The PS one
 * shells also poll the volume fade after updating the time display. */
void cdp_poll_events()
{
#ifdef SHELL_V1X
    int i;
#endif
    int found;
    int unused[2];
    int a;
    int save;
#ifndef SHELL_V1X
    int i;
#endif
    int n;

    if (B_TestEvent(cdp_event_complete) == 1) {
        cdp_cmd_busy = 0;
        switch (cdp_cmd_state) {
        case 11:
            cdp_play_state = 0x32;
            cdp_cmd_state = 0x32;
#ifndef SHELL_V1X
            cdp_update_time_display();
#endif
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
    if (B_TestEvent(cdp_event_report) == 1) {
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
#ifdef SHELL_V1X
                    /* (v1.x: only the button just left or re-entered) */
                    if (cdp_last_report_track < cdp_cur_track) {
                        cdp_set_track_button_scale(cdp_last_report_track, TRACK_SCALE_OFF);
                    } else if (cdp_cur_track < cdp_last_report_track) {
                        cdp_set_track_button_scale(cdp_cur_track, TRACK_SCALE_ON);
                    }
#else
                    for (i = cdp_first_track; i < cdp_cur_track; i++) {
                        cdp_set_track_button_scale(i, TRACK_SCALE_OFF);
                    }
                    for (i = cdp_cur_track; i < cdp_last_track; i++) {
                        cdp_set_track_button_scale(i, TRACK_SCALE_ON);
                    }
#endif
                }
            }
            if (cdp_get_time_mode() == 4 && cdp_entered_track % 10 != 0) {
                cdp_set_time_mode(cdp_saved_time_mode);
            }
#ifdef SHELL_V1X
            cdp_prev_abs_sec = cdp_abs_sec;
            cdp_last_report_track = cdp_cur_track;
            if (cdp_track_event_flag != 0 && cdp_play_state == 0x33 && cdp_rel_sec == 1) {
                cdp_play_track(0);
                cdp_track_event_flag = 0;
            }
#else
            cdp_last_report_track = cdp_cur_track;
            cdp_prev_abs_sec = cdp_abs_sec;
#endif
        }
    }
    if (B_TestEvent(cdp_event_data_end) == 1) {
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
            if (CDP_SCANNING_BACK()) {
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
                    if (!CDP_SCANNING_BACK()) {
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
            } else if (cdp_get_shuffle_flag() != 0 && CDP_SCANNING_BACK_ALL()) {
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
                if (CDP_SCANNING_BACK()) {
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
            } else if (CDP_SCANNING_BACK()) {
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
    if (B_TestEvent(cdp_event_error) == 1) {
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
#ifdef SHELL_V41ON
            if (cdp_cmd_state == 0x3A || cdp_cmd_state == 0x3B) {   /* (v4.1 on: scanning too) */
                cdp_play_state = 0x32;
            }
#endif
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
#ifdef SHELL_V1X
                } else if (cdp_cmd_state == 0x3A || cdp_cmd_state == 0x3B) {    /* (v1.x: a scan is not restarted) */
#else
                } else if (cdp_cmd_state == 0x3A && cdp_play_state == 0x3A) {
                    cdp_next_cmd = 0x12;
                } else if (cdp_cmd_state == 0x3B && cdp_play_state == 0x3B) {
                    cdp_next_cmd = 0x13;
#endif
#if !defined(SHELL_V20) && !defined(SHELL_US21) && !defined(SHELL_EU21) && !defined(SHELL_JP21) && \
    !defined(SHELL_DTLH1100) && !defined(SHELL_VCD22) && !defined(SHELL_V1X)
                } else if (cdp_cmd_state == 0x16) {     /* (v3.0 on: the GetID retried too) */
                    cdp_error_flag = 0;
                    cdp_next_cmd = 0x16;
#endif
                }
            } else if (cdp_cmd_state == 0x33) {
                cdp_next_cmd = 0x14;
            }
        }
    }
    if (B_TestEvent(cdp_event_0200) == 1) {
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
#if defined(SHELL_EU) || defined(SHELL_PSONE)
    if (cdp_fade_level != 0) {
        cdp_fade_level = cdp_fade_volume_step();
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
            printf(cdp_pause_cancelled_msg);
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
#ifndef SHELL_V1X
    cdp_play_settle_count = 0;
    cdp_cancel_digit_entry();
#endif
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
#ifdef SHELL_V1X
    int unused[4];
#else
    int unused[3];
#endif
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
#ifdef SHELL_V1X
        cdp_set_time_mode(0);
        cdp_update_time_display();
#else
        if (cdp_get_program_flag() == 0 && cdp_get_shuffle_flag() == 0) {
            cdp_set_time_mode(0);
            cdp_update_time_display();
        }
#endif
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
        printf(cdp_gettoc_cancelled_msg);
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
#ifndef SHELL_V4X                       /* (v4.0J: emptied) */
    int i;

    i = 0xa;
    SYS_ExitCriticalSection();
    while (--i > 0 && cd_cmd_resume_read() == 0) {
    }
#endif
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
        printf(cdp_setmode_cancelled_msg);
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

#if !defined(SHELL_V20) && !defined(SHELL_V1X)
    cdp_error_flag = 0;
#endif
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

#ifdef SHELL_VCD22
extern void audio_send_startup_notes(), audio_mute_all();

/*
 * SCPH-5903: run the Video CD helper (ROM 0xD0000, copied to 0x80010000) with the CD player's
 * interrupt hooks taken out; it returns non-zero when the step succeeded (0 and 1: checks,
 * 2: play). The helper's RAM is cleared afterwards.
 */
int cdp_run_vcd_helper(step)
    int step;
{
    int *p;
    int r;

    p = (int *)0x80010000;
    A_memcpy(0x80010000, 0xBFCD0000, 0x20000);
    C_SysDeqIntRP(0, cdp_event_hooks);
    C_SysDeqIntRP(0, cdp_event_hooks + 1);
    r = ((int (*)())0x80010000)(step);
    C_SysEnqIntRP(0, cdp_event_hooks);
    C_SysEnqIntRP(0, cdp_event_hooks + 1);
    CD_init();
    while (p != (int *)0x80030000)
        *p++ = 0;
    return r;
}

/* an unlicensed disc at boot: if the helper takes it for a Video CD, play it */
void cdp_check_video_cd()
{
    if (cdp_run_vcd_helper(0) != 0 && cdp_run_vcd_helper(1) != 0) {
        audio_send_startup_notes();
        audio_mute_all();
        cdp_run_vcd_helper(2);
    }
}
#endif
