/*
 * shell: pointer/pad input for the main menu. Reads the pad (or mouse, pad type 0x12) from the
 * raw pad buffers at ptr_pad_buf, keeps a cursor position clamped to a rectangle
 * (ptr_set_bounds sets the rectangle, ptr_set_position moves the cursor), hit-tests the cursor
 * against the on-screen buttons (array of 0x688-byte records at obj_table holding two
 * sprites each) and produces a pad-like button word in menu_pad (0xF000F0 = "cancel").
 * Many of the small functions are empty stubs (debug hooks compiled out of the retail build).
 */
#include "common.h"

#if defined(SHELL_EU) || defined(SHELL_PSONE)
#define PTR_EU          /* the European pointer: its debug stubs are real (the PS one shells: 1-10, 16) */
/* menuinit.c's images: the button markers' and the press sprite's */
#ifdef SHELL_PSONE
#define MARKER_IMG_0    0x801BB000
#define MARKER_IMG_1    0x801C3200
#define PRESS_IMG       0x801B9B00
#else
#define MARKER_IMG_0    0x801AA700
#define MARKER_IMG_1    0x801B2000
#define PRESS_IMG       0x801A9B00
#endif
#endif

#define ABS(a) ((a) < 0 ? -(a) : (a))

struct Sprite {
    char pad0[0x20];
    short x20;
    short y22;
    short pad24;
    unsigned short clut;    /* 0x26 */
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
extern void ChangeClearPAD();
extern void B_InitPAD2();
extern void B_StartPAD2();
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

extern int mc_state;
/* this file's .data (ROM 0x4EC90) */
#ifdef PTR_EU
/* (the European shells: c94-ca0 are the CD player's two button markers, in another order) */
#if !defined(SHELL_EU20) && !defined(SHELL_PSONE)
int ptr_reverb_marker_y = 0;
#endif
int ptr_aux_sprite_shown = 0;
unsigned short ptr_marker_clut[16] = { 0x77BD, 0x5F67, 0x0842 };   /* the highlighted reverb button's palette */
#else
#ifndef SHELL_V41ON
static int ptr_unused_c90 = 0;          /* unreferenced */
#endif
int ptr_transport_marker_x = 0;
int ptr_transport_marker_y = 0;
int ptr_reverb_marker_x = 0;
int ptr_reverb_marker_y = 0;
int ptr_aux_sprite_shown = 0;
#endif
int ptr_press_anim_timer = 0;
int ptr_flash_timer = 0;
int ptr_pulse_level3 = 0x40;
int ptr_pulse_level4 = 0x40;
unsigned long ptr_cursor_tim[] = {     /* a TIM image: 4bpp with a CLUT (src/shell/assets/) */
#if defined(SHELL_V4X) && !defined(SHELL_PSONE)
#include "assets/ptr_cursor_tim_scph7000.h"
    0                                   /* (v4.0J: the image followed by a zero word) */
#else
#include "assets/ptr_cursor_tim.h"
#endif
};
int ptr_wait_release = 0;
int ptr_center_panel_mode = 0x1;
int ptr_unused_f00 = 0;
#if defined(SHELL_V40)
int ptr_card_toggle_state[2] = { 0, 0 };
int ptr_unused_f0c = 0;
#elif !defined(SHELL_PSONE)     /* (not in the PS one shells: no card screen stubs 11-15) */
int ptr_card_toggle_state[3] = { 0, 0, 0 };
#endif
#ifndef SHELL_PSONE
int ptr_card_toggle_index = 0;
int ptr_debug_flag = 0;
#endif
char *ptr_cursor_tims[1] = { (char *)ptr_cursor_tim };
int ptr_visible = 0x1;
int ptr_cursor_index = 0;
int ptr_bound_x0 = 0;
int ptr_bound_y0 = 0;
int ptr_bound_x1 = 0x280;
int ptr_bound_y1 = 0x1e0;
int ptr_cursor_x = 0xa;
int ptr_cursor_y = 0xa;
int ptr_unused_f3c = 0;
int ptr_click_ready = 0x1;
#ifdef SHELL_V4X
int ptr_last_dx = 0;                    /* the pad's last motion (ptr_get_motion) */
int ptr_last_dy = 0;
#endif
#ifdef PTR_EU
#ifndef SHELL_PSONE
int ptr_unused_c90 = 0;                 /* unreferenced */
#endif
int ptr_transport_marker_x = 0;                 /* the transport button marker's position */
int ptr_transport_marker_y = 0;
int ptr_reverb_marker_x = 0;                 /* the reverb button marker's x (y: ptr_reverb_marker_y) */
#if defined(SHELL_EU20) || defined(SHELL_PSONE)
int ptr_reverb_marker_y = 0;
#endif
#endif
extern int menu_pad;
extern int disp_buffer_index;
extern int menu_current_screen;
extern int mc_input_lock;
extern char ptr_aux_sprite[];
extern int ptr_aux_sprite_flag;     /* ptr_aux_sprite's flag (0x3FE: hidden); _cx/_cy: buffer 1's sprite centre */
extern short ptr_aux_sprite1_cx;
extern short ptr_aux_sprite1_cy;
static struct Sprite *ptr_press_sprite_ptr;
#ifdef SHELL_EU20
/* (v2.0: the press sprite's corners, kept; scalars: an array would be 8-aligned in .bss) */
static int ptr_press_x0, ptr_press_y0, ptr_press_x1, ptr_press_y1;
static int ptr_press_x2, ptr_press_y2, ptr_press_x3, ptr_press_y3;
#endif
extern struct Sprite *ptr_hit_sprite;
extern int ptr_pad_type;
extern char ptr_press_sprite[];
extern struct Sprite ptr_cursor_sprites[];
extern struct Pad ptr_pad_buf[];
extern char ptr_pad_buf1[];         /* the second pad's buffer (ptr_pad_buf + 0x20) */
typedef struct { char b[0x70]; } Spr;
extern Spr menu_btn_c_sprites[];
extern struct Button obj_table[];
struct SpritePair { struct Sprite spr[2]; char pad[0x688 - 0xE0]; };
extern struct SpritePair obj_table_sprites[];   /* the object table's sprites (obj_table + 0x3C), indexed separately */
#ifdef PTR_EU
extern struct Sprite ptr_marker_sprites[2];  /* the CD player's transport and reverb button markers */
extern struct Sprite *ptr_aux_sprites;       /* (ptr_aux_sprite as two sprites) */
extern void spr_set_size(), LoadImage(), A_memcpy();
extern int GetClut();
extern int mc_selected_entry;
#endif

#ifdef SHELL_V41ON
/* v4.1 on: the panels' rectangles on the PAL screen (y, height), the pointer put at their centre */
extern int shell_is_pal, shell_screen_height;
#define CENTER_PANEL_Y  (shell_is_pal ? 0x60 : 0x65)
#define CENTER_PANEL_H  (shell_is_pal ? 0x12C : 0x107)
#define DIALOG_H        (shell_is_pal ? 0x8B : 0x78)
#define CARD_LIST_Y     (shell_is_pal ? 0x69 : 0x71)
#define CARD_LIST_H     (shell_is_pal ? 0x122 : 0xFA)
#endif

/* swap the button-assignment bytes of two entries (e.g. cross <-> circle) */
#ifdef SHELL_US20
/* NON_MATCHING: v2.0 only: same loads and stores in the same order; the ROM keeps the first byte
 * in a temporary ($t6) and gives the others $v0/$a2/$a3/$t1/$t0/$a1/$v1, ours $v0-$t2 in order */
#endif
void obj_flip_sprite_horizontal(p)
    unsigned char *p;
{
    unsigned char a, b, c, d, e, f, g, h;

#ifdef SHELL_US20
    /* (v2.0: copies the right edge over the left, then back: no flip) */
    a = p[0x2C]; b = p[0x2D]; p[0x24] = a; p[0x25] = b;
    c = p[0x3C]; d = p[0x3D]; p[0x34] = c; p[0x35] = d;
    e = p[0x35]; f = p[0x34]; g = p[0x25]; h = p[0x24];
    p[0x3D] = e; p[0x3C] = f; p[0x2D] = g; p[0x2C] = h;
#else
    a = p[0x24]; b = p[0x2C]; p[0x2C] = a; p[0x24] = b;
    c = p[0x34]; d = p[0x3C]; p[0x3C] = c; p[0x34] = d;
    e = p[0x25]; f = p[0x2D]; g = p[0x35]; h = p[0x3D];
    p[0x2D] = e; p[0x25] = f; p[0x3D] = g; p[0x35] = h;
#endif
}

void ptr_set_cursor_sprite(n)
    int n;
{
    ptr_cursor_index = n;
}

void ptr_show_cursor()
{
    ptr_visible = 1;
}

void ptr_hide_cursor()
{
    ptr_visible = 0;
}

/* move the cursor, clamped to the rectangle */
void ptr_set_position(x, y)
    int x;
    int y;
{
    if (x < ptr_bound_x0) {
        x = ptr_bound_x0;
    } else if (x > ptr_bound_x1) {
        x = ptr_bound_x1;
    }
    if (y < ptr_bound_y0) {
        y = ptr_bound_y0;
    } else if (y > ptr_bound_y1) {
        y = ptr_bound_y1;
    }
    ptr_cursor_x = x;
    ptr_cursor_y = y;
}

int ptr_get_x()
{
    return ptr_cursor_x;
}

int ptr_get_y()
{
    return ptr_cursor_y;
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
    p = &ptr_pad_buf[port];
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
#ifdef SHELL_V20
        if (menu_current_screen == 1) {
            if (~p->b3 & 4) {
                *buttons |= 0x08000800;
            }
        }
        if ((*buttons & 0xFFFF) == 0x820) {
            *buttons = 0xF000F;
        }
#elif defined(SHELL_V4X)
        /* (the right button: SELECT, in the card manager and the CD player) */
        if (menu_current_screen == 1 || menu_current_screen == 3) {
            if (~p->b3 & 4) {
                *buttons |= 0x01000100;
            }
            if ((*buttons & 0xFFFF) == 0x820) {
                *buttons = 0xF000F;
            }
        }
#else
        if (menu_current_screen == 1) {
            if (~p->b3 & 4) {
                *buttons |= 0x08000800;
            }
            if ((*buttons & 0xFFFF) == 0x820) {
                *buttons = 0xF000F;
            }
        }
#endif
        ret = p->type & 0xF0;
        if (ptr_wait_release == 1) {
            if (*buttons == 0) {
                ptr_wait_release = 0;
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

#ifdef SHELL_V4X
void ptr_get_motion(dx, dy)
    int *dx;
    int *dy;
{
    *dx = ptr_last_dx;
    *dy = ptr_last_dy;
}
#endif

#ifdef SHELL_EU20
/* NON_MATCHING: European v2.0 only: the ROM has one more word, a `b` over an empty block after
 * the second ptr_read_pad (the result copied at the join in both delay slots, as if uopt merged
 * the tails of an if/else); no source form tried reproduces it */
#endif
int ptr_poll_input(px, py, pbuttons)
    int *px;
    int *py;
    int *pbuttons;
{
    int dx;
    int dy;
#ifndef SHELL_V41ON
    int d1;
    int d2;
#endif
    int buttons;
#ifndef SHELL_V41ON
    int d3;
#endif
    int ret;
#ifndef SHELL_V41ON
    int unused;
#endif

#ifdef SHELL_V4X
    *pbuttons = 0;
    ret = ptr_read_pad(0, &dx, &dy, &buttons);
    ptr_last_dx = dx;
    ptr_last_dy = dy;
    if (ret == -1) {
        ret = ptr_read_pad(1, &dx, &dy, &buttons);
        ptr_last_dx = dx;
        ptr_last_dy = dy;
    }
#else
    ret = ptr_read_pad(0, &dx, &dy, &buttons);
    if (ret == -1) {
        ret = ptr_read_pad(1, &dx, &dy, &buttons);
    }
#endif
    if (mc_input_lock == 0) {
#ifndef SHELL_V41ON
        unused = ret;
#endif
        ptr_set_position(ptr_cursor_x + dx, ptr_cursor_y + dy);
        *px = ptr_cursor_x;
        *py = ptr_cursor_y;
        *pbuttons = buttons;
    }
    return ret;
}

#ifdef PTR_EU
/*
 * In the European shells these are real: markers and icons of the memory card screen and CD
 * player (SCPH-5501 keeps them as empty functions, ptr_debug_stub_*).
 */
#ifdef SHELL_PSONE
void ptr_debug_stub_1(ot)           /* (the PS one shells: empty) */
    int ot;
{
}
#else
/* the card screen's two card icons and the aux sprite */
void ptr_debug_stub_1(ot)
    int ot;
{
    struct Sprite *s;

    if (menu_current_screen == 1) {
        s = (struct Sprite *)obj_get_sprite(0xE);
        spr_set_depth(s, 6);
        spr_set_size(s, 0x20, 0x20);
        s = (struct Sprite *)obj_get_sprite(0x10);
        spr_set_depth(s, 6);
        spr_set_size(s, 0x20, 0x20);
        if (ptr_aux_sprite_flag != 0x3FE) {
            spr_add_to_ot_by_depth(ot, ptr_aux_sprite);
        }
    }
}
#endif

/* the CD player's button markers */
void ptr_debug_stub_2(ot)
    int ot;
{
    if (menu_current_screen == 3) {
        spr_set_position(&ptr_marker_sprites[0], ptr_transport_marker_x, ptr_transport_marker_y);
        spr_add_to_ot_by_depth(ot, &ptr_marker_sprites[0]);
        spr_set_position(&ptr_marker_sprites[1], ptr_reverb_marker_x, ptr_reverb_marker_y);
        spr_add_to_ot_by_depth(ot, &ptr_marker_sprites[1]);
    }
}

/* move the transport button marker onto object id */
void ptr_debug_stub_3(id)
    int id;
{
    struct Button *b;

    b = obj_get_sprite(id);
    if (b != 0) {
        ptr_transport_marker_x = ((struct Sprite *)b)->cx;
        ptr_transport_marker_y = ((struct Sprite *)b)->cy;
    }
}

/* move the reverb button marker onto object id */
void ptr_debug_stub_4(id)
    int id;
{
    struct Button *b;

    b = obj_get_sprite(id);
    if (b != 0) {
        ptr_reverb_marker_x = ((struct Sprite *)b)->cx + 2;
#ifdef SHELL_PSONE
        ptr_reverb_marker_y = ((struct Sprite *)b)->cy - 1;
#else
        ptr_reverb_marker_y = ((struct Sprite *)b)->cy;
#endif
    }
}

/* give object id the highlighted (on) or normal palette */
void ptr_debug_stub_5(id, on)
    int id;
    int on;
{
    struct Sprite *s;

    s = (struct Sprite *)obj_get_sprite(id);
    if (s != 0) {
        if (on) {
            s->clut = GetClut(0, 0x1FF);
        } else {
            s->clut = GetClut(0, 0x1E0);
        }
    }
}

/* highlight reverb button id */
void ptr_debug_stub_6(id)
    int id;
{
    ptr_debug_stub_5(0x3D, 0);
    ptr_debug_stub_5(0x3E, 0);
    ptr_debug_stub_5(0x3F, 0);
    ptr_debug_stub_5(0x40, 0);
    ptr_debug_stub_5(0x41, 0);
    ptr_debug_stub_5(id, 1);
}

/* the CD player's start: the highlight palette, the reverb marker on OFF */
void ptr_debug_stub_7()
{
    struct { short x, y, w, h; } r;

    if (menu_current_screen == 3) {
        r.x = 0;
        r.y = 0x1FF;
        r.w = 0x10;
        r.h = 1;
        LoadImage(&r, ptr_marker_clut);
        ptr_debug_stub_4(0xA5);
    }
}

/* the CD player's button marker sprites */
void ptr_debug_stub_8()
{
    if (menu_current_screen == 3) {
        spr_init_from_tim(&ptr_marker_sprites[0], MARKER_IMG_0, 1);
        spr_set_semi_trans(&ptr_marker_sprites[0], 0);
        spr_set_shade_tex(&ptr_marker_sprites[0], 1);
        spr_set_size(&ptr_marker_sprites[0], 0x30, 0x18);
        ptr_marker_sprites[0].flag = 5;
        spr_init_from_tim(&ptr_marker_sprites[1], MARKER_IMG_1, 1);
        spr_set_semi_trans(&ptr_marker_sprites[1], 0);
        spr_set_shade_tex(&ptr_marker_sprites[1], 1);
        spr_set_size(&ptr_marker_sprites[1], 0x60, 0x14);
        ptr_marker_sprites[1].flag = 9;
    }
}

/* the press sprite of the card screen and the CD player */
void ptr_debug_stub_9()
{
    if (menu_current_screen == 1 || menu_current_screen == 3) {
        spr_init_from_tim(ptr_press_sprite, PRESS_IMG, 1);
        if (menu_current_screen == 1) {
#ifdef SHELL_PSONE
            spr_set_position(ptr_press_sprite, 0x172, 0x136);  /* (the exit button, bottom centre) */
#else
            spr_set_position(ptr_press_sprite, 0x142, 0x76);
#endif
        }
        if (menu_current_screen == 3) {
            spr_set_position(ptr_press_sprite, 0x232, 0x196);
        }
        spr_set_size(ptr_press_sprite, 0x2C, 0x2C);
        ((struct Sprite *)ptr_press_sprite)->flag = 5;
    }
}

void ptr_debug_stub_10(ot)
    int ot;
{
    if (menu_current_screen == 1) {
        spr_add_to_ot_by_depth(ot, ptr_press_sprite);
    }
    if (menu_current_screen == 3) {
        spr_add_to_ot_by_depth(ot, ptr_press_sprite);
    }
    ptr_debug_stub_2(ot);
    ptr_debug_stub_1(ot);
}

#ifndef SHELL_PSONE
/* the card screen's start: the arrow faces the copy direction, the three toggles off */
void ptr_debug_stub_11()
{
    int i;

    if (menu_current_screen == 1) {
        obj_flip_sprite_horizontal(obj_get_sprite(2));
        for (i = 0; i < 3; i++) {
            ptr_card_toggle_state[i] = 0;
        }
        ptr_card_toggle_index = 0;
        ptr_debug_flag = 0;
    }
}

void ptr_debug_stub_12(n, v)
    int n;
    int v;
{
    ptr_card_toggle_state[n] = v;
    ptr_card_toggle_index = n;
}

void ptr_debug_stub_13(v)
    int v;
{
    ptr_debug_flag = 1;
    ptr_unused_f00 = v;
}

/* toggle n (ptr_card_toggle_index) to state v: flip its arrow, swap the two card icons it moves */
void ptr_debug_stub_14(v)
    int v;
{
    int unused[4];              /* (dead: the frame) */
    struct Sprite *a;
    struct Sprite *b;
    short x, y;
    int n;

    n = ptr_card_toggle_index;
    if (v != ptr_card_toggle_state[n]) {
        ptr_card_toggle_state[n] = v;
        switch (n) {
        case 0:
            obj_flip_sprite_horizontal(obj_get_sprite(4));
            a = (struct Sprite *)obj_get_sprite(0xE);
            b = (struct Sprite *)obj_get_sprite(0x18);
            x = a->cx;
            a->cx = b->cx;
            y = a->cy;
            a->cy = b->cy;
            b->cx = x;
            b->cy = y;
            break;
        case 1:
            obj_flip_sprite_horizontal(obj_get_sprite(5));
            break;
        case 2:
            obj_flip_sprite_horizontal(obj_get_sprite(6));
            a = (struct Sprite *)obj_get_sprite(0x10);
            b = (struct Sprite *)obj_get_sprite(0x1A);
            x = a->cx;
            a->cx = b->cx;
            y = a->cy;
            a->cy = b->cy;
            b->cx = x;
            b->cy = y;
            break;
        }
    }
}

/* all three toggles back to 0 */
void ptr_debug_stub_15()
{
    int n;

    n = ptr_card_toggle_index;
    ptr_card_toggle_index = 0;
    ptr_debug_stub_14(0);
    ptr_card_toggle_index = 1;
    ptr_debug_stub_14(0);
    ptr_card_toggle_index = 2;
    ptr_debug_stub_14(0);
    ptr_card_toggle_index = n;
}
#endif

#else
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

#endif

void ptr_draw_cursor(mode, arg)
    int mode;
    int arg;
{
    struct Sprite *s;
    int x, y;

    ptr_set_position(ptr_cursor_x, ptr_cursor_y);
    x = ptr_cursor_x;
    y = ptr_cursor_y;
    if ((mode == 0 && ptr_visible == 1) || mode == 1) {
        s = &ptr_cursor_sprites[ptr_cursor_index];
        spr_set_position(s, x + s->offx, y + s->offy);
        spr_add_to_ot_by_depth(arg, &ptr_cursor_sprites[ptr_cursor_index]);
    }
}

/* NON_MATCHING: 8/53. Loop is `for (i = 0; i < 1; i++)` (the ROM's end pointer is ptr_visible = ptr_cursor_tims + 4: one iteration; the dead `move $2,$0` is the strength-reduced i = 0). Remaining: the ROM shares neither the constant 1 with the spr_set_shade_tex argument/compare (only the s->flag store uses the hoisted register, so it and the end pointer swap saved registers). Statement order does not move it (flag store before the shade call, or both on one line: 5/53); `i != 1`, `i <= 0` and `int i = 0` bounds keep 2/53 */
#ifdef SHELL_PSONE
/* NON_MATCHING: the PS one shells (v4.1's code without the stub 11 call): the ROM keeps 1 in $s2
 * only for the flag store and the loop end (&ptr_visible) in $s3; ours shares the 1 with the
 * shade argument and the screen compare (v4.1, with the call, matches) */
#endif
int ptr_init_cursor_sprites()
{
    int i;

    ptr_debug_stub_9();
    ptr_debug_stub_8();
#ifndef SHELL_PSONE
    ptr_debug_stub_11();
#endif
    ptr_debug_stub_7();
    for (i = 0; i < 1; i++) {
        spr_init_from_tim(&ptr_cursor_sprites[i], ptr_cursor_tims[i], 0);
        spr_set_position(&ptr_cursor_sprites[i], 200, 100);
        spr_set_semi_trans(&ptr_cursor_sprites[i], 0);
        spr_set_shade_tex(&ptr_cursor_sprites[i], 1);
        ptr_cursor_sprites[i].flag = 1;
    }
#ifdef SHELL_US20
    mc_input_lock = 0;
#else
    if (menu_current_screen != 1) {
        mc_input_lock = 0;
    }
#endif
    return 0;
}

/* set the cursor rectangle */
void ptr_set_bounds(x, y, w, h)
    int x;
    int y;
    int w;
    int h;
{
    ptr_bound_x0 = x;
    ptr_bound_y0 = y;
    ptr_bound_x1 = x + w;
    ptr_bound_y1 = y + h;
}

int ptr_init()
{
    ptr_reset_state();
    B_InitPAD2(ptr_pad_buf, 2, ptr_pad_buf1, 2);
#if defined(SHELL_PSONE)
    ptr_set_bounds(0, 0, 0x264, 0x1C4);         /* (the European bounds) */
#elif defined(SHELL_V41ON)
    ptr_set_bounds(0, 8, 0x260, shell_screen_height - 0x30);
#elif defined(SHELL_US20)
    ptr_set_bounds(1, 0x11, 0x268, 0x1B0);
#elif defined(SHELL_EU20)
    ptr_set_bounds(1, 1, 0x268, 0x1C8);
#elif defined(SHELL_EU)
    ptr_set_bounds(0, 0, 0x264, 0x1C4);
#else
    ptr_set_bounds(0, 8, 0x260, 0x1B0);
#endif
    ptr_set_position(0x50, 0x64);
    B_StartPAD2();
    ChangeClearPAD(0);
#ifndef SHELL_EU20
    return 0;                           /* (the European v2.0 shell's returns nothing) */
#endif
}

/*
 * Hit-test the cursor (x, y) against the buttons. Returns 1 when the cursor is over a
 * scroll arrow (*result = pad word), -2 when a pad press selected a "hot" handler, 0 for
 * nothing, -1 when a button handler was hit.
 */
/* NON_MATCHING: 61/269: the handler calls pass only the first argument (bx, h, by already sit in $a1..$a3), and a dead `int unused[2]` gives the 0x58 frame. Remaining: register naming (ROM: walker $9, i $10, bx $5, 0x60/0x3FE in $12/$13, table in $31; ours i $5, bx $10, table $13, 0x60 in $31) */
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

#ifdef SHELL_PSONE
    if (menu_current_screen == 4) {     /* (the no-disc screen has no buttons) */
        return 0;
    }
#else
    if (ptr_debug_flag != 0) {
        ptr_debug_flag = 0;
        ptr_debug_stub_14(0);
    }
#endif
    id = obj_get_selected_id();
    for (i = 0;; i++) {
        if (obj_table[i].id != 0 && id == obj_table[i].id) {
            type = obj_table[i].type;
            break;
        }
    }
#ifdef PTR_EU
#define CARD1_RIGHT     0xBE    /* (the European card lists sit a little further in) */
#define CARD2_LEFT      0x1A9
#else
#define CARD1_RIGHT     0xB4
#define CARD2_LEFT      0x1B5
#endif
    if (menu_current_screen == 1 && ptr_center_panel_mode == 0) {
        if (x >= CARD1_RIGHT && type == 3) {
            *result = 0x20002000;
            return 1;
        }
        if (x < CARD2_LEFT && type == 4) {
            *result = 0x80008000;
            return 1;
        }
    }
    cur = &ptr_cursor_sprites[ptr_cursor_index];
    x += cur->h / 2;
    y += cur->w / 2;
    for (i = 0; i != 0x60; i++) {
        if (obj_table[i].id != 0 && obj_table[i].func != 0 && obj_table[i].spr[disp_buffer_index].flag != 0x3FE) {
            spr = &obj_table_sprites[i].spr[disp_buffer_index];
            bx = spr->cx - obj_table[i].w / 2;
            by = spr->cy - obj_table[i].h / 2;
            if (bx < x && x < bx + obj_table[i].w && by < y && y < by + obj_table[i].h) {
                if (id != obj_table[i].id && !(obj_table[i].flags & 0x20)) {
                    if (menu_current_screen == 3 && obj_table[i].id == 0x16) {
                        obj_select(10);
                    } else {
                        obj_select(obj_table[i].id);
                    }
                }
                *hit = spr;
                if (obj_table[i].func == mc_handle_pad_cursor) {
                    if (!(obj_table[i].flags & 0x20)) {
#ifdef SHELL_EU
                        mc_select_entry(1);
                        mc_select_entry(0);
#else
                        mc_refresh_cursor(1);
#endif
                        mc_select_entry(obj_table[i].id);
                    }
                } else if (ptr_click_ready != 0) {
                    if (obj_table[i].func == mc_handle_pad_no_card && (pad & 0xF000F0)) {
                        ptr_start_press_anim();
                        return -2;
                    }
                    if (obj_table[i].func == cdp_exit_to_main_menu && (pad & 0xF000F0)) {
                        ptr_start_press_anim();
                        return -2;
                    }
                }
                return -1;
            }
        }
    }
    if (menu_current_screen == 1) {
#if defined(SHELL_PSONE)
        if (ptr_center_panel_mode == 0 && y >= 0x47 && y < 0x14C) {
            if (x >= 0x1B && x < 0xBD) {
                mc_select_entry(0);
            } else if (x >= 0x19B && x < 0x23D) {
                mc_select_entry(1);
            }
        }
#elif defined(SHELL_EU)
        if (ptr_center_panel_mode == 0 && y >= 0x47 && y < 0x14C) {
            if (x >= 0x1B && x < 0xBD) {
                mc_select_entry(1);
                mc_select_entry(0);
            } else if (x >= 0x19B && x < 0x23D) {
                mc_select_entry(1);
                mc_select_entry(0);
            }
        }
#elif defined(SHELL_V41ON)
        if (ptr_center_panel_mode == 0 && CARD_LIST_Y < y && y < CARD_LIST_Y + CARD_LIST_H) {
            if (x >= 0x15 && x < 0xB3) {
                mc_select_entry(0);
            } else if (x >= 0x1A7 && x < 0x245) {
                mc_select_entry(1);
            }
        }
#else
        if (ptr_center_panel_mode == 0 && y >= 0x72 && y < 0x16B) {
            if (x >= 0x15 && x < 0xB3) {
                mc_select_entry(0);
            } else if (x >= 0x1A7 && x < 0x245) {
                mc_select_entry(1);
            }
        }
#endif
    }
    return 0;
}

/* pad-only version of the hit test: returns -2 when a "hot" handler was triggered by a press */
/* NON_MATCHING: same code and size as the ROM but for one load and the frame. Both searches are index
 * loops (`obj_table[i]`, strength-reduced to a pointer: the dead `i = 0` is the `move $3,$0` at
 * each exit of the first loop) written as while (1) { if (...) break; ... } to stay un-rotated.
 * The ROM's second handler test compares with a register nothing in the function sets ($a3; $t0
 * in the PS one shells): the original compared with a variable it never assigned. Ours,
 * `exit_handler`, gets a stack home (one `lw` hoisted out of the loop, frame 0x28 vs 0x18) whatever
 * its type, scope or `register` class, or a dead store after the loop; the ROM's handler is
 * presumably cdp_exit_to_main_menu (ptr_hit_test_buttons tests the pair) */
int ptr_check_hot_buttons(pad)
    int pad;
{
    int id;
    int i;
    int exit_handler;   /* never assigned (see above) */

#ifndef SHELL_PSONE
    if (ptr_debug_flag != 0) {
        ptr_debug_flag = 0;
        ptr_debug_stub_14(0);
    }
#endif
    id = obj_get_selected_id();
    i = 0;
    while (1) {
        if (obj_table[i].id == 0)
            break;
        if (id == obj_table[i].id)
            break;
        i++;
    }
    i = 0;
    while (1) {
        if (obj_table[i].id == 0)
            break;
        if (id == obj_table[i].id) {
            if (obj_table[i].func == mc_handle_pad_no_card && (pad & 0xF000F0)) {
                ptr_start_press_anim();
                return -2;
            }
            if ((int)obj_table[i].func == exit_handler && (pad & 0xF000F0)) {
                ptr_start_press_anim();
                return -2;
            }
        }
        i++;
    }
    return 0;
}

void ptr_reset_bounds_full_screen()
{
#if defined(SHELL_PSONE)
    ptr_set_bounds(0, 0, 0x264, 0x1C4);         /* (the European bounds) */
#elif defined(SHELL_V41ON)
    ptr_set_bounds(0, 8, 0x260, shell_screen_height - 0x30);
#elif defined(SHELL_US20)
    ptr_set_bounds(1, 0x11, 0x268, 0x1B0);
#elif defined(SHELL_EU20)
    ptr_set_bounds(1, 1, 0x268, 0x1C8);
#elif defined(SHELL_EU)
    ptr_set_bounds(0, 0, 0x264, 0x1C4);
#else
    ptr_set_bounds(0, 8, 0x260, 0x1B0);
#endif
    ptr_set_position(0x64, 0x64);
    ptr_unused_f00 = 2;
    ptr_wait_release = 1;
    ptr_center_panel_mode = 0;
}

void ptr_set_bounds_center_panel()
{
    struct Button *b;

    if (ptr_aux_sprite_shown == 1) {
        ptr_aux_sprite_shown = 0;
        spr_set_depth(ptr_aux_sprite, 0x3FE);
        spr_set_position(ptr_aux_sprite, ptr_aux_sprite1_cx, ptr_aux_sprite1_cy);
    }
#if defined(SHELL_PSONE)
    ptr_set_bounds(0xF2, 0x76, 0x82, 0xD6);
#elif defined(SHELL_EU)
    ptr_debug_stub_15();
    ptr_set_bounds(0xF2, 0x46, 0x82, 0x106);
#elif defined(SHELL_V41ON)
    ptr_debug_stub_15();
    ptr_set_bounds(0xDE, CENTER_PANEL_Y, 0xAC, CENTER_PANEL_H);
#else
    ptr_debug_stub_15();
    ptr_set_bounds(0xDE, 0x65, 0xAC, 0x107);
#endif
    b = obj_get_sprite(obj_get_selected_id());
    ptr_set_position(((struct Sprite *)b)->cx - 0xC, ((struct Sprite *)b)->cy - 0xC);
    ptr_wait_release = 1;
    ptr_center_panel_mode = 1;
}

#if defined(SHELL_PSONE)
/* (the PS one shells: the dialog's YES/NO at the bottom of the screen, no aux sprites) */
void ptr_set_bounds_confirm_dialog()
{
    ptr_set_bounds(0xF2, 0x11E, 0x52, 0x16);
    if (mc_state == 6) {
        ptr_set_position(0x14B, 0x129);
    } else {
        ptr_set_position(0xEB, 0x129);
    }
    ptr_wait_release = 1;
    ptr_center_panel_mode = 0;
}
#elif defined(SHELL_EU)
/* (the European dialog shows the file's icon and the target card as the aux sprite pair) */
void ptr_set_bounds_confirm_dialog()
{
    struct Button *card;
    struct Button *file;

    card = 0;
    if (mc_state == 4) {
        card = obj_get_sprite(0xE);
    }
    if (mc_state == 6) {
        card = obj_get_sprite(0x10);
    }
    file = obj_get_sprite(mc_selected_entry);
    if (card != 0 && file != 0) {
        A_memcpy(ptr_aux_sprite + 0x70, card, 0x70);
        A_memcpy(ptr_aux_sprite, file, 0x70);
        spr_set_depth(ptr_aux_sprite, 5);
        spr_set_position(ptr_aux_sprite, ptr_aux_sprite1_cx, ptr_aux_sprite1_cy);
        spr_set_color(ptr_aux_sprite, 0x80, 0x80, 0x80);
        ptr_aux_sprite_shown = 1;
    }
    ptr_set_bounds(0xF2, 0x2E, 0x82, 0x16);
    if (mc_state == 6) {
        ptr_set_position(0x163, 0x39);
    } else {
        ptr_set_position(0x103, 0x39);
    }
    ptr_wait_release = 1;
    ptr_center_panel_mode = 0;
}
#elif defined(SHELL_V41ON)
void ptr_set_bounds_confirm_dialog()
{
    ptr_set_bounds(0xB2, 0xA8, 0x104, DIALOG_H);
    if (mc_state == 6) {
        ptr_set_position(0x164, 0xA8 + DIALOG_H / 2);
    } else {
        ptr_set_position(0x104, 0xA8 + DIALOG_H / 2);
    }
    ptr_wait_release = 1;
    ptr_center_panel_mode = 0;
}
#else
void ptr_set_bounds_confirm_dialog()
{
    ptr_set_bounds(0xB2, 0xA8, 0x104, 0x78);
    if (mc_state == 6) {
        ptr_set_position(0x164, 0xE4);
    } else {
        ptr_set_position(0x104, 0xE4);
    }
    ptr_wait_release = 1;
    ptr_center_panel_mode = 0;
}
#endif

void ptr_set_bounds_card1_list()
{
#ifndef SHELL_PSONE
    ptr_debug_stub_14(0);
#endif
#if defined(SHELL_EU) || defined(SHELL_PSONE)
    ptr_set_bounds(0x1A, 0x46, 0xB2, 0x106);
    ptr_set_position(0x73, 0xC9);
#elif defined(SHELL_V41ON)
    ptr_set_bounds(0x14, CARD_LIST_Y, 0xAE, CARD_LIST_H);
    ptr_set_position(0x6B, CARD_LIST_Y + CARD_LIST_H / 2);
#else
    ptr_set_bounds(0x14, 0x71, 0xAE, 0xFA);
    ptr_set_position(0x6B, 0xEE);
#endif
    ptr_wait_release = 1;
    ptr_center_panel_mode = 0;
}

void ptr_set_bounds_card2_list()
{
#ifndef SHELL_PSONE
    ptr_debug_stub_14(1);
#endif
#if defined(SHELL_EU) || defined(SHELL_PSONE)
    ptr_set_bounds(0x19A, 0x46, 0xB2, 0x106);
    ptr_set_position(0x1F3, 0xC9);
#elif defined(SHELL_V41ON)
    ptr_set_bounds(0x1A6, CARD_LIST_Y, 0xAE, CARD_LIST_H);
    ptr_set_position(0x1FD, CARD_LIST_Y + CARD_LIST_H / 2);
#else
    ptr_set_bounds(0x1A6, 0x71, 0xAE, 0xFA);
    ptr_set_position(0x1FD, 0xEE);
#endif
    ptr_wait_release = 1;
    ptr_center_panel_mode = 0;
}

int ptr_get_press_anim_timer()
{
    return ptr_press_anim_timer;
}

void ptr_start_press_anim()
{
    obj_get_selected_id();
    ptr_press_sprite_ptr = (struct Sprite *)ptr_press_sprite;
    ptr_press_anim_timer = 0x50;
#ifdef SHELL_EU20
    ptr_press_x0 = ((struct Sprite *)ptr_press_sprite)->x20;
    ptr_press_x1 = ((struct Sprite *)ptr_press_sprite)->x28;
    ptr_press_x2 = ((struct Sprite *)ptr_press_sprite)->x30;
    ptr_press_x3 = ((struct Sprite *)ptr_press_sprite)->x38;
    ptr_press_y0 = ((struct Sprite *)ptr_press_sprite)->y22;
    ptr_press_y1 = ((struct Sprite *)ptr_press_sprite)->y2A;
    ptr_press_y2 = ((struct Sprite *)ptr_press_sprite)->y32;
    ptr_press_y3 = ((struct Sprite *)ptr_press_sprite)->y3A;
#endif
}

#ifdef PTR_EU
/* the main menu's pointer sprite: under the selected object (menu_draw_pointer_sprite: beside it) */
void ptr_debug_stub_16(ot, spr)
    int ot;
    struct Sprite *spr;
{
    struct Sprite *s;

    if (menu_current_screen != 4) {
        s = (struct Sprite *)obj_get_sprite(obj_get_selected_id());
        spr_set_position(spr, s->cx + spr->w / 2, s->cy + spr->h * 5 / 2);
        spr_add_to_ot_by_depth(ot, spr);
    }
}
#else
void ptr_debug_stub_16()
{
}
#endif

/* poll the pad/mouse and compute the pad word menu_pad */
#ifdef SHELL_V41ON
/* NON_MATCHING: v4.1 and the PS one shells only: the code matches but the ROM's frame is 0x38,
 * 0x10 less than ours (0x48; 0x40 without the dead `unused[2]` the other shells need): the locals
 * sit at the same distance from the top, so the ROM has two fewer unused uopt homes / call-result
 * temps below `pad`. Not found: dropping `type` (one variable for both results) or the
 * ptr_check_hot_buttons() == -2 temp (`res = ...`) changes nothing */
#endif
/* `buttons` is a two-word array on purpose: ptr_poll_input leaves its outputs unwritten while
 * mc_input_lock is set (the memory card screen's start-up), so the buttons are then read
 * uninitialised, and the stale word must be the ROM's: this puts `buttons` 0x10 below the caller's
 * sp, as in the ROM. With a plain int (0xC below) a leftover Cross bit made the memory card screen
 * press its own EXIT button (found with tools/bootcheck.py --screens memcard). The pad word is
 * worked on in menu_pad itself (uopt keeps it in $a3 and stores it at each exit), and the dead
 * `unused[2]` gives the ROM's 0x48 frame. */
void ptr_poll_pad(arg)
    int arg;
{
    int dx, dy;
    int buttons[2];
    int pad;
    int type;
    int res;
    int unused[2];

    if (ptr_press_anim_timer <= 0) {
        if (ptr_flash_timer == 0) {
            type = ptr_poll_input(&dx, &dy, buttons);
            ptr_pad_type = type;
            menu_pad = buttons[0];
            if (type == 0x10) {
                res = ptr_hit_test_buttons(dx, dy, &ptr_hit_sprite, menu_pad, &pad);
                if (menu_pad == 0) {
                    ptr_click_ready = 1;
                }
                if (res == 0) {
#ifdef SHELL_V4X
                    if (menu_pad != 0x01000100) {
#else
                    if (!(menu_pad & 0x08000800)) {
#endif
                        if (menu_pad != 0) {
                            ptr_click_ready = 0;
                        }
                        menu_pad = 0;
                    }
                } else if (res == -2) {
#if defined(SHELL_PSONE)
                    menu_pad = 0;
#elif defined(SHELL_EU)
                    if (!(menu_pad & 0x08000800)) {
                        menu_pad = 0;
                    }
#else
                    ptr_press_anim_timer = 0;
                    ptr_flash_timer = 0x40;
                    menu_pad = 0;
#endif
                } else if (res == 1 && menu_pad == 0) {
                    menu_pad = pad;
                }
                if (ptr_click_ready == 0) {
                    menu_pad = 0;
                }
                if (menu_current_screen != 0) {
                } else if (!(menu_pad & 0xF000F0)) {
                } else {
                    ptr_flash_timer = 0x40;
                    menu_pad = 0;
                }
            } else if (type != -1) {
                if (ptr_check_hot_buttons(menu_pad) == -2) {
#ifdef PTR_EU
                    menu_pad = 0;
#else
                    ptr_press_anim_timer = 0;
                    ptr_flash_timer = 0x40;
                    menu_pad = 0;
                    ptr_hit_sprite = (struct Sprite *)obj_get_sprite(obj_get_selected_id());
#endif
                }
                if (menu_current_screen == 0 && (menu_pad & 0xF000F0)) {
                    ptr_flash_timer = 0x40;
                    menu_pad = 0;
                    ptr_hit_sprite = (struct Sprite *)obj_get_sprite(obj_get_selected_id());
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
#ifdef SHELL_EU
    struct Sprite *s;

    if (menu_current_screen == 4) {
        /* the no-disc screen: objects 3 and 4 pulse */
        ptr_pulse_level3 = 0;
        ptr_pulse_level4 -= 6;
        s = (struct Sprite *)obj_get_sprite(3);
        v = 0x80 - ptr_pulse_level3;
        v = (ABS(v) & 0x7F) + 0xF;
        ptr_hit_sprite = s;
        spr_set_color(s, v, v, v);
        s = (struct Sprite *)obj_get_sprite(4);
        v = 0x80 - ptr_pulse_level4;
        v = (ABS(v) & 0x7F) + 0xF;
        ptr_hit_sprite = s;
        spr_set_color(s, v, v, v);
        if (ptr_pulse_level3 < 2) {
            ptr_hit_sprite = s = (struct Sprite *)obj_get_sprite(3);
            spr_set_color(s, 0x80, 0x80, 0x80);
            ptr_pulse_level3 = 0xFF;
        }
        if (ptr_pulse_level4 < 2) {
            ptr_hit_sprite = s = (struct Sprite *)obj_get_sprite(4);
            spr_set_color(s, 0x80, 0x80, 0x80);
            ptr_pulse_level4 = 0xFF;
        }
    } else
#else
    if (menu_current_screen != 4)
#endif
    {
        if (ptr_press_anim_timer > 0) {
            ptr_press_anim_timer--;
            if (ptr_press_anim_timer == 0) {
                menu_pad = 0xF000F0;
            } else if (ptr_press_anim_timer % 10 == 0) {
                struct Sprite *s = ptr_press_sprite_ptr;

                s->y32 = s->y32;
                s->x30 = s->x30;
                s->y22 = s->y22;
                s->x20 = s->x20;
                s->y3A--;
                s->x28--;
                s->y2A++;
                s->x38--;
#ifdef PTR_EU
                ptr_debug_stub_10(arg);
#else
                ptr_debug_stub_10(arg, s->x28, s->y2A, s->x30);
#endif
            } else {
                ptr_debug_stub_10(arg);
            }
        } else if (ptr_flash_timer != 0) {
            ptr_flash_timer -= 2;
            v = (ptr_flash_timer * 2 - 8) & 0x7F;
            spr_set_color(ptr_hit_sprite, v, v, v);
#ifdef SHELL_PSONE
            if (ptr_flash_timer <= 4) {         /* (the PS one shells: the colour left as it is) */
                menu_pad = 0xF000F0;
            }
#else
            if (ptr_flash_timer <= 0) {
                menu_pad = 0xF000F0;
                spr_set_color(ptr_hit_sprite, 0x80, 0x80, 0x80);
            }
#endif
        } else {
            ptr_debug_stub_10(arg);
            if (ptr_pad_type == 0x10) {
                ptr_draw_cursor(0, arg);
            } else if (ptr_pad_type != -1) {
#ifdef PTR_EU
                if (menu_current_screen == 0) {
                    ptr_debug_stub_16(arg, &menu_btn_c_sprites[disp_buffer_index]);
                } else
#endif
                menu_draw_pointer_sprite(arg, &menu_btn_c_sprites[disp_buffer_index]);
            }
        }
    }
}

/* ptr_card_toggle_state..F0C: one initialised array in the original (shared lui) */
void ptr_reset_state()
{
    ptr_wait_release = 0;
    ptr_center_panel_mode = 1;
    ptr_unused_f00 = 0;
#ifndef SHELL_PSONE
    ptr_card_toggle_state[0] = 0;
    ptr_card_toggle_state[1] = 0;
#ifdef SHELL_V40
    ptr_unused_f0c = 0;
#else
    ptr_card_toggle_state[2] = 0;
#endif
    ptr_card_toggle_index = 0;
    ptr_debug_flag = 0;
#endif
    ptr_cursor_tims[0] = (char *)ptr_cursor_tim;
    ptr_visible = 1;
    ptr_cursor_index = 0;
    ptr_bound_x0 = 0;
    ptr_bound_y0 = 0;
    ptr_bound_x1 = 0x280;
    ptr_bound_y1 = 0x1E0;
    ptr_cursor_x = 0xA;
    ptr_cursor_y = 0xA;
    ptr_unused_f3c = 0;
    ptr_transport_marker_x = 0;
    ptr_transport_marker_y = 0;
    ptr_reverb_marker_x = 0;
    ptr_reverb_marker_y = 0;
    ptr_aux_sprite_shown = 0;
    ptr_press_anim_timer = 0;
    ptr_flash_timer = 0;
    ptr_pulse_level3 = 0x40;
    ptr_pulse_level4 = 0x40;
    ptr_aux_sprite_flag = 0x3FE;
#ifndef SHELL_US20
    ptr_click_ready = 1;
#endif
}
