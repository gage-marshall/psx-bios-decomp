/*
 * shell: main-menu (memory card / CD player selector) housekeeping. menu_poll_frame is the
 * per-frame callback that polls the pad and card state, menu_poll_card_status the once-a-second card
 * status state machine. (The display buffer setup that follows is its own object, menuinit.c: the
 * Japanese shells pad this one's text to 16 bytes before it.)
 */
#include "common.h"

extern int menu_prev_pad;
#ifdef SHELL_V41ON
extern int menu_nodisc_ui_done;    /* (v4.1: first in the data) */
#endif
int menu_unused_af00 = 0;
int menu_nodisc_ui_done = 0;
#ifndef SHELL_V1X
int menu_unused_af08[2] = { 0, 0 };
#endif
extern int cdp_play_state;
extern int shell_is_pal, cdp_firmware_ok, cdp_disc_unidentified, cdp_lid_open, cdp_licensed_disc, cdp_audio_disc, cdp_unused_e44;
extern int cdp_left_player, shell_exit_flag, menu_current_screen, cdp_just_entered, menu_disc_poll_counter, cdp_disc_handled;
extern int menu_pending_screen;
#if defined(SHELL_V1X)
extern int menu_pad;
extern int PadRead();
#elif defined(SHELL_JP)
extern volatile int menu_pad;
extern int PadRead();
#else
extern int menu_pad;
#endif

extern int shell_check_disc_and_show_logo();
extern void cdp_set_ui_ready();
extern void cdp_reset_ui_for_no_disc();
extern int cdp_check_disc_status();
extern void cdp_remove_event_handlers();
#ifdef SHELL_VCD22
extern void cdp_check_video_cd();
#endif
extern int cdp_read_toc();
extern void gfx_stop_frame_queue();
extern void obj_handle_keys();
extern void ResetGraph();
extern void cd_cmd_readtoc();
extern void VSync();
extern void PadStop();
extern void menu_poll_card_status();
#ifdef SHELL_V1X
extern void printf();
#endif
#if defined(SHELL_EU) || defined(SHELL_PSONE)
extern void audio_set_reverb_mode();
#endif
#ifdef SHELL_PSONE
extern void menu_init_bg_polygon_alt();
extern char disp_buffers[], disp_buffer1[];
#endif
#ifdef SHELL_V4X
extern int scope_active;
extern int cdp_hook_buf[];
#endif

int menu_poll_frame()
{
#ifdef SHELL_JP
    menu_prev_pad = menu_pad;
    menu_pad = PadRead(0);
#endif
    menu_poll_card_status();
#ifdef SHELL_V4X
    if (menu_current_screen == 3 && scope_active != 0) {
        return 0;                       /* (the sound scope reads the pad itself) */
    }
#endif
    if (menu_pad == menu_prev_pad) {
#ifdef SHELL_V1X
        if (!(menu_pad & 0x50005000))
            obj_handle_keys(0);
#else
        if (menu_current_screen != 1) {
            if (!(menu_pad & 0x50005000))
                obj_handle_keys(0);
        }
#endif
    } else if (menu_prev_pad == 0) {
        obj_handle_keys(menu_pad);
    }
#ifndef SHELL_JP
    menu_prev_pad = menu_pad;
#endif
    return 0;
}

#ifdef SHELL_VCD22
/* NON_MATCHING: SCPH-5903 only: with the Video CD call in the unlicensed branch, uopt keeps
 * menu_current_screen in $a0 and reloads it on every edge into the last check, where the ROM
 * reloads it at each use (as in the other shells); the rest is the same */
#endif
void menu_poll_card_status()
{
    if ((menu_current_screen == 0 || menu_current_screen == 3) && menu_disc_poll_counter++ > 0x3C) {
        if (menu_current_screen == 3 && cdp_play_state != 0x32) {
            menu_nodisc_ui_done = 0;
            return;
        } else {
            menu_disc_poll_counter = 0;
            cdp_check_disc_status(0);
            if (cdp_lid_open != 0 && menu_nodisc_ui_done == 0) {
                cdp_reset_ui_for_no_disc();
                cdp_disc_handled = 0;
#if defined(SHELL_EU) || defined(SHELL_PSONE)
                audio_set_reverb_mode(0);   /* (the CD player's reverb off) */
#endif
                menu_nodisc_ui_done = 1;
            } else if (cdp_disc_unidentified != 0) {
                menu_nodisc_ui_done = 0;
                cdp_check_disc_status(1);
            }
            if (cdp_lid_open == 0 && cdp_disc_unidentified == 0 && cdp_disc_handled == 0 && cdp_check_disc_status(1) > 0) {
                if (menu_current_screen == 0) {
                    if (cdp_licensed_disc != 0) {
#if defined(SHELL_V1X)
                        printf("Game!! Game !!\n");     /* printf */
                        VSync(0);
                        ResetGraph(3);
                        if (shell_check_disc_and_show_logo(0) > 0) {
#elif defined(SHELL_V20)
                        VSync(0);
                        ResetGraph(3);
                        if (shell_check_disc_and_show_logo(0) > 0) {
#else
                        if (cdp_firmware_ok != 0)
                            cd_cmd_readtoc();
                        if (cdp_check_disc_status(1) > 0 && cdp_licensed_disc != 0
                            && (VSync(0), ResetGraph(3), shell_check_disc_and_show_logo(0) > 0)) {
#endif
                            PadStop();
                            cdp_disc_handled = 1;
                            cdp_lid_open = 0;
                            cdp_disc_unidentified = 0;
                            VSync(0);
                            ResetGraph(3);
#ifdef SHELL_V4X
                            cdp_remove_event_handlers(cdp_hook_buf);
#else
                            cdp_remove_event_handlers();
#endif
#if !defined(SHELL_US20) && !defined(SHELL_V1X)
                            gfx_stop_frame_queue();
#endif
                            shell_exit_flag = 1;
                            return;
                        }
#if defined(SHELL_VCD22)
                    } else if ((cdp_check_video_cd(), cdp_licensed_disc == 0) && cdp_audio_disc == 0) {
#elif defined(SHELL_V45)
                    } else if (cdp_lid_open == 0 && cdp_licensed_disc == 0 && cdp_audio_disc == 0) {
#else
                    } else if (cdp_licensed_disc == 0 && cdp_audio_disc == 0) {
#endif
                        menu_pending_screen = 4;
#ifdef SHELL_PSONE
                        menu_init_bg_polygon_alt(disp_buffers);
                        menu_init_bg_polygon_alt(disp_buffer1);
#endif
                        return;
                    } else if (cdp_audio_disc != 0 && cdp_left_player == 0 && cdp_read_toc() != 0) {
                        cdp_unused_e44 = 0;
                        menu_pending_screen = 3;
                        cdp_set_ui_ready(0);
                        cdp_just_entered = 1;
                        return;
                    }
                } else if (menu_current_screen == 3 && cdp_read_toc() != 0) {
                    cdp_unused_e44 = 0;
                    cdp_set_ui_ready(0);
                    cdp_just_entered = 1;
                    return;
                }
            }
        }
    }
    if (menu_current_screen == 0 && cdp_licensed_disc == 0 && cdp_audio_disc == 0 && cdp_lid_open == 0
        && cdp_disc_unidentified == 0 && cdp_left_player != 0)
#ifdef SHELL_VCD22
    {
        cdp_check_video_cd();           /* SCPH-5903: a Video CD? */
        menu_pending_screen = 4;
    }
#elif defined(SHELL_PSONE)
    {
        menu_pending_screen = 4;
        menu_init_bg_polygon_alt(disp_buffers);
        menu_init_bg_polygon_alt(disp_buffer1);
    }
#else
        menu_pending_screen = 4;
#endif
}
