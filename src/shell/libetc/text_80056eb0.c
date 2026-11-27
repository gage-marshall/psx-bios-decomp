/*
 * shell/libetc: CD-ROM driver of Sony's libcd (cdrom.c/intr.c), plus VSync (vsync.c) at the end.
 * D_80079C50..C5C are the four CD controller registers (index/status, command/response,
 * parameter/irq-enable, request/irq-flag...), D_800DEE94 is the command in progress
 * (0xFFFF = idle), D_800DEE98 the command to resume after a nested one, D_800DEE9C the
 * "ready" flag. The command senders (func_800574xx..func_800583xx) start a CD command and
 * the interrupt handlers func_800587E8 / func_80058B98 / func_80058E18 / func_80058F64 /
 * func_8005905C (dispatched from func_800584B4, the CD IRQ) finish it and post the event
 * through func_8005ABD0 (DeliverEvent). func_80059CB0 / func_80059DD4 are VSync / v_wait
 * ("VSync: timeout" is reported through func_8005A950).
 */
#include "common.h"

struct IntrRegs {
    volatile int stat;
    volatile int mask;
};

struct DmaChan {
    int madr;
    int bcr;
    int chcr;
};

extern void func_8005A950();
extern void func_8005AA50();
extern void func_8005ABD0();
extern void func_8005ABE0();
extern void func_80058750();
extern void func_80058774();
extern void func_80059230();
extern void func_80059288();
extern void func_8005933C();
extern void func_800593E0();
extern void func_80059424();
extern void func_80059488();
extern void func_80059550();
extern void func_80059678();
extern void func_800596A0();
extern void func_80059738();
extern void func_800597B8();
extern void func_800597FC();
extern void func_80059834();
extern void func_80059878();
extern void func_800598F4();
extern void func_8005995C();
extern void func_80059A74();
extern void func_80059BD8();
extern void func_80059C34();
extern void func_80059C3C();
extern void func_80059DD4();
extern void func_80058F64();
extern void func_80058B98();
extern void func_800587E8();
extern void func_8005905C();
extern void func_80058E18();

static volatile unsigned char *D_80079C50;
static volatile unsigned char *D_80079C54;
static volatile unsigned char *D_80079C58;
static volatile unsigned char *D_80079C5C;
static int *D_80079C60;
static int *D_80079C64;
static volatile unsigned char *D_80079C68;
static volatile unsigned char *D_80079C6C;
static volatile unsigned char *D_80079C70;
static volatile unsigned char *D_80079C74;
static int *D_80079C78;
static int *D_80079C7C;
static struct DmaChan *D_80079C80;
static struct IntrRegs *D_80079C84;
extern volatile int *D_80079CBC;
extern volatile unsigned short *D_80079CC0;
extern int D_80079CC4;
extern int D_80079CC8;
extern char D_80079CCC[];
extern int D_80079DDC;
static int D_800DEE90;
static int D_800DEE94;
static int D_800DEE98;
static int D_800DEE9C;
static int D_800DEEA0;
extern unsigned char *D_800DEEA4;
extern unsigned char *D_800DEEA8;
extern unsigned char *D_800DEEAC;
extern unsigned char *D_800DEEB0;
static int D_800DEEB4;
static int D_800DEEB8;
static int D_800DEEBC;
static int D_800DEEC0;
static int D_800DEEC4;
static int D_800DEEC8;
extern unsigned char *D_800DEED0;
extern unsigned char *D_800DEED4;
extern unsigned char *D_800DEED8;
extern unsigned char *D_800DEEDC;
static unsigned char D_800DEEE0;
static unsigned char D_800DEEE1;
static unsigned char D_800DEEE2;
static unsigned char D_800DEEE3;
static unsigned char D_800DEEE4;
static int D_800DEEE8;
static int D_800DEEEC;
static int D_800DEEF0;
static unsigned char D_800DEEF8[8];
extern unsigned char D_800DEF00;
extern unsigned char *D_800DEF04;

void func_80056EB0()
{
    int i;

    *D_80079C50 = 1;
    *D_80079C5C = 0x1F;
    for (i = 0; i < 4; i++) {
        *(int *)0 = i;
    }
}

void func_80056EF0()
{
    *D_80079C50 = 1;
    *D_80079C58 = 0x1F;
}

void func_80056F14()
{
    *D_80079C50 = 1;
    *D_80079C58 = 0x18;
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (24/29 words differ) */
int func_80056F38()
{
    int status;
    int unused[2];
    int r;

    do {
        *D_80079C50 = 1;
        status = *D_80079C5C & 7;
    } while (status == 0);
    func_80056EB0();
    r = *D_80079C54;
    if (status == 5) {
        return -1;
    }
    return r;
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (28/29 words differ) */
int func_80056FAC()
{
    int status;
    unsigned char r;

    do {
        *D_80079C50 = 1;
        status = *D_80079C5C & 7;
    } while (status == 0);
    func_80056EB0();
    r = *D_80079C54;
    if (status == 5) {
        r = -1;
    }
    return r;
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (20/40 words differ, size 0x88 vs 0xa0) */
int func_80057020()
{
    int r;

    func_80056F14();
    *D_80079C50 = 0;
    *D_80079C54 = 0x1E;
    if (func_80056F38() < 0) {
        func_80056EF0();
        return -1;
    }
    r = func_80056FAC();
    if (r < 0) {
        func_80056EF0();
        return -1;
    }
    if (r & 0x1D) {
        func_80056EF0();
        return -1;
    }
    func_80056EF0();
    return 0;
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (73/67 words differ, size 0x140 vs 0x10c) */
void func_800570C0()
{
    D_800DEEE8 = 0;
    D_800DEEEC = 0;
    D_800DEEF0 = 0;
    D_80079C84->mask = D_80079C84->mask & ~4;
    D_80079C84->mask = D_80079C84->mask & ~8;
    D_80079C84->stat = -5;
    D_80079C84->stat = -9;
    *D_80079C78 = 0x9099;
    *D_80079C7C = (*D_80079C7C & 0xFFFFFF) | 0x88000000;
    D_800DEE98 = 0xFFFF;
    D_800DEE94 = 0xCCC;
    D_800DEEA0 = 0;
    D_800DEE9C = 0;
    func_80058774(D_80079C7C, -9, -5);
    func_80058750();
    D_80079C84->stat = -5;
    D_80079C84->mask = D_80079C84->mask | 4;
    D_80079C84->mask = D_80079C84->mask | 8;
    func_8005AA50();
    D_800DEE94 = 0xFFFF;
}

void func_800571CC(a, b)
    unsigned char *a;
    unsigned char *b;
{
    *a = D_800DEEE0;
    *b = D_800DEEE1;
}

/* CdlSetloc-style commands: 3 parameter bytes from `p` */
/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (70/63 words differ, size 0x118 vs 0xfc) */
int func_800571E8(p)
    unsigned char *p;
{
    switch (D_800DEE94) {
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
    case 0xFFFF:
        if ((*D_80079C68 & 8) != 8) {
            return 0;
        }
        if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB) {
            D_800DEE98 = D_800DEE94;
        }
        func_80059C3C(D_800DEE94, p);
        *D_80079C68 = 0;
        *D_80079C70 = p[0];
        *D_80079C70 = p[1];
        *D_80079C70 = p[2];
        *D_80079C6C = 2;
        D_800DEE94 = 0xF2;
        return 1;
    default:
        return 0;
    }
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (82/76 words differ, size 0x148 vs 0x130) */
int func_800572E4(p)
    unsigned char *p;
{
    switch (D_800DEE94) {
    case 3:
    case 4:
    case 5:
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
    case 0xFFFF:
        if ((*D_80079C68 & 8) != 8) {
            return 0;
        }
        if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB || D_800DEE94 == 3 || D_800DEE94 == 4 || D_800DEE94 == 5) {
            D_800DEE98 = D_800DEE94;
        }
        func_80059C3C(D_800DEE94, p);
        *D_80079C68 = 0;
        *D_80079C70 = p[0];
        *D_80079C70 = p[1];
        *D_80079C70 = p[2];
        *D_80079C6C = 2;
        D_800DEE94 = 0xE2;
        return 1;
    default:
        return 0;
    }
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (37/40 words differ) */
int func_80057414(p)
    unsigned char *p;
{
    switch (D_800DEE94) {
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
    case 0xFFFF:
        if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB) {
            D_800DEE98 = D_800DEE94;
        }
        D_800DEED0 = p;
        *D_80079C68 = 0;
        *D_80079C6C = 0x10;
        D_800DEE94 = 0x10;
        return 1;
    default:
        return 0;
    }
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (7/27 words differ) */
int func_800574B4(p)
    unsigned char *p;
{
    int ret = 1;

    if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB) {
        D_800DEE98 = D_800DEE94;
    }
    D_800DEF04 = p;
    func_80059C3C();
    *D_80079C68 = 0;
    *D_80079C6C = 0x11;
    D_800DEE94 = 0x11;
    return ret;
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (6/32 words differ) */
int func_80057520(p)
    unsigned char *p;
{
    if (D_800DEE94 != 0xFFFF && D_800DEE94 != 3) {
        *p = D_800DEF00;
        return 0;
    }
    D_800DEEA4 = p;
    func_80059C3C();
    *D_80079C68 = 0;
    *D_80079C6C = 1;
    D_800DEE94 = 1;
    return 1;
}

int func_800575A0(p)
    unsigned char *p;
{
    if (D_800DEE94 != 0xFFFF) {
        return 0;
    }
    D_800DEEA8 = p;
    func_80059C3C();
    *D_80079C68 = 0;
    D_800DEE94 = 0xF;
    *D_80079C6C = 0xF;
    return 1;
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (61/70 words differ) */
int func_80057608(n, addr, mode)
    int n;
    int addr;
    int mode;
{
    n &= 0xFF;
    if (D_800DEE94 != 0xFFFF || n == 0) {
        return 0;
    }
    D_800DEEB4 = n;
    D_800DEEBC = addr;
    D_800DEEC4 = mode;
    D_800DEE9C = 0;
    D_800DEEB8 = n;
    if (mode & 0x10) {
        D_800DEEC8 = 0x246;
    } else if (mode & 0x20) {
        D_800DEEC8 = 0x249;
    } else {
        D_800DEEC8 = 0x200;
    }
    if ((*D_80079C68 & 8) != 8) {
        return 0;
    }
    func_80059C3C(n);
    *D_80079C68 = 0;
    *D_80079C70 = mode & 0xFF;
    D_800DEE94 = 0xFE;
    *D_80079C6C = 0xE;
    return 1;
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (16/62 words differ) */
int func_80057720(mode)
    int mode;
{
    if (D_800DEE94 != 0xFFFF) {
        return 0;
    }
    D_800DEEC4 = mode;
    D_800DEEA0 = 0;
    D_800DEE9C = 0;
    if (mode & 0x10) {
        D_800DEEC8 = 0x246;
    } else if (mode & 0x20) {
        D_800DEEC8 = 0x249;
    } else {
        D_800DEEC8 = 0x200;
    }
    if ((*D_80079C68 & 8) != 8) {
        return 0;
    }
    func_80059C3C();
    *D_80079C68 = 0;
    *D_80079C70 = mode & 0xFF;
    D_800DEE94 = 0xEE;
    *D_80079C6C = 0xE;
    return 1;
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (60/63 words differ, size 0x100 vs 0xfc) */
int func_80057818(a)
    int a;
{
    if (D_800DEE94 != 0xEB) {
        a = 0xE6;
        if (D_800DEE94 != 0xE6 && D_800DEE98 != 0xEB && D_800DEE98 != 0xE6) {
            return 0;
        }
    }
    if (D_800DEEA0 != 0) {
        return 0;
    }
    D_800DEEB8 = 1;
    D_800DEEA0 = 1;
    func_80059C3C(a);
    *D_80079C68 = 0;
    *D_80079C68;
    *D_80079C74 = 0;
    *D_80079C74;
    *D_80079C68 = 0;
    *D_80079C74 = 0x80;
    *D_80079C60 = 0x20943;
    *D_80079C64 = 0x132C;
    func_80059BD8(a, D_800DEEC8);
    return 1;
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (35/50 words differ, size 0xc0 vs 0xc8) */
int func_80057914(mode)
    int mode;
{
    if (D_800DEE94 != 0xFFFF && D_800DEE94 != 3) {
        return 0;
    }
    D_800DEEC4 = mode;
    if ((*D_80079C68 & 8) != 8) {
        return 0;
    }
    func_80059C3C();
    *D_80079C68 = 0;
    *D_80079C70 = mode & 0xFF;
    D_800DEE98 = D_800DEE94;
    *D_80079C6C = 0xE;
    D_800DEE94 = 0xE;
    return 1;
}

int func_800579DC()
{
    if (D_800DEE94 != 0xFFFF) {
        return 0;
    }
    func_80059C3C();
    *D_80079C68 = 0;
    D_800DEE94 = 7;
    *D_80079C6C = 7;
    return 1;
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (40/55 words differ, size 0xe0 vs 0xdc) */
int func_80057A40()
{
    switch (D_800DEE94) {
    case 3:
    case 4:
    case 5:
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
    case 0xFFFF:
        if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB || D_800DEE94 == 3 || D_800DEE94 == 4 || D_800DEE94 == 5) {
            D_800DEE98 = D_800DEE94;
        }
        func_80059C3C();
        *D_80079C68 = 0;
        *D_80079C6C = 9;
        D_800DEE94 = 9;
        return 1;
    default:
        return 0;
    }
}

int func_80057B1C()
{
    unsigned char cmd;

    switch (D_800DEE98) {
    case 0xE6:
        cmd = 6;
        break;
    case 0xEB:
        cmd = 0x1B;
        break;
    default:
        return 0;
    }
    D_800DEE94 = 0x50;
    func_80059C3C();
    *D_80079C68 = 0;
    *D_80079C6C = cmd;
    return 1;
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (40/55 words differ, size 0xe0 vs 0xdc) */
int func_80057BA4()
{
    switch (D_800DEE94) {
    case 3:
    case 4:
    case 5:
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
    case 0xFFFF:
        if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB || D_800DEE94 == 3 || D_800DEE94 == 4 || D_800DEE94 == 5) {
            D_800DEE98 = D_800DEE94;
        }
        func_80059C3C();
        *D_80079C68 = 0;
        *D_80079C6C = 8;
        D_800DEE94 = 8;
        return 1;
    default:
        return 0;
    }
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (34/47 words differ, size 0xc0 vs 0xbc) */
int func_80057C80()
{
    switch (D_800DEE94) {
    case 3:
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
    case 0xFFFF:
        if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB || D_800DEE94 == 3) {
            D_800DEE98 = D_800DEE94;
        }
        func_80059C3C();
        *D_80079C68 = 0;
        *D_80079C6C = 0xB;
        D_800DEE94 = 0xB;
        return 1;
    default:
        return 0;
    }
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (34/47 words differ, size 0xc0 vs 0xbc) */
int func_80057D3C()
{
    switch (D_800DEE94) {
    case 3:
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
    case 0xFFFF:
        if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB || D_800DEE94 == 3) {
            D_800DEE98 = D_800DEE94;
        }
        func_80059C3C();
        *D_80079C68 = 0;
        *D_80079C6C = 0xC;
        D_800DEE94 = 0xC;
        return 1;
    default:
        return 0;
    }
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (33/38 words differ, size 0xac vs 0x98) */
int func_80057DF8(p)
    unsigned char *p;
{
    if (D_800DEE94 != 0xFFFF) {
        return 0;
    }
    func_80059C3C();
    *D_80079C68 = 2;
    *D_80079C70 = p[0];
    *D_80079C74 = p[1];
    *D_80079C68 = 3;
    *D_80079C6C = p[2];
    *D_80079C70 = p[3];
    *D_80079C74 = 0x20;
    return 1;
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (90/56 words differ, size 0x1a8 vs 0xe0) */
int func_80057E90(p)
    unsigned char *p;
{
    int i;
    unsigned char *q;

    if (D_800DEE94 != 0xFFFF) {
        return 0;
    }
    if ((*D_80079C68 & 8) != 8) {
        return 0;
    }
    D_800DEED4 = p;
    q = p;
    for (i = 0; i != 100; i += 4) {
        q[0] = 0;
        q[1] = 0;
        q[2] = 0;
        q[3] = 0;
        q[4] = 0;
        q[5] = 0;
        q[6] = 0;
        q[7] = 0;
        q[8] = 0;
        q[9] = 0;
        q[10] = 0;
        q[11] = 0;
        q += 12;
    }
    func_80059C3C(100, p);
    *D_80079C68 = 0;
    D_800DEE94 = 0x13;
    *D_80079C6C = 0x13;
    return 1;
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (95/61 words differ, size 0x1bc vs 0xf4) */
int func_80057F70(mode, p)
    int mode;
    unsigned char *p;
{
    int i;
    unsigned char *q;

    if (D_800DEE94 != 0xFFFF) {
        return 0;
    }
    if ((*D_80079C68 & 8) != 8) {
        return 0;
    }
    D_800DEED4 = p;
    q = p;
    for (i = 0; i != 100; i += 4) {
        q[0] = 0;
        q[1] = 0;
        q[2] = 0;
        q[3] = 0;
        q[4] = 0;
        q[5] = 0;
        q[6] = 0;
        q[7] = 0;
        q[8] = 0;
        q[9] = 0;
        q[10] = 0;
        q[11] = 0;
        q += 12;
    }
    func_80059C3C(100);
    *D_80079C68 = 0;
    *D_80079C70 = mode & 0xFF;
    D_800DEE94 = 0x12;
    *D_80079C6C = 0x12;
    return 1;
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (41/42 words differ) */
int func_80058064()
{
    switch (D_800DEE94) {
    case 3:
    case 5:
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
    case 0xFFFF:
        func_80059C3C();
        *D_80079C68 = 0;
        *D_80079C6C = 4;
        D_800DEE94 = 4;
        return 1;
    default:
        return 0;
    }
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (41/42 words differ) */
int func_8005810C()
{
    switch (D_800DEE94) {
    case 3:
    case 4:
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
    case 0xFFFF:
        func_80059C3C();
        *D_80079C68 = 0;
        *D_80079C6C = 5;
        D_800DEE94 = 5;
        return 1;
    default:
        return 0;
    }
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (58/55 words differ, size 0xe8 vs 0xdc) */
int func_800581B4(arg)
    unsigned char arg;
{
    unsigned char a = arg & 0xFF;

    switch (D_800DEE94) {
    case 4:
    case 5:
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
    case 3:
    case 0xFFFF:
        arg = a;
        func_80059C3C(a);
        *D_80079C68 = 0;
        if (arg != 0) {
            *D_80079C70 = arg;
        } else {
            *D_80079C70 = 0;
        }
        *D_80079C6C = 3;
        D_800DEE94 = 3;
        return 1;
    default:
        return 0;
    }
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (6/31 words differ) */
int func_80058290(a, b)
    unsigned char *a;
    unsigned char *b;
{
    if (D_800DEE94 != 0xFFFF && D_800DEE94 != 3) {
        return 0;
    }
    D_800DEED8 = a;
    D_800DEEDC = b;
    func_80059C3C();
    *D_80079C68 = 0;
    *D_80079C6C = 0x1A;
    D_800DEE94 = 0x1A;
    return 1;
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (45/58 words differ) */
int func_8005830C(p, out)
    unsigned char *p;
    unsigned char *out;
{
    unsigned char n;
    int i;

    if (D_800DEE94 != 0xFFFF) {
        return 0;
    }
    if ((*D_80079C68 & 8) != 8) {
        return 0;
    }
    D_800DEEAC = out;
    D_800DEEB0 = p;
    n = p[1];
    func_80059C3C(p);
    *D_80079C68 = 0;
    i = 0;
    *D_80079C70 = p[0];
    while (n != 0) {
        n--;
        *D_80079C70 = p[2 + i];
        i++;
    }
    D_800DEE94 = 0x19;
    *D_80079C6C = 0x19;
    return 1;
}

int func_800583F4(a, b)
    unsigned char *a;
    unsigned char *b;
{
    if (D_800DEE94 != 0xFFFF) {
        return 0;
    }
    *a = D_800DEEE2;
    *b = D_800DEEE3;
    return 1;
}

int func_80058434(out)
    unsigned char *out;
{
    int i;

    switch (D_800DEE94) {
    default:
        return 0;
    case 3:
    case 4:
    case 5:
        for (i = 0; i < 8; i++) {
            out[i] = D_800DEEF8[i];
        }
        return 1;
    }
}

/* CD interrupt: acknowledge it and dispatch on the irq type (1..5) */
/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (94/105 words differ, size 0x19c vs 0x1a4) */
int func_800584B4()
{
    struct IntrRegs *regs = D_80079C84;
    unsigned char saved;
    volatile int i;
    int irq;

    if (!(regs->mask & 4)) {
        return 0;
    }
    D_800DEE90 = regs->stat;
    if (!(D_800DEE90 & 4)) {
        return 0;
    }
    saved = *D_80079C68 & 3;
    *D_80079C68 = 1;
    regs->stat = -5;
    irq = *D_80079C74 & 7;
    switch (irq) {
    case 1:
        func_80058F64();
        break;
    case 2:
        func_80058B98();
        break;
    case 3:
        func_800587E8();
        break;
    case 4:
        func_8005905C();
        break;
    case 5:
        func_80058E18();
        break;
    }
    *D_80079C68 = 1;
    *D_80079C74 = 7;
    for (i = 0; i < 4; i++) {
        *(volatile int *)0 = i;
    }
    *D_80079C68 = saved;
    return 1;
}

/* DMA3 (CD) interrupt */
/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (45/46 words differ, size 0xc8 vs 0xb8) */
int func_80058658()
{
    if (!(D_80079C84->mask & 8)) {
        return 0;
    }
    D_800DEE90 = D_80079C84->stat;
    if (!(D_800DEE90 & 8)) {
        return 0;
    }
    D_80079C84->stat = -9;
    *D_80079C7C = (*D_80079C7C & 0xFFFFFF) | 0x88000000;
    if (--D_800DEEB8 == 0) {
        func_8005ABD0(0xF0000003, 0x10);
    }
    D_800DEEA0 = 0;
    return 1;
}

void func_80058710()
{
    func_8005ABE0();
}

void func_80058730()
{
    func_8005ABE0();
}

void func_80058750()
{
    *D_80079C68 = 1;
    *D_80079C70 = 0x1F;
}

void func_80058774()
{
    volatile int i;

    *D_80079C68 = 1;
    *D_80079C74 = 0x1F;
    for (i = 0; i < 4; i++) {
        *(volatile int *)0 = i;
    }
}

/* CD "acknowledge" (INT3) handler: reads the first response byte and advances the command */
/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (123/236 words differ, size 0x304 vs 0x3b0) */
void func_800587E8()
{
    unsigned char r;

    if (D_800DEE94 == 0x10) {
        func_80059288();
    } else if (D_800DEE94 == 0x11) {
        func_8005933C();
    } else {
        r = *D_80079C6C;
        D_800DEF00 = r;
        switch (D_800DEE94) {
        case 0xF2:
            func_80059230(0);
            break;
        case 0xE2:
            func_80059230(1);
            break;
        case 0xF6:
        case 0xE6:
        case 0xFB:
        case 0xEB:
            D_800DEE9C = 1;
            break;
        case 5:
        case 3:
        case 4:
            D_800DEE9C = 1;
            break;
        case 1:
            func_800593E0(r);
            break;
        case 0xF:
            func_80059424(r);
            break;
        case 0xFE:
        case 0xEE:
            func_80059488(r);
            break;
        case 0x50:
            func_80059834(r);
            break;
        case 0xB:
        case 0xC:
            func_800597B8(r);
            break;
        case 0xF14:
            func_800598F4(r);
            break;
        case 0x14:
            func_80059A74(r);
            break;
        case 0xE:
        case 0x17:
            func_800597FC(r);
            break;
        case 0x13:
            func_8005995C(r);
            break;
        case 0x19:
            func_80059738(r);
            break;
        case 0xFFFF:
            func_8005ABD0(0xF0000003, 0x200);
            break;
        }
    }
}

/* CD "complete" (INT2) handler */
/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (180/160 words differ, size 0x2dc vs 0x280) */
void func_80058B98()
{
    int i;
    unsigned char *p;

    if (D_800DEE94 == 0x12) {
        func_80059878(D_80079C6C);
        return;
    }
    switch (D_800DEE94) {
    case 0x16:
    case 9:
    case 0x15:
    case 8:
        if (D_800DEE98 == 0xE6 || D_800DEE98 == 0xEB || D_800DEE98 == 3 || D_800DEE98 == 4 || D_800DEE98 == 5) {
            D_800DEE98 = 0xFFFF;
        }
        D_800DEE94 = 0xFFFF;
        func_8005ABD0(0xF0000003, 0x20);
        return;
    case 0xFFF:
        D_800DEE94 = 0xFFFF;
        func_8005ABD0(0xF0000003, 0x20);
        return;
    case 0xDDD:
        D_800DEEEC = 0;
        D_800DEE94 = 0xFFFF;
        func_8005ABD0(0xF0000003, 0x8000);
        return;
    case 0xCCC:
        D_800DEEE8 = 1;
        D_800DEE94 = 0xFFFF;
        return;
    case 0x1A:
        D_800DEED8[0] = *D_80079C6C;
        D_800DEED8[1] = *D_80079C6C;
        D_800DEED8[2] = *D_80079C6C;
        D_800DEED8[3] = *D_80079C6C;
        p = D_800DEED8 + 4;
        for (i = 4; i != 8; i += 4) {
            p[0] = *D_80079C6C;
            p[1] = *D_80079C6C;
            p[2] = *D_80079C6C;
            p[3] = *D_80079C6C;
            p += 4;
        }
        D_800DEE94 = 0xFFFF;
        func_8005ABD0(0xF0000003, 0x20, D_800DEED8);
        return;
    case 0xFFFF:
        func_8005ABD0(0xF0000003, 0x200);
        return;
    default:
        D_800DEE94 = 0xFFFF;
        func_8005ABD0(0xF0000003, 0x20);
        return;
    }
}

/* CD "disk error" (INT5) handler */
/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (72/83 words differ, size 0x12c vs 0x14c) */
void func_80058E18()
{
    int i;
    int saved;

    D_800DEEE0 = *D_80079C6C;
    D_800DEEE1 = *D_80079C6C;
    if (D_800DEE94 == 0x1A) {
        D_800DEEDC[0] = D_800DEEE0;
        D_800DEEDC[1] = D_800DEEE1;
        for (i = 2; i < 4; i++) {
            D_800DEEDC[i] = *D_80079C6C;
        }
        D_800DEE98 = 0xFFFF;
        D_800DEE94 = 0xFFFF;
        func_8005ABD0(0xF0000003, 0x8000);
        return;
    }
    if (D_800DEE94 == 0xCCC) {
        D_800DEEE8 = 2;
        D_800DEE94 = 0xFFFF;
        return;
    }
    D_800DEEEC = 0;
    saved = D_800DEE98;
    D_800DEE98 = 0xFFFF;
    D_800DEE94 = saved;
    func_8005ABD0(0xF0000003, 0x8000);
}

/* CD "data ready" (INT1) handler */
/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (61/62 words differ, size 0x114 vs 0xf8) */
void func_80058F64()
{
    unsigned char r;

    r = *D_80079C6C;
    D_800DEF00 = r;
    if (D_800DEE94 == 0xF6 || D_800DEE94 == 0xFB || D_800DEE98 == 0xF6 || D_800DEE98 == 0xFB) {
        func_80059550(0xF6, 0xFB, r);
        return;
    }
    if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB || D_800DEE98 == 0xE6 || D_800DEE98 == 0xEB) {
        func_80059678(0xE6, 0xEB, r);
        return;
    }
    if (D_800DEE94 == 3 || D_800DEE94 == 4 || D_800DEE94 == 5 || D_800DEE94 == 9 || D_800DEE94 == 0xFFFF) {
        func_800596A0(r, 0xEB, r);
        return;
    }
    func_8005ABD0(0xF0000003, 0x200, r);
}

/* CD "data end" (INT4) handler */
/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (106/117 words differ, size 0x1b4 vs 0x1d4) */
void func_8005905C()
{
    int state;

    state = D_800DEE94;
    if (state == 0xF6 || state == 0xFB || D_800DEE98 == 0xF6 || D_800DEE98 == 0xFB) {
        if (D_800DEEB8 >= 0) {
            func_8005ABD0(0xF0000003, 0x80);
            state = D_800DEE94;
        }
        if (state == 0xF6 || state == 0xFB) {
            state = 0xFFFF;
        } else {
            D_800DEE98 = 0xFFFF;
        }
    }
    if (state == 0xE6 || state == 0xEB || D_800DEE98 == 0xE6 || D_800DEE98 == 0xEB) {
        D_800DEE94 = state;
        func_8005ABD0(0xF0000003, 0x80);
        state = D_800DEE94;
        if (state == 0xE6 || state == 0xEB) {
            state = 0xFFFF;
        } else {
            D_800DEE98 = 0xFFFF;
        }
    }
    if (state == 3 || state == 4 || state == 5) {
        D_800DEE94 = state;
        func_8005ABD0(0xF0000003, 0x80);
        D_800DEE94 = 0xFFFF;
        return;
    }
    D_800DEE94 = state;
    if (state == 0xFFFF) {
        func_8005ABD0(0xF0000003, 0x200);
        return;
    }
    func_8005ABD0(0xF0000003, 0x200);
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (5/22 words differ) */
void func_80059230(which)
    int which;
{
    int cmd;

    if (which == 0) {
        cmd = 0x15;
    } else {
        cmd = 0x16;
    }
    D_800DEE94 = cmd;
    func_80059C3C();
    *D_80079C68 = 0;
    *D_80079C6C = D_800DEE94;
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (43/45 words differ) */
void func_80059288()
{
    int i;

    D_800DEED0[0] = *D_80079C6C;
    D_800DEED0[1] = *D_80079C6C;
    D_800DEED0[2] = *D_80079C6C;
    *D_80079C6C;
    i = 1;
    do {
        *D_80079C6C;
        *D_80079C6C;
        *D_80079C6C;
        *D_80079C6C;
        i += 4;
    } while (i != 5);
    if (D_800DEE98 != 0xFFFF) {
        D_800DEE94 = D_800DEE98;
        D_800DEE98 = 0xFFFF;
    } else {
        D_800DEE94 = 0xFFFF;
    }
    func_8005ABD0(0xF0000003, 0x20);
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (46/41 words differ, size 0xbc vs 0xa4) */
void func_8005933C()
{
    int i;
    unsigned char *p;

    p = D_800DEF04;
    i = 0;
    do {
        i += 4;
        p[0] = *D_80079C6C;
        p[1] = *D_80079C6C;
        p[2] = *D_80079C6C;
        p[3] = *D_80079C6C;
        p += 4;
    } while (i != 8);
    if (D_800DEE98 != 0xFFFF) {
        D_800DEE94 = D_800DEE98;
        D_800DEE98 = 0xFFFF;
    } else {
        D_800DEE94 = 0xFFFF;
    }
    func_8005ABD0(0xF0000003, 0x20);
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (14/17 words differ) */
void func_800593E0(r)
    unsigned char r;
{
    *D_800DEEA4 = r & 0xFF;
    D_800DEE94 = 0xFFFF;
    func_8005ABD0(0xF0000003, 0x20);
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (20/25 words differ) */
void func_80059424()
{
    int i;

    i = 0;
    *D_800DEEA8 = *D_80079C6C;
    do {
        *D_80079C6C;
        i++;
    } while (i != 3);
    D_800DEE94 = 0xFFFF;
    func_8005ABD0(0xF0000003, 0x20);
}

void func_80059488()
{
    func_80059C3C();
    *D_80079C68 = 0;
    if (!(D_800DEEC4 & 0x100)) {
        if (D_800DEE94 == 0xFE) {
            D_800DEE94 = 0xF6;
        } else {
            D_800DEE94 = 0xE6;
        }
        *D_80079C6C = 6;
        return;
    }
    if (D_800DEE94 == 0xFE) {
        D_800DEE94 = 0xFB;
    } else {
        D_800DEE94 = 0xEB;
    }
    *D_80079C6C = 0x1B;
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (73/74 words differ, size 0x138 vs 0x128) */
void func_80059550()
{
    int n;

    if (D_800DEEB4 > 0) {
        D_800DEEC0 = D_800DEEBC;
        n = D_800DEEB4 - 1;
        D_800DEEB4 = n;
        func_80059C3C(n);
        *D_80079C68 = 0;
        *D_80079C68;
        *D_80079C74 = 0;
        *D_80079C74;
        *D_80079C68 = 0;
        *D_80079C74 = 0x80;
        *D_80079C60 = 0x20943;
        *D_80079C64 = 0x132C;
        func_80059BD8(D_800DEEBC, D_800DEEC8, D_800DEEB4);
        D_800DEEBC += D_800DEEC8 * 4;
        if (D_800DEEB4 == 0) {
            func_80059C3C();
            *D_80079C68 = 0;
            D_800DEE94 = 0xFFF;
            *D_80079C6C = 9;
        }
    } else if (D_800DEEB4 == 0) {
        D_800DEEB4 -= 1;
    }
}

void func_80059678()
{
    func_8005ABD0(0xF0000003, 0x40);
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (45/38 words differ, size 0xb8 vs 0x98) */
void func_800596A0(r)
    unsigned char r;
{
    unsigned char *p;

    D_800DEEF8[0] = r & 0xFF;
    D_800DEEF8[0] = *D_80079C6C;
    D_800DEEF8[0] = *D_80079C6C;
    p = D_800DEEF8 + 4;
    D_800DEEF8[0] = *D_80079C6C;
    do {
        p += 4;
        p[-4] = *D_80079C6C;
        p[-3] = *D_80079C6C;
        p[-2] = *D_80079C6C;
        p[-1] = *D_80079C6C;
    } while (p != D_800DEEF8 + 8);
    func_8005ABD0(0xF0000003, 0x40);
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (36/32 words differ, size 0x94 vs 0x80) */
void func_80059738(r)
    unsigned char r;
{
    int n;
    int i;

    D_800DEEAC[0] = r & 0xFF;
    n = (D_800DEEAC[1] - 1) & 0xFF;
    i = 0;
    while (n != 0) {
        n = (n - 1) & 0xFF;
        i++;
        D_800DEEAC[i + 1] = *D_80079C6C;
    }
    D_800DEE94 = 0xFFFF;
    func_8005ABD0(0xF0000003, 0x20);
}

void func_800597B8()
{
    D_800DEE94 = D_800DEE98;
    D_800DEE98 = 0xFFFF;
    func_8005ABD0(0xF0000003, 0x20);
}

void func_800597FC()
{
    D_800DEE94 = D_800DEE98;
    func_8005ABD0(0xF0000003, 0x20);
}

void func_80059834()
{
    D_800DEE94 = D_800DEE98;
    D_800DEE98 = 0xFFFF;
    func_8005ABD0(0xF0000003, 0x20);
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (16/31 words differ) */
void func_80059878()
{
    if ((*D_80079C68 & 8) != 8) {
        func_80059C34();
        return;
    }
    D_800DEE94 = 0xF14;
    func_80059C3C();
    *D_80079C68 = 0;
    *D_80079C70 = 0;
    *D_80079C6C = 0x14;
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (26/26 words differ, size 0x70 vs 0x68) */
void func_800598F4()
{
    D_800DEED4[0] = *D_80079C6C;
    D_800DEED4[1] = *D_80079C6C;
    func_80059C3C();
    *D_80079C68 = 0;
    D_800DEE94 = 0x13;
    *D_80079C6C = 0x13;
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (66/70 words differ) */
void func_8005995C()
{
    unsigned char a, b, st;
    unsigned char bcd;

    a = *D_80079C6C;
    D_800DEEE2 = ((a >> 4) * 10 & 0xFF) + (a & 0xF);
    b = *D_80079C6C;
    st = *D_80079C68;
    D_800DEEE3 = ((b >> 4) * 10 & 0xFF) + (b & 0xF);
    if ((st & 8) != 8) {
        D_800DEEE4 = D_800DEEE2;
        func_80059C34();
        return;
    }
    D_800DEEE4 = D_800DEEE2 + 1;
    bcd = (D_800DEEE2 / 10 << 4) + D_800DEEE2 % 10;
    func_80059C3C();
    *D_80079C68 = 0;
    *D_80079C70 = bcd;
    D_800DEE94 = 0x14;
    *D_80079C6C = 0x14;
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (91/89 words differ, size 0x194 vs 0x164) */
void func_80059A74()
{
    unsigned char bcd;
    unsigned char *p;

    if (D_800DEEE4 == D_800DEEE3 + 2) {
        D_800DEED4[0] = *D_80079C6C;
        D_800DEED4[1] = *D_80079C6C;
    } else {
        p = D_800DEED4 + D_800DEEE4 * 3;
        p[-3] = *D_80079C6C;
        p[-2] = *D_80079C6C;
    }
    if ((unsigned)(D_800DEEE3 + 1) < D_800DEEE4) {
        D_800DEE94 = 0xFFFF;
        func_8005ABD0(0xF0000003, 0x20, D_800DEEE3);
        return;
    }
    if ((*D_80079C68 & 8) != 8) {
        func_80059C34();
        return;
    }
    bcd = (D_800DEEE4 / 10 << 4) + D_800DEEE4 % 10;
    if (D_800DEEE4 == D_800DEEE3 + 1) {
        bcd = 0;
    }
    D_800DEEE4++;
    func_80059C3C();
    *D_80079C68 = 0;
    *D_80079C70 = bcd;
    D_800DEE94 = 0x14;
    *D_80079C6C = 0x14;
}

/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (18/23 words differ) */
void func_80059BD8(addr, size)
    int addr;
    int size;
{
    volatile int *p7c = D_80079C7C;
    volatile int *p78 = D_80079C78;
    struct DmaChan *dma = D_80079C80;

    *p7c = (*p7c & 0xFFFFFF) | 0x880000;
    *p78 |= 0x8000;
    dma->madr = addr;
    dma->bcr = size | 0x10000;
    dma->chcr = 0x11000000;
}

void func_80059C34()
{
}

void func_80059C3C()
{
    volatile int i;

    *D_80079C68 = 1;
    *D_80079C74 = 0x40;
    for (i = 0; i < 4; i++) {
        *(volatile int *)0 = i;
    }
}

/* VSync(mode): <0 = frame count, 1 = hblank count since last call, else wait n frames */
/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (64/73 words differ, size 0x138 vs 0x124) */
int func_80059CB0(mode)
    int mode;
{
    int hblank;
    int stat;

    *D_80079CBC;
    hblank = (*D_80079CC0 - D_80079CC4) & 0xFFFF;
    if (mode < 0) {
        return D_80079DDC;
    }
    if (mode == 1) {
        return hblank;
    }
    func_80059DD4(D_80079CC8 + mode - 1, D_80079CBC, hblank);
    stat = *D_80079CBC;
    func_80059DD4(D_80079DDC + 1, D_80079CBC, hblank);
    if ((stat & 0x80000) && !((stat ^ *D_80079CBC) & 0x80000000)) {
        do {
        } while (!((stat ^ *D_80079CBC) & 0x80000000));
    }
    D_80079CC8 = D_80079DDC;
    D_80079CC4 = *D_80079CC0;
    return hblank;
}

/* wait until the frame counter reaches `target` ("VSync: timeout") */
/* NON_MATCHING: ROM keeps the D_80079Cxx register pointers/globals in registers across the stores (no reload) and allocates differently; logic follows the ROM (25/35 words differ, size 0x74 vs 0x8c) */
void func_80059DD4(target)
    int target;
{
    volatile int timeout;

    timeout = 0x8000;
    if (D_80079DDC < target) {
        while (1) {
            if (--timeout == 0) {
                func_8005A950(D_80079CCC, target, D_80079DDC);
                return;
            }
            if (D_80079DDC >= target) {
                break;
            }
        }
    }
}
