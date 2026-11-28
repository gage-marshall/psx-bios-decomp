/*
 * shell (v1.0J): entry and main loop, the v1.0 shell's own revision of main.c (see
 * src/shell/main.c for the later shells'). shell_main initialises the heap, sound and CD, plays
 * the logo of a licensed disc or sets up the display and runs the menu (shell_run_frame_loop).
 * Differences from v1.1: debugging printfs, no BIOS version banner, no SystemError for a bad CD
 * controller, the lighting set-up of the menu background (menu_init_cube etc., menuinit.c) and
 * the CD player stopped before the menu; shell_set_post_code is empty.
 */
#include "common.h"

typedef struct {
    int w[0x1C];
} SPRITE;

typedef struct {
    int count;
    SPRITE spr[2][0x80];
} SPRLIST;

extern void InitHeap(), audio_init_mixer(), audio_open_sound_bank(), jingle_catch_up_script1();
extern void logo_run_until_done(), ResetGraph(), cdp_install_event_handlers(), printf();
extern int cdp_check_disc_status();
extern void audio_send_startup_notes(), cdp_remove_event_handlers(), PadInit(), PadStop();
extern void sio_init_port(), sio_enable_port(), SetDefDrawEnv(), PutDispEnv(), SetGraphDebug();
extern void fx_init_gte(), A_2F(), sio_disable_port(), cdp_stop(), menu_init_display_buffers();
extern void cdp_clear_flags(), cdp_init_state(), menu_init_cube(), menu_init_light_matrix(), menu_init_cube_prims();
extern int sio_get_status(), cdp_read_toc(), menu_poll_frame();
extern void SetDispMask(), audio_mute_all(), jingle_set_flag(), spu_set_input_volume();
extern void gfx_flip_display_buffer(), gfx_submit_buffer(), menu_setup_screen();
extern void obj_update_and_draw_all(), spr_add_to_ot_by_depth(), DrawSync(), cdp_poll_events();
extern void mc_update_screen(), mc_continue_copy(), obj_stub(), notps_build_text_sprites();
extern void intro_run_scene(), notps_fade_in(), VSync();
extern int disc_check_license(), strcmp(), jingle_step_script2();

int menu_prev_pad = 0;
int menu_anim_prev = 0;           /* (anim.c: the animation's previous value) */
char *disp_cur_buffer = 0;

extern int cdp_disc_unidentified, cdp_lid_open, cdp_licensed_disc, cdp_audio_disc, cdp_unused_e44;
extern int mc_card_icon_count, shell_unused_e54, cdp_left_player, menu_pad, disp_buffer_index;
extern int shell_exit_flag, menu_current_screen;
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
} MENUWORK;

extern MENUWORK menu_work;
extern int menu_btn_a_count, menu_pending_screen, menu_cube_shown, menu_frame_count;
extern char disp_buffers[], disc_license_text[];

void shell_run_frame_loop();
int shell_check_disc_and_show_logo();

#define DISP_BUF1       0x96A8          /* (0x96A8-byte display buffers) */

int shell_main()
{
    int status;                         /* (printed, never set) */

    shell_exit_flag = 0;
    InitHeap(0x80166000, 0x20000);
    audio_init_mixer();
    audio_open_sound_bank();
    jingle_catch_up_script1();
    logo_run_until_done(0);
    ResetGraph(3);
    cdp_install_event_handlers();
    cdp_disc_unidentified = 1;
    cdp_lid_open = 1;
    cdp_licensed_disc = 0;
    cdp_audio_disc = 0;
    shell_exit_flag = 0;
    cdp_left_player = 0;
    if (cdp_check_disc_status(1) >= 0) {
        printf("max() : cdRom() = %02x\n", status);
        if (cdp_licensed_disc != 0) {
            audio_send_startup_notes();
            if (shell_check_disc_and_show_logo(1) < 0) {
                cdp_licensed_disc = 0;
                cdp_disc_unidentified = 0;
                cdp_audio_disc = 0;
            }
            cdp_remove_event_handlers();
            return 0;
        }
    }
    PadInit(0);
    sio_init_port(0xF2000002, 0x1000, 0x1000);
    sio_enable_port(0xF2000002);
    ResetGraph(1);
    SetDefDrawEnv(disp_buffers + 0x5C, 0, 0, 640, 480);
    SetDefDrawEnv(disp_buffers + DISP_BUF1 + 0x5C, 0, 0, 640, 480);
    PutDispEnv(disp_buffers + 0x5C);
    PutDispEnv(disp_buffers + DISP_BUF1 + 0x5C);
    SetGraphDebug(1);
    fx_init_gte();
    mc_card_icon_count = 0;
    shell_unused_e54 = 0;
    shell_run_frame_loop();
    PadStop();
    ResetGraph(3);
    cdp_remove_event_handlers();
    return 0;
}

void shell_run_frame_loop()
{
    int unused;
    int n, i;

    i = sio_get_status(0xF2000002);
    printf("random seed is %d\n", i);
    while (i-- != 0) {
        A_2F();
    }
    sio_init_port(0xF2000002, 0, 0x2000);
    sio_disable_port(0xF2000002);
    cdp_clear_flags();
    menu_init_display_buffers(disp_buffers);
    cdp_init_state();
    if (cdp_disc_unidentified != 0 || cdp_lid_open != 0) {
        if (cdp_lid_open != 0) {
            cdp_unused_e44 = 0;
        }
        menu_cube_shown = 1;
        menu_work.btn_b.count = 0;
        menu_btn_a_count = 0;
        menu_pending_screen = 0;
    } else if (cdp_licensed_disc == 0 && cdp_audio_disc == 0) {
        menu_cube_shown = 0;
        menu_work.btn_b.count = 0;
        menu_btn_a_count = 0;
        menu_pending_screen = 4;
    } else if (cdp_audio_disc != 0) {
        SetGraphDebug(1);
        if (cdp_read_toc() != 0) {
            menu_cube_shown = 0;
            menu_work.btn_b.count = 0;
            menu_btn_a_count = 0;
            menu_pending_screen = 3;
        } else {
            menu_cube_shown = 1;
            menu_work.btn_b.count = 0;
            menu_btn_a_count = 0;
            menu_pending_screen = 0;
        }
    } else {
        menu_cube_shown = 1;
        menu_work.btn_b.count = 0;
        menu_btn_a_count = 0;
        menu_pending_screen = 0;
    }
    menu_init_cube(menu_work.cube.verts, 30);
    menu_init_light_matrix(menu_work.cube.normals);
    menu_init_cube_prims(disp_buffers, &menu_work.cube);
    menu_work.cube_angle_y = 0;
    menu_work.cube_angle_x = 0;
    SetDispMask(1);
    menu_frame_count = 0;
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
                SetGraphDebug(1);
                for (n = 0; n < 2; n++) {
                    gfx_flip_display_buffer(disp_buffers, &disp_cur_buffer, 1);
                    obj_update_and_draw_all(disp_cur_buffer);
                    for (i = 0; i < menu_work.btn_b.count; i++) {
                        if (menu_work.btn_b.spr[disp_buffer_index][i].w[0x1B] != 0x3FE) {
                            spr_add_to_ot_by_depth(disp_cur_buffer, &menu_work.btn_b.spr[disp_buffer_index][i]);
                        }
                    }
                    gfx_submit_buffer(disp_cur_buffer);
                }
                DrawSync(0);
                cdp_stop();
                cdp_poll_events();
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
            for (i = 0; i < menu_work.btn_b.count; i++) {
                if (menu_work.btn_b.spr[disp_buffer_index][i].w[0x1B] != 0x3FE) {
                    spr_add_to_ot_by_depth(disp_cur_buffer, &menu_work.btn_b.spr[disp_buffer_index][i]);
                }
            }
            gfx_submit_buffer(disp_cur_buffer);
        }
    }
    obj_stub();
}

char shell_license_ref_text[] = "          Licensed  by          Sony Computer Entertainment Inc.";

int shell_check_disc_and_show_logo(arg0)
    int arg0;
{
    if (disc_check_license() < 0) {
        return -1;
    }
    if (strcmp(disc_license_text, shell_license_ref_text) == 0) {
        printf("Strings Data is O.K.\n");
        notps_build_text_sprites(1);
    } else {
        return -1;
    }
    printf("Strings Data is Ready.\n");
    intro_run_scene(arg0);
    notps_fade_in();
    while (jingle_step_script2() == 1) {
        VSync(0);
    }
    ResetGraph(3);
    return 1;
}

void shell_set_post_code(arg0)
    unsigned char arg0;
{
}
