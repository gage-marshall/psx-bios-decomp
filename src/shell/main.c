/*
 * shell: entry and main loop. shell_main initialises the shell (heap, display, sound,
 * CD, memory card checks), picks the starting screen and falls into the per-frame loop in
 * shell_run_frame_loop (flip display-list buffers, run the current screen, draw sprites).
 * shell_format_bios_version formats the BIOS version/date strings read from ROM (0xBFC7FF32).
 */
#include "common.h"

typedef struct {
    int w[0x1C];
} SPRITE;

typedef struct {
    int count;
    SPRITE spr[2][0x80];
} SPRLIST;

extern void _96_remove(), InitHeap(), jingle_scale_timing_for_pal(), SetGraphDebug();
extern void audio_init_mixer(), audio_open_sound_bank(), jingle_catch_up_script1(), logo_run_until_done();
extern void VSync(), ResetGraph(), cdp_install_event_handlers(), cdp_init_state();
extern int cdp_check_controller_firmware(), cdp_check_disc_status();
extern void cd_cmd_readtoc(), audio_send_startup_notes(), cdp_remove_event_handlers(), gfx_stop_frame_queue();
extern void ptr_init(), sio_init_port(), sio_enable_port(), fx_init_gte();
extern void B_PAD_init2(), gfx_reset_vram_pages(), A_2F(), sio_disable_port();
extern int sio_get_status();
extern void menu_init_display_buffers(), audio_mute_all(), SetDispMask(), gfx_start_frame_queue();
extern int menu_poll_frame(), cdp_read_toc(), ptr_get_press_anim_timer();
extern void gfx_flip_display_buffer(), gfx_submit_buffer(), menu_setup_screen(), audio_set_master_volume();
extern void ptr_poll_pad(), cdp_poll_events(), mc_update_screen(), mc_continue_copy();
extern void obj_update_and_draw_all(), spr_add_to_ot_by_depth(), ptr_update_press_anim_and_draw();
extern int disc_check_license(), strcmp(), jingle_step_script2(), strlen();
extern void notps_build_text_sprites(), intro_run_scene(), notps_fade_in(), printf();
extern void util_clear_bytes();
#ifdef SHELL_EU
extern void SsSetMVol(), jingle_step_script1();
#endif
#ifdef SHELL_VCD22
extern void cdp_check_video_cd();
#endif
#ifdef SHELL_V20
extern void SystemError(), SetDefDispEnv(), PutDispEnv(), PadStop(), obj_stub();
#endif
#ifdef SHELL_US20
extern short disp_buffer0_disp[], disp_buffer0_screen_x, disp_buffer0_screen_y, disp_buffer0_screen_w, disp_buffer0_screen_h;
extern short disp_buffer1_disp[], disp_buffer1_screen_x, disp_buffer1_screen_y, disp_buffer1_screen_w, disp_buffer1_screen_h;
extern char disp_buffer0_pal, disp_buffer1_pal;
#endif
#ifdef SHELL_JP
extern void PadInit(), PadStop();
#endif
#ifdef SHELL_V4X
extern void StopPAD2(), B_InitPAD2();
extern void scope_init(), scope_enable(), scope_update();
extern int scope_active, scope_frame_count;
extern int cdp_hook_buf[];      /* (no heap: the CD player's two hooks are in .bss) */
#endif
#ifdef SHELL_V41ON
extern int shell_screen_height; /* 480, or 512 on PAL */
#endif
#ifdef SHELL_PSONE
extern void SsSetMVol(), jingle_step_script1(), dbuf_draw_background(), menu_init_bg_polygon_alt();
extern short disp_buffer0_screen_y, disp_buffer0_screen_h, disp_buffer1_screen_y, disp_buffer1_screen_h;
extern char disp_buffer1[];
typedef struct {                /* menudata.c's MenuScreen */
    char *items;
    char *btnA, *btnB, *btnC;
    int arg;
    int f14[2];
    int f1C[2];
    char *rects;
} MENUSCREEN;
extern MENUSCREEN menu_screens[];
extern char menu_items_main[], menu_items_main_pal[], menu_rects_nodisc[], menu_rects_nodisc_pal[];
#endif

#if (!defined(SHELL_JP) && !defined(SHELL_EU)) || defined(SHELL_V1X)
#if defined(SHELL_V40) || defined(SHELL_PSONE)
/* the intro model (a TMD, src/shell/assets/), compared with the disc's sector 5 in the strict
   license check (disc_check_license) */
unsigned long disc_license_ref[] = {
#include "assets/intro_logo_tmd.h"
};
#endif
int menu_prev_pad = 0;
int main_unused_ae54 = 0;
#if !defined(SHELL_US20) && !defined(SHELL_V1X)   /* (v2.0 checks no license text; v1.x: no argument) */
int shell_license_check_arg = 0;
#endif
char *disp_cur_buffer = 0;
#endif
#ifdef SHELL_PSONE
char shell_license_ref_text_eu[] = "          Licensed  by          Sony Computer Entertainment Euro pe   ";
char shell_license_ref_text_eu2[] = "          Licensed  by          Sony Computer Entertainment(Europe)";
#endif
#ifndef SHELL_V20
char shell_license_ref_text[] = "          Licensed  by          Sony Computer Entertainment Inc.";
#endif
char shell_default_version_text[] = "System ROM Version 1.0\n";
char shell_default_copyright_text[] = "Copyright 1993,1994 (C) Sony Computer Entertainment Inc.\n";
char shell_version_line_fmt[] = "%s\n";
char shell_copyright_line_fmt[] = "%s\n";
#if (defined(SHELL_JP) || defined(SHELL_EU)) && !defined(SHELL_V1X)   /* (defined after the strings: they come first in the data) */
#ifdef SHELL_JP
/* the intro model (a TMD, src/shell/assets/): the strict license check compares the disc's
   sector 5 with it (disc_check_license) */
unsigned long disc_license_ref[] = {
#include "assets/intro_logo_tmd.h"
};
#endif
int menu_prev_pad = 0;
int main_unused_ae54 = 0;
#ifndef SHELL_V20
int shell_license_check_arg = 0;
#endif
char *disp_cur_buffer = 0;
#endif
extern int shell_is_pal, disc_license_lba, obj_select_scale_off, shell_strict_license_check, cdp_firmware_ok, cdp_disc_unidentified;
extern int cdp_lid_open, cdp_licensed_disc, cdp_audio_disc, cdp_unused_e44, mc_card_icon_count, shell_unused_e54;  /* (e54: only cleared) */
extern int cdp_left_player, menu_pad, disp_buffer_index, shell_exit_flag, menu_current_screen;
extern SPRLIST menu_btn_b_sprites;
extern int menu_btn_a_count, menu_pending_screen;
extern char disp_buffers[], disc_license_text[];

void shell_run_frame_loop();
int shell_check_disc_and_show_logo();
void shell_set_post_code();
#ifdef SHELL_V1X
void shell_format_bios_version();
#else
int shell_format_bios_version();
#endif

#if defined(SHELL_V1X)
/* v1.x: no PAL detection, no license-check options; the display is set up here, the pad and CD
 * are shut down after the menu loop */
#define DISP_BUF1       0x96A8          /* (v1.x: 0x96A8-byte display buffers) */
extern void SetDefDispEnv(), PutDispEnv(), PadInit(), PadStop();

int shell_main()
{
    _96_remove();
    shell_exit_flag = 0;
    InitHeap(0x80166000, 0x20000);
    shell_format_bios_version();
    SetGraphDebug(1);
    audio_init_mixer();
    audio_open_sound_bank();
    jingle_catch_up_script1();
    logo_run_until_done(0);
    shell_set_post_code(0);
    VSync(0);
    ResetGraph(3);
    cdp_install_event_handlers();
    shell_set_post_code(1);
    cdp_disc_unidentified = 1;
    cdp_lid_open = 1;
    cdp_licensed_disc = 0;
    cdp_audio_disc = 0;
    shell_exit_flag = 0;
    cdp_left_player = 0;
    if (cdp_check_controller_firmware() < 0) {
        SystemError(0x42, 0x39A);     /* SystemError */
    }
    shell_set_post_code(2);
    if (cdp_check_disc_status(1) >= 0 && cdp_licensed_disc != 0) {
        audio_send_startup_notes();
        if (shell_check_disc_and_show_logo(1) < 0) {
            cdp_licensed_disc = 0;
            cdp_lid_open = 1;
            cdp_disc_unidentified = 1;
            cdp_audio_disc = 0;
        } else {
            cdp_remove_event_handlers();
            shell_set_post_code(5);
            return 0;
        }
    }
    menu_pad = 0x02000200;
    menu_prev_pad = 0x04000400;
    PadInit(0);
    sio_init_port(0xF2000002, 0x1000, 0x1000);
    sio_enable_port(0xF2000002);
    ResetGraph(1);
    SetDefDispEnv(disp_buffers + 0x5C, 0, 0, 640, 480);
    SetDefDispEnv(disp_buffers + DISP_BUF1 + 0x5C, 0, 0, 640, 480);
    PutDispEnv(disp_buffers + 0x5C);
    PutDispEnv(disp_buffers + DISP_BUF1 + 0x5C);
    fx_init_gte();
    mc_card_icon_count = 0;
    shell_unused_e54 = 0;
    shell_run_frame_loop();
    PadStop();
    VSync(0);
    ResetGraph(3);
    cdp_remove_event_handlers();
    return 0;
}
#elif defined(SHELL_V20)
/* v2.0: no firmware flag (a bad controller is a SystemError) and no TOC read; the display is set
 * up here (US: and the pad and CD are shut down after the menu loop) */
#ifdef SHELL_EU
#define DISP_BUF1       0x20F0          /* (the European menu's 0x20F0-byte display buffers) */
#define DISP_SHORT(o)   (*(short *)(disp_buffers + (o)))
#define DISP_CHAR(o)    (*(char *)(disp_buffers + (o)))
#endif
void shell_main()
{
    _96_remove();
    shell_exit_flag = 0;
#ifdef SHELL_EU
    InitHeap(0x80100000, 0x60000);
#else
    InitHeap(0x80140000, 0x20000);
#endif
    shell_is_pal = shell_format_bios_version();
    disc_license_lba = 4;
#ifdef SHELL_EU
    obj_select_scale_off = 1;
#else
    obj_select_scale_off = 0;
#endif
    shell_strict_license_check = 0;
    jingle_scale_timing_for_pal(shell_is_pal);
    SetGraphDebug(0);
    audio_init_mixer(1);
    audio_open_sound_bank();
    jingle_catch_up_script1(shell_is_pal);
    logo_run_until_done(0);
    shell_set_post_code(0);
    VSync(0);
    ResetGraph(3);
    cdp_install_event_handlers();
    shell_set_post_code(1);
    cdp_init_state();
    cdp_disc_unidentified = 1;
    cdp_lid_open = 1;
    cdp_licensed_disc = 0;
    cdp_audio_disc = 0;
    shell_exit_flag = 0;
    cdp_left_player = 0;
    if (cdp_check_controller_firmware() < 0) {
        SystemError(0x42, 0x39A);     /* SystemError */
    }
    shell_set_post_code(2);
    if (cdp_check_disc_status(1) >= 0 && cdp_licensed_disc != 0) {
        audio_send_startup_notes();
        if (shell_check_disc_and_show_logo(1) < 0) {
            cdp_licensed_disc = 0;
            cdp_lid_open = 1;
            cdp_disc_unidentified = 1;
            cdp_audio_disc = 0;
        } else {
            cdp_remove_event_handlers();
            shell_set_post_code(5);
#ifdef SHELL_EU
            gfx_stop_frame_queue();
#endif
            return;
        }
    }
    menu_pad = 0x02000200;
    menu_prev_pad = 0x04000400;
    ptr_init();
    sio_init_port(0xF2000002, 0x1000, 0x1000);
    sio_enable_port(0xF2000002);
    ResetGraph(1);
#ifdef SHELL_EU
    SetDefDispEnv(disp_buffers + 0x5C, 0, 2, 640, 478);
    SetDefDispEnv(disp_buffers + DISP_BUF1 + 0x5C, 0, 2, 640, 478);
    if (shell_is_pal != 0) {
        DISP_SHORT(0x64) = 2;
        DISP_SHORT(0x66) = 28;
        DISP_SHORT(0x68) = 0;
        DISP_SHORT(0x6A) = 239;
        DISP_SHORT(DISP_BUF1 + 0x64) = 2;
        DISP_SHORT(DISP_BUF1 + 0x66) = 28;
        DISP_SHORT(DISP_BUF1 + 0x68) = 0;
        DISP_SHORT(DISP_BUF1 + 0x6A) = 239;
        DISP_CHAR(0x6E) = DISP_CHAR(DISP_BUF1 + 0x6E) = 1;
    }
    PutDispEnv(disp_buffers + 0x5C);
    PutDispEnv(disp_buffers + DISP_BUF1 + 0x5C);
#else
    SetDefDispEnv(disp_buffer0_disp, 0, 2, 640, 478);
    SetDefDispEnv(disp_buffer1_disp, 0, 2, 640, 478);
    if (shell_is_pal != 0) {
        disp_buffer0_screen_x = 2;
        disp_buffer0_screen_y = 28;
        disp_buffer0_screen_w = 0;
        disp_buffer0_screen_h = 239;
        disp_buffer1_screen_x = 2;
        disp_buffer1_screen_y = 28;
        disp_buffer1_screen_w = 0;
        disp_buffer1_screen_h = 239;
        disp_buffer0_pal = disp_buffer1_pal = 1;
    }
    PutDispEnv(disp_buffer0_disp);
    PutDispEnv(disp_buffer1_disp);
#endif
    fx_init_gte();
    mc_card_icon_count = 0;
    shell_unused_e54 = 0;
    shell_run_frame_loop();
#ifndef SHELL_EU
    PadStop();
    VSync(0);
    ResetGraph(3);
    cdp_remove_event_handlers();
#endif
}
#else
void shell_main()
{
#ifdef SHELL_V41ON
    int pal;

#endif
    _96_remove();
    shell_exit_flag = 0;
    shell_license_check_arg = 0;
#if defined(SHELL_V4X)
                                        /* (no heap) */
#elif defined(SHELL_JP)
    InitHeap(0x80100000, 0x20000);
#elif defined(SHELL_EU)
    InitHeap(0x80100000, 0x60000);
#else
    InitHeap(0x80140000, 0x20000);
#endif
#ifdef SHELL_V41ON
    pal = shell_format_bios_version();
#ifdef SHELL_PSONE
    if (pal == 1) {                 /* the main menu and the no-disc screen have PAL layouts */
        shell_screen_height = 512;
        menu_screens[0].items = menu_items_main_pal;
        menu_screens[4].rects = menu_rects_nodisc_pal;
    } else {
        shell_screen_height = 480;
        menu_screens[0].items = menu_items_main;
        menu_screens[4].rects = menu_rects_nodisc;
    }
    disc_license_lba = 4;
    obj_select_scale_off = 1;
#else
    if (pal == 1) {
        shell_screen_height = 512;
    } else {
        shell_screen_height = 480;
    }
    disc_license_lba = 4;
    shell_strict_license_check = 0;
#endif
    shell_is_pal = pal;
#else
    shell_is_pal = shell_format_bios_version();
    disc_license_lba = 4;
#ifdef SHELL_EU
    obj_select_scale_off = 1;
#else
    obj_select_scale_off = 0;
#endif
#if defined(SHELL_JP) || defined(SHELL_V40)
    shell_strict_license_check = 1;
#else
    shell_strict_license_check = 0;
#endif
#endif
    jingle_scale_timing_for_pal(shell_is_pal);
    SetGraphDebug(0);
    audio_init_mixer(1);
    audio_open_sound_bank();
    jingle_catch_up_script1(shell_is_pal);
    logo_run_until_done(0);
    shell_set_post_code(0);
    VSync(0);
    ResetGraph(3);
#ifdef SHELL_V4X
    cdp_install_event_handlers(cdp_hook_buf);
#else
    cdp_install_event_handlers();
#endif
    shell_set_post_code(1);
    cdp_init_state();
    cdp_disc_unidentified = 1;
    cdp_lid_open = 1;
    cdp_licensed_disc = 0;
    cdp_audio_disc = 0;
    shell_exit_flag = 0;
    cdp_left_player = 0;
    if (cdp_check_controller_firmware() < 0) {
        cdp_firmware_ok = 0;
    } else {
        cdp_firmware_ok = 1;
    }
    shell_set_post_code(2);
#ifdef SHELL_VCD22
    if (cdp_check_disc_status(1) >= 0) {
        if (cdp_licensed_disc != 0) {
            if (cdp_firmware_ok != 0) {
                cd_cmd_readtoc();
            }
            if (cdp_check_disc_status(1) >= 0 && cdp_licensed_disc != 0) {
                audio_send_startup_notes();
                if (shell_check_disc_and_show_logo(1) < 0) {
                    cdp_licensed_disc = 0;
                    cdp_lid_open = 1;
                    cdp_disc_unidentified = 1;
                    cdp_audio_disc = 0;
                } else {
                    cdp_remove_event_handlers();
                    shell_set_post_code(5);
                    gfx_stop_frame_queue();
                    return;
                }
            }
        } else {
            cdp_check_video_cd();       /* SCPH-5903: an unlicensed disc may be a Video CD */
        }
    }
#else
    if (cdp_check_disc_status(1) >= 0 && cdp_licensed_disc != 0) {
        if (cdp_firmware_ok != 0) {
            cd_cmd_readtoc();
        }
        if (cdp_check_disc_status(1) >= 0 && cdp_licensed_disc != 0) {
            audio_send_startup_notes();
            if (shell_check_disc_and_show_logo(1) < 0) {
                cdp_licensed_disc = 0;
                cdp_lid_open = 1;
                cdp_disc_unidentified = 1;
                cdp_audio_disc = 0;
            } else {
#ifdef SHELL_V4X
                cdp_remove_event_handlers(cdp_hook_buf);
#else
                cdp_remove_event_handlers();
#endif
                shell_set_post_code(5);
                gfx_stop_frame_queue();
                return;
            }
        }
    }
#endif
    menu_pad = 0x02000200;
    menu_prev_pad = 0x04000400;
#ifdef SHELL_JP
    PadInit(0);
#else
    ptr_init();
#endif
    sio_init_port(0xF2000002, 0x1000, 0x1000);
    sio_enable_port(0xF2000002);
    fx_init_gte();
    mc_card_icon_count = 0;
    shell_unused_e54 = 0;
    shell_run_frame_loop();
#if defined(SHELL_JP)
    PadStop();
#elif defined(SHELL_VCD22)
    /* SCPH-5903: clear the kernel's InitPAD2 buffer pointers (pad_bufs) instead */
    ((int *)0x74C8)[0] = 0;
    ((int *)0x74C8)[1] = 0;
#elif defined(SHELL_V4X)
    StopPAD2();                    /* StopPAD2 */
    B_PAD_init2(0x20000001, 0);       /* PAD_init2 */
    B_InitPAD2(0, 0, 0, 0);          /* InitPAD2 */
#elif !defined(SHELL_US21) && !defined(SHELL_EU21)
    B_PAD_init2(0x20000001, 0);       /* PAD_init2 (added after v2.2) */
#endif
}
#endif

#ifdef SHELL_V1X
extern void cdp_init_state(), jingle_set_flag(), spu_set_input_volume(), DrawSync(), cdp_stop(), obj_stub();

void shell_run_frame_loop()
{
    int unused;
    int n, i;

    i = sio_get_status(0xF2000002);
    while (i-- != 0) {
        A_2F();
    }
    sio_init_port(0xF2000002, 0, 0x2000);
    sio_disable_port(0xF2000002);
    menu_init_display_buffers(disp_buffers);
    cdp_init_state();
    if (cdp_disc_unidentified != 0 || cdp_lid_open != 0) {
        if (cdp_lid_open != 0) {
            cdp_unused_e44 = 0;
        }
        menu_btn_b_sprites.count = 0;
        menu_btn_a_count = 0;
        menu_pending_screen = 0;
    } else if (cdp_licensed_disc == 0 && cdp_audio_disc == 0) {
        menu_btn_b_sprites.count = 0;
        menu_btn_a_count = 0;
        menu_pending_screen = 4;
#ifdef SHELL_PSONE
        menu_init_bg_polygon_alt(disp_buffers);
        menu_init_bg_polygon_alt(disp_buffer1);
#endif
    } else if (cdp_audio_disc != 0) {
        if (cdp_read_toc() != 0) {
            menu_btn_b_sprites.count = 0;
            menu_btn_a_count = 0;
            menu_pending_screen = 3;
        } else {
            menu_btn_b_sprites.count = 0;
            menu_btn_a_count = 0;
            menu_pending_screen = 0;
        }
    } else {
        menu_btn_b_sprites.count = 0;
        menu_btn_a_count = 0;
        menu_pending_screen = 0;
    }
    SetDispMask(1);
    audio_send_startup_notes();
    audio_mute_all();
    jingle_set_flag(0);
    spu_set_input_volume(0, 0x7FFF, 0x7FFF);
    while (menu_poll_frame() == 0 && shell_exit_flag == 0) {
        if (menu_pending_screen >= 0) {
            gfx_flip_display_buffer(disp_buffers, &disp_cur_buffer, 0);
            gfx_submit_buffer(disp_cur_buffer);
            gfx_flip_display_buffer(disp_buffers, &disp_cur_buffer, 0);
            gfx_submit_buffer(disp_cur_buffer);
            menu_setup_screen(menu_pending_screen);
            menu_pending_screen = -1;
            if (menu_current_screen == 4) {
                /* the "not a PlayStation disc" screen: draw it twice, stop the CD and stay */
                for (n = 0; n < 2; n++) {
                    gfx_flip_display_buffer(disp_buffers, &disp_cur_buffer, 1);
                    obj_update_and_draw_all(disp_cur_buffer);
                    for (i = 0; i < menu_btn_b_sprites.count; i++) {
                        if (menu_btn_b_sprites.spr[disp_buffer_index][i].w[0x1B] != 0x3FE) {
                            spr_add_to_ot_by_depth(disp_cur_buffer, &menu_btn_b_sprites.spr[disp_buffer_index][i]);
                        }
                    }
                    gfx_submit_buffer(disp_cur_buffer);
                }
                DrawSync(0);
                cdp_stop();
                cdp_poll_events();
                VSync(0);
                ResetGraph(3);
                for (;;)
                    ;
            }
        } else if (menu_pending_screen == -2) {
            menu_setup_screen(1);
            menu_pending_screen = -1;
        } else {
            gfx_flip_display_buffer(disp_buffers, &disp_cur_buffer, 1);
            cdp_poll_events();
            if (menu_current_screen == 1) {
                mc_update_screen(menu_pad, disp_cur_buffer);
                mc_continue_copy();
            }
            obj_update_and_draw_all(disp_cur_buffer);
            for (i = 0; i < menu_btn_b_sprites.count; i++) {
                if (menu_btn_b_sprites.spr[disp_buffer_index][i].w[0x1B] != 0x3FE) {
                    spr_add_to_ot_by_depth(disp_cur_buffer, &menu_btn_b_sprites.spr[disp_buffer_index][i]);
                }
            }
            gfx_submit_buffer(disp_cur_buffer);
        }
    }
    obj_stub();
}
#else
void shell_run_frame_loop()
{
#if defined(SHELL_EU)
    int unused[2];
#elif !defined(SHELL_V41ON) || defined(SHELL_PSONE)
    int unused;
#endif
    int n, i;

#if !defined(SHELL_JP) && !defined(SHELL_US20)
    gfx_reset_vram_pages();
#endif
#if defined(SHELL_EU) || defined(SHELL_PSONE)
    i = sio_get_status(0xF2000002);
    while (i-- != 0) {
        A_2F();
    }
#else
    n = sio_get_status(0xF2000002);
    while (n-- != 0) {
        A_2F();
    }
#endif
    sio_init_port(0xF2000002, 0, 0x2000);
    sio_disable_port(0xF2000002);
#ifdef SHELL_PSONE
    shell_screen_height = 480;
#endif
    menu_init_display_buffers(disp_buffers);
#if defined(SHELL_EU) || defined(SHELL_PSONE)
    /* fade the sound out over 1.6 seconds */
    i = 0;
    if (shell_is_pal)
        n = 0x50;
    else
        n = 0x60;
    for (; i < n; i++) {
        SsSetMVol((n - i) * 127 / n, (n - i) * 111 / n);
        jingle_step_script1();
        VSync(0);
    }
    audio_set_master_volume(0);
#endif
#ifdef SHELL_PSONE
    if (shell_is_pal == 1) {        /* the PAL screen: both buffers' display areas */
        disp_buffer0_screen_h = disp_buffer1_screen_h = (shell_screen_height - 2) / 2;
        disp_buffer1_screen_y = 0x1B;
        disp_buffer0_screen_y = 0x1B;
    }
    dbuf_draw_background(disp_buffers);
#endif
    if (cdp_disc_unidentified != 0 || cdp_lid_open != 0) {
        if (cdp_lid_open != 0) {
            cdp_unused_e44 = 0;
        }
        menu_btn_b_sprites.count = 0;
        menu_btn_a_count = 0;
        menu_pending_screen = 0;
    } else if (cdp_licensed_disc == 0 && cdp_audio_disc == 0) {
        menu_btn_b_sprites.count = 0;
        menu_btn_a_count = 0;
        menu_pending_screen = 4;
#ifdef SHELL_PSONE
        menu_init_bg_polygon_alt(disp_buffers);
        menu_init_bg_polygon_alt(disp_buffer1);
#endif
    } else if (cdp_audio_disc != 0) {
        if (cdp_read_toc() != 0) {
            menu_btn_b_sprites.count = 0;
            menu_btn_a_count = 0;
            menu_pending_screen = 3;
        } else {
            menu_btn_b_sprites.count = 0;
            menu_btn_a_count = 0;
            menu_pending_screen = 0;
        }
    } else {
        menu_btn_b_sprites.count = 0;
        menu_btn_a_count = 0;
        menu_pending_screen = 0;
    }
    audio_send_startup_notes();
    audio_mute_all();
    SetDispMask(1);
#ifdef SHELL_V4X
    scope_init();
    scope_enable(0);
#endif
    gfx_start_frame_queue();
    while (menu_poll_frame() == 0 && shell_exit_flag == 0) {
#ifdef SHELL_JP
        if (menu_pending_screen >= 0) {
#else
        if (menu_pending_screen >= 0 && ptr_get_press_anim_timer() == 0) {
#endif
            gfx_flip_display_buffer(disp_buffers, &disp_cur_buffer, 0);
            gfx_submit_buffer(disp_cur_buffer);
            gfx_flip_display_buffer(disp_buffers, &disp_cur_buffer, 0);
            gfx_submit_buffer(disp_cur_buffer);
            menu_setup_screen(menu_pending_screen);
            menu_pending_screen = -1;
            audio_set_master_volume(0);
#ifdef SHELL_JP
        } else if (menu_pending_screen == -2) {
#else
        } else if (menu_pending_screen == -2 && ptr_get_press_anim_timer() == 0) {
#endif
            menu_setup_screen(1);
            menu_pending_screen = -1;
#ifdef SHELL_V4X
        } else if (scope_active == 0) {
            scope_frame_count++;
#else
        } else {
#endif
#ifndef SHELL_JP
            ptr_poll_pad(disp_cur_buffer);
#endif
            gfx_flip_display_buffer(disp_buffers, &disp_cur_buffer, 1);
            cdp_poll_events();
            if (menu_current_screen == 1) {
                mc_update_screen(menu_pad, disp_cur_buffer);
                mc_continue_copy();
            }
            obj_update_and_draw_all(disp_cur_buffer);
            for (i = 0; i < menu_btn_b_sprites.count; i++) {
                if (menu_btn_b_sprites.spr[disp_buffer_index][i].w[0x1B] != 0x3FE) {
                    spr_add_to_ot_by_depth(disp_cur_buffer, &menu_btn_b_sprites.spr[disp_buffer_index][i]);
                }
            }
#ifndef SHELL_JP
            ptr_update_press_anim_and_draw(disp_cur_buffer);
#endif
            gfx_submit_buffer(disp_cur_buffer);
#ifdef SHELL_V4X
        } else {
            while (scope_active != 0) {     /* the sound scope runs its own frames */
                scope_update();
            }
#endif
        }
    }
#ifdef SHELL_US20
    gfx_stop_frame_queue();
    obj_stub();
#endif
}
#endif /* SHELL_V1X */

/*
 * DTL-H1100 (the debugging station) is NOT built from different source here: its ROM has the
 * Japanese v2.2 code of this function with the license text comparison (the strcmp call and its
 * test) and the `return -1` arm overwritten by nops in the binary, so a disc with any license
 * text shows the logo. No source compiles to that; the build compiles the function as for the
 * Japanese v2.2 shell and tools/binpatch.py writes the nops into the built shell (configure.py's
 * BIN_PATCHES; every word is checked to be the compiled one first). See also disc_check_license
 * (disccheck.c) and docs/matching.md, "Hand-patched ROM code".
 */
int shell_check_disc_and_show_logo(arg0)
    int arg0;
{
#if defined(SHELL_V1X)
    if (disc_check_license() < 0) {
        return -1;
    }
    if (strcmp(disc_license_text, shell_license_ref_text) == 0) {
        notps_build_text_sprites(1);
    } else {
        return -1;
    }
    SetGraphDebug(1);
#elif defined(SHELL_V20)
    if (disc_check_license() < 0) {     /* (v2.0: no license text check) */
        return -1;
    }
    notps_build_text_sprites(1);
#else
    if (disc_check_license(&shell_license_check_arg) < 0) {
        return -1;
    }
    if (shell_strict_license_check != 0) {
#if defined(SHELL_PSONE)
        if (shell_is_pal == 1) {        /* a European disc: either of SCEE's texts */
            if (strcmp(disc_license_text, shell_license_ref_text_eu) == 0 ||
                strcmp(disc_license_text, shell_license_ref_text_eu2) == 0) {
                notps_build_text_sprites(1);
            } else {
                return -1;
            }
        } else if (strcmp(disc_license_text, shell_license_ref_text) == 0) {
            notps_build_text_sprites(1);
        } else {
            return -1;
        }
#else
        if (strcmp(disc_license_text, shell_license_ref_text) == 0) {
            notps_build_text_sprites(1);
        } else {
            return -1;
        }
#endif
    } else {
        notps_build_text_sprites(1);
    }
#endif
#ifndef SHELL_V1X
    gfx_stop_frame_queue();
    SetGraphDebug(1);
    if (arg0 == 0) {
        audio_init_mixer(0);
        audio_set_master_volume(0x5E);
    }
#endif
    intro_run_scene(arg0);
    notps_fade_in();
    while (jingle_step_script2() == 1) {
        VSync(0);
    }
    VSync(0);
    ResetGraph(3);
    return 1;
}

void shell_set_post_code(arg0)
    unsigned char arg0;
{
    *(volatile unsigned char *)0x1F802041 = arg0;
}

#ifdef SHELL_V1X
/* v1.x: fixed-length fields (32 and 59 characters), and nothing returned */
void shell_format_bios_version()
{
    unsigned char *p;
    unsigned char a[0x20], b[0x3C];     /* (a[32] = 0 writes one past a) */
    int i;

    p = (unsigned char *)0xBFC7FF32;
    for (i = 0; i < 32; i++) {
        a[i] = *p++;
    }
    a[i] = 0;
    for (i = 0; i < 59; i++) {
        b[i] = *p++;
    }
    b[i] = 0;
    if (a[0] == 0 && a[1] == 0 && a[2] == 0) {
        printf(shell_default_version_text);
        printf(shell_default_copyright_text);
    } else {
        printf(shell_version_line_fmt, a);
        printf(shell_copyright_line_fmt, b);
    }
}
#else
int shell_format_bios_version()
{
    unsigned char *p;
    unsigned char a[0x40], b[0x40];
    int i;

    p = (unsigned char *)0xBFC7FF32;
#ifndef SHELL_US20
    util_clear_bytes(a, 0x40);
    util_clear_bytes(b, 0x40);
#endif
    i = 0;
    for (;;) {
        if (*p == 0) {
            break;
        }
        a[i++] = *p++;
    }
    a[i] = 0;
    p++;
    i = 0;
    for (;;) {
        if (*p == 0) {
            break;
        }
        b[i++] = *p++;
    }
    b[i] = 0;
    if (a[0] == 0) {
        printf(shell_default_version_text);
        printf(shell_default_copyright_text);
    } else {
        printf(shell_version_line_fmt, a);
        printf(shell_copyright_line_fmt, b);
    }
#ifdef SHELL_PSONE
    shell_strict_license_check = 1;     /* (PS one: the strict check, except on the American "A" ROMs) */
    if (a[strlen(a) - 1] == 0x45) {
        return 1;
    }
    if (a[strlen(a) - 1] == 0x41) {
        shell_strict_license_check = 0;
    }
#else
    if (a[strlen(a) - 1] == 0x45) {
        return 1;
    }
#endif
    return 0;
}
#endif

void util_copy_bytes_b(dst, src, n)
    char *dst, *src;
    int n;
{
    while (n-- != 0) {
        *dst++ = *src++;
    }
}
