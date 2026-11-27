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

extern void func_8005A900(), func_8005A910(), jingle_scale_timing_for_pal(), SetGraphDebug();
extern void audio_init_mixer(), audio_open_sound_bank(), jingle_catch_up_script1(), logo_run_until_done();
extern void VSync(), ResetGraph(), cdp_install_event_handlers(), cdp_init_state();
extern int cdp_check_controller_firmware(), cdp_check_disc_status();
extern void cd_cmd_readtoc(), audio_send_startup_notes(), cdp_remove_event_handlers(), gfx_stop_frame_queue();
extern void ptr_init(), sio_init_port(), sio_enable_port(), fx_init_gte();
extern void func_8005A920(), gfx_reset_vram_pages(), func_8005A930(), sio_disable_port();
extern int sio_get_status();
extern void menu_init_display_buffers(), audio_mute_all(), SetDispMask(), gfx_start_frame_queue();
extern int menu_poll_frame(), cdp_read_toc(), ptr_get_press_anim_timer();
extern void gfx_flip_display_buffer(), gfx_submit_buffer(), menu_setup_screen(), audio_set_master_volume();
extern void ptr_poll_pad(), cdp_poll_events(), mc_update_screen(), mc_continue_copy();
extern void obj_update_and_draw_all(), spr_add_to_ot_by_depth(), ptr_update_press_anim_and_draw();
extern int disc_check_license(), func_8005A940(), jingle_step_script2(), func_8005A960();
extern void notps_build_text_sprites(), intro_run_scene(), notps_fade_in(), func_8005A950();
extern void util_clear_bytes();

extern int D_8005AE50, D_8005AE58;
extern char *D_8005AE5C;
extern char D_8005AE60[], D_8005AEA4[], D_8005AEBC[], D_8005AEF8[], D_8005AEFC[];
extern int D_80079E20, D_80079E24, D_80079E28, D_80079E2C, D_80079E30, D_80079E34;
extern int D_80079E38, D_80079E3C, D_80079E40, D_80079E44, D_80079E50, D_80079E54;
extern int D_80079E58, D_80079E5C, D_80079E64, D_80079E68, D_80079E6C;
extern SPRLIST D_800DFFB0;
extern int D_800E6FB4, D_800EA7C0;
extern char D_800EA8A8[], D_800ED0E8[];

void shell_run_frame_loop();
int shell_check_disc_and_show_logo();
void shell_set_post_code();
int shell_format_bios_version();

void shell_main()
{
    func_8005A900();
    D_80079E68 = 0;
    D_8005AE58 = 0;
    func_8005A910(0x80140000, 0x20000);
    D_80079E20 = shell_format_bios_version();
    D_80079E24 = 4;
    D_80079E28 = 0;
    D_80079E2C = 0;
    jingle_scale_timing_for_pal(D_80079E20);
    SetGraphDebug(0);
    audio_init_mixer(1);
    audio_open_sound_bank();
    jingle_catch_up_script1(D_80079E20);
    logo_run_until_done(0);
    shell_set_post_code(0);
    VSync(0);
    ResetGraph(3);
    cdp_install_event_handlers();
    shell_set_post_code(1);
    cdp_init_state();
    D_80079E34 = 1;
    D_80079E38 = 1;
    D_80079E3C = 0;
    D_80079E40 = 0;
    D_80079E68 = 0;
    D_80079E58 = 0;
    if (cdp_check_controller_firmware() < 0) {
        D_80079E30 = 0;
    } else {
        D_80079E30 = 1;
    }
    shell_set_post_code(2);
    if (cdp_check_disc_status(1) >= 0 && D_80079E3C != 0) {
        if (D_80079E30 != 0) {
            cd_cmd_readtoc();
        }
        if (cdp_check_disc_status(1) >= 0 && D_80079E3C != 0) {
            audio_send_startup_notes();
            if (shell_check_disc_and_show_logo(1) < 0) {
                D_80079E3C = 0;
                D_80079E38 = 1;
                D_80079E34 = 1;
                D_80079E40 = 0;
            } else {
                cdp_remove_event_handlers();
                shell_set_post_code(5);
                gfx_stop_frame_queue();
                return;
            }
        }
    }
    D_80079E5C = 0x02000200;
    D_8005AE50 = 0x04000400;
    ptr_init();
    sio_init_port(0xF2000002, 0x1000, 0x1000);
    sio_enable_port(0xF2000002);
    fx_init_gte();
    D_80079E50 = 0;
    D_80079E54 = 0;
    shell_run_frame_loop();
    func_8005A920(0x20000001, 0);
}

void shell_run_frame_loop()
{
    int unused;
    int n, i;

    gfx_reset_vram_pages();
    n = sio_get_status(0xF2000002);
    while (n-- != 0) {
        func_8005A930();
    }
    sio_init_port(0xF2000002, 0, 0x2000);
    sio_disable_port(0xF2000002);
    menu_init_display_buffers(D_800EA8A8);
    if (D_80079E34 != 0 || D_80079E38 != 0) {
        if (D_80079E38 != 0) {
            D_80079E44 = 0;
        }
        D_800DFFB0.count = 0;
        D_800E6FB4 = 0;
        D_800EA7C0 = 0;
    } else if (D_80079E3C == 0 && D_80079E40 == 0) {
        D_800DFFB0.count = 0;
        D_800E6FB4 = 0;
        D_800EA7C0 = 4;
    } else if (D_80079E40 != 0) {
        if (cdp_read_toc() != 0) {
            D_800DFFB0.count = 0;
            D_800E6FB4 = 0;
            D_800EA7C0 = 3;
        } else {
            D_800DFFB0.count = 0;
            D_800E6FB4 = 0;
            D_800EA7C0 = 0;
        }
    } else {
        D_800DFFB0.count = 0;
        D_800E6FB4 = 0;
        D_800EA7C0 = 0;
    }
    audio_send_startup_notes();
    audio_mute_all();
    SetDispMask(1);
    gfx_start_frame_queue();
    while (menu_poll_frame() == 0 && D_80079E68 == 0) {
        if (D_800EA7C0 >= 0 && ptr_get_press_anim_timer() == 0) {
            gfx_flip_display_buffer(D_800EA8A8, &D_8005AE5C, 0);
            gfx_submit_buffer(D_8005AE5C);
            gfx_flip_display_buffer(D_800EA8A8, &D_8005AE5C, 0);
            gfx_submit_buffer(D_8005AE5C);
            menu_setup_screen(D_800EA7C0);
            D_800EA7C0 = -1;
            audio_set_master_volume(0);
        } else if (D_800EA7C0 == -2 && ptr_get_press_anim_timer() == 0) {
            menu_setup_screen(1);
            D_800EA7C0 = -1;
        } else {
            ptr_poll_pad(D_8005AE5C);
            gfx_flip_display_buffer(D_800EA8A8, &D_8005AE5C, 1);
            cdp_poll_events();
            if (D_80079E6C == 1) {
                mc_update_screen(D_80079E5C, D_8005AE5C);
                mc_continue_copy();
            }
            obj_update_and_draw_all(D_8005AE5C);
            for (i = 0; i < D_800DFFB0.count; i++) {
                if (D_800DFFB0.spr[D_80079E64][i].w[0x1B] != 0x3FE) {
                    spr_add_to_ot_by_depth(D_8005AE5C, &D_800DFFB0.spr[D_80079E64][i]);
                }
            }
            ptr_update_press_anim_and_draw(D_8005AE5C);
            gfx_submit_buffer(D_8005AE5C);
        }
    }
}

int shell_check_disc_and_show_logo(arg0)
    int arg0;
{
    if (disc_check_license(&D_8005AE58) < 0) {
        return -1;
    }
    if (D_80079E2C != 0) {
        if (func_8005A940(D_800ED0E8, D_8005AE60) == 0) {
            notps_build_text_sprites(1);
        } else {
            return -1;
        }
    } else {
        notps_build_text_sprites(1);
    }
    gfx_stop_frame_queue();
    SetGraphDebug(1);
    if (arg0 == 0) {
        audio_init_mixer(0);
        audio_set_master_volume(0x5E);
    }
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

int shell_format_bios_version()
{
    unsigned char *p;
    unsigned char a[0x40], b[0x40];
    int i;

    p = (unsigned char *)0xBFC7FF32;
    util_clear_bytes(a, 0x40);
    util_clear_bytes(b, 0x40);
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
        func_8005A950(D_8005AEA4);
        func_8005A950(D_8005AEBC);
    } else {
        func_8005A950(D_8005AEF8, a);
        func_8005A950(D_8005AEFC, b);
    }
    if (a[func_8005A960(a) - 1] == 0x45) {
        return 1;
    }
    return 0;
}

void util_copy_bytes_b(dst, src, n)
    char *dst, *src;
    int n;
{
    while (n-- != 0) {
        *dst++ = *src++;
    }
}
