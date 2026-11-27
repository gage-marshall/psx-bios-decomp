/*
 * shell: Sony SPU library core (libspu): SPU initialisation, the register-level helpers
 * (poll-with-timeout, transfer by PIO) and the command dispatcher func_80054740 that the
 * Spu set/get API calls into. D_800797E0 points at the SPU register block (0x1F801C00);
 * word index = register offset / 2.
 */
#include "common.h"

#define SPU_POLL_LIMIT 0x1389   /* "SPU : Timeout" after this many polls */

extern volatile unsigned short *D_800797E0;     /* SPU registers */
extern volatile unsigned long *D_800797F0;      /* DMA/bus delay control */
extern unsigned short D_800797FC[];             /* initial sound-RAM block */
extern char D_800797D4[];
extern int D_800797D0;
extern char D_8007980C[], D_80079820[], D_80079830[], D_80079844[], D_80079860[], D_80079874[];
extern char D_80079888[], D_8007989C[], D_800798B0[], D_800798C4[], D_800798D8[], D_800798EC[];
extern char D_80079900[], D_80079914[], D_80079928[];
extern int D_80079F58, D_80079F5C, D_80079F60, D_80079F64, D_80079F68;
extern int D_800DEE60;          /* last poll count */
extern unsigned short D_800DEE64;
extern int D_800DEE68, D_800DEE70;
extern int D_8013E44C, D_8013E454, D_8013E458;
extern short D_8013E450, D_8013E452;

extern void func_8005A950();    /* printf */
extern int func_8005AA10();     /* OpenEvent */
extern void func_8005AA20();    /* EnableEvent */
extern void func_8005AA50();
extern void func_8005AAD0();
extern int func_800541CC();
extern int func_80054448();
extern void func_80054510();
extern int func_80054740();
extern void func_80054170();
extern int func_80054EF8();
extern int func_80055334();
extern int func_8005568C();

typedef struct {
    unsigned short vl, vr, pitch, addr, adsr1, adsr2, adsrx, loop;
} SPUVOICE;

/* SpuCommonAttr as used by the dispatcher */
typedef struct {
    unsigned long mask;
    short mvolL, mvolR;
    short mvolxL, mvolxR;
    short cdL, cdR;
    long cdReverb;
    long cdMix;
    short extL, extR;
    long extReverb;
    long extMix;
} CATTR;

void func_80054020(which, left, right)
    char which;
    short left, right;
{
    int unused;
    struct {
        long mask;
        char pad0[8];
        short l0, r0;
        char pad1[8];
        short l1, r1;
        char pad2[0x14];
    } a;

    if (which == 0) {
        a.l0 = left;
        a.mask = 0x30;
        a.r0 = right;
    }
    if (which == 1) {
        a.l1 = left;
        a.mask = 0xC0;
        a.r1 = right;
    }
    func_80054740(0, 0x100, &a.mask);
}

/* NON_MATCHING: 2/56; the ROM keeps its 4-byte local at sp+0x1C (8-byte local area), mine lands at sp+0x18 */
void func_80054090()
{
    int r;
    int one;

    func_800541CC();
    r = func_80054448(D_800797D4, 3);
    D_80079F58 = r;
    D_8013E44C = 0;
    D_8013E450 = 0;
    D_8013E452 = 0;
    D_8013E454 = 0;
    D_8013E458 = 0;
    D_80079F5C = 0;
    D_80079F60 = 0;
    one = 1;
    func_80054740(r, 0x21, &one);
    D_80079F68 = 1;
    if (D_800797D0 == 0) {
        D_800797D0 = 1;
        func_8005AAD0();
        D_80079F64 = func_8005AA10(0xF0000009, 0x20, 0x2000, 0);
        func_8005AA20(D_80079F64);
        func_8005AA50();
    }
}

/* busy-wait delay (the product is never used) */
void func_80054170()
{
    volatile int i;
    volatile int x;

    for (i = 0; i < 0xF0; i++)
        x = x * 3;
}

/* NON_MATCHING: 126/159; ROM keeps the 4x-unrolled voice reset as separate address computations, mine strength-reduces it */
int func_800541CC()
{
    volatile unsigned short *spu;
    volatile SPUVOICE *vc;
    int i;
    int n;

    D_800DEE68 = 0;
    D_800DEE70 = 0;
    D_800DEE64 = 0;
    spu = D_800797E0;
    *D_800797F0 |= 0xB0000;
    spu[0xD5] = 0x8000;
    func_80054170();
    i = 0;
    while (spu[0xD7] & 0x7FF) {
        if (++i >= SPU_POLL_LIMIT) {
            D_800DEE60 = i;
            func_8005A950(D_8007980C, D_80079820);
            spu = D_800797E0;
            goto done;
        }
    }
    D_800DEE60 = i;
done:
    spu[0xC0] = 0;
    spu[0xC1] = 0;
    spu[0xC2] = 0;
    spu[0xC3] = 0;
    spu[0xC6] = 0xFFFF;
    spu[0xC7] = 0xFFFF;
    spu[0xC8] = 0;
    spu[0xC9] = 0;
    spu[0xCA] = 0;
    spu[0xCB] = 0;
    spu[0xCC] = 0;
    spu[0xCD] = 0;
    spu[0xD8] = 0;
    spu[0xD9] = 0;
    spu[0xDA] = 0;
    spu[0xDB] = 0;
    spu[0xD6] = 4;
    D_800DEE64 = 0x200;
    func_80054510(D_800797FC, 0x10);
    spu = D_800797E0;
    D_800DEE70 = 0;
    vc = (SPUVOICE *)spu;
    for (n = 0; n < 0x18; n += 4) {
        vc[n].vl = 0;
        vc[n].vr = 0;
        vc[n].pitch = 0x3FFF;
        vc[n].adsr1 = 0;
        vc[n].adsr2 = 0;
        vc[n].addr = 0x200;
        vc[n + 1].vl = 0;
        vc[n + 1].vr = 0;
        vc[n + 1].pitch = 0x3FFF;
        vc[n + 1].adsr1 = 0;
        vc[n + 1].adsr2 = 0;
        vc[n + 1].addr = 0x200;
        vc[n + 2].vl = 0;
        vc[n + 2].vr = 0;
        vc[n + 2].pitch = 0x3FFF;
        vc[n + 2].adsr1 = 0;
        vc[n + 2].adsr2 = 0;
        vc[n + 2].addr = 0x200;
        vc[n + 3].vl = 0;
        vc[n + 3].vr = 0;
        vc[n + 3].pitch = 0x3FFF;
        vc[n + 3].adsr1 = 0;
        vc[n + 3].adsr2 = 0;
        vc[n + 3].addr = 0x200;
    }
    spu[0xC4] |= 0xFFFF;
    spu[0xC5] |= 0xFF;
    func_80054170();
    func_80054170();
    func_80054170();
    func_80054170();
    spu[0xC6] |= 0xFFFF;
    spu[0xC7] |= 0xFF;
    func_80054170();
    func_80054170();
    func_80054170();
    func_80054170();
    spu[0xD5] = 0xC000;
    return 0;
}

int func_80054448(a, b)
    int a, b;
{
    return 3;
}

/* NON_MATCHING: 37/46; ROM keeps status as a zero-extended u16 and caches the register pointer across the poll */
int func_80054458(src, len)
    unsigned short *src;
    unsigned long len;
{
    volatile unsigned short *spu;
    unsigned short status;
    int i;

    spu = D_800797E0;
    spu[0xD5] = spu[0xD5] & 0xFFCF;
    status = spu[0xD7] & 0x7FF;
    i = 0;
    while (status != (spu[0xD7] & 0x7FF)) {
        if (++i >= SPU_POLL_LIMIT) {
            D_800DEE60 = i;
            func_8005A950(D_80079830, D_80079844, status, i);
            goto done;
        }
    }
    D_800DEE60 = i;
done:
    func_80054510(src, len);
    return len;
}

/* NON_MATCHING: 111/140; same poll/pointer-caching differences as func_80054458 */
void func_80054510(src, len)
    unsigned short *src;
    unsigned long len;
{
    volatile unsigned short *spu;
    int status, i, j, chunk;

    spu = D_800797E0;
    status = spu[0xD7] & 0x7FF;
    spu[0xD3] = D_800DEE64;
    func_80054170();
    i = 0;
    while (status != (spu[0xD7] & 0x7FF)) {
        if (++i >= SPU_POLL_LIMIT) {
            D_800DEE60 = i;
            func_8005A950(D_80079860, D_80079874);
            spu = D_800797E0;
            break;
        }
    }
    while (len != 0) {
        chunk = len < 0x41 ? len : 0x40;
        for (j = 0; j < chunk; j += 2) {
            spu[0xD4] = *src;
            src += 2;
        }
        spu[0xD5] = (spu[0xD5] & 0xFFCF) | 0x10;
        func_80054170();
        i = 0;
        while (spu[0xD7] & 0x400) {
            if (++i >= SPU_POLL_LIMIT) {
                D_800DEE60 = i;
                func_8005A950(D_80079888, D_8007989C);
                spu = D_800797E0;
                break;
            }
        }
        func_80054170();
        func_80054170();
        len -= chunk;
    }
    spu[0xD5] = spu[0xD5] & 0xFFCF;
    i = 0;
    while (status != (spu[0xD7] & 0x7FF)) {
        if (++i >= SPU_POLL_LIMIT) {
            D_800DEE60 = i;
            func_8005A950(D_800798B0, D_800798C4);
            return;
        }
    }
    D_800DEE60 = i;
}

/* NON_MATCHING: 496/494; command dispatcher, ROM compares status/shift as u16 and uses a different case layout */
int func_80054740(unused, cmd, arg)
    int unused;
    unsigned long cmd;
    long *arg;
{
    unsigned short status, tmp;
    unsigned long shift;
    long v;
    int i, sh;
    volatile unsigned short *spu;

    spu = D_800797E0;
    status = spu[0xD7] & 0x7FF;
    shift = (spu[0xD6] & 0xE) >> 1;
    switch (cmd) {
    case 0x0:
        func_800541CC(spu, status);
        break;
    case 0x1:
        if (arg == NULL)
            spu[0xD5] = spu[0xD5] | 0x4000;
        else
            spu[0xD5] = spu[0xD5] & 0xBFFF;
        break;
    case 0x2:
        if (spu[0xD5] & 0x4000)
            *arg = 0;
        else
            *arg = 1;
        break;
    case 0x10:
        if (arg == NULL)
            spu[0xD5] = spu[0xD5] & 0xFFBF;
        else
            spu[0xD5] = spu[0xD5] | 0x40;
        break;
    case 0x16:
        if (spu[0xD5] & 0x40)
            *arg = 1;
        else
            *arg = 0;
        break;
    case 0x29:
    case 0x20:
        tmp = *arg;
        spu[0xD3] = tmp;
        D_800DEE64 = tmp;
        func_80054170();
        func_80054170();
        i = 0;
        if (status == (spu[0xD7] & 0x7FF)) {
            D_800DEE60 = 0;
        } else {
            for (;;) {
                i++;
                if (i >= SPU_POLL_LIMIT) {
                    D_800DEE60 = i;
                    func_8005A950(D_800798D8, D_800798EC);
                    break;
                }
                if (status == (spu[0xD7] & 0x7FF)) {
                    D_800DEE60 = i;
                    break;
                }
            }
        }
        break;
    case 0x2A:
    case 0x28:
        v = *arg;
        sh = shift + 1;
        if (shift != 0 && v % shift != 0)
            v += shift;
        tmp = v >> sh;
        spu[0xD3] = tmp;
        D_800DEE64 = tmp;
        func_80054170();
        func_80054170();
        func_80054170();
        i = 0;
        if (status == (spu[0xD7] & 0x7FF)) {
            D_800DEE60 = 0;
        } else {
            for (;;) {
                i++;
                if (i >= SPU_POLL_LIMIT) {
                    D_800DEE60 = i;
                    func_8005A950(D_80079900, D_80079914);
                    break;
                }
                if (status == (spu[0xD7] & 0x7FF)) {
                    D_800DEE60 = i;
                    break;
                }
            }
        }
        break;
    case 0x2B:
        v = *arg;
        sh = shift + 1;
        if (shift != 0 && v % shift != 0)
            v += shift;
        D_800DEE64 = v >> sh;
        break;
    case 0x2C:
        *arg = D_800DEE64;
        break;
    case 0x2D:
        *arg = D_800DEE64 << (shift + 1);
        break;
    case 0x2E:
    case 0x21:
        D_800DEE68 = *arg;
        break;
    case 0x2F:
        *arg = D_800DEE68;
        break;
    case 0x22:
        spu[0xD5] = spu[0xD5] & 0xFFCF;
        func_80054170();
        break;
    case 0x24:
        tmp = *arg;
        if (((spu[0xD6] & 0xE) >> 1) != tmp)
            spu[0xD6] = (tmp * 2) | (spu[0xD6] & 1);
        break;
    case 0x25:
        *arg = (spu[0xD6] & 0xE) >> 1;
        break;
    case 0x60:
        spu[0xD5] = (spu[0xD5] & 0xFF7F) | ((*arg & 1) << 7);
        break;
    case 0x6A:
        if (spu[0xD5] & 0x80)
            *arg = 1;
        else
            *arg = 0;
        break;
    case 0x61:
        spu[0xD1] = *arg;
        break;
    case 0x68:
        v = *arg;
        sh = shift + 1;
        if (shift != 0 && v % shift != 0)
            v += shift;
        spu[0xD1] = v >> sh;
        break;
    case 0x62:
        *arg = spu[0xD1];
        break;
    case 0x69:
        *arg = spu[0xD1] << (shift + 1);
        break;
    case 0x63:
        func_80054EF8(arg, status);
        break;
    case 0x65:
        spu[0xCC] = spu[0xCC] | (*arg & 0xFFFF);
        spu[0xCD] = spu[0xCD] | ((*arg >> 16) & 0xFF);
        break;
    case 0x66:
        *arg = ((spu[0xCD] & 0xFF) << 16) | spu[0xCC];
        break;
    case 0x67:
        spu[0xCC] = spu[0xCC] & ~(*arg & 0xFFFF);
        spu[0xCD] = spu[0xCD] & ~((*arg >> 16) & 0xFF);
        break;
    case 0x100:
        func_80055334(arg, status);
        break;
    case 0x101:
        func_8005568C(arg, status);
        break;
    default:
        func_8005A950(D_80079928, status);
        break;
    }
    return 0;
}

/* NON_MATCHING: 262/271; the ROM reloads D_800797E0 in both arms of the first test (7 extra instrs), otherwise the same sequence */
/* SpuCommonAttr -> reverb/voice-mask style register block (mask bit n writes field n) */
int func_80054EF8(a)
    long *a;
{
    unsigned long mask;
    int all;
    unsigned short *w;
    volatile unsigned short *spu;

    mask = a[0];
    spu = D_800797E0;
    w = (unsigned short *)a;
    all = 0;
    if (mask == 0)
        all = 1;
    if (all || (mask & 1))
        spu[0xE0] = w[0x2];
    if (all || (mask & 2))
        spu[0xE1] = w[0x3];
    if (all || (mask & 4))
        spu[0xE2] = w[0x4];
    if (all || (mask & 8))
        spu[0xE3] = w[0x5];
    if (all || (mask & 0x10))
        spu[0xE4] = w[0x6];
    if (all || (mask & 0x20))
        spu[0xE5] = w[0x7];
    if (all || (mask & 0x40))
        spu[0xE6] = w[0x8];
    if (all || (mask & 0x80))
        spu[0xE7] = w[0x9];
    if (all || (mask & 0x100))
        spu[0xE8] = w[0xA];
    if (all || (mask & 0x200))
        spu[0xE9] = w[0xB];
    if (all || (mask & 0x400))
        spu[0xEA] = w[0xC];
    if (all || (mask & 0x800))
        spu[0xEB] = w[0xD];
    if (all || (mask & 0x1000))
        spu[0xEC] = w[0xE];
    if (all || (mask & 0x2000))
        spu[0xED] = w[0xF];
    if (all || (mask & 0x4000))
        spu[0xEE] = w[0x10];
    if (all || (mask & 0x8000))
        spu[0xEF] = w[0x11];
    if (all || (mask & 0x10000))
        spu[0xF0] = w[0x12];
    if (all || (mask & 0x20000))
        spu[0xF1] = w[0x13];
    if (all || (mask & 0x40000))
        spu[0xF2] = w[0x14];
    if (all || (mask & 0x80000))
        spu[0xF3] = w[0x15];
    if (all || (mask & 0x100000))
        spu[0xF4] = w[0x16];
    if (all || (mask & 0x200000))
        spu[0xF5] = w[0x17];
    if (all || (mask & 0x400000))
        spu[0xF6] = w[0x18];
    if (all || (mask & 0x800000))
        spu[0xF7] = w[0x19];
    if (all || (mask & 0x1000000))
        spu[0xF8] = w[0x1A];
    if (all || (mask & 0x2000000))
        spu[0xF9] = w[0x1B];
    if (all || (mask & 0x4000000))
        spu[0xFA] = w[0x1C];
    if (all || (mask & 0x8000000))
        spu[0xFB] = w[0x1D];
    if (all || (mask & 0x10000000))
        spu[0xFC] = w[0x1E];
    if (all || (mask & 0x20000000))
        spu[0xFD] = w[0x1F];
    if (all || (mask & 0x40000000))
        spu[0xFE] = w[0x20];
    if (all || (mask & 0x80000000))
        spu[0xFF] = w[0x21];
    return 0;
}

/* NON_MATCHING: 188/214; register pointer reloaded per branch in the ROM */
int func_80055334(a)
    long *a;
{
    unsigned long mask;
    int all;
    short *w;
    volatile unsigned short *spu;

    mask = a[0];
    w = (short *)a;
    all = 0;
    if (mask == 0)
        all = 1;
    spu = D_800797E0;
    if (all || (mask & 1))
        spu[0xC0] = w[2];
    if (all || (mask & 2))
        spu[0xC1] = w[3];
    if (all || (mask & 4))
        spu[0xC2] = w[4];
    if (all || (mask & 8))
        spu[0xC3] = w[5];
    if (all || (mask & 0x10))
        spu[0xD8] = w[6];
    if (all || (mask & 0x20))
        spu[0xD9] = w[7];
    if (all || (mask & 0x100)) {
        if (a[4] == 0)
            spu[0xD5] = spu[0xD5] & 0xFFFB;
        else
            spu[0xD5] = spu[0xD5] | 4;
    }
    if (all || (mask & 0x400)) {
        if (a[5] == 0)
            spu[0xD5] = spu[0xD5] & 0xFFFE;
        else
            spu[0xD5] = spu[0xD5] | 1;
    }
    if (all || (mask & 0x40))
        spu[0xDA] = w[12];
    if (all || (mask & 0x80))
        spu[0xDB] = w[13];
    if (all || (mask & 0x200)) {
        if (a[7] == 0)
            spu[0xD5] = spu[0xD5] & 0xFFF7;
        else
            spu[0xD5] = spu[0xD5] | 8;
    }
    if (all || (mask & 0x800)) {
        if (a[8] == 0)
            spu[0xD5] = spu[0xD5] & 0xFFFD;
        else
            spu[0xD5] = spu[0xD5] | 2;
    }
    if (all || (mask & 0x1000)) {
        spu[0xD5] = spu[0xD5] & 0xC0FF;
        spu[0xD5] = spu[0xD5] | ((w[18] & 0x3F) << 8);
    }
    if (all || (mask & 0x2000)) {
        spu[0xD5] = spu[0xD5] & 0xFF7F;
        spu[0xD5] = spu[0xD5] | ((w[19] & 1) << 7);
    }
    if (all || (mask & 0x4000)) {
        spu[0xD6] = spu[0xD6] & 0xFFF1;
        spu[0xD6] = spu[0xD6] | ((w[20] & 7) * 2);
    }
    if (all || (mask & 0x8000)) {
        spu[0xD6] = spu[0xD6] & 0xFFFE;
        spu[0xD6] = spu[0xD6] | (w[21] & 1);
    }
    return 0;
}

/* NON_MATCHING: 87/109; as func_80055334 */
int func_8005568C(a)
    long *a;
{
    short *w;
    volatile unsigned short *spu;

    w = (short *)a;
    spu = D_800797E0;
    w[2] = spu[0xC0];
    w[3] = spu[0xC1];
    w[4] = spu[0xC2];
    w[5] = spu[0xC3];
    w[6] = spu[0xD8];
    w[7] = spu[0xD9];
    if (spu[0xD5] & 4)
        a[4] = 1;
    else
        a[4] = 0;
    if (spu[0xD5] & 1)
        a[5] = 1;
    else
        a[5] = 0;
    w[12] = spu[0xDA];
    w[13] = spu[0xDB];
    if (spu[0xD5] & 8)
        a[7] = 1;
    else
        a[7] = 0;
    if (spu[0xD5] & 2)
        a[8] = 1;
    else
        a[8] = 0;
    w[18] = (spu[0xD5] & 0x3F00) >> 8;
    if (spu[0xD5] & 0x80)
        w[19] = 1;
    else
        w[19] = 0;
    w[20] = (spu[0xD6] & 0xE) >> 1;
    if (spu[0xD6] & 1)
        w[21] = 1;
    else
        w[21] = 0;
    a[11] = (spu[0xCF] << 16) + spu[0xCE];
    w[24] = spu[0xD7];
    return 0;
}

/* NON_MATCHING: 2/24; sp18 slot is sp+0x18 in the ROM, mine sp+0x1C */
unsigned long func_80055840(unused, data)
    int unused;
    unsigned char *data;
{
    unsigned long size;
    unsigned char *p;
    unsigned long sp18;

    p = data;
    size = 0;
    for (;;) {
        size += 0x10;
        if (p[1] & 1)
            break;
        p += 0x10;
    }
    sp18 = size;
    func_80054458(data, size);
    return size;
}
