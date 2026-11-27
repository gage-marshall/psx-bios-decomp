/*
 * shell: Sony SPU library core (libspu): SPU initialisation, the register-level helpers
 * (poll-with-timeout, transfer by PIO) and the command dispatcher func_80054740 that the
 * Spu set/get API calls into. D_800797E0 points at the SPU register block (0x1F801C00);
 * word index = register offset / 2.
 */
#include "common.h"

#define SPU_POLL_LIMIT 0x1389   /* "SPU : Timeout" after this many polls */

/* this file's .data (ROM 0x617D0) */
static int D_800797D0 = 0;                      /* initialised flag */
static char D_800797D4[] = "spu0";
static int D_800797DC = 0;                      /* unreferenced */
static volatile unsigned short *D_800797E0 = (volatile unsigned short *)0x1F801C00;  /* SPU registers */
static volatile unsigned long *D_800797E4 = (volatile unsigned long *)0x1F8010C0;    /* DMA 4 (SPU): madr, */
static volatile unsigned long *D_800797E8 = (volatile unsigned long *)0x1F8010C4;    /*   bcr, */
static volatile unsigned long *D_800797EC = (volatile unsigned long *)0x1F8010C8;    /*   chcr (unreferenced) */
static volatile unsigned long *D_800797F0 = (volatile unsigned long *)0x1F8010F0;    /* DMA control, */
static volatile unsigned long *D_800797F4 = (volatile unsigned long *)0x1F8010F4;    /*   interrupt, */
static volatile unsigned long *D_800797F8 = (volatile unsigned long *)0x1F801014;    /*   SPU bus delay */
static unsigned short D_800797FC[8] = {                                              /* initial sound-RAM block */
    0x0707, 0x0707, 0x0707, 0x0707, 0x0707, 0x0707, 0x0707, 0x0707
};
static char D_8007980C[] = "SPU : Timeout [%s]\n";
static char D_80079820[] = "wait (reset)";
static char D_80079830[] = "SPU : Timeout [%s]\n";
static char D_80079844[] = "wait (dmaf clear/W [start])";
static char D_80079860[] = "SPU : Timeout [%s]\n";
static char D_80079874[] = "wait (tsa/W-I/O)";
static char D_80079888[] = "SPU : Timeout [%s]\n";
static char D_8007989C[] = "wait (wrdy H -> L)";
static char D_800798B0[] = "SPU : Timeout [%s]\n";
static char D_800798C4[] = "wait (dmaf clear/W)";
static char D_800798D8[] = "SPU : Timeout [%s]\n";
static char D_800798EC[] = "wait (ioctl/tsa-1)";
static char D_80079900[] = "SPU : Timeout [%s]\n";
static char D_80079914[] = "wait (ioctl/tsa-2)";
static char D_80079928[] = "libspu: not supported ioctl (%d)\n";
extern int D_80079F58, D_80079F5C, D_80079F60, D_80079F64, D_80079F68;
static int D_800DEE60;          /* last poll count */
static unsigned short D_800DEE64;
static int D_800DEE68;
static int D_800DEE6C;          /* unreferenced */
static int D_800DEE70;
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

void func_80054090()
{
    int one;
    int r;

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

/* Poll-with-timeout on the SPU status, then reset the SPU: common registers, the 24 voices (volume 0,
 * pitch 0x3FFF, start address 0x200), key-off. The voice loop index is `n << 3`: written `n * 8` it
 * gets strength-reduced, the ROM computes each voice address from n. D_800797E0 is used directly
 * (no local copy; uopt keeps it in $s0 and reloads it after calls). */
/* NON_MATCHING: 158/159; the ROM stores the poll count register (not $zero) on the already-ready path */
int func_800541CC()
{
    volatile unsigned short *v;
    int i;
    int n;

    D_800DEE68 = 0;
    D_800DEE70 = 0;
    D_800DEE64 = 0;
    *D_800797F0 |= 0xB0000;
    D_800797E0[0xD5] = 0x8000;
    func_80054170();
    i = 0;
    if ((D_800797E0[0xD7] & 0x7FF) == 0) {
        D_800DEE60 = i;
    } else {
        for (;;) {
            i++;
            if (i >= SPU_POLL_LIMIT) {
                D_800DEE60 = i;
                func_8005A950(D_8007980C, D_80079820);
                break;
            }
            if ((D_800797E0[0xD7] & 0x7FF) == 0) {
                D_800DEE60 = i;
                break;
            }
        }
    }
    D_800797E0[0xC0] = 0;
    D_800797E0[0xC1] = 0;
    D_800797E0[0xC2] = 0;
    D_800797E0[0xC3] = 0;
    D_800797E0[0xC6] = 0xFFFF;
    D_800797E0[0xC7] = 0xFFFF;
    D_800797E0[0xC8] = 0;
    D_800797E0[0xC9] = 0;
    D_800797E0[0xCA] = 0;
    D_800797E0[0xCB] = 0;
    D_800797E0[0xCC] = 0;
    D_800797E0[0xCD] = 0;
    D_800797E0[0xD8] = 0;
    D_800797E0[0xD9] = 0;
    D_800797E0[0xDA] = 0;
    D_800797E0[0xDB] = 0;
    D_800797E0[0xD6] = 4;
    D_800DEE64 = 0x200;
    func_80054510(D_800797FC, 0x10);
    D_800DEE70 = 0;
    for (n = 0; n < 0x18; n++) {
        v = D_800797E0 + (n << 3);
        v[0] = 0;
        v[1] = 0;
        v[2] = 0x3FFF;
        v[4] = 0;
        v[5] = 0;
        v[3] = 0x200;
    }
    D_800797E0[0xC4] |= 0xFFFF;
    D_800797E0[0xC5] |= 0xFF;
    func_80054170();
    func_80054170();
    func_80054170();
    func_80054170();
    D_800797E0[0xC6] |= 0xFFFF;
    D_800797E0[0xC7] |= 0xFF;
    func_80054170();
    func_80054170();
    func_80054170();
    func_80054170();
    D_800797E0[0xD5] = 0xC000;
    return 0;
}

int func_80054448(a, b)
    int a, b;
{
    return 3;
}

/* NON_MATCHING: 38/46 differ; poll-loop layout (ROM rotates the loop and duplicates the exit
 * store, with `sw i` not `sw $zero`; see docs/toolchain.md "Open: libspu poll-loop store") and
 * the ROM keeps spu in $v1 / i in $a3 where we get other temps. Logic is identical. */
int func_80054458(src, len)
    unsigned short *src;
    unsigned long len;
{
    unsigned short status, x;
    int i;

    status = D_800797E0[0xD7];
    status &= 0x7FF;
    x = D_800797E0[0xD5];
    x &= 0xFFCF;
    D_800797E0[0xD5] = x;
    i = 0;
    while (status != (D_800797E0[0xD7] & 0x7FF)) {
        if (++i >= SPU_POLL_LIMIT) {
            D_800DEE60 = i;
            func_8005A950(D_80079830, D_80079844);
            goto done;
        }
    }
    D_800DEE60 = i;
done:
    func_80054510(src, len);
    return len;
}

/* NON_MATCHING: 77/140 differ; same poll-loop residue in the last loop, plus s-register order
 * (ROM: src $s0, spu $s1, i $s2; ours: i $s0, src $s1, spu $s2) and j/x temps ($v1/$v0).
 * The dead int unused[4] reproduces the ROM's 0x58 frame. */
void func_80054510(src, len)
    unsigned short *src;
    unsigned long len;
{
    int unused[4];
    unsigned short status, x;
    int i, j, chunk;

    status = D_800797E0[0xD7];
    status &= 0x7FF;
    D_800797E0[0xD3] = D_800DEE64;
    func_80054170();
    i = 0;
    while (status != (D_800797E0[0xD7] & 0x7FF)) {
        if (++i >= SPU_POLL_LIMIT) {
            D_800DEE60 = i;
            func_8005A950(D_80079860, D_80079874);
            break;
        }
    }
    while (len != 0) {
        if (len > 0x40)
            chunk = 0x40;
        else
            chunk = len;
        for (j = 0; j < chunk; j += 2) {
            D_800797E0[0xD4] = *src;
            src += 1;
        }
        x = D_800797E0[0xD5];
        x &= 0xFFCF;
        x |= 0x10;
        D_800797E0[0xD5] = x;
        func_80054170();
        i = 0;
        while (D_800797E0[0xD7] & 0x400) {
            if (++i >= SPU_POLL_LIMIT) {
                D_800DEE60 = i;
                func_8005A950(D_80079888, D_8007989C);
                break;
            }
        }
        func_80054170();
        func_80054170();
        len -= chunk;
    }
    x = D_800797E0[0xD5];
    x &= 0xFFCF;
    D_800797E0[0xD5] = x;
    i = 0;
    while (status != (D_800797E0[0xD7] & 0x7FF)) {
        if (++i >= SPU_POLL_LIMIT) {
            D_800DEE60 = i;
            func_8005A950(D_800798B0, D_800798C4);
            return;
        }
    }
    D_800DEE60 = i;
}

/* Command dispatcher. Status/shift are read once (status as the polled SPU status, shift = transfer
 * mode); D_800797E0 is re-read after each call since the compiler reloads the global. The ROM has
 * the same cases as before; the odd `x &= m` / `& 0xFFFF` forms reproduce its 16-bit narrowing. Residue:
 * temp register numbering (the ROM keeps the data local in $a1) and `sw $0` vs `sw $v0` for D_800DEE60 = i
 * on the already-ready path. */
/* NON_MATCHING: temp register numbering and the D_800DEE60 store (see above) */
int func_80054740(unused, cmd, arg)
    int unused;
    unsigned long cmd;
    long *arg;
{
    int pad[2];   /* dead: the ROM frame has 8 bytes more */
    unsigned short status, tmp, x;
    int shift;
    long v;
    int i, sh;

    status = D_800797E0[0xD7] & 0x7FF;
    shift = (D_800797E0[0xD6] & 0xE) >> 1;
    switch (cmd) {
    case 0x0:
        func_800541CC();
        break;
    case 0x1:
        if (arg == NULL)
            D_800797E0[0xD5] = D_800797E0[0xD5] | 0x4000;
        else
            D_800797E0[0xD5] = D_800797E0[0xD5] & 0xBFFF;
        break;
    case 0x2:
        if (D_800797E0[0xD5] & 0x4000)
            *arg = 0;
        else
            *arg = 1;
        break;
    case 0x10:
        if (arg == NULL) {
            x = D_800797E0[0xD5];
            x &= 0xFFBF;
            D_800797E0[0xD5] = x;
        } else {
            x = D_800797E0[0xD5];
            x |= 0x40;
            D_800797E0[0xD5] = x;
        }
        break;
    case 0x16:
        if (D_800797E0[0xD5] & 0x40)
            *arg = 1;
        else
            *arg = 0;
        break;
    case 0x29:
    case 0x20:
        tmp = (unsigned short)*arg & 0xFFFF;
        D_800797E0[0xD3] = tmp;
        D_800DEE64 = tmp;
        func_80054170();
        func_80054170();
        i = 0;
        if (status == (D_800797E0[0xD7] & 0x7FF)) {
            D_800DEE60 = i;
        } else {
            for (;;) {
                i++;
                if (i >= SPU_POLL_LIMIT) {
                    D_800DEE60 = i;
                    func_8005A950(D_800798D8, D_800798EC);
                    break;
                }
                if (status == (D_800797E0[0xD7] & 0x7FF)) {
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
        tmp &= 0xFFFF;
        D_800797E0[0xD3] = tmp;
        D_800DEE64 = tmp;
        func_80054170();
        func_80054170();
        func_80054170();
        i = 0;
        if (status == (D_800797E0[0xD7] & 0x7FF)) {
            D_800DEE60 = i;
        } else {
            for (;;) {
                i++;
                if (i >= SPU_POLL_LIMIT) {
                    D_800DEE60 = i;
                    func_8005A950(D_80079900, D_80079914);
                    break;
                }
                if (status == (D_800797E0[0xD7] & 0x7FF)) {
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
        tmp = v >> sh;
        tmp &= 0xFFFF;
        D_800DEE64 = tmp;
        break;
    case 0x2C:
        tmp = D_800DEE64;
        *(unsigned short *)arg = tmp;
        break;
    case 0x2D:
        tmp = D_800DEE64;
        *arg = tmp << (shift + 1);
        break;
    case 0x2E:
    case 0x21:
        D_800DEE68 = *arg;
        break;
    case 0x2F:
        *arg = D_800DEE68;
        break;
    case 0x22:
        x = D_800797E0[0xD5];
        x &= 0xFFCF;
        D_800797E0[0xD5] = x;
        func_80054170();
        break;
    case 0x24:
        x = (D_800797E0[0xD6] & 0xE) >> 1;
        tmp = *arg;
        if (x != tmp) {
            x = D_800797E0[0xD6] & 1;
            D_800797E0[0xD6] = (tmp << 1) | x;
        }
        break;
    case 0x25:
        *(unsigned short *)arg = (D_800797E0[0xD6] & 0xE) >> 1;
        break;
    case 0x60:
        x = D_800797E0[0xD5];
        x &= 0xFF7F;
        x |= ((unsigned short)*arg & 1) << 7;
        D_800797E0[0xD5] = x;
        break;
    case 0x6A:
        if (D_800797E0[0xD5] & 0x80)
            *arg = 1;
        else
            *arg = 0;
        break;
    case 0x61:
        D_800797E0[0xD1] = (unsigned short)*arg & 0xFFFF;
        break;
    case 0x68:
        v = *arg;
        sh = shift + 1;
        if (shift != 0 && v % shift != 0)
            v += shift;
        D_800797E0[0xD1] = (v >> sh) & 0xFFFF;
        break;
    case 0x62:
        *(unsigned short *)arg = D_800797E0[0xD1] & 0xFFFF;
        break;
    case 0x69:
        x = D_800797E0[0xD1] & 0xFFFF;
        *arg = x << (shift + 1);
        break;
    case 0x63:
        func_80054EF8(arg);
        break;
    case 0x65:
        x = D_800797E0[0xCC];
        x |= *arg & 0xFFFF;
        D_800797E0[0xCC] = x;
        x = D_800797E0[0xCD];
        x |= (unsigned short)(((unsigned long)*arg >> 16) & 0xFF);
        D_800797E0[0xCD] = x;
        break;
    case 0x66:
        *arg = ((D_800797E0[0xCD] & 0xFF) << 16) | (D_800797E0[0xCC] & 0xFFFF);
        break;
    case 0x67:
        x = D_800797E0[0xCC];
        x &= (unsigned short)~(*arg & 0xFFFF);
        D_800797E0[0xCC] = x;
        x = D_800797E0[0xCD];
        x &= (unsigned short)~(((unsigned long)*arg >> 16) & 0xFF);
        D_800797E0[0xCD] = x;
        break;
    case 0x100:
        func_80055334(arg);
        break;
    case 0x101:
        func_8005568C(arg);
        break;
    default:
        func_8005A950(D_80079928);
        break;
    }
    return 0;
}

/* SpuReverbAttr -> reverb register block (mask bit n writes field n) */
int func_80054EF8(a)
    long *a;
{
    unsigned long mask;
    int all;

    mask = a[0];
    if (mask == 0)
        all = 1;
    else
        all = 0;
    if (all || (mask & 1))
        D_800797E0[0xE0] = ((unsigned short *)a)[2];
    if (all || (mask & 2))
        D_800797E0[0xE1] = ((unsigned short *)a)[3];
    if (all || (mask & 4))
        D_800797E0[0xE2] = ((unsigned short *)a)[4];
    if (all || (mask & 8))
        D_800797E0[0xE3] = ((unsigned short *)a)[5];
    if (all || (mask & 0x10))
        D_800797E0[0xE4] = ((unsigned short *)a)[6];
    if (all || (mask & 0x20))
        D_800797E0[0xE5] = ((unsigned short *)a)[7];
    if (all || (mask & 0x40))
        D_800797E0[0xE6] = ((unsigned short *)a)[8];
    if (all || (mask & 0x80))
        D_800797E0[0xE7] = ((unsigned short *)a)[9];
    if (all || (mask & 0x100))
        D_800797E0[0xE8] = ((unsigned short *)a)[10];
    if (all || (mask & 0x200))
        D_800797E0[0xE9] = ((unsigned short *)a)[11];
    if (all || (mask & 0x400))
        D_800797E0[0xEA] = ((unsigned short *)a)[12];
    if (all || (mask & 0x800))
        D_800797E0[0xEB] = ((unsigned short *)a)[13];
    if (all || (mask & 0x1000))
        D_800797E0[0xEC] = ((unsigned short *)a)[14];
    if (all || (mask & 0x2000))
        D_800797E0[0xED] = ((unsigned short *)a)[15];
    if (all || (mask & 0x4000))
        D_800797E0[0xEE] = ((unsigned short *)a)[16];
    if (all || (mask & 0x8000))
        D_800797E0[0xEF] = ((unsigned short *)a)[17];
    if (all || (mask & 0x10000))
        D_800797E0[0xF0] = ((unsigned short *)a)[18];
    if (all || (mask & 0x20000))
        D_800797E0[0xF1] = ((unsigned short *)a)[19];
    if (all || (mask & 0x40000))
        D_800797E0[0xF2] = ((unsigned short *)a)[20];
    if (all || (mask & 0x80000))
        D_800797E0[0xF3] = ((unsigned short *)a)[21];
    if (all || (mask & 0x100000))
        D_800797E0[0xF4] = ((unsigned short *)a)[22];
    if (all || (mask & 0x200000))
        D_800797E0[0xF5] = ((unsigned short *)a)[23];
    if (all || (mask & 0x400000))
        D_800797E0[0xF6] = ((unsigned short *)a)[24];
    if (all || (mask & 0x800000))
        D_800797E0[0xF7] = ((unsigned short *)a)[25];
    if (all || (mask & 0x1000000))
        D_800797E0[0xF8] = ((unsigned short *)a)[26];
    if (all || (mask & 0x2000000))
        D_800797E0[0xF9] = ((unsigned short *)a)[27];
    if (all || (mask & 0x4000000))
        D_800797E0[0xFA] = ((unsigned short *)a)[28];
    if (all || (mask & 0x8000000))
        D_800797E0[0xFB] = ((unsigned short *)a)[29];
    if (all || (mask & 0x10000000))
        D_800797E0[0xFC] = ((unsigned short *)a)[30];
    if (all || (mask & 0x20000000))
        D_800797E0[0xFD] = ((unsigned short *)a)[31];
    if (all || (mask & 0x40000000))
        D_800797E0[0xFE] = ((unsigned short *)a)[32];
    if (all || (mask & 0x80000000))
        D_800797E0[0xFF] = ((unsigned short *)a)[33];
    return 0;
}

/* SpuCommonAttr -> common register block (mask bit n writes field n). The 16-bit field inserts are
 * (unsigned short) casts of the shifted value; a[4], a[5] (the volume copies) are signed shorts. */
int func_80055334(a)
    long *a;
{
    unsigned long mask;
    int all;

    mask = a[0];
    if (mask == 0)
        all = 1;
    else
        all = 0;
    if (all || (mask & 1))
        D_800797E0[0xC0] = ((unsigned short *)a)[2];
    if (all || (mask & 2))
        D_800797E0[0xC1] = ((unsigned short *)a)[3];
    if (all || (mask & 4))
        D_800797E0[0xC2] = ((short *)a)[4];
    if (all || (mask & 8))
        D_800797E0[0xC3] = ((short *)a)[5];
    if (all || (mask & 0x10))
        D_800797E0[0xD8] = ((unsigned short *)a)[6];
    if (all || (mask & 0x20))
        D_800797E0[0xD9] = ((unsigned short *)a)[7];
    if (all || (mask & 0x100)) {
        if (a[4] == 0)
            D_800797E0[0xD5] = D_800797E0[0xD5] & 0xFFFB;
        else
            D_800797E0[0xD5] = D_800797E0[0xD5] | 4;
    }
    if (all || (mask & 0x400)) {
        if (a[5] == 0)
            D_800797E0[0xD5] = D_800797E0[0xD5] & 0xFFFE;
        else
            D_800797E0[0xD5] = D_800797E0[0xD5] | 1;
    }
    if (all || (mask & 0x40))
        D_800797E0[0xDA] = ((unsigned short *)a)[12];
    if (all || (mask & 0x80))
        D_800797E0[0xDB] = ((unsigned short *)a)[13];
    if (all || (mask & 0x200)) {
        if (a[7] == 0)
            D_800797E0[0xD5] = D_800797E0[0xD5] & 0xFFF7;
        else
            D_800797E0[0xD5] = D_800797E0[0xD5] | 8;
    }
    if (all || (mask & 0x800)) {
        if (a[8] == 0)
            D_800797E0[0xD5] = D_800797E0[0xD5] & 0xFFFD;
        else
            D_800797E0[0xD5] = D_800797E0[0xD5] | 2;
    }
    if (all || (mask & 0x1000)) {
        D_800797E0[0xD5] = D_800797E0[0xD5] & 0xC0FF;
        D_800797E0[0xD5] = D_800797E0[0xD5] | (unsigned short)((((unsigned short *)a)[18] & 0x3F) << 8);
    }
    if (all || (mask & 0x2000)) {
        D_800797E0[0xD5] = D_800797E0[0xD5] & 0xFF7F;
        D_800797E0[0xD5] = D_800797E0[0xD5] | (unsigned short)((((unsigned short *)a)[19] & 1) << 7);
    }
    if (all || (mask & 0x4000)) {
        D_800797E0[0xD6] = D_800797E0[0xD6] & 0xFFF1;
        D_800797E0[0xD6] = D_800797E0[0xD6] | (unsigned short)((((unsigned short *)a)[20] & 7) << 1);
    }
    if (all || (mask & 0x8000)) {
        D_800797E0[0xD6] = D_800797E0[0xD6] & 0xFFFE;
        D_800797E0[0xD6] = D_800797E0[0xD6] | (unsigned short)(((unsigned short *)a)[21] & 1);
    }
    return 0;
}

int func_8005568C(a)
    long *a;
{
    short *w;
    unsigned short *u;

    w = (short *)a;
    u = (unsigned short *)a;
    w[2] = D_800797E0[0xC0] & 0xFFFF;
    w[3] = D_800797E0[0xC1] & 0xFFFF;
    w[4] = D_800797E0[0xC2] & 0xFFFF;
    w[5] = D_800797E0[0xC3] & 0xFFFF;
    w[6] = D_800797E0[0xD8] & 0xFFFF;
    w[7] = D_800797E0[0xD9] & 0xFFFF;
    if (D_800797E0[0xD5] & 4)
        a[4] = 1;
    else
        a[4] = 0;
    if (D_800797E0[0xD5] & 1)
        a[5] = 1;
    else
        a[5] = 0;
    w[12] = D_800797E0[0xDA] & 0xFFFF;
    w[13] = D_800797E0[0xDB] & 0xFFFF;
    if (D_800797E0[0xD5] & 8)
        a[7] = 1;
    else
        a[7] = 0;
    if (D_800797E0[0xD5] & 2)
        a[8] = 1;
    else
        a[8] = 0;
    w[18] = (D_800797E0[0xD5] & 0x3F00) >> 8;
    if (D_800797E0[0xD5] & 0x80)
        u[19] = 1;
    else
        u[19] = 0;
    w[20] = (D_800797E0[0xD6] & 0xE) >> 1;
    if (D_800797E0[0xD6] & 1)
        u[21] = 1;
    else
        u[21] = 0;
    a[11] = ((D_800797E0[0xCF] & 0xFFFF) << 16) + (D_800797E0[0xCE] & 0xFFFF);
    w[24] = D_800797E0[0xD7] & 0xFFFF;
    return 0;
}

unsigned long func_80055840(unused, data)
    int unused;
    unsigned char *data;
{
    unsigned long sp18;
    unsigned long size;
    unsigned char *p;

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
