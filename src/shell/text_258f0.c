/*
 * shell: pointer/pad input for the main menu. Reads the pad (or mouse, pad type 0x12) from the
 * raw pad buffers at D_80083E70, keeps a cursor position clamped to a rectangle
 * (func_8003DE90 sets the rectangle, func_8003D95C moves the cursor), hit-tests the cursor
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

extern void func_80031640();
extern void func_8003B560();
extern void func_8003B584();
extern void func_80044320();
extern void func_80044824();
extern void func_80044A80();
extern void func_80044A88();
extern void func_80044ACC();
extern void func_80044B10();
extern void func_80044BB0();
extern void func_8004647C();
extern int func_80046500();
extern struct Button *func_8004668C();
extern void func_8005A9C0();
extern void func_8005AB80();
extern void func_8005AB90();
extern void func_8003E6A0();
extern /* NON_MATCHING: ROM stores D_80066F04/08/0C through one shared lui; every spelling tried re-forms the address (35/70, same instructions otherwise) */
void func_8003EB28();
extern void func_8003DE90();
extern void func_8003D95C();
extern void func_8003DCE0();
extern void func_8003DCBC();
extern void func_8003DCB4();
extern void func_8003DCAC();
extern void func_8003DCC4();
extern void func_8003DCA4();
extern void func_8003DCE8();
extern void func_8003DCF0();
extern int func_8003DA08();
extern int func_8003DBA4();
extern int func_8003DF28();
extern int func_8003E35C();
extern int func_800348FC();
extern int func_8003992C();
extern int func_8003ABE0();

extern int D_80066BF0;
extern int D_80066C94;
extern int D_80066C98;
extern int D_80066C9C;
extern int D_80066CA0;
extern int D_80066CA4;
extern int D_80066CA8;
extern int D_80066CAC;
extern int D_80066CB0;
extern int D_80066CB4;
extern char D_80066CB8[];
extern int D_80066EF8;
extern int D_80066EFC;
extern int D_80066F00;
extern int D_80066F04;
extern int D_80066F08;
extern int D_80066F0C;
extern int D_80066F10;
extern int D_80066F14;
extern char *D_80066F18[];
extern int D_80066F1C;
extern int D_80066F20;
extern int D_80066F24;
extern int D_80066F28;
extern int D_80066F2C;
extern int D_80066F30;
extern int D_80066F34;
extern int D_80066F38;
extern int D_80066F3C;
extern int D_80066F40;
extern int D_80079E5C;
extern int D_80079E64;
extern int D_80079E6C;
extern int D_80079F08;
extern char D_80083CA0[];
extern int D_80083D0C;
extern short D_80083D52;
extern short D_80083D54;
extern struct Sprite *D_80083D80;
extern struct Sprite *D_80083D84;
extern int D_80083D88;
extern char D_80083D90[];
extern struct Sprite D_80083E00[];
extern struct Pad D_80083E70[];
extern char D_80083E90[];
extern char D_800EA7C4[];
extern struct Button D_80110F08[];
extern char D_80110F44[];

/* swap the button-assignment bytes of two entries (e.g. cross <-> circle) */
/* NON_MATCHING: ROM loads both bytes of each pair into distinct temps before storing (16/17 words); spelling not found */
void func_8003D8F0(p)
    unsigned char *p;
{
    unsigned char a, b, c, d;

    a = p[0x2C];
    p[0x2C] = p[0x24];
    p[0x24] = a;
    b = p[0x3C];
    p[0x3C] = p[0x34];
    p[0x34] = b;
    c = p[0x2D];
    d = p[0x3D];
    p[0x2D] = p[0x25];
    p[0x25] = c;
    p[0x3D] = p[0x35];
    p[0x35] = d;
}

void func_8003D934(n)
    int n;
{
    D_80066F20 = n;
}

void func_8003D940()
{
    D_80066F1C = 1;
}

void func_8003D950()
{
    D_80066F1C = 0;
}

/* move the cursor, clamped to the rectangle */
void func_8003D95C(x, y)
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

int func_8003D9E8()
{
    return D_80066F34;
}

int func_8003D9F8()
{
    return D_80066F38;
}

/* decode raw pad `port`: dx/dy (mouse), button word (active-high); returns pad type or -1 */
int func_8003DA08(port, dx, dy, buttons)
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

/* NON_MATCHING: only the spill slot of the saved result is 4 bytes off (2/52); dead locals reproduce the rest of the frame */
int func_8003DBA4(px, py, pbuttons)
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
    int unused;
    int ret;

    ret = func_8003DA08(0, &dx, &dy, &buttons);
    if (ret == -1) {
        ret = func_8003DA08(1, &dx, &dy, &buttons);
    }
    if (D_80079F08 == 0) {
        unused = ret;
        func_8003D95C(D_80066F34 + dx, D_80066F38 + dy);
        *px = D_80066F34;
        *py = D_80066F38;
        *pbuttons = buttons;
    }
    return ret;
}

/* NON_MATCHING: the ROM function is 0x10 bytes: two back-to-back empty stubs; the second one is func_8003DC7C below */
void func_8003DC74()
{
}

/* second empty stub (no symbol of its own in the ROM split) */
void func_8003DC7C()
{
}

void func_8003DC84(a)
    int a;
{
}

void func_8003DC8C(a)
    int a;
{
}

void func_8003DC94()
{
}

void func_8003DC9C(a)
    int a;
{
}

void func_8003DCA4()
{
}

void func_8003DCAC()
{
}

void func_8003DCB4()
{
}

void func_8003DCBC(a)
    int a;
{
}

void func_8003DCC4()
{
}

void func_8003DCCC(a, b)
    int a;
    int b;
{
}

void func_8003DCD8(a)
    int a;
{
}

void func_8003DCE0(a)
    int a;
{
}

void func_8003DCE8()
{
}

void func_8003DCF0(mode, arg)
    int mode;
    int arg;
{
    struct Sprite *s;
    int x, y;

    func_8003D95C(D_80066F34, D_80066F38);
    x = D_80066F34;
    y = D_80066F38;
    if ((mode == 0 && D_80066F1C == 1) || mode == 1) {
        s = &D_80083E00[D_80066F20];
        func_80044824(s, x + s->offx, y + s->offy);
        func_80044BB0(arg, &D_80083E00[D_80066F20]);
    }
}

/* NON_MATCHING: ROM keeps the constant 1 and the loop end pointer in swapped saved registers and sets the return value earlier (38/53) */
int func_8003DDBC()
{
    char **img;
    struct Sprite *s;

    func_8003DCB4();
    func_8003DCAC();
    func_8003DCC4();
    func_8003DCA4();
    img = D_80066F18;
    s = D_80083E00;
    do {
        func_80044320(s, *img, 0);
        func_80044824(s, 200, 100);
        func_80044ACC(s, 0);
        func_80044B10(s, 1);
        img++;
        s->flag = 1;
        s++;
    } while (img != (char **)&D_80066F1C);
    if (D_80079E6C != 1) {
        D_80079F08 = 0;
    }
    return 0;
}

/* set the cursor rectangle */
void func_8003DE90(x, y, w, h)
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

int func_8003DEBC()
{
    func_8003EB28();
    func_8005AB80(D_80083E70, 2, D_80083E90, 2);
    func_8003DE90(0, 8, 0x260, 0x1B0);
    func_8003D95C(0x50, 0x64);
    func_8005AB90();
    func_8005A9C0(0);
    return 0;
}

/*
 * Hit-test the cursor (x, y) against the buttons. Returns 1 when the cursor is over a
 * scroll arrow (*result = pad word), -2 when a pad press selected a "hot" handler, 0 for
 * nothing, -1 when a button handler was hit.
 */
/* NON_MATCHING: ROM allocates x/y/button/loop pointer to s0-s7 (frame 88 vs 64); control flow of the hit loop not reproduced (212/269) */
int func_8003DF28(x, y, hit, pad, result)
    int x;
    int y;
    struct Sprite **hit;
    int pad;
    int *result;
{
    struct Button *b;
    struct Button *b2;
    struct Sprite *spr;
    struct Sprite *cur;
    int id;
    int type;
    int i;
    int cx, cy;
    int bx, by;

    if (D_80066F14 != 0) {
        D_80066F14 = 0;
        func_8003DCE0(0);
    }
    id = func_80046500();
    b = D_80110F08;
    while (b->id == 0 || id != b->id) {
        b++;
    }
    type = b->type;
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
    cx = x + cur->h / 2;
    cy = y + cur->w / 2;
    b2 = D_80110F08;
    i = 0;
    for (;;) {
        if (b2->id != 0 && b2->func != 0 && b2->spr[D_80079E64].flag != 0x3FE) {
            spr = &b2->spr[D_80079E64];
            bx = spr->cx - b2->w / 2;
            by = spr->cy - b2->h / 2;
            if (bx < cx && cx < bx + b2->w && by < cy) {
                i++;
                if (cy < by + b2->h) {
                    if (id != b2->id && !(b2->flags & 0x20)) {
                        if (D_80079E6C == 3) {
                            if (b2->id == 0x16) {
                                func_8004647C(10, bx, b2->h, by);
                            } else {
                                func_8004647C(b2->id, bx, b2->h, by);
                            }
                        } else {
                            func_8004647C(b2->id, bx, b2->h, by);
                        }
                    }
                    *hit = spr;
                    if (b2->func == func_8003ABE0) {
                        if (!(b2->flags & 0x20)) {
                            func_8003B560(1);
                            func_8003B584(b2->id);
                        }
                        return -1;
                    }
                    if (D_80066F40 != 0) {
                        if (b2->func == func_8003992C && (pad & 0xF000F0)) {
                            func_8003E6A0();
                            return -2;
                        }
                        if (b2->func == func_800348FC && (pad & 0xF000F0)) {
                            func_8003E6A0();
                            return -2;
                        }
                    }
                    return -1;
                }
                goto next;
            }
        }
        i++;
next:
        b2++;
        if (i == 0x60) {
            break;
        }
    }
    if (D_80079E6C == 1) {
        if (D_80066EFC == 0 && cy >= 0x72 && cy < 0x16B) {
            if (cx >= 0x15 && cx < 0xB3) {
                func_8003B584(0);
            } else if (cx >= 0x1A7 && cx < 0x245) {
                func_8003B584(1);
            }
        }
    }
    return 0;
}

/* pad-only version of the hit test: returns -2 when a "hot" handler was triggered by a press */
/* NON_MATCHING: ROM walks the button table with a pointer register ($4) instead of re-forming the address (58/72) */
int func_8003E35C(pad)
    int pad;
{
    struct Button *b;
    int id;
    int func;

    if (D_80066F14 != 0) {
        D_80066F14 = 0;
        func_8003DCE0(0);
    }
    id = func_80046500();
    b = D_80110F08;
    while (b->id != 0 && id != b->id) {
        b++;
    }
    b = D_80110F08;
    while (b->id != 0) {
        if (id == b->id) {
            func = (int)b->func;
            if (func == (int)func_8003992C && (pad & 0xF000F0)) {
                func_8003E6A0(b, 0xF000F0, func_8003992C, func_800348FC);
                return -2;
            }
            if (func == (int)func_800348FC && (pad & 0xF000F0)) {
                func_8003E6A0(b, 0xF000F0, func_8003992C, func_800348FC);
                return -2;
            }
        }
        b++;
    }
    return 0;
}

void func_8003E47C()
{
    func_8003DE90(0, 8, 0x260, 0x1B0);
    func_8003D95C(0x64, 0x64);
    D_80066F00 = 2;
    D_80066EF8 = 1;
    D_80066EFC = 0;
}

void func_8003E4D0()
{
    struct Button *b;

    if (D_80066CA4 == 1) {
        D_80066CA4 = 0;
        func_80044A80(D_80083CA0, 0x3FE);
        func_80044824(D_80083CA0, D_80083D52, D_80083D54);
    }
    func_8003DCE8();
    func_8003DE90(0xDE, 0x65, 0xAC, 0x107);
    b = func_8004668C(func_80046500());
    func_8003D95C(((struct Sprite *)b)->cx - 0xC, ((struct Sprite *)b)->cy - 0xC);
    D_80066EF8 = 1;
    D_80066EFC = 1;
}

void func_8003E580()
{
    func_8003DE90(0xB2, 0xA8, 0x104, 0x78);
    if (D_80066BF0 == 6) {
        func_8003D95C(0x164, 0xE4);
    } else {
        func_8003D95C(0x104, 0xE4);
    }
    D_80066EF8 = 1;
    D_80066EFC = 0;
}

void func_8003E5F0()
{
    func_8003DCE0(0);
    func_8003DE90(0x14, 0x71, 0xAE, 0xFA);
    func_8003D95C(0x6B, 0xEE);
    D_80066EF8 = 1;
    D_80066EFC = 0;
}

void func_8003E640()
{
    func_8003DCE0(1);
    func_8003DE90(0x1A6, 0x71, 0xAE, 0xFA);
    func_8003D95C(0x1FD, 0xEE);
    D_80066EF8 = 1;
    D_80066EFC = 0;
}

int func_8003E690()
{
    return D_80066CA8;
}

void func_8003E6A0()
{
    func_80046500();
    D_80083D80 = (struct Sprite *)D_80083D90;
    D_80066CA8 = 0x50;
}

void func_8003E6D8()
{
}

/* poll the pad/mouse and compute the pad word D_80079E5C */
/* NON_MATCHING: register allocation/stack layout differs (138/143, size 0x260 vs 0x23c) */
void func_8003E6E0(arg)
    int arg;
{
    int dx, dy, buttons;
    int pad;
    int hit;
    int type;
    int res;

    if (D_80066CA8 <= 0) {
        if (D_80066CAC == 0) {
            type = func_8003DBA4(&dx, &dy, &buttons);
            D_80083D88 = type;
            if (type == 0x10) {
                D_80079E5C = buttons;
                res = func_8003DF28(dx, dy, &D_80083D84, buttons, &pad);
                hit = D_80079E5C;
                if (hit == 0) {
                    D_80066F40 = 1;
                }
                if (res == 0) {
                    if (!(hit & 0x08000800)) {
                        if (hit != 0) {
                            D_80066F40 = 0;
                        }
                        hit = 0;
                    }
                } else if (res == -2) {
                    D_80066CA8 = 0;
                    D_80066CAC = 0x40;
                    hit = 0;
                } else if (res == 1 && hit == 0) {
                    hit = pad;
                }
                if (D_80066F40 == 0) {
                    hit = 0;
                }
                if (D_80079E6C != 0) {
                    D_80079E5C = hit;
                } else if (!(hit & 0xF000F0)) {
                    D_80079E5C = hit;
                } else {
                    D_80066CAC = 0x40;
                    D_80079E5C = 0;
                }
            } else if (type == -1) {
                D_80079E5C = buttons;
            } else {
                D_80079E5C = buttons;
                if (func_8003E35C(buttons) == -2) {
                    D_80066CA8 = 0;
                    D_80066CAC = 0x40;
                    D_80079E5C = 0;
                    D_80083D84 = (struct Sprite *)func_8004668C(func_80046500());
                }
                if (D_80079E6C == 0 && (D_80079E5C & 0xF000F0)) {
                    D_80066CAC = 0x40;
                    D_80079E5C = 0;
                    D_80083D84 = (struct Sprite *)func_8004668C(func_80046500());
                }
            }
        }
    }
}

/* NON_MATCHING: ROM keeps x28/y2A as short temporaries and sign-extends them for the call (102/131) */
void func_8003E91C(arg)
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
                func_8003DCBC(arg, s->x28, s->y2A, s->x30);
            } else {
                func_8003DCBC(arg);
            }
        } else if (D_80066CAC != 0) {
            D_80066CAC -= 2;
            v = (D_80066CAC * 2 - 8) & 0x7F;
            func_80044A88(D_80083D84, v, v, v);
            if (D_80066CAC <= 0) {
                D_80079E5C = 0xF000F0;
                func_80044A88(D_80083D84, 0x80, 0x80, 0x80);
            }
        } else {
            func_8003DCBC(arg);
            if (D_80083D88 == 0x10) {
                func_8003DCF0(0, arg);
            } else if (D_80083D88 != -1) {
                func_80031640(arg, D_800EA7C4 + D_80079E64 * 0x70);
            }
        }
    }
}

/* NON_MATCHING: ROM stores D_80066F04/08/0C through one shared lui; every spelling tried re-forms the address (35/70, same instructions otherwise) */
void func_8003EB28()
{
    D_80066EF8 = 0;
    D_80066EFC = 1;
    D_80066F00 = 0;
    D_80066F04 = 0;
    D_80066F08 = 0;
    D_80066F0C = 0;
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
