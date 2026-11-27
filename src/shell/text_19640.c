/*
 * shell: CD player screen and CD-ROM layer (asm/shell/text_19640.s, shell 0x80031640).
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

extern char D_8005BF88[];
extern char D_8005D868[];
extern char D_8006088C[];
extern char D_800623CC[];
extern Screen D_800665F4[];
extern int D_80066604;
extern char D_80066608;
extern char D_80066610;
extern int D_8006662C;
extern char D_8006666C;
extern int D_8006667C;
extern char D_800666BC[];
extern char D_800666D4[];
extern char D_800666EC[];
extern int D_800666F0;
extern int D_80066728;
/* this file's .data (ROM 0x4E970) */
int D_80066970 = 50;
static int D_80066974 = 0;
int D_80066978 = 0;
static int D_8006697C = 0;
int D_80066980 = 0;
int D_80066984 = 0;
int D_80066988 = 0;
int D_8006698C = 0;
char D_80066990[] = "System Controller ROM Version %02x/%02x/%02x %02x\n";
int D_800669C4 = 0;
int D_800669C8 = 1;
char D_800669CC[] = "<<cdPause() is Cancelled.>>\n";
char D_800669EC[] = "CdGetToc() is Cancelled !!\n";
char D_80066A08[] = "CdSetMode() is Cancelled !!\n";
extern int D_80066BE8;
extern int D_80066BEC;
extern int D_80079E34;
extern int D_80079E38;
extern int D_80079E3C;
extern int D_80079E40;
extern int D_80079E58;
extern int D_80079E64;
extern int D_80079E6C;
extern int D_80079E70;
extern int D_80079E74;
extern int D_80079E78;
extern int D_80079E7C;
extern int D_80079E80;
extern int D_80079E84;
extern int D_80079E88;
extern int D_80079E8C;
extern int D_80079E90;
extern int D_80079E94;
extern int D_80079E98;
extern int D_80079E9C;
extern int D_80079EA0;
extern int D_80079EA4;
extern int D_80079EA8;
extern int D_80079EAC;
extern unsigned char D_80079EB0;
extern unsigned char D_80079EB1;
extern int D_80079EB4;
extern int D_80079EB8;
extern int D_80079EBC;
extern int D_80079EC0;
extern int D_80079EC4;
extern int D_80079EC8;
extern int D_80079ECC;
extern int D_80079ED0;
extern unsigned char D_80079EE0[];
extern int D_80079EE8;
extern int D_80079EEC;
extern int D_80079EF0;
extern unsigned char D_80079EF4;
extern int D_80079EF8;
extern int D_80079EFC;
extern int D_80079F00;
extern Hook *D_80079F04;
/* this file's .bss (0x80079FA0) */
static int D_80079FA0;              /* unreferenced */
static int D_80079FA4;
static int D_80079FA8;
static int D_80079FAC;
static int D_80079FB0;
static int D_80079FB4;
static int D_80079FB8;
static int D_80079FBC;
static int D_80079FC0;
static int D_80079FC4;              /* unreferenced */
static int D_80079FC8;
static int D_80079FCC;
static int D_80079FD0;              /* unreferenced */
static int D_80079FD4;
static int D_80079FD8;
static int D_80079FDC;
static int D_80079FE0;
static int D_80079FE4;
static int D_80079FE8[2];           /* unreferenced */
static unsigned char D_80079FF0[101][3];
static unsigned char D_8007A120[32];
static unsigned char D_8007A140[8];
/* static: the two byte stores in cdp_init_state share one lui */
static char D_8007A148[2];
static int D_8007A14C;
static volatile int D_8007A150;     /* volatile: reloaded after every call in cdp_build_time_display */
static volatile int D_8007A154;
extern int D_800DFFB0;
extern char D_800DFFB4[];
extern char D_800E37B4[];
extern int D_800E6FB4;
extern char D_800E6FB8[];
extern char D_800E86E8[];
extern char D_800E8BB8[];
extern int D_800EA7B8;
extern int D_800EA7BC;
extern int D_800EA7C0;
extern char D_800EA7C4[];
extern char D_800EA834[];
extern char D_800ED12C;
extern int D_800ED130[];
extern int D_800ED134;
extern char D_800ED2C0[];
extern char D_800ED2C1;
extern unsigned char D_800ED2D0[];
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
extern char D_80079ED4[];
extern char D_80079ED8[];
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

    if (D_80079E6C != 4) {
        s = obj_get_sprite(obj_get_selected_id());
        spr_set_position(arg1, s->x + arg1->w / 2, s->y + arg1->h * 2 / 4);
        spr_add_to_ot_by_depth(arg0, arg1);
    }
}

void menu_set_screen_id(arg0)
    int arg0;
{
    D_80079E6C = arg0;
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
        func_8005A950(D_800666BC, 0x44);
    }
    out = func_8005A970(n);
    if (out == NULL) {
        func_8005A950(D_800666D4, n);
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
    vram_init(D_800665F4[n].f14, D_800665F4[n].f1C);
    obj_reset_all();
    if (n == 0) {
        obj_init_from_packed_image(&spr, D_8005BF88, 1);
    } else if (n == 3) {
        obj_init_from_packed_image(&spr, D_8006088C, 1);
    } else if (n == 1) {
        obj_init_from_packed_image(&spr, D_8005D868, 1);
    } else if (n == 4) {
        obj_init_from_packed_image(&spr, D_800623CC, 1);
    }
    scr = &D_800665F4[n];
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
                D_80079E64 = D_80079E64 == 0;
                spr_set_depth(obj_get_sprite(it->id), 0x3FE);
                D_80079E64 = D_80079E64 == 0;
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
    D_80079E6C = n;
    if (scr == &D_800665F4[3]) {
        D_80079EB8 = 0;
    }
    D_800E6FB4 = menu_build_buttons(scr->btnA, D_800E6FB8, D_800E8BB8);
    D_800DFFB0 = menu_build_buttons(scr->btnB, D_800DFFB4, D_800E37B4);
    menu_build_buttons(scr->btnC, D_800EA7C4, D_800EA834);
    spr_set_semi_trans(D_800EA7C4, 1);
    spr_set_semi_trans(D_800EA834, 1);
    ptr_init_cursor_sprites();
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
                D_800666F0 = b->order;
                obj_create_from_sprite(D_800666EC, sp);
            }
            util_copy_bytes(sp, dst, 0x70);
            idx++;
            b++;
            sp++;
            dst += 0x70;
        } while (b->data != NULL);
    }
    D_800EA7B8 = cnt;
    D_800EA7BC = idx - cnt;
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
        D_8006662C = 3;
        D_800EA7C0 = 1;
        if (D_80066728 == 0) {
            func_8005A9A0(1);
            func_8005A9B0();
            func_8005A9C0(0);
            func_8005A9D0();
            func_8005A9E0(1);
            D_80066728 = 1;
        }
    }
}

void menu_enter_cd_player(arg0)
    int arg0;
{
    if (arg0 & 0xF000F0) {
        cdp_check_disc_status(1);
        if (D_80079E40 != 0) {
            if (D_80079E38 == 0 && D_80079E34 == 0) {
                cdp_read_toc();
            }
        } else {
            D_80079EB1 = 0;
            D_80079EB0 = 0;
            D_80079E90 = 0;
        }
        D_80079EB8 = 0;
        D_80079E70 = 1;
        D_80079E58 = 0;
        cdp_reset_display_state();
        D_8006667C = 0xCB;
        D_800EA7C0 = 3;
    }
}

void menu_return_to_main(arg0)
    int arg0;
{
    if (arg0 & 0xF000F0) {
        D_80066604 = 2;
        D_800EA7C0 = 0;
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
        spr_set_depth(obj_get_sprite(0x11), 0x3FE);
        spr_set_depth(obj_get_sprite(0x12), 0x3FE);
        spr_set_depth(obj_get_sprite(0x13), 0x3FE);
        spr_set_depth(D_800E86E8 + D_80079E64 * 0x1C00, 0x3FE);
        spr_set_depth(obj_get_sprite(4), 4);
        spr_set_depth(obj_get_sprite(5), 5);
        obj_pop_selection();
        v = obj_get_selected_id();
        switch (v) {
        case 0xA:
            switch (D_80066BE8) {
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
            D_80066BEC = 0;
            break;
        }
        obj_select(D_80066BE8);
        while (obj_pop_selection() != -1) {
        }
        mc_refresh_cursor(0);
    }
}

void cdp_reset_display_state()
{
    D_80079FA4 = 0;
    D_80079FA8 = 0;
    D_80079FAC = 0x23;
    D_80079FB0 = 0;
    D_80079FB4 = 0;
    D_80079FB8 = 0;
    D_80079EAC = 0;
    if (D_80066978 == 0) {
        D_80066978 = 0x32;
    }
}

void cdp_set_time_mode(arg0)
    int arg0;
{
    D_80079FA4 = arg0;
}

int cdp_get_time_mode()
{
    return D_80079FA4;
}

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

    if (arg0 != D_80079FC0 || arg0 == 0xCC) {
        for (i = 0xC9; i < 0xD0; i++) {
            if (i != arg0) {
                spr_set_color(obj_get_sprite(i), 0xA, 0xA, 0xA);
                spr_set_size(obj_get_sprite(i + 0x64), 0x30, 0x30);
            }
        }
        spr_set_color(obj_get_sprite(arg0), 0xC8, 0xC8, 0xC8);
        spr_set_size(obj_get_sprite(arg0 + 0x64), 0x3C, 0x3C);
        D_80079E64 = D_80079E64 == 0;
        for (i = 0xC9; i < 0xD0; i++) {
            if (i != arg0) {
                spr_set_color(obj_get_sprite(i), 0xA, 0xA, 0xA);
                spr_set_size(obj_get_sprite(i + 0x64), 0x30, 0x30);
            }
        }
        spr_set_color(obj_get_sprite(arg0), 0xC8, 0xC8, 0xC8);
        spr_set_size(obj_get_sprite(arg0 + 0x64), 0x3C, 0x3C);
        D_80079E64 = D_80079E64 == 0;
        D_80079FC0 = arg0;
        if (i != 0xD0) ;
    }
}

void cdp_handle_transport_button(arg0)
    int arg0;
{
    int v;

    cdp_handle_pad_buttons(arg0);
    if (arg0 & 0xF000F0) {
        if (D_80079E38 == 0 && D_80079E34 == 0 && D_80079EB8 != 0) {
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

    D_80079E64 = D_80079E64 == 0;
    a = (Sprite *)obj_get_sprite_by_slot(obj_find_slot_by_id(arg0));
    D_80079E64 = D_80079E64 == 0;
    b = (Sprite *)obj_get_sprite_by_slot(obj_find_slot_by_id(arg0));
    if (arg0 >= 0x2B && arg0 < 0x2F) {
        if ((D_80066978 == 0x32 && D_80079FA4 != 3) || D_80079EB4 != 0) {
            spr_set_depth(a, 0x3FE);
            spr_set_depth(b, 0x3FE);
            return;
        }
    }
    if (arg1 == 0) {
        arg1 = 0x16;
        if ((D_80079FB4 != 2 && arg0 == 0x29) || arg0 == 0x2B) {
            spr_set_depth(a, 0x3FE);
            spr_set_depth(b, 0x3FE);
            return;
        }
    }
    if (D_80079FA4 == 2 && (arg0 == 0x29 || arg0 == 0x2A)) {
        spr_set_depth(a, 0x3FE);
        spr_set_depth(b, 0x3FE);
        return;
    }
    if (D_80079FA4 == 4 && D_80079FB4 == 2 && arg0 == 0x2A) {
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
    int idx;

    if (D_80079E6C == 3) {
        cdp_build_time_display(&t, D_80079FA4);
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
        idx = D_80079E6C != 3 ? t.f8 : 2;
        if (t.f2 == 0) {
            spr_set_position(D_800DFFB4 + D_80079E64 * 0x3800 + idx * 0x70, 0xB8, 0x5E);
            return;
        }
        if (t.f0 != 0) {
            spr_set_position(D_800DFFB4 + D_80079E64 * 0x3800 + idx * 0x70, 0xB8, 0x5E);
            return;
        }
        spr_set_position(D_800DFFB4 + D_80079E64 * 0x3800 + idx * 0x70, 0xDA, 0x5E);
    }
}

void cdp_update_transport_highlight()
{
    int sel;
    int pressed;
    struct { int btn, ptr_y, ptr_x, u1, u2; } v;

    if (D_80079E6C == 3) {
        sel = 0;
        switch (D_80066978) {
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
            if (D_80079E84 == 1) {
                sel = 0xCA;
            } else if (D_80079E84 == 2) {
                sel = 0xCE;
            }
            break;
        }
        pressed = 0;
        if (D_80066978 == 0x3A || D_80066978 == 0x3B) {
            ptr_poll_input(&v.ptr_x, &v.ptr_y, &v.btn);
            if (D_80066978 == 0x3A) {
                if (!(v.btn & 0xF000F0) && !(v.btn & 0x20002)) {
                    pressed = 1;
                }
            }
            if (D_80066978 == 0x3B) {
                if (!(v.btn & 0xF000F0) && !(v.btn & 0x10001)) {
                    pressed = 1;
                }
            }
            if (pressed != 0 && D_80079E8C == 0x33) {
                D_80066978 = 0x33;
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
    return D_80079FA8;
}

void cdp_cancel_digit_entry()
{
    if (D_80079FB4 == 2) {
        D_80079FB4 = 1;
        D_80079FC8 = -1;
    }
}

/*
 * CD player key handler: arg0 is the pad button mask, v the key pressed on the player's number
 * pad (1-20, 0x15 is the number-pad toggle). Digit entry (D_80079FB4), program list entry
 * (D_80079FB8), plain track select, and the 0x15 button that switches between the track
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
    if ((arg0 & 0xF000F0) && D_80079E38 == 0 && D_80079E34 == 0) {
        v = obj_get_selected_id();
        if (v < 0x15) {
            if (D_80079FB4 != 0) {
                if ((D_80079FB8 != 0 && D_80079FBC == 0x63) || v >= 0xB) {
                    return;
                }
                if (v == 0xA) {
                    v = 0;
                }
                if (D_80079FC8 != -1) {
                    D_80079FCC = v;
                    v = D_80079FC8 * 10 + v;
                    if (D_80079EB1 < v) {
                    } else if (v >= D_80079EB0 && (D_80079FC8 != 0 || D_80079FCC != 0)) {
                        D_80079FC8 = -1;
                    }
                } else {
                    D_80079FC8 = v;
                    if (D_80079EB1 < v * 10) {
                        D_80079FC8 = -1;
                        v = 0;
                    } else {
                        D_80079EAC = D_80079FA4;
                        D_80079FA4 = 4;
                        D_80079EA8 = v * 10;
                        D_80079FB4 = 2;
                        cdp_update_time_display();
                    }
                }
            }
            if (D_80079FB8 != 0) {
                if (D_80079FB4 == 0) {
                    if (v >= D_80079EB0 && v <= D_80079EB1) {
                        if (D_80079FBC == 0) {
                            for (i = D_80079EB0; i <= D_80079EB1; i++) {
                                if (i >= 0x15) {
                                    break;
                                }
                                cdp_set_track_button_scale(i, 8);
                            }
                        }
                        if (D_80079FBC < 0x63) {
                            if (v < 0x15) {
                                cdp_set_track_button_scale(v, 0x28);
                            }
                            D_80079FBC++;
                            D_800ED130[D_80079FBC] = v;
                            cdp_add_track_to_program_time(v);
                        }
                    }
                } else if (D_80079FB4 != 0 && D_80079FC8 == -1) {
                    if (v != 0 && D_80079FBC < 0x63) {
                        D_80079FBC++;
                        D_800ED130[D_80079FBC] = v;
                        cdp_add_track_to_program_time(v);
                        if (D_80066978 != 0x34) {
                            D_80079EA8 = v;
                            D_80079E90 = v;
                        }
                        D_80079FB4 = 1;
                        D_80079FA4 = D_80079EAC;
                        cdp_update_time_display();
                    }
                }
            } else if (D_80079FB0 == 0 && v >= D_80079EB0 && v <= D_80079EB1) {
                if (D_80079FB4 == 0) {
                    i = D_80079EB0;
                    while (i < v) {
                        cdp_set_track_button_scale(i, 8);
                        i++;
                    }
                    for (i = v; i <= D_80079EB1; i++) {
                        if (i >= 0x15) {
                            break;
                        }
                        cdp_set_track_button_scale(i, 0x28);
                    }
                    cdp_select_track(v);
                    if (D_80066978 == 0x34) {
                        D_80079E9C = v;
                        cdp_queue_play_current(1);
                    } else {
                        cdp_play_track(D_800ED130[v]);
                    }
                } else if (D_80079FB4 != 0 && D_80079FC8 == -1) {
                    cdp_select_track(v);
                    D_80079EA8 = v;
                    D_80079FB4 = 1;
                    D_80079FA4 = D_80079EAC;
                    if (D_80066978 == 0x34) {
                        D_80079E9C = v;
                        cdp_queue_play_current(1);
                    } else {
                        cdp_play_track(D_800ED130[v]);
                    }
                }
            }
        } else if (v == 0x15 && D_80079FB0 == 0 && D_80079EB1 >= 0x15) {
            if (D_80079FB4 != 0) {
                D_80079FB4 = 0;
                D_80079FA4 = D_80079EAC;
                D_80079EA8 = 0;
                for (i = 1; i != 0x15; i++) {
                    if (D_80079EB1 >= i) {
                        cdp_set_track_button_scale(i, 8);
                        spr_set_depth(obj_get_sprite(i), 3);
                    }
                }
                i = 1;
                if (D_80079EB0 >= 2) {
                    do {
                        spr_set_depth(obj_get_sprite(i), 0x3FE);
                        i++;
                    } while (i < D_80079EB0);
                }
                if (D_80079FB8 != 0) {
                    for (i = D_80079E9C; i < D_80079FBC + 1; i++) {
                        if (D_800ED130[i] >= 0x15) {
                            ; /* compiled out */
                        } else {
                            cdp_set_track_button_scale(D_800ED130[i], 0x28);
                        }
                    }
                } else {
                    for (i = D_80079E9C; i < D_80079EB1; i++) {
                        if (i < 0x15) {
                            cdp_set_track_button_scale(D_800ED130[i], 0x28);
                        }
                    }
                }
                spr_set_depth(obj_get_sprite(0xA), 3);
                spr_set_depth(obj_get_sprite(0x16), 0x3FE);
            } else {
                D_80079FB4 = 1;
                D_80079FC8 = -1;
                D_80079FCC = 0;
                for (i = 1; i != 0xB; i++) {
                    cdp_set_track_button_scale(i, 0x28);
                    spr_set_depth(obj_get_sprite(i), 3);
                }
                for (i = 0xB; i != 0x15; i++) {
                    cdp_set_track_button_scale(i, 8);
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
        if (D_80079E6C == 3) {
            D_80079E64 = D_80079E64 == 0;
            spr_set_size(obj_get_sprite(arg0 + 0x64), arg1, arg1);
            D_80079E64 = D_80079E64 == 0;
            spr_set_size(obj_get_sprite(arg0 + 0x64), arg1, arg1);
        }
    }
}

void cdp_select_track(arg0)
    int arg0;
{
    D_80079E9C = arg0;
    D_80079E90 = D_800ED130[arg0];
    D_80079E94 = 0;
    D_80079E98 = 0;
    D_80079EA0 = 0;
    D_80079EA4 = 0;
    D_80079E80 = 0;
    D_80079E84 = 0;
    D_80079E88 = 0;
}

void cdp_update_ui()
{
    int i;

    if (D_80079E6C == 3) {
        if (D_80079FB0 != 0) {
            if (D_80079FB0 != D_80079FD4) {
                cdp_set_display_digit(0x33, 0x20);
            }
        } else if (D_80079FB8 != 0) {
            if (D_80079FB8 != D_80079FD8) {
                cdp_set_display_digit(0x33, 0x21);
            }
        } else if (D_80079FB0 != D_80079FD4 || D_80079FB8 != D_80079FD8) {
            cdp_set_display_digit(0x33, 0x1F);
        }
        if (D_80079FA8 != D_80079FDC) {
            switch (D_80079FA8) {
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
        D_80079FD4 = D_80079FB0;
        D_80079FD8 = D_80079FB8;
        D_80079FDC = D_80079FA8;
        if (D_80079E7C++ == 0xB4 && D_80066978 == 0x32) {
            D_80079FA4 = 3;
            cdp_cycle_time_display();
        }
        if (D_80079EB8 == 0) {
            if (D_80079EB1 < 0x15) {
                spr_set_depth(obj_get_sprite(0x15), 0x3FE);
            } else {
                spr_set_depth(obj_get_sprite(0x15), 3);
            }
            if (D_80079E70 != 0) {
                D_80079E70 = 0;
            }
            cdp_set_display_digit(0x33, 0x1F);
            cdp_highlight_transport_button(0xCC);
            cdp_update_transport_highlight();
            D_80079EB8 = 1;
            cdp_set_report_mode(2);
            if (D_80079E38 == 0) {
                D_80066978 = 0x32;
                D_80079E90 = 0;
                D_80079E94 = 0;
                D_80079E98 = 0;
                D_80079EA0 = 0;
                D_80079EA4 = 0;
                D_80079FA4 = 3;
                D_80079FBC = 0;
                D_80079E9C = 0;
                cdp_update_time_display();
                D_80079E7C = 0;
            }
            for (i = 1; i < D_80079EB0; i++) {
                cdp_set_track_button_scale(i, 8);
                spr_set_depth(obj_get_sprite(i), 0x3FE);
            }
            for (i = D_80079EB0; i <= D_80079EB1; i++) {
                if (i >= 0x15) {
                    break;
                }
                cdp_set_track_button_scale(i, 0x28);
                spr_set_depth(obj_get_sprite(i), 3);
            }
            for (i = 1; i < D_80079E9C; i++) {
                cdp_set_track_button_scale(D_800ED130[i], 8);
            }
            for (i = D_80079EB1 + 1; i < 0x15; i++) {
                cdp_set_track_button_scale(i, 8);
                spr_set_depth(obj_get_sprite(i), 0x3FE);
            }
            if (D_80079FB8 != 0) {
                for (i = 1; i != 0x15; i++) {
                    cdp_set_track_button_scale(i, 8);
                }
                for (i = 1; i < D_80079FBC + 1; i++) {
                    cdp_set_track_button_scale(D_800ED130[i], 8);
                }
                for (i = D_80079E9C; i < D_80079FBC + 1; i++) {
                    cdp_set_track_button_scale(D_800ED130[i], 0x28);
                }
            }
        }
    }
}

int cdp_get_ui_ready()
{
    return D_80079EB8;
}

void cdp_set_ui_ready(arg0)
    int arg0;
{
    D_80079EB8 = arg0;
}

int cdp_get_last_button()
{
    return D_80079FAC;
}

int cdp_get_digit_entry_state()
{
    return D_80079FB4;
}

void cdp_handle_mode_button(arg0)
    int arg0;
{
    int v;

    cdp_handle_pad_buttons(arg0);
    if ((arg0 & 0xF000F0) && D_80079E38 == 0 && D_80079E34 == 0 && D_80079EB8 != 0) {
        v = obj_get_selected_id();
        D_80079FAC = v;
        switch (v) {
        case 0x1F:
            cdp_clear_play_mode_if_set();
            break;
        case 0x20:
            if (D_80079FB0 == 0) {
                D_80079FB4 = 0;
                if (D_80079FA4 == 4) {
                    D_80079FA4 = D_80079EAC;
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
    if (D_80079FB0 != 0 || D_80079FB8 != 0) {
        if (D_80079FA4 == 4) {
            D_80079FA4 = D_80079EAC;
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
    D_80079FB0 = 0;
    D_80079FB8 = 0;
    D_80079FBC = 0;
    cdp_reset_program_time();
    D_80079FB4 = 0;
    cdp_set_report_mode(0);
    list = D_800ED130;
    D_80079E9C = list[D_80079E9C];
    for (arg0 = 1; arg0 < D_80079EB0; arg0++) {
        D_800ED130[arg0] = 0;
        cdp_set_track_button_scale(arg0, 8);
        spr_set_depth(obj_get_sprite(arg0), 0x3FE);
    }
    for (arg0 = D_80079EB0; arg0 <= D_80079EB1; arg0++) {
        D_800ED130[arg0] = arg0;
        if (arg0 < 0x15) {
            cdp_set_track_button_scale(arg0, 0x28);
            spr_set_depth(obj_get_sprite(arg0), 3);
        }
        spr_set_depth(obj_get_sprite(0x16), 0x3FE);
    }
    if (D_80066978 == 0x33 || D_80066978 == 0x34) {
        for (arg0 = 1; arg0 < D_80079E9C; arg0++) {
            if (arg0 >= 0x15) {
                break;
            }
            cdp_set_track_button_scale(D_800ED130[arg0], 8);
        }
    } else {
        D_80079E9C = 0;
    }
    cdp_update_time_display();
}

void cdp_enable_shuffle()
{
    D_80079FB0 = 1;
    if (D_80079FA8 != 2) {
        D_80079FA8 = 0;
    }
    if (D_80079FA4 == 2) {
        D_80079FA4 = 0;
    }
    if (D_80079FB8 != 0) {
        D_80079FB8 = 0;
    }
    cdp_shuffle_tracks(0);
}

/* NON_MATCHING: 183/199 insns; the ROM gives i to s0 and the strength-reduced D_800ED130 walker to s1 (ours the reverse) and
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

    for (i = 1; i < D_80079EB0; i++) {
        D_800ED130[i] = 0;
        cdp_set_track_button_scale(i, 8);
        spr_set_depth(obj_get_sprite(i), 0x3FE);
    }
    for (i = D_80079EB0; i <= D_80079EB1; i++) {
        D_800ED130[i] = i;
        if (i < 0x15) {
            cdp_set_track_button_scale(i, 0x28);
            spr_set_depth(obj_get_sprite(i), 3);
        }
    }
    spr_set_depth(obj_get_sprite(0x16), 0x3FE);
    lo = D_80079EB0;
    hi = D_80079EB1;
    n = hi - lo + 1;
    for (i = 0; i < n; i++) {
        rnd[i] = func_8005A930(n);
        n = D_80079EB1 - D_80079EB0 + 1;
    }
    for (j = lo; j <= hi; j++) {
        best = 0;
        for (k = 1; k < n; k++) {
            if (rnd[k] - rnd[best] > 0) {
                best = k;
            }
        }
        out[j] = D_800ED130[best + lo];
        rnd[best] = 0;
    }
    if (arg0 == 0 && (D_80066978 == 0x33 || D_80066978 == 0x34)) {
        for (j = lo; j <= hi; j++) {
            if (D_80079E90 == out[j]) {
                out[j] = out[lo];
                out[lo] = D_80079E90;
                break;
            }
        }
        D_80079E9C = lo;
    } else {
        D_80079E9C = 0;
    }
    for (j = lo; j <= hi; j++) {
        D_800ED130[j] = out[j];
    }
    cdp_update_time_display();
}

void cdp_cycle_time_display()
{
    if (D_80066978 == 0x32) {
        if (D_80079FA4 == 3) {
            D_80079E90 = 0;
            D_80079FA4 = 0;
            cdp_update_time_display();
        } else {
            D_80079FA4 = 3;
            cdp_update_time_display();
        }
    } else {
        switch (++D_80079FA4) {
        case 1:
            break;
        case 2:
            if (D_80079FB0 != 0) {
                D_80079FA4 = 0;
            }
            break;
        case 0:
        default:
            D_80079FA4 = 0;
            break;
        }
        if (D_80066978 == 0x34) {
            cdp_update_time_display();
        }
    }
}

void cdp_enable_program_mode()
{
    int i;
    int sel;

    D_80079FB0 = 0;
    if (D_80079FA8 != 2) {
        D_80079FA8 = 0;
    }
    if (D_80079FA4 == 4) {
        D_80079FA4 = D_80079EAC;
    }
    if (D_80079FB8 == 0) {
        D_80079FB8 = 1;
        D_80079FBC = 0;
        cdp_reset_program_time();
        if (D_80079E9C == 0) {
            sel = D_80079EB0;
        } else {
            sel = D_800ED130[D_80079E9C];
        }
        D_80079E9C = 1;
        for (i = 0; i < 100; i++) {
            D_800ED130[i] = 0;
        }
        if (D_80066978 == 0x33 || D_80066978 == 0x34) {
            cdp_add_track_to_program_time(sel);
            if (D_80079FB4 == 0) {
                for (i = D_80079EB0; i <= D_80079EB1; i++) {
                    if (i >= 0x15) {
                        break;
                    }
                    cdp_set_track_button_scale(i, 8);
                }
                cdp_set_track_button_scale(sel, 0x28);
            }
            D_80079FBC++;
            D_800ED130[D_80079FBC] = sel;
        }
    }
    cdp_update_time_display();
}

void cdp_cycle_repeat_mode()
{
    switch (++D_80079FA8) {
    case 1:
        if (D_80079FB0 != 0 || D_80079FB8 != 0) {
            cdp_set_display_digit(0x34, 0x36);
            cdp_set_display_digit(0x37, 0x22);
            D_80079FA8 = 2;
        } else {
            cdp_set_display_digit(0x34, 0x35);
            cdp_set_display_digit(0x37, 0x22);
        }
        cdp_set_report_mode(1);
        break;
    case 2:
        if (D_80079FB8 == 0 && D_80079FB0 == 0) {
            cdp_set_report_mode(0);
        }
        cdp_set_display_digit(0x34, 0x36);
        cdp_set_display_digit(0x37, 0x22);
        break;
    case 0:
    default:
        D_80079FA8 = 0;
        if (D_80079FB8 == 0 && D_80079FB0 == 0) {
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
        D_80066604 = 3;
        D_800EA7C0 = 0;
        cdp_stop();
        cdp_poll_events();
        D_80066970 = 0x32;
        D_80066978 = 0x32;
        D_80079E78 = 0;
        D_80079E58 = 1;
    }
}

int cdp_get_shuffle_flag()
{
    return D_80079FB0;
}

int cdp_get_program_flag()
{
    return D_80079FB8;
}

int cdp_get_program_count()
{
    return D_80079FBC;
}

void cdp_set_program_count(arg0)
    int arg0;
{
    D_80079FBC = arg0;
}

void cdp_handle_pad_buttons(arg0)
    int arg0;
{
    if (D_80079E38 == 0) {
        if (D_80079E34 == 0) {
            if (D_80079EB8 != 0) {
                if (arg0 & 0x08000800) {
                    if (D_80066978 == 0x33) {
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

    if (D_80079E6C == 3) {
        D_80079EB1 = 0;
        D_80079EB0 = 0;
        for (i = 1; i != 0x15; i++) {
            cdp_set_track_button_scale(i, 8);
            spr_set_depth(obj_get_sprite(i), 0x3FE);
        }
        spr_set_depth(obj_get_sprite(0x15), 0x3FE);
        spr_set_depth(obj_get_sprite(0x16), 0x3FE);
        D_80079E9C = 0;
        cdp_reset_display_state();
        cdp_update_time_display();
    }
}

/* Adjusts the time-display offsets D_80079FE0/FE4 by the difference between track arg0 and
 * its successor; the offsets are updated in place (uopt promotes them to a0/a1). */
void cdp_add_track_to_program_time(arg0)
    unsigned int arg0;
{
    struct {
        unsigned char f0, f1, f2, f3, f4;
    } t;
    int mins;
    int secs;

    if (arg0 == D_80079EB1) {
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
    D_80079FE4 += secs;
    D_80079FE0 += mins;
    if (D_80079FE4 >= 0x3C) {
        D_80079FE4 -= 0x3C;
        D_80079FE0 += 1;
    }
    if (D_80066978 != 0x32) {
        return;
    }
    if (D_80079FB4 == 2) {
        return;
    }
    D_80079E90 = arg0;
    D_80079EA0 = D_80079FE0;
    D_80079EA4 = D_80079FE4;
    cdp_update_time_display();
}

void cdp_reset_program_time()
{
    D_80079FE0 = 0;
    D_80079FE4 = 0;
    if (D_80066978 != 0x34) {
        D_80079E90 = 0;
    }
}

int cdp_get_program_minutes()
{
    return D_80079FE0;
}

int cdp_get_program_seconds()
{
    return D_80079FE4;
}

void cdp_get_track_start_time(buf, idx)
    char *buf;
    int idx;
{
    buf[1] = ((idx / 10) << 4) | (idx % 10);
    buf[3] = D_80079FF0[idx][0];
    buf[4] = D_80079FF0[idx][1];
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

    if (D_80079E38 != 0 || D_80079E34 != 0) {
        buf[1] = 0;
        buf[2] = 1;
        buf[0] = 0;
        buf[3] = 0;
        buf[4] = 0;
        return;
    }
    switch (mode) {
    case 0:
        if (D_80066978 == 0x33 || D_80066978 == 0x3A || D_80066978 == 0x3B || D_80066978 == 0x34 ||
            D_80066978 == 0xA) {
            idx = D_80079EEC;
            track = D_80079E90;
            if (D_80079E80 != 0) {
                mins = 0;
                secs = 0;
                if (D_80066978 == 0x34) {
                    D_80079EA0 = 0;
                    D_80079EA4 = 0;
                }
            } else {
                mins = D_80079EA0;
                secs = D_80079EA4;
            }
            if (idx == 0) {
                secs += 1;
            }
        } else if (cdp_get_program_flag() != 0 && D_80066978 == 0x32) {
            idx = D_80079EEC;
            track = D_80079E90;
            mins = D_80079EA0;
            secs = D_80079EA4;
        } else if (cdp_get_shuffle_flag() != 0 && D_80066978 == 0x32) {
            D_80079E94 = 0;
            D_80079E98 = 0;
            D_80079E90 = 0;
            track = 0;
            D_80079EEC = 1;
            idx = 1;
            mins = 0;
            secs = 0;
        } else {
            if (D_80079E9C == 0) {
                track = 0;
            } else {
                track = D_800ED130[D_80079E9C];
            }
            idx = 1;
            mins = 0;
            secs = 0;
        }
        buf[0] = 0;
        break;
    case 1:
        idx = D_80079EEC;
        track = D_80079E90;
        if (D_80066978 == 0x34) {
            if (D_80079E80 != 0) {
                D_80079EA0 = 0;
                mins = 0;
                secs = 0;
                D_80079EA4 = 0;
            } else if (track == D_80079EB1) {
                mins = cdp_bcd_to_int(D_80079FF0[0][0]) - D_80079E94;
                secs = cdp_bcd_to_int(D_80079FF0[0][1]) - D_80079E98;
            } else {
                mins = cdp_bcd_to_int(D_80079FF0[D_800ED130[D_80079E9C] + 1][0]) - D_80079E94;
                secs = cdp_bcd_to_int(D_80079FF0[D_800ED130[D_80079E9C] + 1][1]) - D_80079E98;
            }
        } else if (track == D_80079EB1) {
            mins = cdp_bcd_to_int(D_80079FF0[0][0]) - D_80079E94;
            secs = cdp_bcd_to_int(D_80079FF0[0][1]) - D_80079E98;
        } else {
            if (D_80079E9C == 0 || D_80079EB4 != 0) {
                mins = 0;
                secs = 0;
            } else {
                mins = cdp_bcd_to_int(D_80079FF0[D_800ED130[D_80079E9C] + 1][0]) - D_80079E94;
                secs = cdp_bcd_to_int(D_80079FF0[D_800ED130[D_80079E9C] + 1][1]) - D_80079E98;
            }
        }
        buf[0] = 1;
        break;
    case 2: {
        int i;
        idx = D_80079EEC;
        track = D_80079E90;
        if (cdp_get_program_flag() != 0) {
            secs = 0;
            mins = 0;
            if (D_8007A14C != D_80079E9C) {
                D_8007A14C = D_80079E9C;
                D_8007A154 = 0;
                D_8007A150 = 0;
                for (i = 1; i < D_80079E9C; i++) {
                    if (D_80079EB1 == D_800ED130[i]) {
                        D_8007A150 = D_8007A150 + cdp_bcd_to_int(D_80079FF0[0][0])
                                - cdp_bcd_to_int(D_80079FF0[D_800ED130[i]][0]);
                        D_8007A154 = D_8007A154 + cdp_bcd_to_int(D_80079FF0[0][1])
                                - cdp_bcd_to_int(D_80079FF0[D_800ED130[i]][1]);
                    } else {
                        D_8007A150 = D_8007A150 + cdp_bcd_to_int(D_80079FF0[D_800ED130[i] + 1][0])
                                - cdp_bcd_to_int(D_80079FF0[D_800ED130[i]][0]);
                        D_8007A154 = D_8007A154 + cdp_bcd_to_int(D_80079FF0[D_800ED130[i] + 1][1])
                                - cdp_bcd_to_int(D_80079FF0[D_800ED130[i]][1]);
                    }
                }
            }
            if (D_80079E80 == 0) {
                mins = cdp_get_program_minutes() - D_8007A150;
                secs = cdp_get_program_seconds() - D_8007A154;
                mins = mins - D_80079E94 + cdp_bcd_to_int(D_80079FF0[D_800ED130[D_80079E9C]][0]);
                secs = secs - D_80079E98 + cdp_bcd_to_int(D_80079FF0[D_800ED130[D_80079E9C]][1]);
            }
        } else if (D_80066978 == 0x34 && D_80079E80 != 0) {
            mins = cdp_bcd_to_int(D_80079FF0[0][0])
                    - cdp_bcd_to_int(D_80079FF0[D_800ED130[D_80079E9C]][0]);
            secs = cdp_bcd_to_int(D_80079FF0[0][1])
                    - cdp_bcd_to_int(D_80079FF0[D_800ED130[D_80079E9C]][1]);
        } else {
            mins = cdp_bcd_to_int(D_80079FF0[0][0]) - D_80079E94;
            secs = cdp_bcd_to_int(D_80079FF0[0][1]) - D_80079E98;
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
            idx = D_80079EEC;
            for (j = 1; j <= cdp_get_program_count(); j++) {
                if (D_80079EB1 == D_800ED130[j]) {
                    mins = mins + cdp_bcd_to_int(D_80079FF0[0][0])
                            - cdp_bcd_to_int(D_80079FF0[D_800ED130[j]][0]);
                    secs = secs + cdp_bcd_to_int(D_80079FF0[0][1])
                            - cdp_bcd_to_int(D_80079FF0[D_800ED130[j]][1]);
                } else {
                    mins = mins + cdp_bcd_to_int(D_80079FF0[D_800ED130[j] + 1][0])
                            - cdp_bcd_to_int(D_80079FF0[D_800ED130[j]][0]);
                    secs = secs + cdp_bcd_to_int(D_80079FF0[D_800ED130[j] + 1][1])
                            - cdp_bcd_to_int(D_80079FF0[D_800ED130[j]][1]);
                }
            }
        } else {
            track = D_80079EB1 - D_80079EB0 + 1;
            idx = D_80079EEC;
            mins = cdp_bcd_to_int(D_80079FF0[0][0]);
            secs = cdp_bcd_to_int(D_80079FF0[0][1]);
        }
        buf[0] = 0;
        break;
    }
    case 4:
        track = D_80079EA8;
        idx = D_80079EEC;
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
    D_80079E38 = 1;
    D_80079E34 = 1;
    D_80079E3C = 0;
    D_80079E40 = 0;
    D_80079E78 = 0;
    D_80079E58 = 0;
    D_80079F00 = 0;
}

int cdp_check_disc_status(arg0)
    int arg0;
{
    D_80079EF0 = 0;
    D_80066970 = 0;
    D_80066974 = 5;
    if (cdp_wait_state(0x37, 6) == 0) {
        cdp_set_no_disc_state();
        cdp_reset_ui_for_no_disc();
        return 0;
    }
    if (D_80079EF4 & 0x10) {
        cdp_set_no_disc_state();
        cdp_reset_ui_for_no_disc();
        D_80066970 = 0;
        D_80066974 = 5;
        if (cdp_wait_state(0x37, 6) == 0) {
            cdp_set_no_disc_state();
            return 0;
        }
        if (D_80079EF4 & 0x10) {
            cdp_set_no_disc_state();
        } else {
            D_80079E38 = 0;
        }
    } else {
        D_80079E38 = 0;
    }
    if (arg0 != 0) {
        if (D_80079E38 == 0) {
            D_80066970 = 0;
            D_80066974 = 0x16;
            if (cdp_wait_state(0x38, 0x2D0) == 0) {
                cdp_set_no_disc_state();
                return 0;
            }
            if (D_80079EF0 == 0 && !(D_8007A140[1] & 0x80)) {
                D_80079E3C = 1;
                D_80079E34 = 0;
            } else if (D_80079EF0 != 0) {
                D_80079EF0 = 0;
            }
            if (D_8007A140[0] & 8) {
                if (D_8007A140[1] & 0x40) {
                    D_80079E34 = 1;
                } else if (D_8007A140[1] & 0x80) {
                    D_80079E34 = 0;
                    D_80079E3C = 0;
                }
                if (D_8007A140[1] & 0x10) {
                    D_80079E34 = 0;
                    D_80079E40 = 1;
                }
            }
        }
    }
    return 1;
}

/* (matched only when compiled alone until the file's other functions settled: uopt CSE'd
 * D_80079F04 after the ++ in the joined file, where the ROM reloads it) */
void cdp_install_event_handlers()
{
    D_80079F04 = (Hook *)func_8005A970(0x20);
    if (D_80079F04 != NULL) {
        D_80079F04->a = 0;
        D_80079F04->f1 = cd_irq_return;
        D_80079F04->f2 = cd_irq_handler;
        func_8005AA00(0, D_80079F04);
        D_80079F04++;
        D_80079F04->a = 0;
        D_80079F04->f1 = cd_irq_return2;
        D_80079F04->f2 = cd_dma_irq_handler;
        func_8005AA00(0, D_80079F04);
        D_80079F04++;
        D_80079EBC = func_8005AA10(0xF0000003, 0x10, 0x2000, 0);
        D_80079EC0 = func_8005AA10(0xF0000003, 0x20, 0x2000, 0);
        D_80079EC4 = func_8005AA10(0xF0000003, 0x40, 0x2000, 0);
        D_80079EC8 = func_8005AA10(0xF0000003, 0x80, 0x2000, 0);
        D_80079ECC = func_8005AA10(0xF0000003, 0x8000, 0x2000, 0);
        D_80079ED0 = func_8005AA10(0xF0000003, 0x200, 0x2000, 0);
        func_8005AA20(D_80079EBC);
        func_8005AA20(D_80079EC0);
        func_8005AA20(D_80079EC4);
        func_8005AA20(D_80079EC8);
        func_8005AA20(D_80079ECC);
        func_8005AA20(D_80079ED0);
        CD_init();
    }
}

void cdp_init_state()
{
    int i;

    D_80079EE8 = 0x25;
    menu_set_screen_id(0);
    D_80079EB4 = 0;
    D_80079EFC = 0;
    D_80066980 = 0;
    D_80079E70 = 0;
    D_80079E74 = 0;
    D_80079E78 = 0;
    D_80079E9C = 0;
    D_80079EB0 = 0;
    D_80079EB1 = 0;
    cdp_set_program_count(0);
    D_8006698C = 0;
    D_80066970 = 0x32;
    D_80066978 = 0x32;
    for (i = 0; i < 8; i++) {
        D_80079EE0[i] = 0;
    }
    D_8006697C = 0;
    for (i = 0; i < 0x20; i++) {
        D_8007A120[i] = 0;
    }
    for (i = 0; i < 8; i++) {
        D_8007A140[i] = 0;
    }
    D_8007A148[1] = 0;
    D_8007A148[0] = 0;
    D_80066984 = 0;
    D_80079E94 = 0;
    D_80079E98 = 0;
    D_80079EA0 = 0;
    D_80079EA4 = 0;
    D_8007A154 = 0;
    D_8007A150 = 0;
    D_8007A14C = 0;
    D_80079F00 = 0;
}

/* check the CD-ROM controller firmware date; returns -1 for a version older than 95/07/06 */
int cdp_check_controller_firmware()
{
    int i;

    *(int *)0xA000DFFC = 0;
    D_800ED2C0[0] = 0x20;
    D_800ED2C0[1] = 0;
    D_800ED2D0[0] = 0;
    D_800ED2D0[1] = 4;
    for (i = 0; i < D_800ED2D0[1]; i++) {
        D_800ED2D0[i + 2] = 0;
    }
    do {
        D_80066970 = 0;
        D_80066974 = 0x19;
        if (cdp_wait_state(0x3D, 0x3C) == 0) {
            continue;
        }
        if (D_80079EF0 != 0) {
            D_80079EF0 = 0;
            continue;
        }
        break;
    } while (1);
    func_8005A950(D_80066990, D_800ED2D0[0], D_800ED2D0[2], D_800ED2D0[3], D_800ED2D0[4]);
    if (D_800ED2D0[0] < 0x95) {
        return -1;
    }
    if (D_800ED2D0[0] == 0x95) {
        if (D_800ED2D0[2] < 7) {
            return -1;
        }
        if (D_800ED2D0[2] == 7 && D_800ED2D0[3] < 6) {
            return -1;
        }
    }
    *(int *)0xA000DFFC = 1;
    return 0;
}

void cdp_remove_event_handlers()
{
    D_80079F04--;
    func_8005AA30(0, D_80079F04);
    D_80079F04--;
    func_8005AA30(0, D_80079F04);
}

void cdp_set_report_mode(arg0)
    int arg0;
{
    int save;

    if (arg0 == 0) {
        D_80079EE8 = 0x25;
        D_80066984 = 0;
    } else if (arg0 == 1) {
        D_80079EE8 = 0x27;
        D_80066984 = 1;
        D_8006698C = 1;
    }
    save = D_80066970;
    D_80066970 = 0;
    D_80066974 = 0x11;
    if (cdp_wait_state(0x3E, 0xB4) == 0) {
        cdp_stop();
    }
    if (D_80079EF0 != 0) {
        D_80079EF0 = 0;
    }
    D_80066970 = save;
}

/* start the CD command for CD-ROM state `arg0` (retry wrappers below) */
void cdp_start_command(arg0)
    int arg0;
{
    D_80066970 = arg0;
    switch (arg0) {
    case 15:
        cdc_read_toc();
        return;
    case 20:
        cdc_play_bcd_track((unsigned char)D_80079EF8);
        D_80066978 = 0x33;
        D_80066970 = 0x33;
        D_80079EB4 = 2;
        D_80079E88 = 0;
        D_80066980 = 0;
        return;
    case 18:
        cdc_fast_forward();
        D_80066978 = 0x3A;
        D_80066970 = 0x3A;
        D_80066980 = 0;
        return;
    case 19:
        cdc_rewind();
        D_80066978 = 0x3B;
        D_80066970 = 0x3B;
        D_80066980 = 0;
        return;
    case 11:
        cdc_stop_cmd();
        D_80066978 = 0xB;
        return;
    case 10:
        cdc_pause();
        return;
    case 2:
        cdc_set_loc_track(D_800ED130[D_80079E9C]);
        return;
    case 24:
        cdc_set_loc_msf(D_80079ED4);
        return;
    case 13:
        cdc_send_cmd_13();
        return;
    case 17:
        cdc_set_mode(D_80079EE8);
        return;
    case 5:
        cdc_get_status(&D_80079EF4);
        return;
    case 22:
        cdc_get_media_status(D_8007A140, D_8007A148);
        return;
    case 23:
        cdc_send_cmd_23();
        return;
    case 9:
        cdc_pause_after_seek();
        D_80066980 = 0;
        return;
    case 4:
        cdc_send_cmd_with_ptr(D_80079ED8);
        return;
    case 25:
        cdc_test_command();
        return;
    }
}

/*
 * CD-ROM / event poller, run once per frame: handles the five libcd events (command complete,
 * data ready, end of track, error, ...), updates the position and track state, pops the
 * command queue D_8007A120 and refreshes the display.
 * NON_MATCHING: 5/1219 words. The frame now matches (st/fl are declared in the `func_8005AA40(D_80079ECC)`
 * block, which puts them below the function-scope slots as in the ROM). What is left: the ROM has
 * `li v0,0x3A` in the delay slot of the cdp_reset_ui_for_no_disc() call that ends the `st & 0x10` branch (a
 * dead write before the call; `return 0x3A` with an int return type puts it after the call, in the
 * delay slot of the branch to the epilogue, and a dead `a = 0x3A` is removed by uopt). `a`, `save`
 * and `unused[2]` are dead/spill locals that only fix the frame; `j` is a separate block-scope
 * variable for each queue loop so it gets a temp register instead of s1; D_8006697C/D_80066974 are
 * static (promoted in the tail, loop unrolled with the `<`-test) and D_80066970 is extern.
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

    if (func_8005AA40(D_80079EC0) == 1) {
        D_80066980 = 0;
        switch (D_80066970) {
        case 11:
            D_80066978 = 0x32;
            D_80066970 = 0x32;
            cdp_update_time_display();
            break;
        case 9:
        case 10:
            D_80066978 = 0x34;
            D_80066970 = 0x34;
            D_80079E80 = 0;
            cdp_update_time_display();
            break;
        case 15:
            D_80066970 = 0x36;
            break;
        case 2:
        case 24:
            D_80079E88 = 0;
            D_80066970 = 0x35;
            D_80079E80 = 0;
            switch (D_80079E8C) {
            case 0x32:
                D_80066974 = 0xB;
                break;
            case 0x34:
                D_80066970 = 0x34;
                D_80066978 = 0x34;
                break;
            case 0x33:
                D_80066974 = 0x14;
                break;
            case 0x3A:
                D_80066974 = 0x12;
                break;
            case 0x3B:
                D_80066974 = 0x13;
                break;
            }
            break;
        case 5:
            D_80066970 = 0x37;
            break;
        case 22:
            D_80066970 = 0x38;
            break;
        case 25:
            D_80066970 = 0x3D;
            break;
        case 4:
        case 13:
        case 17:
        case 23:
            D_80066970 = 0x3E;
            break;
        }
        if (D_8006697C != 0) {
            int j;

            D_80066980 = 1;
            cdp_start_command(D_8007A120[0]);
            for (j = 0; j < D_8006697C; j++) {
                D_8007A120[j] = D_8007A120[j + 1];
            }
            D_8006697C -= 1;
        }
    }
    if (func_8005AA40(D_80079EC4) == 1) {
        SYS_ExitCriticalSection();
        if (D_80066978 != 0x34) {
            if (D_80079EB4 != 0) {
                D_80079EB4 -= 1;
            }
            cdc_get_position(D_80079EE0);
            D_80079E90 = cdp_bcd_to_int(D_80079EE0[1]);
            D_80079EEC = cdp_bcd_to_int(D_80079EE0[2]);
            if (D_80079EE0[4] & 0x80) {
                D_80079EA0 = cdp_bcd_to_int(D_80079EE0[3]);
                D_80079EA4 = cdp_bcd_to_int(D_80079EE0[4] & 0x7F);
            } else {
                D_80079E94 = cdp_bcd_to_int(D_80079EE0[3]);
                D_80079E98 = cdp_bcd_to_int(D_80079EE0[4] & 0x7F);
            }
            if (D_80079E90 == 0) {
                D_80079EEC = 0;
                D_80079E94 = 0;
                D_80079E98 = 1;
                D_80079EA0 = 0;
                D_80079E90 = 1;
                D_80079EA4 = 1;
            }
            if (D_80079E90 != D_800669C8 && cdp_get_program_flag() == 0 && cdp_get_shuffle_flag() == 0 && cdp_get_repeat_mode() != 1) {
                D_80079E9C = D_80079E90;
                if (cdp_get_digit_entry_state() == 0) {
                    for (i = D_80079EB0; i < D_80079E90; i++) {
                        cdp_set_track_button_scale(i, 8);
                    }
                    for (i = D_80079E90; i < D_80079EB1; i++) {
                        cdp_set_track_button_scale(i, 0x28);
                    }
                }
            }
            if (cdp_get_time_mode() == 4 && D_80079EA8 % 10 != 0) {
                cdp_set_time_mode(D_80079EAC);
            }
            D_800669C8 = D_80079E90;
            D_800669C4 = D_80079E98;
        }
    }
    if (func_8005AA40(D_80079EC8) == 1) {
        if (cdp_get_repeat_mode() == 1) {
            if (D_80079E8C == 0x34) {
                cdp_queue_play_current(1);
                D_80079EA0 = 0;
                D_80079EA4 = 0;
                cdp_update_time_display();
            } else {
                cdp_play_track(D_800ED130[D_80079E9C]);
            }
        } else if (cdp_get_program_flag() != 0 && D_80079E9C >= cdp_get_program_count()) {
            if (D_80079E84 == 2 || D_80066970 == 0x3B) {
                if (D_80066978 == 0x34) {
                    cdp_queue_play_current(1);
                } else {
                    cdp_play_track(D_800ED130[D_80079E9C]);
                }
            } else if (cdp_get_repeat_mode() == 2) {
                if (cdp_get_digit_entry_state() == 0) {
                    for (i = 1, n = cdp_get_program_count(); i <= n; i++) {
                        cdp_set_track_button_scale(D_800ED130[i], 0x28);
                    }
                }
                D_80079E9C = 1;
                if (D_80066978 == 0x34) {
                    cdp_queue_play_current(1);
                } else {
                    cdp_play_track(D_800ED130[1]);
                }
            } else if (D_80079E9C == cdp_get_program_count()) {
                cdp_stop();
            }
            if (cdp_get_digit_entry_state() == 0) {
                if (D_80079E84 == 1) {
                    for (i = 1, n = cdp_get_program_count(); i <= n; i++) {
                        cdp_set_track_button_scale(D_800ED130[i], 0x28);
                    }
                }
            }
        } else if (D_80079E9C >= D_80079EB1 && cdp_get_program_flag() == 0) {
            if (cdp_get_repeat_mode() == 2) {
                if (cdp_get_shuffle_flag() != 0) {
                    if (D_80079E84 != 2 && D_80066970 != 0x3B) {
                        save = D_80066978;
                        cdp_shuffle_tracks(1);
                        D_80079E9C = D_80079EB0;
                        if (save == 0x34) {
                            cdp_queue_play_current(1);
                        } else {
                            cdp_play_track(D_800ED130[D_80079E9C]);
                        }
                    } else {
                        cdp_play_track(D_800ED130[D_80079E9C]);
                    }
                } else {
                    D_80079E9C = D_80079EB0;
                    if (D_80066978 == 0x34) {
                        cdp_queue_play_current(1);
                    } else {
                        cdp_play_track(D_800ED130[D_80079E9C]);
                        if (cdp_get_digit_entry_state() == 0) {
                            for (i = D_80079EB0; i <= D_80079EB1; i++) {
                                cdp_set_track_button_scale(D_800ED130[i], 0x28);
                            }
                        }
                    }
                }
            } else if (cdp_get_shuffle_flag() != 0 && D_80079E84 == 2 && D_80066970 == 0x3B) {
                cdp_queue_play_current(1);
            } else {
                cdp_stop();
            }
            if (cdp_get_digit_entry_state() == 0) {
                if (D_80079E84 == 1) {
                    for (i = D_80079EB0; i <= D_80079EB1; i++) {
                        cdp_set_track_button_scale(D_800ED130[i], 0x28);
                    }
                }
            }
        } else {
            if (cdp_get_shuffle_flag() != 0 || cdp_get_program_flag() != 0) {
                if (D_80079E84 == 2 || D_80066970 == 0x3B) {
                    if (D_80079E8C == 0x34) {
                        cdp_queue_play_current(1);
                    } else {
                        cdp_play_track(D_800ED130[D_80079E9C]);
                    }
                } else {
                    if (cdp_get_digit_entry_state() == 0 && D_80079E9C != cdp_get_program_count()) {
                        for (i = D_80079E9C + 1; i <= cdp_get_program_count(); i++) {
                            found = 0;
                            if (D_800ED130[i] == D_800ED130[D_80079E9C]) {
                                found = 1;
                                break;
                            }
                        }
                        if (found == 0) {
                            if (D_800ED130[D_80079E9C] < 0x15) {
                                cdp_set_track_button_scale(D_800ED130[D_80079E9C], 8);
                            }
                        }
                    }
                    if (cdp_get_shuffle_flag() != 0) {
                        cdp_set_track_button_scale(D_800ED130[D_80079E9C], 8);
                    }
                    D_80079E9C += 1;
                    if (D_80079E8C == 0x34) {
                        cdp_queue_play_current(1);
                    } else {
                        cdp_play_track(D_800ED130[D_80079E9C]);
                    }
                }
            } else if (D_80079E84 == 1) {
                D_80079E9C += 1;
                cdp_start_fast_forward();
            } else if (D_80079E84 == 2 || D_80066970 == 0x3B) {
                if (D_80079E9C == 1) {
                    if (D_80079E8C == 0x34) {
                        cdp_queue_play_current(1);
                        D_80066988 = 1;
                    } else {
                        cdp_play_track(0);
                    }
                } else {
                    D_80079E9C -= 1;
                    cdp_start_rewind();
                }
            } else {
                cdp_set_track_button_scale(D_800ED130[D_80079E9C], 8);
                D_80079E9C += 1;
                cdc_play_bcd_track(0);
            }
        }
        D_8006698C = 1;
    }
    if (func_8005AA40(D_80079ECC) == 1) {
        unsigned char st;
        unsigned char fl;

        cd_get_error(&st, &fl);
        D_80079EF0 = 1;
        if (st & 0x10) {
            cdp_set_no_disc_state();
            D_80066980 = 0;
            D_8006697C = 0;
            if (D_80066970 == 0x16) {
                D_80066970 = 0x38;
            }
            if (D_80066970 == 0xF) {
                D_80066970 = 0x37;
            }
            if (D_80066970 == 0xB) {
                D_80066978 = 0x32;
            }
            if (D_80066970 == 0x33) {
                D_80066978 = 0x32;
            }
            cdp_reset_ui_for_no_disc();
            return;
        }
        if (st & 8) {
            if (D_80066970 == 0x16) {
                D_80066970 = 0x38;
                D_80066980 = 0;
            }
            if (fl & 0x80) {
                D_80079E34 = 0;
                D_80079E3C = 0;
            }
            if (fl & 0x40) {
                D_80079E34 = 1;
            }
            if (fl & 0x10) {
                D_80079E34 = 0;
                D_80079E40 = 1;
            }
        }
        if (st & 4) {
            D_80066980 = 0;
            if (fl & 8) {
                cdp_set_no_disc_state();
                D_8006697C = 0;
                if (D_80066970 == 0x16) {
                    D_80066970 = 0x38;
                } else if (D_80066970 == 0xF) {
                    D_80066970 = 0x37;
                } else if (D_80066978 != 0x32) {
                    cdp_reset_ui_for_no_disc();
                    D_80066970 = 0x32;
                    D_80066978 = 0x32;
                }
            } else if ((fl & 0x40) || (fl & 0x20) || (fl & 0x10)) {
                cdp_stop();
            }
        }
        if (st & 1) {
            D_80066980 = 0;
            if (fl & 0x80) {
                if (D_80066970 == 0xA) {
                    D_80066974 = 0xA;
                } else if (D_80066970 == 0xB) {
                    D_80066974 = 0xB;
                } else if (D_80066970 == 0x3A && D_80066978 == 0x3A) {
                    D_80066974 = 0x12;
                } else if (D_80066970 == 0x3B && D_80066978 == 0x3B) {
                    D_80066974 = 0x13;
                } else if (D_80066970 == 0x16) {
                    D_80079EF0 = 0;
                    D_80066974 = 0x16;
                }
            } else if (D_80066970 == 0x33) {
                D_80066974 = 0x14;
            }
        }
    }
    if (func_8005AA40(D_80079ED0) == 1) {
        D_80066980 = 0;
    }
    if (D_80066980 == 0 && D_8006697C != 0) {
        int j;

        D_80066980 = 1;
        cdp_start_command(D_8007A120[0]);
        for (j = 0; j < D_8006697C; j++) {
            D_8007A120[j] = D_8007A120[j + 1];
        }
        D_8006697C -= 1;
    }
    if (D_80066974 != 0) {
        if (D_80066980 != 0) {
            D_8007A120[D_8006697C] = D_80066974 & 0xFF;
            D_8006697C += 1;
        } else {
            D_80066980 = 1;
            cdp_start_command(D_80066974);
        }
        D_80066974 = 0;
    }
    cdp_update_transport_highlight();
    cdp_update_ui();
    if ((D_80066978 == 0x33 || D_80066978 == 0x34) && D_80079E38 != 0) {
        cdp_stop();
    }
    if (cdp_get_time_mode() == 4) {
        if (D_80066978 == 0x32 || D_80066978 == 0x33) {
            cdp_update_time_display();
        }
    } else if (D_80066978 != 0x32) {
        cdp_update_time_display();
    }
}

void cdp_queue_play_current(arg0)
    int arg0;
{
    if (D_80066978 == 0x34) {
        D_80079EFC = 1;
        D_80079E94 = cdp_bcd_to_int(D_80079FF0[D_800ED130[D_80079E9C]][0]);
        D_80079E98 = cdp_bcd_to_int(D_80079FF0[D_800ED130[D_80079E9C]][1]);
        D_80079EA0 = 0;
        D_80079EA4 = 0;
    }
    D_80079E88 = 1;
    D_80066974 = 2;
}

/* read the table of contents; returns 1 when the disc was read, 0 on timeout/error */
int cdp_read_toc()
{
    int unused;
    int i;
    unsigned char first;
    unsigned char last;

    D_80079E80 = 0;
    D_80079E84 = 0;
    D_80079E88 = 0;
    D_80079E8C = 0;
    D_80079EF8 = 0;
    D_80079EB4 = 0;
    cdp_reset_display_state();
    D_80066970 = 0;
    D_80066974 = 0xF;
    if (cdp_wait_state(0x36, 0x258) == 0) {
        return 0;
    }
    if (D_80079EF0 != 0) {
        D_80079EF0 = 0;
        return 0;
    }
    D_80079E78 = 1;
    D_80079E38 = 0;
    cdc_get_track_range(&first, &last);
    D_80079EB0 = first;
    D_80079EB1 = last;
    for (i = 0; i != 100; i++) {
        if (i < first || last < i) {
            D_800ED130[i] = 0;
        } else {
            D_800ED130[i] = i;
        }
    }
    D_80079E9C = 0;
    D_80079E90 = 0;
    D_80079EEC = 1;
    D_80079EA0 = 0;
    D_80079EA4 = 0;
    cdp_update_time_display();
    D_80079EE8 = 0x25;
    D_80066970 = 0;
    D_80066974 = 0x11;
    if (cdp_wait_state(0x3E, 0xB4) == 0) {
        cdp_stop();
    }
    if (D_80079EF0 != 0) {
        D_80079EF0 = 0;
        return 0;
    }
    D_80066970 = 0;
    D_80066974 = 0xB;
    if (cdp_wait_state(0x32, 0xB4) == 0) {
        cdp_stop();
    }
    if (D_80079EF0 != 0) {
        D_80079EF0 = 0;
        return 0;
    }
    D_80066970 = 0x32;
    D_80066978 = 0x32;
    return 1;
}

void cdp_toggle_pause()
{
    if (D_80066978 == 0x33) {
        D_80079E8C = 0x34;
        D_80066974 = 0xA;
        if (cdp_wait_state(0x34, 0x78) == 0) {
            func_8005A950(D_800669CC);
            cdp_stop();
        } else {
            if (D_80079EF0 != 0) {
                D_80079EF0 = 0;
            }
            if (D_80079E9C == 0) {
                if (cdp_get_program_flag() != 0) {
                    D_80079E9C = 1;
                } else if (cdp_get_shuffle_flag() != 0) {
                    D_80079E9C = D_80079EB0;
                } else {
                    D_80079E9C = D_80079EB0;
                }
                D_80079E90 = D_800ED130[D_80079E9C];
                cdp_set_time_mode(0);
                cdp_queue_play_current(1);
            }
        }
    } else if (D_80066978 == 0x34 || D_80066970 == 9) {
        if (D_80079EFC != 0) {
            cdp_play_track(D_800ED130[D_80079E9C]);
            D_80079EFC = 0;
        } else if (D_80079E84 != 0 || D_80079E8C == 0x34) {
            cdp_play_track(0);
        } else {
            cdp_play_track(D_800ED130[D_80079E9C]);
        }
    } else if (D_80066978 == 0x3A || D_80066978 == 0x3B) {
        D_80079E8C = 0x34;
        D_80079E80 = 0;
        D_80066974 = 0xA;
    } else if (D_80066978 == 0x32) {
        if (cdp_get_program_flag() != 0 && cdp_get_program_count() == 0) {
            cdp_reset_play_mode(1);
        }
        D_80079E8C = 0x34;
        D_80066974 = 9;
        if (cdp_wait_state(0x34, 0xB4) == 0) {
            cdp_stop();
            if (D_80079EF0 != 0) {
                D_80079EF0 = 0;
            }
        } else {
            if (D_80079E9C == 0) {
                if (cdp_get_program_flag() != 0) {
                    D_80079E9C = 1;
                } else if (cdp_get_shuffle_flag() != 0) {
                    D_80079E9C = D_80079EB0;
                } else {
                    D_80079E9C = D_80079EB0;
                }
                D_80079E90 = D_800ED130[D_80079E9C];
                cdp_set_time_mode(0);
            }
            cdp_queue_play_current(1);
            cdp_poll_events();
            D_80079E90 = D_800ED130[D_80079E9C];
            cdp_update_time_display();
        }
    }
}

void cdp_stop()
{
    int unused[2];
    int i;

    D_80079E9C = 0;
    D_80079E90 = 0;
    D_80079E94 = 0;
    D_80079E98 = 0;
    D_80079EA0 = 0;
    D_80079EA4 = 0;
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
                cdp_set_track_button_scale(D_800ED130[i], 0x28);
            }
        }
        if (D_80066978 == 0x32) {
            if (cdp_get_digit_entry_state() == 0) {
                for (i = 1; i != 0x15; i++) {
                    if (D_80079EB1 < i) {
                        break;
                    }
                    cdp_set_track_button_scale(i, 0x28);
                }
            }
            cdp_set_program_count(0);
            cdp_reset_program_time();
        }
    } else if (cdp_get_shuffle_flag() != 0) {
        if (D_80066978 == 0x32) {
            for (i = D_80079EB0; i < D_80079EB1; i++) {
                if (i >= 0x15) {
                    break;
                }
                cdp_set_track_button_scale(i, 0x28);
            }
        }
        cdp_shuffle_tracks(1);
        D_80079E9C = 0;
        D_80079E90 = 0;
    } else if (cdp_get_digit_entry_state() == 0) {
        for (i = D_80079EB0; i <= D_80079EB1; i++) {
            if (i >= 0x15) {
                break;
            }
            cdp_set_track_button_scale(D_800ED130[i], 0x28);
        }
    }
    D_80079E80 = 0;
    D_80079E84 = 0;
    D_80079E88 = 0;
    D_80079EB4 = 0;
    cdp_cancel_digit_entry();
    D_80079E8C = 0x32;
    D_80066974 = 0xB;
}

void cdp_play_track(arg0)
    unsigned int arg0;
{
    int v;
    int i;

    if (D_80066978 == 0x34 && D_80079EFC != 0) {
        arg0 = D_800ED130[D_80079E9C];
        D_80079EFC = 0;
    }
    if (arg0 != 0) {
        D_80079EA0 = 0;
        D_80079EA4 = 0;
    }
    D_80079EF8 = arg0;
    if (arg0 == 0) {
        if (cdp_get_program_flag() != 0) {
            if (D_80066978 == 0x32 || D_80066978 == 0xB) {
                D_80079EF8 = D_800ED130[1];
                D_80079E9C = 1;
                if (cdp_get_program_count() == 0) {
                    cdp_reset_play_mode(1);
                    D_80079EF8 = D_800ED130[1];
                    D_80079E9C = 1;
                }
            } else if (D_80066978 == 0x34 && D_80079E80 != 0) {
                D_80079EF8 = D_800ED130[D_80079E9C];
            }
        } else if (cdp_get_shuffle_flag() != 0) {
            if (D_80066978 == 0x32 || D_80066978 == 0xB) {
                if (D_80079E9C == 0) {
                    D_80079E9C = D_80079EB0;
                }
                D_80079EF8 = D_800ED130[D_80079E9C];
            } else if (D_80066978 == 0x34 && D_80079E80 != 0) {
                D_80079EF8 = D_800ED130[D_80079E9C];
            }
        } else if (D_80066978 == 0x32 || D_80066978 == 0xB) {
            if (D_80079E9C == 0) {
                D_80079E9C = D_80079EB0;
            }
            D_80079EF8 = D_800ED130[D_80079E9C];
            if (cdp_get_digit_entry_state() == 0) {
                for (i = D_80079EB0; i < D_80079E9C; i++) {
                    cdp_set_track_button_scale(i, 8);
                }
            }
        } else if (D_80066978 == 0x34 && D_80079E80 != 0) {
            D_80079EF8 = D_800ED130[D_80079E9C];
        }
    } else if (D_80066984 != 0) {
        D_8006698C = 1;
    }
    if (D_80066978 == 0x32) {
        cdp_set_time_mode(0);
    }
    D_80079E88 = 0;
    D_80079E84 = 0;
    D_80079E8C = 0x33;
    D_80079E80 = 0;
    D_80079EF8 = ((D_80079EF8 / 10) << 4) | (D_80079EF8 % 10);
    D_80066974 = 0x14;
}

/* the condition spans two lines: as1 then keeps the lbu before the lw as in the ROM */
void cdp_prev_track()
{
    int unused[3];
    int i;

    if (cdp_get_program_flag() != 0) {
        if (D_80079E9C > 0) {
            if (D_80066978 == 0x32 || (D_80066978 != 0x32 && D_80079EA4 == 0)) {
                if (cdp_get_repeat_mode() == 2 && D_80079E9C == 1) {
                    D_80079E9C = cdp_get_program_count();
                    if (cdp_get_digit_entry_state() == 0) {
                        for (i = 1; i < cdp_get_program_count(); i++) {
                            cdp_set_track_button_scale(D_800ED130[i], 8);
                        }
                    }
                } else if (D_80079E9C != 1) {
                    D_80079E9C -= 1;
                }
            }
            if (cdp_get_digit_entry_state() == 0) {
                cdp_set_track_button_scale(D_800ED130[D_80079E9C], 0x28);
            }
            D_80079E80 = 2;
        }
    } else if (cdp_get_shuffle_flag() != 0) {
        if (D_80066978 == 0x34) {
            D_80079E80 = 2;
            cdp_queue_play_current(1);
        }
    } else if (D_80079EB0 <
               D_80079E9C) {
        if (D_80066978 == 0x32) {
            D_80079E9C -= 1;
        } else if (D_80079EA4 == 0) {
            D_80079E9C -= 1;
        }
        if (cdp_get_digit_entry_state() == 0) {
            cdp_set_track_button_scale(D_800ED130[D_80079E9C], 0x28);
        }
        D_80079E80 = 2;
    } else if (D_80079E9C == D_80079EB0) {
        if (D_80066978 == 0x32) {
            D_80079E9C = 0;
        } else {
            D_80079E80 = 2;
        }
    }
    if (D_80066978 == 0x32) {
        if (cdp_get_program_flag() == 0 && cdp_get_shuffle_flag() == 0) {
            cdp_set_time_mode(0);
            cdp_update_time_display();
        }
    } else if (D_80066978 == 0x34) {
        cdp_queue_play_current(1);
    } else if (D_80066978 == 0x33) {
        cdp_play_track(D_800ED130[D_80079E9C]);
    }
    D_80079E90 = D_800ED130[D_80079E9C];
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
        if (D_80066978 != 0x32 && cdp_get_program_count() >= D_80079E9C) {
            if (cdp_get_repeat_mode() == 2 && D_80079E9C == cdp_get_program_count()) {
                D_80079E9C = 1;
                if (cdp_get_digit_entry_state() == 0) {
                    for (i = 1; i <= cdp_get_program_count(); i++) {
                        cdp_set_track_button_scale(D_800ED130[i], 0x28);
                    }
                }
            } else if (D_80079E9C != cdp_get_program_count()) {
                D_80079E9C += 1;
                moved = 1;
            }
            if (cdp_get_digit_entry_state() == 0 && D_80079E9C != cdp_get_program_count() + 1) {
                int found;

                i = D_80079E9C;
                for (; i <= cdp_get_program_count(); i++) {
                    found = 0;
                    if (D_800ED130[i] == D_800ED130[D_80079E9C - 1]) {
                        found = 1;
                        break;
                    }
                }
                if (found == 0) {
                    if (D_800ED130[D_80079E9C - 1] < 0x15) {
                        cdp_set_track_button_scale(D_800ED130[D_80079E9C - 1], 8);
                    }
                }
            }
            D_80079E80 = 1;
            if (D_80066978 == 0x33) {
                if (D_80079E90 == D_800ED130[D_80079E9C] && moved == 0) {
                    D_80079E80 = 0;
                } else {
                    cdp_play_track(D_800ED130[D_80079E9C]);
                }
            } else if (D_80066978 == 0x34) {
                cdp_queue_play_current(1);
                D_80079EA4 = 0;
            }
        }
    } else {
        if (cdp_get_shuffle_flag() != 0) {
            if (D_80066978 != 0x32 && D_80079E9C < D_80079EB1) {
                cdp_set_track_button_scale(D_800ED130[D_80079E9C], 8);
                D_80079E9C += 1;
                D_80079E80 = 1;
                if (D_80066978 == 0x33) {
                    cdp_play_track(D_800ED130[D_80079E9C]);
                } else if (D_80066978 == 0x34) {
                    cdp_queue_play_current(1);
                }
            }
        } else if (D_80079E9C < D_80079EB1) {
            if (cdp_get_digit_entry_state() == 0 && D_80079E9C != 0) {
                cdp_set_track_button_scale(D_800ED130[D_80079E9C], 8);
            }
            D_80079E9C += 1;
            D_80079E80 = 1;
            if (D_80066978 == 0x33) {
                cdp_play_track(D_800ED130[D_80079E9C]);
            } else if (D_80066978 == 0x34) {
                cdp_queue_play_current(1);
                cdp_update_time_display();
            } else if (D_80066978 == 0x32) {
                cdp_set_time_mode(0);
                cdp_update_time_display();
            }
        }
    }
    D_80079E90 = D_800ED130[D_80079E9C];
}

void cdp_start_fast_forward()
{
    if (D_80066978 != 0x34 && D_80066978 == 0x33) {
        D_80079E84 = 1;
        D_80066974 = 0x12;
    }
}

void cdp_start_rewind()
{
    if (D_80066978 != 0x34 && D_80066978 == 0x33) {
        D_80079E8C = 0x33;
        D_80079E84 = 2;
        D_80066974 = 0x13;
    }
}

void cdc_read_toc()
{
    int i;

    i = 0x19;
    SYS_ExitCriticalSection();
    while (--i > 0 && CdGetToc(D_80079FF0) == 0) {
    }
    if (i == 0) {
        func_8005A950(D_800669EC);
    }
}

void cdc_set_loc_track(arg0)
    int arg0;
{
    int i;

    i = 0xa;
    SYS_ExitCriticalSection();
    while (--i > 0 && cd_cmd_seekp(D_80079FF0[arg0]) == 0) {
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
        func_8005A950(D_80066A08);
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
    while (--i > 0 && cd_cmd_test(D_800ED2C0, D_800ED2D0) == 0) {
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

    D_80079EF0 = 0;
    for (i = 0; i < limit; i++) {
        cdp_poll_events();
        VSync(0);
        if (D_80066970 == want || D_80079EF0 != 0) {
            break;
        }
    }
    if (i >= limit) {
        D_80066980 = 0;
        D_80079EF0 = 0;
        return 0;
    }
    return 1;
}
