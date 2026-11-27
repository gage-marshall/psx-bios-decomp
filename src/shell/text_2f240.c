/*
 * shell: screen/display management. Double-buffered draw/display environments (D_800EA8A8 /
 * D_800EBCC8, the "current" one is D_8005AE5C), NTSC/PAL-style interlace (640x480) vs
 * 640x240 setup in func_80047240, fade helpers that interpolate the three brightness
 * values D_80078394/98/9C over N frames, and builders for TIM-like image packets
 * (func_80047CF4: 4bpp / 8bpp / 16bpp, clut + pixels).
 */
#include "common.h"

struct bytes8 {
    char b[8];
};

struct Tim4 {
    int id;
    int flag;
    int bnum;
    short x, y, w, h;
    char clut[0x20];
    int pbnum;
    short px, py, pw, ph;
    char pix[1];
};

struct Tim8 {
    int id;
    int flag;
    int bnum;
    short x, y, w, h;
    char clut[0x200];
    int pbnum;
    short px, py, pw, ph;
    char pix[1];
};

struct Tim16 {
    int id;
    int flag;
    int bnum;
    short x, y, w, h;
    char pix[1];
};

struct words28 {
    int w[7];
};

extern void func_80047C40(short, short, short);
extern void func_80047F64();
extern int func_80043F30();
extern void func_80043F40();
extern void func_8004ED4C();
extern void func_8004F0A0();
extern void func_8004F124();
extern void func_8004F364();
extern void func_8004F410();
extern void func_8004F464();
extern void func_8004F51C();
extern void func_8005157C();
extern void func_8005161C();
extern void func_80051834();
extern void func_80051A1C();
extern int func_80059CB0();
extern int func_8005A044();
extern void func_800308C4();

extern char *D_8005AE5C;
extern int D_80078390;
extern int D_80078394;
extern int D_80078398;
extern int D_8007839C;
extern int D_800783B0;
extern int D_800783B4;
extern int D_800783B8;
extern int D_80079E20;
extern int D_80079E64;
extern struct bytes8 D_80089E00;
extern struct words28 D_80089E08;
extern int D_80089E24;
extern int D_80089E28;
extern short D_800EA8A8;
extern short D_800EA8AA;
extern short D_800EA904[];
extern short D_800EA90C;
extern short D_800EA90E;
extern short D_800EA910;
extern short D_800EA912;
extern char D_800EA916;
extern short D_800EB918[];
extern short D_800EB920;
extern short D_800EB922;
extern short D_800EB924;
extern short D_800EB926;
extern short D_800EB928;
extern short D_800EB92A;
extern short D_800EB92C;
extern short D_800EB92E;
extern short D_800EBCC8;
extern short D_800EBCCA;
extern short D_800EBD24[];
extern short D_800EBD2C;
extern short D_800EBD2E;
extern short D_800EBD30;
extern short D_800EBD32;
extern char D_800EBD36;
extern short D_800ECD38[];
extern short D_800ECD40;
extern short D_800ECD42;
extern short D_800ECD44;
extern short D_800ECD46;
extern short D_800ECD48;
extern short D_800ECD4A;
extern short D_800ECD4C;
extern short D_800ECD4E;

/* set up both buffers for interlaced (arg != 0) or non-interlaced video */
/* NON_MATCHING: only the order of two lui/lh pairs differs (4 words, around the func_80051A1C(D_800ECD38,...) call) */
void func_80047240(arg)
    short arg;
{
    if (D_800783B4 == 0 || func_80043F30() != arg) {
        func_8004ED4C(0);
        func_80043F40(arg);
        if (arg != 0) {
            D_80089E24 = 640;
            D_80089E28 = 480;
            func_8005157C(&D_800EA8A8, 0, 0, 640, 480);
            func_8005157C(&D_800EBCC8, 0, 0, D_80089E24, D_80089E28);
            func_8005161C(D_800EA904, 0, 2, D_80089E24, D_80089E28 - 2);
            func_8005161C(D_800EBD24, 0, 2, D_80089E24, D_80089E28 - 2);
            if (D_80079E20 != 0) {
                D_800EBD2C = D_800EA90C = 3;
                D_800EBD2E = D_800EA90E = 27;
                D_800EBD30 = D_800EA910 = 0;
                D_800EBD36 = D_800EA916 = 1;
            }
            D_800EBD32 = D_800EA912 = (D_80089E28 - 2) / 2;
        } else {
            D_80089E24 = 640;
            D_80089E28 = 240;
            func_8005157C(&D_800EA8A8, 0, 1, 640, 240);
            func_8005157C(&D_800EBCC8, 0, 241, D_80089E24, D_80089E28);
            func_8005161C(D_800EA904, 0, 241, D_80089E24, D_80089E28 - 1);
            func_8005161C(D_800EBD24, 0, 1, D_80089E24, D_80089E28 - 1);
            if (D_80079E20 != 0) {
                D_800EBD2C = D_800EA90C = 3;
                D_800EBD2E = D_800EA90E = 27;
                D_800EBD30 = D_800EA910 = 0;
                D_800EBD36 = D_800EA916 = 1;
            }
            D_800EBD32 = D_800EA912 = D_80089E28 - 1;
        }
        func_80051A1C(D_800EB918);
        D_800EB920 = D_800EA8A8;
        D_800EB922 = D_800EA8AA;
        D_800EB924 = D_800EA8A8 + D_80089E24;
        D_800EB926 = D_800EA8AA;
        D_800EB928 = D_800EA8A8;
        D_800EB92A = D_800EA8AA + D_80089E28;
        D_800EB92C = D_800EA8A8 + D_80089E24;
        D_800EB92E = D_800EA8AA + D_80089E28;
        func_80051A1C(D_800ECD38, D_800EA8A8, D_800EA8AA);
        D_800ECD40 = D_800EBCC8;
        D_800ECD42 = D_800EBCCA;
        D_800ECD44 = D_800EBCC8 + D_80089E24;
        D_800ECD46 = D_800EBCCA;
        D_800ECD48 = D_800EBCC8;
        D_800ECD4A = D_800EBCCA + D_80089E28;
        D_800ECD4C = D_800EBCC8 + D_80089E24;
        D_800ECD4E = D_800EBCCA + D_80089E28;
        D_800783B4++;
    }
}

void func_80047648()
{
    if (D_800783B4 != 0) {
        D_800783B4--;
    }
    if (D_800783B4 == 0) {
        func_8004ED4C(1);
        func_8004ED4C(0);
    }
}

void func_8004768C()
{
    if (D_800783B4 != 0) {
        D_800783B4--;
    }
    if (D_800783B4 == 0) {
        func_80059CB0(0);
        func_8004ED4C(3);
    }
}

/* swap the current buffer; returns 1 if the new current buffer is the second one */
/* NON_MATCHING: ROM sign-extends the 0/1 result (sll/sra) and loads the buffer address into $3; we fold the extension away (12/30) */
short func_800476D0()
{
    short v;

    if (D_8005AE5C == (char *)&D_800EA8A8) {
        D_8005AE5C = (char *)&D_800EBCC8;
    } else {
        D_8005AE5C = (char *)&D_800EA8A8;
    }
    func_8004F364(D_8005AE5C + 0x70, 0x400);
    v = 1;
    if (D_8005AE5C == (char *)&D_800EA8A8) {
        v = 0;
    }
    return v;
}

void func_80047748()
{
    func_8004F0A0(0);
    func_80059CB0(0);
    func_8004F464(D_8005AE5C);
    func_8004F51C(D_8005AE5C + 0x5C);
    func_8004F410(D_8005AE5C + 0x106C);
    if (D_80079E64 == 0) {
        D_80079E64 = 1;
    } else {
        D_80079E64 = 0;
    }
}

void func_800477CC()
{
    D_8005AE5C[0x1074] = D_80078394;
    D_8005AE5C[0x1075] = D_80078398;
    D_8005AE5C[0x1076] = D_8007839C;
    func_80051834(D_8005AE5C + 0x106C, D_8005AE5C + 0x1070);
}

int func_80047838(arg)
    short arg;
{
    int v = func_8005A044(arg);

    if (v == D_800783B8) {
        return v & D_800783B0;
    }
    D_800783B8 = v;
    return v;
}

void func_8004788C()
{
    int i;

    for (i = 0; i != 4; i++) {
        func_800476D0();
        func_800477CC();
        func_80047748();
    }
}

/* fade from the current brightness to the target over n frames */
/* NON_MATCHING: same short-arithmetic residue as func_80047AA8 (ROM keeps r,g,b as ints and narrows at the call; 104/115) */
void func_800478DC(n)
    short n;
{
    short r, g, b;
    int i;
    int tr = D_80078394;
    int tg = D_80078398;
    int tb = D_8007839C;
    short sr = tr / n;
    short sg = tg / n;
    short sb = tb / n;

    for (i = 0; i <= n; i++) {
        if (i == n) {
            r = tr;
            g = tg;
            b = tb;
        } else {
            r = sr * i;
            g = sg * i;
            b = sb * i;
        }
        func_800476D0();
        func_80047C40(r, g, b);
        func_800477CC();
        func_80047748();
    }
}

/* NON_MATCHING: ROM narrows r,g,b to short only at the call to func_80047C40 and multiplies the pre-extended quotients; we re-extend (63/102) */
void func_80047AA8(n)
    short n;
{
    int r, g, b;
    short sr = D_80078394 / n;
    short sg = D_80078398 / n;
    short sb = D_8007839C / n;
    int i = n;

    if (n > 0) {
        r = sr * i;
        g = sg * i;
        b = sb * i;
        do {
            func_800476D0();
            func_80047C40(r, g, b);
            func_800477CC();
            func_80047748();
            i--;
            r -= sr;
            g -= sg;
            b -= sb;
        } while (i > 0);
    }
    func_8004788C();
}

void func_80047C40(r, g, b)
    short r;
    short g;
    short b;
{
    D_80078394 = r;
    D_80078398 = g;
    D_8007839C = b;
}

void func_80047C74(a, b)
    struct bytes8 *a;
    struct words28 *b;
{
    D_80089E00 = *a;
    D_80089E08 = *b;
    D_80078390 = 1;
}

void func_80047CE8()
{
    D_80078390 = 0;
}

/* fill in a TIM-style image packet (header, clut, pixels): 4bpp (0), 8bpp (1) or 16bpp (2) */
void func_80047CF4(tim, w, h, mode, pix, clut)
    struct Tim4 *tim;
    int w;
    int h;
    int mode;
    char *pix;
    char *clut;
{
    struct Tim8 *t8 = (struct Tim8 *)tim;
    struct Tim16 *t16 = (struct Tim16 *)tim;

    switch (mode) {
    case 0:
        tim->x = 0;
        tim->y = 0;
        tim->id = 0x10;
        tim->w = 0x10;
        tim->h = 1;
        tim->flag = mode | 8;
        tim->bnum = 0x2C;
        func_800308C4(tim->clut, clut, 0x20);
        tim->px = 0;
        tim->py = 0;
        tim->pw = w;
        tim->ph = h;
        tim->pbnum = w * h * 2 + 0xC;
        func_800308C4(tim->pix, pix, w * h * 2);
        break;
    case 1:
        t8->x = 0;
        t8->y = 0;
        t8->h = 1;
        t8->id = 0x10;
        t8->flag = mode | 8;
        t8->w = 0x100;
        t8->bnum = 0x10C;
        func_80047F64(t8->clut, clut, 0x100);
        t8->px = 0;
        t8->py = 0;
        t8->pw = w;
        t8->ph = h;
        t8->pbnum = w * h * 2 + 0xC;
        func_80047F64(t8->pix, pix, w * h * 2);
        break;
    case 2:
        t16->flag = mode;
        t16->x = 0;
        t16->id = 0x10;
        t16->y = 0;
        t16->w = w;
        t16->h = h;
        t16->bnum = w * h + 0xC;
        func_80047F64(t16->pix, pix, w * h * 2);
        break;
    }
}

/* upload an image row-pair by row-pair (every other line, for the interlaced field) */
/* NON_MATCHING: statement scheduling of the RECT init differs (18/50) */
void func_80047E9C(r, buf)
    short *r;
    char *buf;
{
    short rc[4];

    rc[0] = r[0];
    rc[1] = r[1];
    rc[2] = r[2];
    rc[3] = 1;
    if (func_80059CB0(1) != 0) {
        rc[1]++;
    }
    while (rc[1] < r[1] + r[3]) {
        func_8004F124(rc, buf);
        rc[1] += 2;
        buf += r[2] * 4;
    }
}

/* byte copy (src, dst, n) */
void func_80047F64(src, dst, n)
    char *src;
    char *dst;
    int n;
{
    while (n--) {
        *dst++ = *src++;
    }
}
