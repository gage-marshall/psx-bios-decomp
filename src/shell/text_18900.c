/*
 * shell: main-menu (memory card / CD player selector) housekeeping. menu_poll_frame is the
 * per-frame callback that polls the pad and card state, menu_poll_card_status the once-a-second card
 * status state machine, menu_init_display_buffers builds the two display buffers and the menu sprites,
 * menu_init_bg_polygon initialises the background polygon of one buffer.
 */
#include "common.h"

extern int D_8005AE50, D_8005AF04;
extern char D_8005AF10[], D_8005AF14[];
extern int D_80066978;
extern int D_80079E20, D_80079E30, D_80079E34, D_80079E38, D_80079E3C, D_80079E40, D_80079E44;
extern int D_80079E58, D_80079E5C, D_80079E68, D_80079E6C, D_80079E70, D_80079E74, D_80079E78;
extern int D_800EA7C0;

extern int shell_check_disc_and_show_logo();
extern void cdp_set_ui_ready();
extern void cdp_reset_ui_for_no_disc();
extern int cdp_check_disc_status();
extern void cdp_remove_event_handlers();
extern int cdp_read_toc();
extern void gfx_stop_frame_queue();
extern void gfx_set_hires_flag();
extern void obj_handle_keys();
extern void gfx_make_solid_image();
extern void gen_noise_image();
extern void gen_ring_image();
extern void ring_init();
extern void func_8004BF30(), func_8004BF50(), func_8004BFE4(), func_8004BFFC();
extern void func_8004ED4C();
extern void func_8004F398();
extern void func_8004F464();
extern void func_8004F51C();
extern void func_8005157C();
extern void func_8005161C();
extern void func_80051A1C();
extern void func_80057020();
extern void VSync();
extern void func_8005A06C();
extern void menu_poll_card_status();
extern void menu_init_bg_polygon();

int menu_poll_frame()
{
    menu_poll_card_status();
    if (D_80079E5C == D_8005AE50) {
        if (D_80079E6C != 1) {
            if (!(D_80079E5C & 0x50005000))
                obj_handle_keys(0);
        }
    } else if (D_8005AE50 == 0) {
        obj_handle_keys(D_80079E5C);
    }
    D_8005AE50 = D_80079E5C;
    return 0;
}

void menu_poll_card_status()
{
    if ((D_80079E6C == 0 || D_80079E6C == 3) && D_80079E74++ > 0x3C) {
        if (D_80079E6C == 3 && D_80066978 != 0x32) {
            D_8005AF04 = 0;
            return;
        } else {
            D_80079E74 = 0;
            cdp_check_disc_status(0);
            if (D_80079E38 != 0 && D_8005AF04 == 0) {
                cdp_reset_ui_for_no_disc();
                D_80079E78 = 0;
                D_8005AF04 = 1;
            } else if (D_80079E34 != 0) {
                D_8005AF04 = 0;
                cdp_check_disc_status(1);
            }
            if (D_80079E38 == 0 && D_80079E34 == 0 && D_80079E78 == 0 && cdp_check_disc_status(1) > 0) {
                if (D_80079E6C == 0) {
                    if (D_80079E3C != 0) {
                        if (D_80079E30 != 0)
                            func_80057020();
                        if (cdp_check_disc_status(1) > 0 && D_80079E3C != 0
                            && (VSync(0), func_8004ED4C(3), shell_check_disc_and_show_logo(0) > 0)) {
                            func_8005A06C();
                            D_80079E78 = 1;
                            D_80079E38 = 0;
                            D_80079E34 = 0;
                            VSync(0);
                            func_8004ED4C(3);
                            cdp_remove_event_handlers();
                            gfx_stop_frame_queue();
                            D_80079E68 = 1;
                            return;
                        }
                    } else if (D_80079E3C == 0 && D_80079E40 == 0) {
                        D_800EA7C0 = 4;
                        return;
                    } else if (D_80079E40 != 0 && D_80079E58 == 0 && cdp_read_toc() != 0) {
                        D_80079E44 = 0;
                        D_800EA7C0 = 3;
                        cdp_set_ui_ready(0);
                        D_80079E70 = 1;
                        return;
                    }
                } else if (D_80079E6C == 3 && cdp_read_toc() != 0) {
                    D_80079E44 = 0;
                    cdp_set_ui_ready(0);
                    D_80079E70 = 1;
                    return;
                }
            }
        }
    }
    if (D_80079E6C == 0 && D_80079E3C == 0 && D_80079E40 == 0 && D_80079E38 == 0
        && D_80079E34 == 0 && D_80079E58 != 0)
        D_800EA7C0 = 4;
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

    func_8004BFE4(0x140, 0xF0);
    func_8004BFFC(0x200);
    func_8004BF30(0, 0, 0);
    func_8004BF50(0x80, 0x80, 0xFF);
    gfx_set_hires_flag(1);
    func_8005157C(buf, 0, 0, 0x280, 0x1E0);
    func_8005157C(buf + 0x1420, 0, 0, 0x280, 0x1E0);
    func_8005161C(buf + 0x5C, 0, 2, 0x280, 0x1DE);
    func_8005161C(buf + 0x147C, 0, 2, 0x280, 0x1DE);
    if (D_80079E20 != 0) {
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
    func_8004F464(buf);
    func_8004F464(buf + 0x1420);
    func_8004F51C(buf + 0x5C);
    func_8004F51C(buf + 0x147C);
    gen_noise_image(0x801A8800, 0x6C, 0x23, 0xEC);
    gen_noise_image(0x801AA800, 0x6C, 0x23, 0xEC);
    gen_noise_image(0x801AC800, 0x6C, 0x23, 0xEC);
    gen_noise_image(0x801AE800, 0x6C, 0x23, 0xEC);
    gen_noise_image(0x801B0800, 0x6C, 0x23, 0xEC);
    gen_noise_image(0x801B2800, 0x6C, 0x23, 0xEC);
    gen_ring_image(0x801B6800, 0x80, 0x78, 0x78, 0x3C, 0x3C, 0x3B, -0xC, -0xC, D_8005AF10, D_8005AF14);
    col[0] = 1; col[1] = 0x1A; col[2] = 0xD;
    col2[0] = 2; col2[1] = 0xFF; col2[2] = 0x8F;
    gen_ring_image(0x801BE800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, col, col2);
    col[0] = 1; col[1] = 1; col[2] = 0x8C;
    col2[0] = 1; col2[1] = 1; col2[2] = 0xFF;
    gen_ring_image(0x801C0800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, D_8005AF10, D_8005AF14);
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
    func_8004F464(buf);
    func_8004F398(buf + 0x1070);
    func_8004F464(buf + 0x1420);
    func_8004F398(buf + 0x2490);
    *(char *)(buf + 0x1437) = 0;
    *(char *)(buf + 0x17) = 0;
    func_8004F464(buf);
    func_8004F464(buf + 0x1420);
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
    func_80051A1C(&buf->bg);
    buf->bg.b0 = 0x20;
    buf->bg.r0 = 0;
    buf->bg.g0 = 0;
    setXYWH(&buf->bg, buf->clip.x, buf->clip.y, 0x280, 0x1E0);
    ring_init(buf->sprite, 0x100, 0x140, 0xF0, 0x122, 0x122, 0, 0, D_8005AF10, D_8005AF14);
}
