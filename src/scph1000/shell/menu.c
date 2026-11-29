/*
 * shell (v1.0J): main-menu housekeeping, the v1.0 shell's revision of menu.c (see
 * src/shell/menu.c). menu_poll_frame polls the pad (holding a button on the CD player's track
 * button 0xFB repeats it every other frame), menu_poll_card_status is the once-a-second disc
 * state machine; v1.0 also switches the menu background (menu_cube_shown, menu_work.bg_mode,
 * menu_work.bg_phase: menuinit.c) when it changes screens, and prints a line before a game starts.
 */
#include "common.h"

int menu_hold_count = 0;
int menu_unused_af00 = 0;
int menu_nodisc_ui_done = 0;

extern int menu_prev_pad, menu_pad, cdp_play_state;
extern int cdp_disc_unidentified, cdp_lid_open, cdp_licensed_disc, cdp_audio_disc, cdp_unused_e44;
extern int cdp_left_player, shell_exit_flag, menu_current_screen, cdp_just_entered;
extern int menu_disc_poll_counter, cdp_disc_handled;
extern int menu_pending_screen, menu_cube_shown;

/* the menu's work area (menuinit.c) */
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
} SPRITE;

typedef struct {
    int count;
    SPRITE spr[2][0x80];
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
} MENUWORK;

extern MENUWORK menu_work;

extern int PadRead(), obj_get_selected_id(), cdp_check_disc_status(), cdp_read_toc();
extern int shell_check_disc_and_show_logo();
extern void cdp_hold_track_button(), obj_handle_keys(), cdp_set_ui_ready();
extern void cdp_reset_ui_for_no_disc(), cdp_remove_event_handlers(), ResetGraph(), PadStop();
extern void SetGraphDebug(), printf();
void menu_poll_card_status();

int menu_poll_frame()
{
    menu_prev_pad = menu_pad;
    menu_pad = PadRead(0);
    menu_poll_card_status();
    if (menu_pad == menu_prev_pad) {
        if (menu_pad & 0x50005000) {
            if (menu_current_screen == 3 && obj_get_selected_id() == 0xFB) {
                if (++menu_hold_count >= 2) {
                    cdp_hold_track_button(menu_pad);
                    menu_hold_count = 0;
                }
            }
        } else {
            obj_handle_keys(0);
        }
    } else if (menu_prev_pad == 0) {
        obj_handle_keys(menu_pad);
    }
    return 0;
}

/* the ROM reloads menu_current_screen after the poll counter store and in the last block (the
 * v1.1 code, whose logo call is an if, gets those reloads by itself; here uopt would keep it in
 * $a0 from the first test on): those two reads are volatile */
void menu_poll_card_status()
{
    if ((menu_current_screen == 0 || menu_current_screen == 3) && menu_disc_poll_counter++ > 0x3C) {
        if (*(volatile int *)&menu_current_screen == 3 && cdp_play_state != 0x32) {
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
                        printf("Game!! Game !!\n");
                        PadStop();
                        ResetGraph(3);
                        shell_check_disc_and_show_logo(0);
                        cdp_disc_handled = 1;
                        cdp_lid_open = 0;
                        cdp_disc_unidentified = 0;
                        ResetGraph(3);
                        cdp_remove_event_handlers();
                        shell_exit_flag = 1;
                        return;
                    } else if (cdp_licensed_disc == 0 && cdp_audio_disc == 0) {
                        SetGraphDebug(1);
                        menu_pending_screen = 4;
                        menu_cube_shown = 0;
                        menu_work.bg_phase = 0;
                        return;
                    } else if (cdp_audio_disc != 0 && cdp_left_player == 0) {
                        SetGraphDebug(1);
                        if (cdp_read_toc() != 0) {
                            cdp_unused_e44 = 0;
                            menu_pending_screen = 3;
                            menu_cube_shown = 0;
                            menu_work.bg_phase = 0;
                            menu_work.bg_mode = 3;
                            cdp_set_ui_ready(0);
                            cdp_just_entered = 1;
                            return;
                        }
                    }
                } else if (menu_current_screen == 3) {
                    SetGraphDebug(1);
                    if (cdp_read_toc() != 0) {
                        cdp_unused_e44 = 0;
                        cdp_set_ui_ready(0);
                        cdp_just_entered = 1;
                        return;
                    }
                }
            }
        }
    }
    if (*(volatile int *)&menu_current_screen == 0 && cdp_licensed_disc == 0 && cdp_audio_disc == 0 && cdp_lid_open == 0
        && cdp_disc_unidentified == 0 && cdp_left_player != 0) {
        SetGraphDebug(1);
        menu_pending_screen = 4;
        menu_cube_shown = 0;
        menu_work.bg_phase = 0;
    }
}
