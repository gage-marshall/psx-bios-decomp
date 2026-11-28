/*
 * shell: main-menu (memory card / CD player selector) housekeeping. menu_poll_frame is the
 * per-frame callback that polls the pad and card state, menu_poll_card_status the once-a-second card
 * status state machine, menu_init_display_buffers builds the two display buffers and the menu sprites,
 * menu_init_bg_polygon initialises the background polygon of one buffer.
 */
#include "common.h"

extern int menu_prev_pad;
int menu_unused_af00 = 0;
int menu_nodisc_ui_done = 0;
int menu_unused_af08[2] = { 0, 0 };
char menu_ring_color_dark[4] = { 0x00, 0x00, 0x20, 0x00 };      /* r, g, b, (code) */
char menu_ring_color_light[12] = { 0x80, 0x80, 0xFF, 0x00 };
extern int cdp_play_state;
extern int shell_is_pal, cdp_firmware_ok, cdp_disc_unidentified, cdp_lid_open, cdp_licensed_disc, cdp_audio_disc, cdp_unused_e44;
extern int cdp_left_player, menu_pad, shell_exit_flag, menu_current_screen, cdp_just_entered, menu_disc_poll_counter, cdp_disc_handled;
extern int menu_pending_screen;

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
extern void gfx_set_hires_flag();
extern void obj_handle_keys();
extern void gfx_make_solid_image();
extern void gen_noise_image();
extern void gen_ring_image();
extern void ring_init();
extern void SetBackColor(), SetFarColor(), SetGeomOffset(), SetGeomScreen();
extern void ResetGraph();
extern void DrawPrim();
extern void PutDrawEnv();
extern void PutDispEnv();
extern void SetDefDispEnv();
extern void SetDefDrawEnv();
extern void SetPolyF4();
extern void cd_cmd_readtoc();
extern void VSync();
extern void PadStop();
extern void menu_poll_card_status();
extern void menu_init_bg_polygon();

int menu_poll_frame()
{
    menu_poll_card_status();
    if (menu_pad == menu_prev_pad) {
        if (menu_current_screen != 1) {
            if (!(menu_pad & 0x50005000))
                obj_handle_keys(0);
        }
    } else if (menu_prev_pad == 0) {
        obj_handle_keys(menu_pad);
    }
    menu_prev_pad = menu_pad;
    return 0;
}

#ifdef SHELL_VCD22
/* NON_MATCHING: SCPH-5903 only: with the Video CD call in the unlicensed branch, uopt keeps
 * menu_current_screen in $a0 and reloads it on every edge into the last check, where the ROM
 * reloads it at each use (as in the other shells); the rest is the same */
#endif
#ifdef SHELL_US20
/* NON_MATCHING: v2.0 only: the code matches, but 8 bytes of padding follow it (an object
 * boundary: v2.0's menu.c ended here, menu_init_display_buffers began another file); the
 * splice takes them with the function */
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
                menu_nodisc_ui_done = 1;
            } else if (cdp_disc_unidentified != 0) {
                menu_nodisc_ui_done = 0;
                cdp_check_disc_status(1);
            }
            if (cdp_lid_open == 0 && cdp_disc_unidentified == 0 && cdp_disc_handled == 0 && cdp_check_disc_status(1) > 0) {
                if (menu_current_screen == 0) {
                    if (cdp_licensed_disc != 0) {
#ifdef SHELL_US20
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
                            cdp_remove_event_handlers();
#ifndef SHELL_US20
                            gfx_stop_frame_queue();
#endif
                            shell_exit_flag = 1;
                            return;
                        }
#ifdef SHELL_VCD22
                    } else if ((cdp_check_video_cd(), cdp_licensed_disc == 0) && cdp_audio_disc == 0) {
#else
                    } else if (cdp_licensed_disc == 0 && cdp_audio_disc == 0) {
#endif
                        menu_pending_screen = 4;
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
#else
        menu_pending_screen = 4;
#endif
}

typedef struct {
    char env[0x5C];     /* DRAWENV, clip at +0 */
    char disp[0x14];    /* DISPENV */
    unsigned long ot[0x400];
    char poly[0x2C0];   /* background POLY_F4 and sprite */
} BUF;

/* Frame: the spilled buf+0x1420 / +0x5C / +0x147C temps are uopt's, not named locals; the dead int fixes the spill parity. */
void menu_init_display_buffers(buf)
    char *buf;
{
    int unused;
    char col[3];
    char col2[3];

    SetGeomOffset(0x140, 0xF0);
    SetGeomScreen(0x200);
    SetBackColor(0, 0, 0);
    SetFarColor(0x80, 0x80, 0xFF);
    gfx_set_hires_flag(1);
    SetDefDispEnv(buf, 0, 0, 0x280, 0x1E0);
    SetDefDispEnv(buf + 0x1420, 0, 0, 0x280, 0x1E0);
    SetDefDrawEnv(buf + 0x5C, 0, 2, 0x280, 0x1DE);
    SetDefDrawEnv(buf + 0x147C, 0, 2, 0x280, 0x1DE);
#ifdef SHELL_US20
    if (shell_is_pal != 0) {            /* (v2.0: the PAL screen two lines higher, height 240) */
        *(short *)(buf + 0x68) = 0;
        *(short *)(buf + 0x1488) = 0;
        *(short *)(buf + 0x64) = 2;
        *(short *)(buf + 0x1484) = 2;
        *(short *)(buf + 0x66) = 0x1C;
        *(short *)(buf + 0x1486) = 0x1C;
        *(short *)(buf + 0x6A) = 0xEF;
        *(short *)(buf + 0x148A) = 0xEF;
        *(char *)(buf + 0x148E) = 1;
        *(char *)(buf + 0x6E) = 1;
    }
    *(char *)(buf + 0x1437) = 1;
    *(char *)(buf + 0x17) = 1;
#else
    if (shell_is_pal != 0) {
        *(short *)(buf + 0x1488) = 0;
        *(short *)(buf + 0x68) = 0;
        *(short *)(buf + 0x1484) = 3;
        *(short *)(buf + 0x64) = 3;
        *(short *)(buf + 0x1486) = 0x1B;
        *(short *)(buf + 0x66) = 0x1B;
        *(char *)(buf + 0x148E) = 1;
        *(char *)(buf + 0x6E) = 1;
    }
    *(char *)(buf + 0x1437) = 1;
    *(short *)(buf + 0x148A) = 0xEF;
    *(short *)(buf + 0x6A) = 0xEF;
    *(char *)(buf + 0x17) = 1;
#endif
    PutDrawEnv(buf);
    PutDrawEnv(buf + 0x1420);
    PutDispEnv(buf + 0x5C);
    PutDispEnv(buf + 0x147C);
#ifdef SHELL_US20
    SetDispMask(1);
#endif
    gen_noise_image(0x801A8800, 0x6C, 0x23, 0xEC);
    gen_noise_image(0x801AA800, 0x6C, 0x23, 0xEC);
    gen_noise_image(0x801AC800, 0x6C, 0x23, 0xEC);
    gen_noise_image(0x801AE800, 0x6C, 0x23, 0xEC);
    gen_noise_image(0x801B0800, 0x6C, 0x23, 0xEC);
    gen_noise_image(0x801B2800, 0x6C, 0x23, 0xEC);
    gen_ring_image(0x801B6800, 0x80, 0x78, 0x78, 0x3C, 0x3C, 0x3B, -0xC, -0xC, menu_ring_color_dark, menu_ring_color_light);
    col[0] = 1; col[1] = 0x1A; col[2] = 0xD;
    col2[0] = 2; col2[1] = 0xFF; col2[2] = 0x8F;
    gen_ring_image(0x801BE800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, col, col2);
    col[0] = 1; col[1] = 1; col[2] = 0x8C;
    col2[0] = 1; col2[1] = 1; col2[2] = 0xFF;
    gen_ring_image(0x801C0800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, menu_ring_color_dark, menu_ring_color_light);
    col[0] = 0x2D; col[1] = 1; col[2] = 1;
    col2[0] = 0xFF; col2[1] = 1; col2[2] = 1;
    gen_ring_image(0x801C2800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, col, col2);
    col[0] = 0x2D; col[1] = 0x1E; col[2] = 1;
    col2[0] = 0xFF; col2[1] = 0xCC; col2[2] = 1;
    gen_ring_image(0x801C4800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, col, col2);
    col[0] = 0x2D; col[1] = 0x2D; col[2] = 1;
    col2[0] = 0xFF; col2[1] = 0xFF; col2[2] = 1;
    gen_ring_image(0x801C6800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, col, col2);
    col[0] = 0x17; col[1] = 5; col[2] = 0x2D;
    col2[0] = 0x99; col2[1] = 0x25; col2[2] = 0xFF;
    gen_ring_image(0x801C8800, 0x80, 0x58, 0x58, 0x2C, 0x2C, 0x2B, -0xC, -0xC, col, col2);
    col[0] = 0x3E; col[1] = 0x3E; col[2] = 0x8C;
    gfx_make_solid_image(0x801CCA00, 0x8C, 0x1C, col);
    menu_init_bg_polygon(buf);
    menu_init_bg_polygon(buf + 0x1420);
    PutDrawEnv(buf);
    DrawPrim(buf + 0x1070);
    PutDrawEnv(buf + 0x1420);
    DrawPrim(buf + 0x2490);
    *(char *)(buf + 0x1437) = 0;
    *(char *)(buf + 0x17) = 0;
    PutDrawEnv(buf);
    PutDrawEnv(buf + 0x1420);
}

typedef struct {
    short x, y, w, h;
} RECT;

typedef struct {
    unsigned long tag;
    unsigned char r0, g0, b0, code;
    short x0, y0, x1, y1, x2, y2, x3, y3;
} POLY4;

#define setXYWH(p, _x0, _y0, _w, _h) \
    (p)->x0 = (_x0), (p)->y0 = (_y0), (p)->x1 = (_x0) + (_w), (p)->y1 = (_y0), \
    (p)->x2 = (_x0), (p)->y2 = (_y0) + (_h), (p)->x3 = (_x0) + (_w), (p)->y3 = (_y0) + (_h)

typedef struct {
    RECT clip;
    char env[0x5C - 8];
    char disp[0x14];
    unsigned long ot[0x400];
    POLY4 bg;
    char sprite[1];
} DBUF;

void menu_init_bg_polygon(buf)
    DBUF *buf;
{
    SetPolyF4(&buf->bg);
    buf->bg.b0 = 0x20;
    buf->bg.r0 = 0;
    buf->bg.g0 = 0;
    setXYWH(&buf->bg, buf->clip.x, buf->clip.y, 0x280, 0x1E0);
    ring_init(buf->sprite, 0x100, 0x140, 0xF0, 0x122, 0x122, 0, 0, menu_ring_color_dark, menu_ring_color_light);
}
