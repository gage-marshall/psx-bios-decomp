/*
 * shell: pointer/pad input for the main menu. Reads the pad (or mouse, pad type 0x12) from the
 * raw pad buffers at D_80083E70, keeps a cursor position clamped to a rectangle
 * (ptr_set_bounds sets the rectangle, ptr_set_position moves the cursor), hit-tests the cursor
 * against the on-screen buttons (array of 0x688-byte records at D_80110F08 holding two
 * sprites each) and produces a pad-like button word in D_80079E5C (0xF000F0 = "cancel").
 * Many of the small functions are empty stubs (debug hooks compiled out of the retail build).
 */
#include "common.h"

struct Sprite {
    char pad0[0x20];
    short x20;
    short y22;
    char pad24[4];
    short x28;
    short y2A;
    char pad2C[4];
    short x30;
    short y32;
    char pad34[4];
    short x38;
    short y3A;
    char pad3C[6];
    short cx;       /* 0x42 */
    short cy;       /* 0x44 */
    short w;        /* 0x46 */
    short h;        /* 0x48 */
    char pad4A[0x10];
    short offx;     /* 0x5A */
    short offy;     /* 0x5C */
    char pad5E[0x0E];
    int flag;       /* 0x6C */
};

struct Button {
    int type;
    int id;
    char pad08[0x0C];
    int w;          /* 0x14 */
    int h;          /* 0x18 */
    char pad1C[0x10];
    int flags;      /* 0x2C */
    char pad30[4];
    int (*func)();  /* 0x34 */
    char pad38[4];
    struct Sprite spr[2];
    char pad[0x688 - 0x3C - 0xE0];
};

struct Pad {
    unsigned char status;
    unsigned char type;
    unsigned char b2;
    unsigned char b3;
    signed char b4;
    signed char b5;
    char pad[0x1A];
};

extern void menu_draw_pointer_sprite();
extern void mc_refresh_cursor();
extern void mc_select_entry();
extern void spr_init_from_tim();
extern void spr_set_position();
extern void spr_set_depth();
extern void spr_set_color();
extern void spr_set_semi_trans();
extern void spr_set_shade_tex();
extern void spr_add_to_ot_by_depth();
extern void obj_select();
extern int obj_get_selected_id();
extern struct Button *obj_get_sprite();
extern void func_8005A9C0();
extern void func_8005AB80();
extern void func_8005AB90();
extern void ptr_start_press_anim();
extern void ptr_reset_state();
extern void ptr_set_bounds();
extern void ptr_set_position();
extern void ptr_debug_stub_14();
extern void ptr_debug_stub_10();
extern void ptr_debug_stub_9();
extern void ptr_debug_stub_8();
extern void ptr_debug_stub_11();
extern void ptr_debug_stub_7();
extern void ptr_debug_stub_15();
extern void ptr_draw_cursor();
extern int ptr_read_pad();
extern int ptr_poll_input();
extern int ptr_hit_test_buttons();
extern int ptr_check_hot_buttons();
extern int cdp_exit_to_main_menu();
extern int mc_handle_pad_no_card();
extern int mc_handle_pad_cursor();

extern int D_80066BF0;
/* this file's .data (ROM 0x4EC90) */
static int D_80066C90 = 0;          /* unreferenced */
int D_80066C94 = 0;
int D_80066C98 = 0;
int D_80066C9C = 0;
int D_80066CA0 = 0;
int D_80066CA4 = 0;
int D_80066CA8 = 0;
int D_80066CAC = 0;
int D_80066CB0 = 0x40;
int D_80066CB4 = 0x40;
char D_80066CB8[0x240] = {          /* a TIM image: 4bpp with a CLUT */
    0x10, 0x00, 0x00, 0x00, 0x08, 0x00, 0x00, 0x00, 0x2C, 0x00, 0x00, 0x00, 0x00, 0x00, 0xE0, 0x01,
    0x10, 0x00, 0x01, 0x00, 0xFF, 0x7F, 0x65, 0x2C, 0x0E, 0x7D, 0xCB, 0x64, 0xA9, 0x4C, 0x66, 0x38,
    0xED, 0x6C, 0xAA, 0x54, 0x88, 0x44, 0xAA, 0x58, 0x30, 0x7D, 0x73, 0x7D, 0x95, 0x7D, 0x7B, 0x7E,
    0x9F, 0x7F, 0x00, 0x00, 0x0C, 0x02, 0x00, 0x00, 0x80, 0x02, 0x00, 0x00, 0x08, 0x00, 0x20, 0x00,
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0x22, 0x22, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0x2F, 0xBB, 0x6A, 0xF4, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xB2, 0xCC, 0x62, 0x14, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xB2, 0xDE, 0x32, 0x18, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xB2, 0xAB, 0x76, 0x15, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xB2, 0xAB, 0x76, 0x15, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xB2, 0xAB, 0x76, 0x15, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xB2, 0xAB, 0x76, 0x15, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0x22, 0x22, 0x22, 0xB2, 0xAB, 0x76, 0x15, 0x22, 0x22, 0x22, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0x2F, 0xBB, 0xBB, 0xBB, 0xBB, 0xAB, 0x76, 0xB5, 0xBB, 0xBB, 0xAB, 0xF6, 0xFF, 0xFF,
    0xFF, 0xFF, 0xB2, 0xEC, 0xBB, 0xBB, 0xBB, 0xAB, 0x76, 0xBB, 0xBB, 0xBB, 0x2B, 0x83, 0xFF, 0xFF,
    0xFF, 0xFF, 0xB2, 0xDC, 0xAA, 0xAA, 0xAA, 0xAA, 0xA6, 0xAA, 0xAA, 0xAA, 0x6A, 0x59, 0xFF, 0xFF,
    0xFF, 0xFF, 0xA2, 0x22, 0x66, 0x66, 0x66, 0xA6, 0x66, 0x66, 0x66, 0x66, 0x36, 0x18, 0xFF, 0xFF,
    0xFF, 0xFF, 0x62, 0x36, 0x77, 0x77, 0x77, 0xAB, 0x76, 0x77, 0x77, 0x77, 0x87, 0x11, 0xFF, 0xFF,
    0xFF, 0xFF, 0x4F, 0x84, 0x55, 0x55, 0xB5, 0xAB, 0x76, 0x55, 0x55, 0x55, 0x15, 0xF1, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0x11, 0x11, 0x11, 0xB2, 0xAB, 0x76, 0x15, 0x11, 0x11, 0x11, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xB2, 0xAB, 0x76, 0x15, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xB2, 0xAB, 0x76, 0x15, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xB2, 0xAB, 0x76, 0x15, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xB2, 0xAB, 0x76, 0x15, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xB2, 0xAB, 0x76, 0x15, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xA2, 0x62, 0x83, 0x11, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0x6F, 0x93, 0x18, 0xF1, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0x58, 0x11, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF
};
int D_80066EF8 = 0;
int D_80066EFC = 0x1;
int D_80066F00 = 0;
int D_80066F04[3] = { 0, 0, 0 };
int D_80066F10 = 0;
int D_80066F14 = 0;
char *D_80066F18[1] = { D_80066CB8 };
int D_80066F1C = 0x1;
int D_80066F20 = 0;
int D_80066F24 = 0;
int D_80066F28 = 0;
int D_80066F2C = 0x280;
int D_80066F30 = 0x1e0;
int D_80066F34 = 0xa;
int D_80066F38 = 0xa;
int D_80066F3C = 0;
int D_80066F40 = 0x1;
extern int D_80079E5C;
extern int D_80079E64;
extern int D_80079E6C;
extern int D_80079F08;
extern char D_80083CA0[];
extern int D_80083D0C;
extern short D_80083D52;
extern short D_80083D54;
static struct Sprite *D_80083D80;
extern struct Sprite *D_80083D84;
extern int D_80083D88;
extern char D_80083D90[];
extern struct Sprite D_80083E00[];
extern struct Pad D_80083E70[];
extern char D_80083E90[];
typedef struct { char b[0x70]; } Spr;
extern Spr D_800EA7C4[];
extern struct Button D_80110F08[];
struct SpritePair { struct Sprite spr[2]; char pad[0x688 - 0xE0]; };
extern struct SpritePair D_80110F44[];   /* the object table's sprites (D_80110F08 + 0x3C), indexed separately */

/* swap the button-assignment bytes of two entries (e.g. cross <-> circle) */
void obj_flip_sprite_horizontal(p)
    unsigned char *p;
{
    unsigned char a, b, c, d, e, f, g, h;

    a = p[0x24]; b = p[0x2C]; p[0x2C] = a; p[0x24] = b;
    c = p[0x34]; d = p[0x3C]; p[0x3C] = c; p[0x34] = d;
    e = p[0x25]; f = p[0x2D]; g = p[0x35]; h = p[0x3D];
    p[0x2D] = e; p[0x25] = f; p[0x3D] = g; p[0x35] = h;
}

void ptr_set_cursor_sprite(n)
    int n;
{
    D_80066F20 = n;
}

void ptr_show_cursor()
{
    D_80066F1C = 1;
}

void ptr_hide_cursor()
{
    D_80066F1C = 0;
}

/* move the cursor, clamped to the rectangle */
void ptr_set_position(x, y)
    int x;
    int y;
{
    if (x < D_80066F24) {
        x = D_80066F24;
    } else if (x > D_80066F2C) {
        x = D_80066F2C;
    }
    if (y < D_80066F28) {
        y = D_80066F28;
    } else if (y > D_80066F30) {
        y = D_80066F30;
    }
    D_80066F34 = x;
    D_80066F38 = y;
}

int ptr_get_x()
{
    return D_80066F34;
}

int ptr_get_y()
{
    return D_80066F38;
}

/* decode raw pad `port`: dx/dy (mouse), button word (active-high); returns pad type or -1 */
int ptr_read_pad(port, dx, dy, buttons)
    int port;
    int *dx;
    int *dy;
    int *buttons;
{
    struct Pad *p;
    int ret;

    *dx = 0;
    *dy = 0;
    *buttons = 0;
    p = &D_80083E70[port];
    if (p->status != 0) {
        return -1;
    }
    switch (p->type & 0xF0) {
    case 0x10:
        if (p->type != 0x12) {
            ret = -1;
            break;
        }
        *dx = p->b4;
        *dy = p->b5;
        *buttons = 0;
        if (~p->b3 & 8) {
            *buttons |= 0x200020;
        }
        if (D_80079E6C == 1) {
            if (~p->b3 & 4) {
                *buttons |= 0x08000800;
            }
            if ((*buttons & 0xFFFF) == 0x820) {
                *buttons = 0xF000F;
            }
        }
        ret = p->type & 0xF0;
        if (D_80066EF8 == 1) {
            if (*buttons == 0) {
                D_80066EF8 = 0;
            } else {
                *buttons = 0;
                *dx = 0;
                *dy = 0;
            }
        }
        break;
    case 0x20:
    case 0x40:
        *buttons = (p->b2 << 8) | p->b3;
        *buttons = ~*buttons & 0xFFFF;
        ret = p->type & 0xF0;
        break;
    default:
        ret = -1;
        break;
    }
    return ret;
}

int ptr_poll_input(px, py, pbuttons)
    int *px;
    int *py;
    int *pbuttons;
{
    int dx;
    int dy;
    int d1;
    int d2;
    int buttons;
    int d3;
    int ret;
    int unused;

    ret = ptr_read_pad(0, &dx, &dy, &buttons);
    if (ret == -1) {
        ret = ptr_read_pad(1, &dx, &dy, &buttons);
    }
    if (D_80079F08 == 0) {
        unused = ret;
        ptr_set_position(D_80066F34 + dx, D_80066F38 + dy);
        *px = D_80066F34;
        *py = D_80066F38;
        *pbuttons = buttons;
    }
    return ret;
}

void ptr_debug_stub_1()
{
}

/* second empty stub (no symbol of its own in the ROM split) */
void ptr_debug_stub_2()
{
}

void ptr_debug_stub_3(a)
    int a;
{
}

void ptr_debug_stub_4(a)
    int a;
{
}

void ptr_debug_stub_5()
{
}

void ptr_debug_stub_6(a)
    int a;
{
}

void ptr_debug_stub_7()
{
}

void ptr_debug_stub_8()
{
}

void ptr_debug_stub_9()
{
}

void ptr_debug_stub_10(a)
    int a;
{
}

void ptr_debug_stub_11()
{
}

void ptr_debug_stub_12(a, b)
    int a;
    int b;
{
}

void ptr_debug_stub_13(a)
    int a;
{
}

void ptr_debug_stub_14(a)
    int a;
{
}

void ptr_debug_stub_15()
{
}

void ptr_draw_cursor(mode, arg)
    int mode;
    int arg;
{
    struct Sprite *s;
    int x, y;

    ptr_set_position(D_80066F34, D_80066F38);
    x = D_80066F34;
    y = D_80066F38;
    if ((mode == 0 && D_80066F1C == 1) || mode == 1) {
        s = &D_80083E00[D_80066F20];
        spr_set_position(s, x + s->offx, y + s->offy);
        spr_add_to_ot_by_depth(arg, &D_80083E00[D_80066F20]);
    }
}

/* NON_MATCHING: 8/53. Loop is `for (i = 0; i < 1; i++)` (the ROM's end pointer is D_80066F1C = D_80066F18 + 4: one iteration; the dead `move $2,$0` is the strength-reduced i = 0). Remaining: the ROM shares neither the constant 1 with the spr_set_shade_tex argument/compare (only the s->flag store uses the hoisted register, so it and the end pointer swap saved registers) */
int ptr_init_cursor_sprites()
{
    int i;

    ptr_debug_stub_9();
    ptr_debug_stub_8();
    ptr_debug_stub_11();
    ptr_debug_stub_7();
    for (i = 0; i < 1; i++) {
        spr_init_from_tim(&D_80083E00[i], D_80066F18[i], 0);
        spr_set_position(&D_80083E00[i], 200, 100);
        spr_set_semi_trans(&D_80083E00[i], 0);
        spr_set_shade_tex(&D_80083E00[i], 1);
        D_80083E00[i].flag = 1;
    }
    if (D_80079E6C != 1) {
        D_80079F08 = 0;
    }
    return 0;
}

/* set the cursor rectangle */
void ptr_set_bounds(x, y, w, h)
    int x;
    int y;
    int w;
    int h;
{
    D_80066F24 = x;
    D_80066F28 = y;
    D_80066F2C = x + w;
    D_80066F30 = y + h;
}

int ptr_init()
{
    ptr_reset_state();
    func_8005AB80(D_80083E70, 2, D_80083E90, 2);
    ptr_set_bounds(0, 8, 0x260, 0x1B0);
    ptr_set_position(0x50, 0x64);
    func_8005AB90();
    func_8005A9C0(0);
    return 0;
}

/*
 * Hit-test the cursor (x, y) against the buttons. Returns 1 when the cursor is over a
 * scroll arrow (*result = pad word), -2 when a pad press selected a "hot" handler, 0 for
 * nothing, -1 when a button handler was hit.
 */
/* NON_MATCHING: 61/269 (was 156): the handler calls pass only the first argument (bx, h, by already sit in $a1..$a3), and a dead `int unused[2]` gives the 0x58 frame. Remaining: register naming (ROM: walker $9, i $10, bx $5, 0x60/0x3FE in $12/$13, table in $31; ours i $5, bx $10, table $13, 0x60 in $31) */
int ptr_hit_test_buttons(x, y, hit, pad, result)
    int x;
    int y;
    struct Sprite **hit;
    int pad;
    int *result;
{
    struct Sprite *cur;
    struct Sprite *spr;
    int id;
    int type;
    int i;
    int bx;
    int by;
    int unused[2];

    if (D_80066F14 != 0) {
        D_80066F14 = 0;
        ptr_debug_stub_14(0);
    }
    id = obj_get_selected_id();
    for (i = 0;; i++) {
        if (D_80110F08[i].id != 0 && id == D_80110F08[i].id) {
            type = D_80110F08[i].type;
            break;
        }
    }
    if (D_80079E6C == 1 && D_80066EFC == 0) {
        if (x >= 0xB4 && type == 3) {
            *result = 0x20002000;
            return 1;
        }
        if (x < 0x1B5 && type == 4) {
            *result = 0x80008000;
            return 1;
        }
    }
    cur = &D_80083E00[D_80066F20];
    x += cur->h / 2;
    y += cur->w / 2;
    for (i = 0; i != 0x60; i++) {
        if (D_80110F08[i].id != 0 && D_80110F08[i].func != 0 && D_80110F08[i].spr[D_80079E64].flag != 0x3FE) {
            spr = &D_80110F44[i].spr[D_80079E64];
            bx = spr->cx - D_80110F08[i].w / 2;
            by = spr->cy - D_80110F08[i].h / 2;
            if (bx < x && x < bx + D_80110F08[i].w && by < y && y < by + D_80110F08[i].h) {
                if (id != D_80110F08[i].id && !(D_80110F08[i].flags & 0x20)) {
                    if (D_80079E6C == 3 && D_80110F08[i].id == 0x16) {
                        obj_select(10);
                    } else {
                        obj_select(D_80110F08[i].id);
                    }
                }
                *hit = spr;
                if (D_80110F08[i].func == mc_handle_pad_cursor) {
                    if (!(D_80110F08[i].flags & 0x20)) {
                        mc_refresh_cursor(1);
                        mc_select_entry(D_80110F08[i].id);
                    }
                } else if (D_80066F40 != 0) {
                    if (D_80110F08[i].func == mc_handle_pad_no_card && (pad & 0xF000F0)) {
                        ptr_start_press_anim();
                        return -2;
                    }
                    if (D_80110F08[i].func == cdp_exit_to_main_menu && (pad & 0xF000F0)) {
                        ptr_start_press_anim();
                        return -2;
                    }
                }
                return -1;
            }
        }
    }
    if (D_80079E6C == 1) {
        if (D_80066EFC == 0 && y >= 0x72 && y < 0x16B) {
            if (x >= 0x15 && x < 0xB3) {
                mc_select_entry(0);
            } else if (x >= 0x1A7 && x < 0x245) {
                mc_select_entry(1);
            }
        }
    }
    return 0;
}

/* pad-only version of the hit test: returns -2 when a "hot" handler was triggered by a press */
/* NON_MATCHING: 56/72 (was 54). `t = b->id` copy in both loops gets the size right (0x120); the ROM's first (dead) search loop ends each exit with `move $3,$0` and reloads the table address for the second loop, which we do not reproduce */
int ptr_check_hot_buttons(pad)
    int pad;
{
    int id;
    int i;
    struct Button *b;
    int t;

    if (D_80066F14 != 0) {
        D_80066F14 = 0;
        ptr_debug_stub_14(0);
    }
    id = obj_get_selected_id();
    for (b = D_80110F08, i = 0; (t = b->id) != 0 && id != t; b++) {
    }
    for (b = D_80110F08, i = 0; (t = b->id) != 0; b++) {
        if (id == t) {
            t = (int)b->func;
            if (t == (int)mc_handle_pad_no_card && (pad & 0xF000F0)) {
                ptr_start_press_anim();
                return -2;
            }
            if (t == (int)cdp_exit_to_main_menu && (pad & 0xF000F0)) {
                ptr_start_press_anim();
                return -2;
            }
        }
    }
    return 0;
}

void ptr_reset_bounds_full_screen()
{
    ptr_set_bounds(0, 8, 0x260, 0x1B0);
    ptr_set_position(0x64, 0x64);
    D_80066F00 = 2;
    D_80066EF8 = 1;
    D_80066EFC = 0;
}

void ptr_set_bounds_center_panel()
{
    struct Button *b;

    if (D_80066CA4 == 1) {
        D_80066CA4 = 0;
        spr_set_depth(D_80083CA0, 0x3FE);
        spr_set_position(D_80083CA0, D_80083D52, D_80083D54);
    }
    ptr_debug_stub_15();
    ptr_set_bounds(0xDE, 0x65, 0xAC, 0x107);
    b = obj_get_sprite(obj_get_selected_id());
    ptr_set_position(((struct Sprite *)b)->cx - 0xC, ((struct Sprite *)b)->cy - 0xC);
    D_80066EF8 = 1;
    D_80066EFC = 1;
}

void ptr_set_bounds_confirm_dialog()
{
    ptr_set_bounds(0xB2, 0xA8, 0x104, 0x78);
    if (D_80066BF0 == 6) {
        ptr_set_position(0x164, 0xE4);
    } else {
        ptr_set_position(0x104, 0xE4);
    }
    D_80066EF8 = 1;
    D_80066EFC = 0;
}

void ptr_set_bounds_card1_list()
{
    ptr_debug_stub_14(0);
    ptr_set_bounds(0x14, 0x71, 0xAE, 0xFA);
    ptr_set_position(0x6B, 0xEE);
    D_80066EF8 = 1;
    D_80066EFC = 0;
}

void ptr_set_bounds_card2_list()
{
    ptr_debug_stub_14(1);
    ptr_set_bounds(0x1A6, 0x71, 0xAE, 0xFA);
    ptr_set_position(0x1FD, 0xEE);
    D_80066EF8 = 1;
    D_80066EFC = 0;
}

int ptr_get_press_anim_timer()
{
    return D_80066CA8;
}

void ptr_start_press_anim()
{
    obj_get_selected_id();
    D_80083D80 = (struct Sprite *)D_80083D90;
    D_80066CA8 = 0x50;
}

void ptr_debug_stub_16()
{
}

/* poll the pad/mouse and compute the pad word D_80079E5C */
/* NON_MATCHING: 142/143, size 0x260 vs 0x23c. `hit` and `buttons` are one variable (the ROM keeps both in $a3); remaining: ROM hoists the load of buttons above the type test and has 8 more frame bytes (dead locals did not move it) */
void ptr_poll_pad(arg)
    int arg;
{
    int dx, dy;
    int buttons;
    int pad;
    int type;
    int res;

    if (D_80066CA8 <= 0) {
        if (D_80066CAC == 0) {
            type = ptr_poll_input(&dx, &dy, &buttons);
            D_80083D88 = type;
            if (type == 0x10) {
                D_80079E5C = buttons;
                res = ptr_hit_test_buttons(dx, dy, &D_80083D84, buttons, &pad);
                buttons = D_80079E5C;
                if (buttons == 0) {
                    D_80066F40 = 1;
                }
                if (res == 0) {
                    if (!(buttons & 0x08000800)) {
                        if (buttons != 0) {
                            D_80066F40 = 0;
                        }
                        buttons = 0;
                    }
                } else if (res == -2) {
                    D_80066CA8 = 0;
                    D_80066CAC = 0x40;
                    buttons = 0;
                } else if (res == 1 && buttons == 0) {
                    buttons = pad;
                }
                if (D_80066F40 == 0) {
                    buttons = 0;
                }
                if (D_80079E6C != 0) {
                    D_80079E5C = buttons;
                } else if (!(buttons & 0xF000F0)) {
                    D_80079E5C = buttons;
                } else {
                    D_80066CAC = 0x40;
                    D_80079E5C = 0;
                }
            } else if (type == -1) {
                D_80079E5C = buttons;
            } else {
                D_80079E5C = buttons;
                if (ptr_check_hot_buttons(buttons) == -2) {
                    D_80066CA8 = 0;
                    D_80066CAC = 0x40;
                    D_80079E5C = 0;
                    D_80083D84 = (struct Sprite *)obj_get_sprite(obj_get_selected_id());
                }
                if (D_80079E6C == 0 && (D_80079E5C & 0xF000F0)) {
                    D_80066CAC = 0x40;
                    D_80079E5C = 0;
                    D_80083D84 = (struct Sprite *)obj_get_sprite(obj_get_selected_id());
                }
            }
        }
    }
}

/* NON_MATCHING: ROM keeps x28/y2A as short temporaries and sign-extends them for the call (102/131) */
void ptr_update_press_anim_and_draw(arg)
    int arg;
{
    int n;
    int v;

    if (D_80079E6C != 4) {
        if (D_80066CA8 > 0) {
            D_80066CA8--;
            if (D_80066CA8 == 0) {
                D_80079E5C = 0xF000F0;
            } else if (D_80066CA8 % 10 == 0) {
                struct Sprite *s = D_80083D80;

                s->y32 = s->y32;
                s->x30 = s->x30;
                s->y22 = s->y22;
                s->x20 = s->x20;
                s->y3A--;
                s->x28--;
                s->y2A++;
                s->x38--;
                ptr_debug_stub_10(arg, s->x28, s->y2A, s->x30);
            } else {
                ptr_debug_stub_10(arg);
            }
        } else if (D_80066CAC != 0) {
            D_80066CAC -= 2;
            v = (D_80066CAC * 2 - 8) & 0x7F;
            spr_set_color(D_80083D84, v, v, v);
            if (D_80066CAC <= 0) {
                D_80079E5C = 0xF000F0;
                spr_set_color(D_80083D84, 0x80, 0x80, 0x80);
            }
        } else {
            ptr_debug_stub_10(arg);
            if (D_80083D88 == 0x10) {
                ptr_draw_cursor(0, arg);
            } else if (D_80083D88 != -1) {
                menu_draw_pointer_sprite(arg, &D_800EA7C4[D_80079E64]);
            }
        }
    }
}

/* D_80066F04..F0C: one initialised array in the original (shared lui) */
void ptr_reset_state()
{
    D_80066EF8 = 0;
    D_80066EFC = 1;
    D_80066F00 = 0;
    D_80066F04[0] = 0;
    D_80066F04[1] = 0;
    D_80066F04[2] = 0;
    D_80066F10 = 0;
    D_80066F14 = 0;
    D_80066F18[0] = D_80066CB8;
    D_80066F1C = 1;
    D_80066F20 = 0;
    D_80066F24 = 0;
    D_80066F28 = 0;
    D_80066F2C = 0x280;
    D_80066F30 = 0x1E0;
    D_80066F34 = 0xA;
    D_80066F38 = 0xA;
    D_80066F3C = 0;
    D_80066C94 = 0;
    D_80066C98 = 0;
    D_80066C9C = 0;
    D_80066CA0 = 0;
    D_80066CA4 = 0;
    D_80066CA8 = 0;
    D_80066CAC = 0;
    D_80066CB0 = 0x40;
    D_80066CB4 = 0x40;
    D_80083D0C = 0x3FE;
    D_80066F40 = 1;
}
