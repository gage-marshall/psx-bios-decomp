/*
 * shell: main-menu (memory card / CD player selector) housekeeping. func_80030900 is the
 * per-frame callback that polls the pad and card state, func_800309A0 the once-a-second card
 * status state machine, func_80030D20 builds the two display buffers and the menu sprites,
 * func_800312F4 initialises the background polygon of one buffer.
 */
#include "common.h"

extern int D_8005AE50, D_8005AF04;
extern char D_8005AF10[], D_8005AF14[];
extern int D_80066978;
extern int D_80079E20, D_80079E30, D_80079E34, D_80079E38, D_80079E3C, D_80079E40, D_80079E44;
extern int D_80079E58, D_80079E5C, D_80079E68, D_80079E6C, D_80079E70, D_80079E74, D_80079E78;
extern int D_800EA7C0;

extern int func_80030694();
extern void func_80033D4C();
extern void func_80034B00();
extern int func_800359D4();
extern void func_800360E8();
extern int func_800377D8();
extern void func_8003D574();
extern void func_80043F40();
extern void func_800466E8();
extern void func_80048990();
extern void func_80048E20();
extern void func_800491C4();
extern void func_80049478();
extern void func_8004BF30(), func_8004BF50(), func_8004BFE4(), func_8004BFFC();
extern void func_8004ED4C();
extern void func_8004F398();
extern void func_8004F464();
extern void func_8004F51C();
extern void func_8005157C();
extern void func_8005161C();
extern void func_80051A1C();
extern void func_80057020();
extern void func_80059CB0();
extern void func_8005A06C();
extern void func_800309A0();
extern void func_800312F4();

int func_80030900()
{
    func_800309A0();
    if (D_80079E5C == D_8005AE50) {
        if (D_80079E6C != 1) {
            if (!(D_80079E5C & 0x50005000))
                func_800466E8(0);
        }
    } else if (D_8005AE50 == 0) {
        func_800466E8(D_80079E5C);
    }
    D_8005AE50 = D_80079E5C;
    return 0;
}

void func_800309A0()
{
    if ((D_80079E6C == 0 || D_80079E6C == 3) && D_80079E74++ > 0x3C) {
        if (D_80079E6C == 3 && D_80066978 != 0x32) {
            D_8005AF04 = 0;
            return;
        } else {
            D_80079E74 = 0;
            func_800359D4(0);
            if (D_80079E38 != 0 && D_8005AF04 == 0) {
                func_80034B00();
                D_80079E78 = 0;
                D_8005AF04 = 1;
            } else if (D_80079E34 != 0) {
                D_8005AF04 = 0;
                func_800359D4(1);
            }
            if (D_80079E38 == 0 && D_80079E34 == 0 && D_80079E78 == 0 && func_800359D4(1) > 0) {
                if (D_80079E6C == 0) {
                    if (D_80079E3C != 0) {
                        if (D_80079E30 != 0)
                            func_80057020();
                        if (func_800359D4(1) > 0 && D_80079E3C != 0
                            && (func_80059CB0(0), func_8004ED4C(3), func_80030694(0) > 0)) {
                            func_8005A06C();
                            D_80079E78 = 1;
                            D_80079E38 = 0;
                            D_80079E34 = 0;
                            func_80059CB0(0);
                            func_8004ED4C(3);
                            func_800360E8();
                            func_8003D574();
                            D_80079E68 = 1;
                            return;
                        }
                    } else if (D_80079E3C == 0 && D_80079E40 == 0) {
                        D_800EA7C0 = 4;
                        return;
                    } else if (D_80079E40 != 0 && D_80079E58 == 0 && func_800377D8() != 0) {
                        D_80079E44 = 0;
                        D_800EA7C0 = 3;
                        func_80033D4C(0);
                        D_80079E70 = 1;
                        return;
                    }
                } else if (D_80079E6C == 3 && func_800377D8() != 0) {
                    D_80079E44 = 0;
                    func_80033D4C(0);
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

/* NON_MATCHING: 308/373; ROM frame is 0x60 (the two colour triples sit at sp54/sp58 right above the three saved pointers, mine land 12 bytes higher), and the constant 1 for the stores lives in $a1 */
void func_80030D20(buf)
    char *buf;
{
    char *b2;
    char *d1;
    char *d2;
    char col[3];
    char col2[3];

    func_8004BFE4(0x140, 0xF0);
    func_8004BFFC(0x200);
    func_8004BF30(0, 0, 0);
    func_8004BF50(0x80, 0x80, 0xFF);
    func_80043F40(1);
    func_8005157C(buf, 0, 0, 0x280, 0x1E0);
    b2 = buf + 0x1420;
    func_8005157C(b2, 0, 0, 0x280, 0x1E0);
    d1 = buf + 0x5C;
    func_8005161C(d1, 0, 2, 0x280, 0x1DE);
    d2 = buf + 0x147C;
    func_8005161C(d2, 0, 2, 0x280, 0x1DE);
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
    func_8004F464(buf, 1);
    func_8004F464(b2);
    func_8004F51C(d1);
    func_8004F51C(d2);
    func_80048E20(0x801A8800, 0x6C, 0x23, 0xEC);
    func_80048E20(0x801AA800, 0x6C, 0x23, 0xEC);
    func_80048E20(0x801AC800, 0x6C, 0x23, 0xEC);
    func_80048E20(0x801AE800, 0x6C, 0x23, 0xEC);
    func_80048E20(0x801B0800, 0x6C, 0x23, 0xEC);
    func_80048E20(0x801B2800, 0x6C, 0x23, 0xEC);
    func_800491C4(0x801B6800, 0x80, 0x78, 0x78, 0x3C, 0x3C, 0x3B, -0xC, -0xC, D_8005AF10, D_8005AF14);
    col[0] = 1; col[1] = 0x1A; col[2] = 0xD;
    col2[0] = 2; col2[1] = 0xFF; col2[2] = 0x8F;
    func_800491C4(0x801BE800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, col, col2);
    col[1] = 1; col[2] = 0x8C; col[0] = 1;
    col2[0] = 1; col2[1] = 1; col2[2] = 0xFF;
    func_800491C4(0x801C0800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, D_8005AF10, D_8005AF14);
    col[0] = 0x2D; col[1] = 1; col[2] = 1;
    col2[0] = 0xFF; col2[1] = 1; col2[2] = 1;
    func_800491C4(0x801C2800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, col, col2);
    col[0] = 0x2D; col[1] = 0x1E; col[2] = 1;
    col2[0] = 0xFF; col2[1] = 0xCC; col2[2] = 1;
    func_800491C4(0x801C4800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, col, col2);
    col[0] = 0x2D; col[1] = 0x2D; col[2] = 1;
    col2[0] = 0xFF; col2[1] = 0xFF; col2[2] = 1;
    func_800491C4(0x801C6800, 0x100, 0x38, 0x38, 0x1C, 0x1C, 0x1A, -0xA, -0xA, col, col2);
    col[0] = 0x17; col[1] = 5; col[2] = 0x2D;
    col2[0] = 0x99; col2[1] = 0x25; col2[2] = 0xFF;
    func_800491C4(0x801C8800, 0x80, 0x58, 0x58, 0x2C, 0x2C, 0x2B, -0xC, -0xC, col, col2);
    col[2] = 0x8C; col[1] = 0x3E; col[0] = 0x3E;
    func_80048990(0x801CCA00, 0x8C, 0x1C, col);
    func_800312F4(buf);
    func_800312F4(b2);
    func_8004F464(buf);
    func_8004F398(buf + 0x1070);
    func_8004F464(b2);
    func_8004F398(buf + 0x2490);
    *(char *)(buf + 0x1437) = 0;
    *(char *)(buf + 0x17) = 0;
    func_8004F464(buf);
    func_8004F464(b2);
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

void func_800312F4(buf)
    DBUF *buf;
{
    func_80051A1C(&buf->bg);
    buf->bg.b0 = 0x20;
    buf->bg.r0 = 0;
    buf->bg.g0 = 0;
    setXYWH(&buf->bg, buf->clip.x, buf->clip.y, 0x280, 0x1E0);
    func_80049478(buf->sprite, 0x100, 0x140, 0xF0, 0x122, 0x122, 0, 0, D_8005AF10, D_8005AF14);
}
