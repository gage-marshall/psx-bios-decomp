/*
 * shell: boot logo animation (the Sony Computer Entertainment screen shown before the
 * main menu). func_80040520 runs the whole sequence: it builds the three logo sprites
 * (func_8004089C) and the animated mesh objects (func_80040BB4), then loops drawing frames
 * while func_800411F4 moves the mesh and func_800417A0 fades the logo palettes (3 CLUTs of
 * 16 colours, 5-bit channels) between frames.
 */
#include "common.h"

typedef struct {
    short x, y, w, h;
} RECT;

typedef struct {
    char pad[0x4A];
    short x, y;     /* CLUT position in VRAM */
    char pad2[0x70 - 0x4E];
} SPR;     /* sprite, 0x70 bytes */

typedef struct {
    char b[0x150];
} SET;      /* three 0x70-byte sprites / 0x54-byte mesh objects per display buffer */

typedef struct {
    unsigned short r : 5, g : 5, b : 5, a : 1;
} PIX;

#define SCREEN_H (D_80079E20 ? 0xC8 : 0xF0)

extern void func_8003FA5C(), func_80043F4C(), func_80044320(), func_80044824();
extern void func_80044A88(), func_80044B54(), func_80047240(), func_800476D0();
extern void func_80047748(), func_800477CC(), func_8004788C(), func_800478DC();
extern void func_80047C40(), func_8004813C(), func_8004818C(), func_800481DC();
extern void func_8004825C(), func_800482CC(), func_8004834C();
extern void func_8004F058(), func_8004F0A0(), func_8004F124(), func_8004F160();
extern void func_80051834();
extern int func_80040520();
extern void func_8004089C(), func_80040BB4();
extern int func_800411F4(), func_800417A0();

extern char *D_8005AE5C;
extern char D_80074C70[], D_80076330[], D_80077F90[];
extern short D_80078060, D_80078064, D_80078068, D_8007806C;
extern int D_80079E20, D_80079E64;
extern RECT D_80083ED0[3];
extern short D_80083EE8[3][16], D_80083F48[3][16];
extern short D_80083FA8, D_80083FAA, D_80083FAC, D_80083FAE, D_80083FB0, D_80083FB2, D_80083FB4;
extern int D_80083FB8, D_80083FBC, D_80083FC0, D_80083FC4, D_80083FC8;
extern SET D_80138208[], D_80138278[], D_801382E8[];
extern SET D_80138C88[], D_80138C94[], D_80138CDC[], D_80138CE8[], D_80138D30[], D_80138D3C[];

int func_800404C0(arg0)
    short arg0;
{
    while (func_80040520() == 0 && arg0 == 1) {
    }
    return 0;
}

/* returns nothing useful; func_800404C0 tests the leftover $v0 */
int func_80040520()
{
    int n;

    func_80047240(0);
    func_80047C40(0, 0, 0);
    func_8004788C();
    func_80047240(D_80078068);
    func_80047C40(0, 0, 0);
    func_8004788C();
    D_80078064 = 0x46;
    D_80078060 = 0x100;
    func_8004089C(D_80078068);
    func_80040BB4(D_80078068);
    func_8004F058(1);
    if (D_8007806C != 0) {
        func_80047C40(0xB4, 0xB4, 0xB4);
        func_800478DC(SCREEN_H / 4);
    }
    func_800411F4(1, D_80078068, SCREEN_H / 4);
    func_800417A0(0x11);
    n = 0;
    while (n < SCREEN_H / 2) {
        n += func_800411F4(0, D_80078068, 0);
        func_800476D0();
        if (n >= 0x2329) {
            n = 1;
        }
        func_80051834(D_8005AE5C + 0x80, &D_80138CE8[D_80079E64]);
        func_80051834(D_8005AE5C + 0x80, &D_80138D3C[D_80079E64]);
        func_80051834(D_8005AE5C + 0x84, &D_80138C94[D_80079E64]);
        if (n != 0) {
            D_80079E64 = 1;
            func_800417A0(0);
            func_80044B54(D_8005AE5C + 0x74, &D_80138208[D_80079E64]);
            func_80044B54(D_8005AE5C + 0x78, &D_80138278[D_80079E64]);
            func_80044B54(D_8005AE5C + 0x7C, &D_801382E8[D_80079E64]);
        }
        func_80047C40(0xB4, 0xB4, 0xB4);
        func_800477CC();
        func_80047748();
        func_8003FA5C();
    }
}

void func_8004089C(arg0)
    short arg0;
{
    func_80043F4C();
    for (D_80079E64 = 0; D_80079E64 < 2; D_80079E64++) {
        func_80044320(&D_80138208[D_80079E64], D_80074C70, 1);
        func_80044320(&D_80138278[D_80079E64], D_80076330, 1);
        func_80044320(&D_801382E8[D_80079E64], D_80077F90, 1);
        func_80044A88(&D_80138208[D_80079E64], 0x80, 0x80, 0x80);
        func_80044A88(&D_80138278[D_80079E64], 0x80, 0x80, 0x80);
        func_80044A88(&D_801382E8[D_80079E64], 0x80, 0x80, 0x80);
        func_80044824(&D_80138208[D_80079E64], 0x140, 0x50 / (arg0 ? 1 : 2));
        func_80044824(&D_80138278[D_80079E64], 0x140, 0x19C / (arg0 ? 1 : 2));
        func_80044824(&D_801382E8[D_80079E64], 0x160, 0x16D / (arg0 ? 1 : 2));
    }
}

/* Builds the three animated mesh objects per display buffer: a fan of quads coloured
 * (r, g) from the brightness D_80078064, sized by half/quarter of the screen scale. */
void func_80040BB4(arg0)
    short arg0;
{
    short r, g;
    int hw, h;

    hw = D_80078060 / 2;
    h = D_80078060 / (arg0 ? 2 : 4);
    r = D_80078064 * 0xFF / 100;
    g = D_80078064 * 0xC8 / 100;
    for (D_80079E64 = 0; D_80079E64 < 2; D_80079E64++) {
        func_8004813C(&D_80138C88[D_80079E64], D_80079E64);
        func_800481DC(&D_80138C88[D_80079E64], 0, r, 0, 0);
        func_800481DC(&D_80138C88[D_80079E64], 1, r, g, 0);
        func_800481DC(&D_80138C88[D_80079E64], 2, r, g, 0);
        func_800481DC(&D_80138C88[D_80079E64], 3, r, 0, 0);
        func_8004825C(&D_80138C88[D_80079E64], 0, -hw, 0);
        func_8004825C(&D_80138C88[D_80079E64], 1, 0, -h);
        func_8004825C(&D_80138C88[D_80079E64], 2, 0, h);
        func_8004825C(&D_80138C88[D_80079E64], 3, hw, 0);
        func_8004834C(&D_80138C88[D_80079E64], 0, 0);
        func_8004818C(&D_80138CDC[D_80079E64]);
        func_800481DC(&D_80138CDC[D_80079E64], 0, r, 0, 0);
        func_800481DC(&D_80138CDC[D_80079E64], 1, r, g, 0);
        func_800481DC(&D_80138CDC[D_80079E64], 2, r, g, 0);
        func_8004825C(&D_80138CDC[D_80079E64], 0, 0, 0);
        func_8004825C(&D_80138CDC[D_80079E64], 1, hw, -h);
        func_8004825C(&D_80138CDC[D_80079E64], 2, hw, h);
        func_8004834C(&D_80138CDC[D_80079E64], -hw, 0);
        func_8004818C(&D_80138D30[D_80079E64]);
        func_800481DC(&D_80138D30[D_80079E64], 0, r, 0, 0);
        func_800481DC(&D_80138D30[D_80079E64], 1, r, g, 0);
        func_800481DC(&D_80138D30[D_80079E64], 2, r, g, 0);
        func_8004825C(&D_80138D30[D_80079E64], 0, 0, 0);
        func_8004825C(&D_80138D30[D_80079E64], 1, -hw, -h);
        func_8004825C(&D_80138D30[D_80079E64], 2, -hw, h);
        func_8004834C(&D_80138D30[D_80079E64], hw, 0);
    }
}

/* Mesh slide: arg0 != 0 sets up the motion (arg1 = low resolution, arg2 = length in steps);
 * arg0 == 0 advances the step counter D_80083FA8 and moves the two mesh halves, returning 1
 * once the length is exceeded. */
/* NON_MATCHING: 266 diffs; same expressions, but the ROM keeps the step counter in a3 (also used as the 0 returned/stored on the init path) and compares D_80083FC0 in v0; mine uses v0/v1 and an extra sll/sra */
int func_800411F4(arg0, arg1, arg2)
    short arg0, arg1, arg2;
{
    int a, b;

    if (arg0 != 0) {
        D_80083FB8 = 0x1000;
        D_80083FBC = 0x8D2;
        a = D_80078060 / 4;
        b = D_80078060 / 16;
        D_80083FAA = (a + b) * 100;
        D_80083FAC = (a - b) * 100 / (arg1 ? 1 : 2);
        D_80083FAE = (-D_80078060 / 2) * 100;
        D_80083FB2 = (D_80078060 / 2) * 100;
        D_80083FB4 = 0;
        D_80083FB0 = 0;
        D_80083FC0 = arg2;
        D_80083FA8 = 0;
        return 0;
    }
    if (D_80083FA8 < 0x1000) {
        D_80083FA8++;
    }
    if (D_80083FC0 < D_80083FA8) {
        func_8004834C(&D_80138CDC[D_80079E64], (D_80083FAE + D_80083FAA) / 100,
                      (D_80083FB0 - D_80083FAC) / 100);
        func_8004834C(&D_80138D30[D_80079E64], (D_80083FB2 - D_80083FAA) / 100,
                      (D_80083FB4 + D_80083FAC) / 100);
        return 1;
    }
    func_800482CC(&D_80138CDC[D_80079E64], D_80083FB8 - D_80083FBC * D_80083FA8 / D_80083FC0);
    func_8004834C(&D_80138CDC[D_80079E64],
                  (D_80083FAE + D_80083FAA * D_80083FA8 / D_80083FC0) / 100,
                  (D_80083FB0 - D_80083FAC * D_80083FA8 / D_80083FC0) / 100);
    func_800482CC(&D_80138D30[D_80079E64], D_80083FB8 - D_80083FBC * D_80083FA8 / D_80083FC0);
    func_8004834C(&D_80138D30[D_80079E64],
                  (D_80083FB2 - D_80083FAA * D_80083FA8 / D_80083FC0) / 100,
                  (D_80083FB4 + D_80083FAC * D_80083FA8 / D_80083FC0) / 100);
    return 0;
}

/*
 * Fades the three logo CLUTs towards their source palettes, one step per call. The step
 * counter and the total (D_80083FC4, D_80083FC8) are globals the compiler keeps in
 * registers around func_8004F124; arg0 != 0 starts a fade of arg0 steps (and re-uploads
 * the source palettes), arg0 == 0 continues it. Returns -1 once the fade is finished.
 * Each colour channel becomes c * step / total + (total - step) * 22 / total.
 */
int func_800417A0(arg0)
    short arg0;
{
    int i, j;
    PIX px;

    if (arg0 != 0) {
        for (i = 0; i < 3; i++) {
            D_80083ED0[i].x = ((SPR *)&D_80138208[D_80079E64])[i].x;
            D_80083ED0[i].y = ((SPR *)&D_80138208[D_80079E64])[i].y;
            D_80083ED0[i].w = 0x10;
            D_80083ED0[i].h = 1;
            func_8004F160(&D_80083ED0[i], D_80083EE8[i]);
            func_8004F0A0(0);
        }
        D_80083FC8 = arg0;
        D_80083FC4 = 0;
    }
    if (D_80083FC4 < 0x1000) {
        D_80083FC4++;
    }
    if (D_80083FC8 < D_80083FC4) {
        return -1;
    }
    for (i = 0; i < 3; i++) {
        for (j = 0; j < 16; j++) {
            *(short *)&px = D_80083EE8[i][j];
            if (*(short *)&px != 0) {
                px.r = (int)px.r * D_80083FC4 / D_80083FC8 +
                       (D_80083FC8 - D_80083FC4) * 22 / D_80083FC8;
                px.g = (int)px.g * D_80083FC4 / D_80083FC8 +
                       (D_80083FC8 - D_80083FC4) * 22 / D_80083FC8;
                px.b = (int)px.b * D_80083FC4 / D_80083FC8 +
                       (D_80083FC8 - D_80083FC4) * 22 / D_80083FC8;
            }
            D_80083F48[i][j] = *(short *)&px;
        }
        func_8004F124(&D_80083ED0[i], D_80083F48[i]);
    }
    return 0;
}
