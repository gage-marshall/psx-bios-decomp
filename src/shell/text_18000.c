/*
 * shell: entry and main loop. func_80030000 initialises the shell (heap, display, sound,
 * CD, memory card checks), picks the starting screen and falls into the per-frame loop in
 * func_80030264 (flip display-list buffers, run the current screen, draw sprites).
 * func_800307A8 formats the BIOS version/date strings read from ROM (0xBFC7FF32).
 */
#include "common.h"

typedef struct {
    int w[0x1C];
} SPRITE;

typedef struct {
    int count;
    SPRITE spr[2][0x80];
} SPRLIST;

extern void func_8005A900(), func_8005A910(), func_80040420(), func_8004EFC0();
extern void func_8003FDE0(), func_8003FEB8(), func_8003F940(), func_800404C0();
extern void func_80059CB0(), func_8004ED4C(), func_80035C04(), func_80035DFC();
extern int func_80035F74(), func_800359D4();
extern void func_80057020(), func_8003FB54(), func_800360E8(), func_8003D574();
extern void func_8003DEBC(), func_80059E60(), func_80059F40(), func_8004B720();
extern void func_8005A920(), func_80043F4C(), func_8005A930(), func_80059F84();
extern int func_80059F08();
extern void func_80030D20(), func_8003FE98(), func_8004F058(), func_8003D4C0();
extern int func_80030900(), func_800377D8(), func_8003E690();
extern void func_800313D0(), func_8003153C(), func_80031A68(), func_80040094();
extern void func_8003E6E0(), func_80036400(), func_80039510(), func_8003C2E8();
extern void func_80045110(), func_80044BB0(), func_8003E91C();
extern int func_8003EC40(), func_8005A940(), func_8003FC0C(), func_8005A960();
extern void func_8003F414(), func_80041B10(), func_8003F1C0(), func_8005A950();
extern void func_8004325C();

extern int D_8005AE50, D_8005AE58;
extern char *D_8005AE5C;
extern char D_8005AE60[], D_8005AEA4[], D_8005AEBC[], D_8005AEF8[], D_8005AEFC[];
extern int D_80079E20, D_80079E24, D_80079E28, D_80079E2C, D_80079E30, D_80079E34;
extern int D_80079E38, D_80079E3C, D_80079E40, D_80079E44, D_80079E50, D_80079E54;
extern int D_80079E58, D_80079E5C, D_80079E64, D_80079E68, D_80079E6C;
extern SPRLIST D_800DFFB0;
extern int D_800E6FB4, D_800EA7C0;
extern char D_800EA8A8[], D_800ED0E8[];

void func_80030264();
int func_80030694();
void func_80030798();
/* NON_MATCHING: 69 diffs; loops/strings/frame match, but the ROM keeps the string pointer in a2 (stored to its stack slot once, reloaded as a2 before each call), mine puts it in a3 and rematerialises the constant for the 2nd call */
int func_800307A8();

void func_80030000()
{
    func_8005A900();
    D_80079E68 = 0;
    D_8005AE58 = 0;
    func_8005A910(0x80140000, 0x20000);
    D_80079E20 = func_800307A8();
    D_80079E24 = 4;
    D_80079E28 = 0;
    D_80079E2C = 0;
    func_80040420(D_80079E20);
    func_8004EFC0(0);
    func_8003FDE0(1);
    func_8003FEB8();
    func_8003F940(D_80079E20);
    func_800404C0(0);
    func_80030798(0);
    func_80059CB0(0);
    func_8004ED4C(3);
    func_80035C04();
    func_80030798(1);
    func_80035DFC();
    D_80079E34 = 1;
    D_80079E38 = 1;
    D_80079E3C = 0;
    D_80079E40 = 0;
    D_80079E68 = 0;
    D_80079E58 = 0;
    if (func_80035F74() < 0) {
        D_80079E30 = 0;
    } else {
        D_80079E30 = 1;
    }
    func_80030798(2);
    if (func_800359D4(1) >= 0 && D_80079E3C != 0) {
        if (D_80079E30 != 0) {
            func_80057020();
        }
        if (func_800359D4(1) >= 0 && D_80079E3C != 0) {
            func_8003FB54();
            if (func_80030694(1) < 0) {
                D_80079E3C = 0;
                D_80079E38 = 1;
                D_80079E34 = 1;
                D_80079E40 = 0;
            } else {
                func_800360E8();
                func_80030798(5);
                func_8003D574();
                return;
            }
        }
    }
    D_80079E5C = 0x02000200;
    D_8005AE50 = 0x04000400;
    func_8003DEBC();
    func_80059E60(0xF2000002, 0x1000, 0x1000);
    func_80059F40(0xF2000002);
    func_8004B720();
    D_80079E50 = 0;
    D_80079E54 = 0;
    func_80030264();
    func_8005A920(0x20000001, 0);
}

void func_80030264()
{
    int unused;
    int n, i;

    func_80043F4C();
    n = func_80059F08(0xF2000002);
    while (n-- != 0) {
        func_8005A930();
    }
    func_80059E60(0xF2000002, 0, 0x2000);
    func_80059F84(0xF2000002);
    func_80030D20(D_800EA8A8);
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
        if (func_800377D8() != 0) {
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
    func_8003FB54();
    func_8003FE98();
    func_8004F058(1);
    func_8003D4C0();
    while (func_80030900() == 0 && D_80079E68 == 0) {
        if (D_800EA7C0 >= 0 && func_8003E690() == 0) {
            func_800313D0(D_800EA8A8, &D_8005AE5C, 0);
            func_8003153C(D_8005AE5C);
            func_800313D0(D_800EA8A8, &D_8005AE5C, 0);
            func_8003153C(D_8005AE5C);
            func_80031A68(D_800EA7C0);
            D_800EA7C0 = -1;
            func_80040094(0);
        } else if (D_800EA7C0 == -2 && func_8003E690() == 0) {
            func_80031A68(1);
            D_800EA7C0 = -1;
        } else {
            func_8003E6E0(D_8005AE5C);
            func_800313D0(D_800EA8A8, &D_8005AE5C, 1);
            func_80036400();
            if (D_80079E6C == 1) {
                func_80039510(D_80079E5C, D_8005AE5C);
                func_8003C2E8();
            }
            func_80045110(D_8005AE5C);
            for (i = 0; i < D_800DFFB0.count; i++) {
                if (D_800DFFB0.spr[D_80079E64][i].w[0x1B] != 0x3FE) {
                    func_80044BB0(D_8005AE5C, &D_800DFFB0.spr[D_80079E64][i]);
                }
            }
            func_8003E91C(D_8005AE5C);
            func_8003153C(D_8005AE5C);
        }
    }
}

int func_80030694(arg0)
    int arg0;
{
    if (func_8003EC40(&D_8005AE58) < 0) {
        return -1;
    }
    if (D_80079E2C != 0) {
        if (func_8005A940(D_800ED0E8, D_8005AE60) == 0) {
            func_8003F414(1);
        } else {
            return -1;
        }
    } else {
        func_8003F414(1);
    }
    func_8003D574();
    func_8004EFC0(1);
    if (arg0 == 0) {
        func_8003FDE0(0);
        func_80040094(0x5E);
    }
    func_80041B10(arg0);
    func_8003F1C0();
    while (func_8003FC0C() == 1) {
        func_80059CB0(0);
    }
    func_80059CB0(0);
    func_8004ED4C(3);
    return 1;
}

void func_80030798(arg0)
    unsigned char arg0;
{
    *(volatile unsigned char *)0x1F802041 = arg0;
}

/* NON_MATCHING: 69 diffs; loops/strings/frame match, but the ROM keeps the string pointer in a2 (stored to its stack slot once, reloaded as a2 before each call), mine puts it in a3 and rematerialises the constant for the 2nd call */
int func_800307A8()
{
    unsigned char *p;
    unsigned char a[0x40], b[0x40];
    int i;

    p = (unsigned char *)0xBFC7FF32;
    func_8004325C(a, 0x40, p);
    func_8004325C(b, 0x40, p);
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
    if (a[func_8005A960(a)] == 0x45) {
        return 1;
    }
    return 0;
}

void func_800308C4(dst, src, n)
    char *dst, *src;
    int n;
{
    while (n-- != 0) {
        *dst++ = *src++;
    }
}
