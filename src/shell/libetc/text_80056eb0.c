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

/* The register pointers and the driver state are file-local (static) in the original: the
 * compiler then keeps them in registers across stores through other pointers. */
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
static volatile int *D_80079CBC;
extern volatile int *D_80079CC0;
extern int D_80079CC4;
extern int D_80079CC8;
extern char D_80079CCC[];
extern volatile int D_80079DDC;    /* VSync counter, incremented by the vblank interrupt */
static int D_800DEE90;
static int D_800DEE94;
static int D_800DEE98;
static int D_800DEE9C;
static int D_800DEEA0;
extern unsigned char *D_800DEEA4;
extern unsigned char *D_800DEEA8;
static unsigned char *D_800DEEAC;
extern unsigned char *D_800DEEB0;
static int D_800DEEB4;
static int D_800DEEB8;
static int D_800DEEBC;
static int D_800DEEC0;
static int D_800DEEC4;
static int D_800DEEC8;
static unsigned char *D_800DEED0;
static unsigned char *D_800DEED4;
static unsigned char *D_800DEED8;
static unsigned char *D_800DEEDC;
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

/* NON_MATCHING: 15/29 words differ: registers: the ROM hoists the register pointers into $a0-$a2 and keeps raw/status in $v0/$v1; ours allocates pointers first */
int func_80056F38()
{
    int r;
    int unused[2];
    int status;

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

/* NON_MATCHING: 15/29 words differ: identical code to func_80056F38 in the ROM (same residue) */
int func_80056FAC()
{
    int r;
    int unused[2];
    int status;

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

/* NON_MATCHING: 41/67 words differ: registers: the -5/-9 constants should sit in $a1/$a2 as call arguments (no moves); regs pointer lands in $v0 not $v1 */
void func_800570C0()
{
    int v;

    D_800DEEE8 = 0;
    D_800DEEEC = 0;
    D_800DEEF0 = 0;
    D_80079C84->mask = D_80079C84->mask & ~4;
    D_80079C84->mask = D_80079C84->mask & ~8;
    D_80079C84->stat = -5;
    D_80079C84->stat = -9;
    *D_80079C78 = 0x9099;
    v = *D_80079C7C;
    v = (v & 0xFFFFFF) | 0x88000000;
    *D_80079C7C = v;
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
int func_800571E8(p)
    unsigned char *p;
{
    int status;

    switch (D_800DEE94) {
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    status = *D_80079C68;
    if ((status & 8) != 8) {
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
}

int func_800572E4(p)
    unsigned char *p;
{
    int status;

    switch (D_800DEE94) {
    case 3:
    case 4:
    case 5:
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    status = *D_80079C68;
    if ((status & 8) != 8) {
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
}

int func_80057414(p)
    unsigned char *p;
{
    switch (D_800DEE94) {
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB) {
        D_800DEE98 = D_800DEE94;
    }
    D_800DEED0 = p;
    *D_80079C68 = 0;
    *D_80079C6C = 0x10;
    D_800DEE94 = 0x10;
    return 1;
}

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

int func_80057608(n, addr, mode)
    unsigned char n;
    int addr;
    int mode;
{
    int status;
    int cnt;

    if (D_800DEE94 != 0xFFFF || n == 0) {
        return 0;
    }
    cnt = n;
    D_800DEEB4 = cnt;
    D_800DEEBC = addr;
    D_800DEEC4 = mode;
    D_800DEE9C = 0;
    D_800DEEB8 = cnt;
    if (mode & 0x10) {
        D_800DEEC8 = 0x246;
    } else if (mode & 0x20) {
        D_800DEEC8 = 0x249;
    } else {
        D_800DEEC8 = 0x200;
    }
    status = *D_80079C68;
    if ((status & 8) != 8) {
        return 0;
    }
    func_80059C3C(n);
    *D_80079C68 = 0;
    *D_80079C70 = mode & 0xFF;
    D_800DEE94 = 0xFE;
    *D_80079C6C = 0xE;
    return 1;
}

int func_80057720(mode)
    int mode;
{
    int status;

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
    status = *D_80079C68;
    if ((status & 8) != 8) {
        return 0;
    }
    func_80059C3C();
    *D_80079C68 = 0;
    *D_80079C70 = mode & 0xFF;
    D_800DEE94 = 0xEE;
    *D_80079C6C = 0xE;
    return 1;
}

int func_80057818(a)
    int a;
{
    if (D_800DEE94 != 0xEB && D_800DEE94 != 0xE6 && D_800DEE98 != 0xEB && D_800DEE98 != 0xE6) {
        return 0;
    }
    if (D_800DEEA0 != 0) {
        return 0;
    }
    D_800DEEB8 = 1;
    D_800DEEA0 = 1;
    func_80059C3C();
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

int func_80057914(mode)
    int mode;
{
    int status;

    if (D_800DEE94 != 0xFFFF && D_800DEE94 != 3) {
        return 0;
    }
    D_800DEEC4 = mode;
    status = *D_80079C68;
    if ((status & 8) != 8) {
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
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB || D_800DEE94 == 3 || D_800DEE94 == 4 || D_800DEE94 == 5) {
        D_800DEE98 = D_800DEE94;
    }
    func_80059C3C();
    *D_80079C68 = 0;
    *D_80079C6C = 9;
    D_800DEE94 = 9;
    return 1;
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
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB || D_800DEE94 == 3 || D_800DEE94 == 4 || D_800DEE94 == 5) {
        D_800DEE98 = D_800DEE94;
    }
    func_80059C3C();
    *D_80079C68 = 0;
    *D_80079C6C = 8;
    D_800DEE94 = 8;
    return 1;
}

int func_80057C80()
{
    switch (D_800DEE94) {
    case 3:
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB || D_800DEE94 == 3) {
        D_800DEE98 = D_800DEE94;
    }
    func_80059C3C();
    *D_80079C68 = 0;
    *D_80079C6C = 0xB;
    D_800DEE94 = 0xB;
    return 1;
}

int func_80057D3C()
{
    switch (D_800DEE94) {
    case 3:
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB || D_800DEE94 == 3) {
        D_800DEE98 = D_800DEE94;
    }
    func_80059C3C();
    *D_80079C68 = 0;
    *D_80079C6C = 0xC;
    D_800DEE94 = 0xC;
    return 1;
}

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

/* Clears the 100-entry, 3-byte-per-entry (minute/second/sector) table at p, then starts command 0x13 */
int func_80057E90(p)
    unsigned char *p;
{
    int i;
    unsigned char *q;
    int status;

    if (D_800DEE94 != 0xFFFF) {
        return 0;
    }
    status = *D_80079C68;
    if ((status & 8) != 8) {
        return 0;
    }
    D_800DEED4 = p;
    q = p;
    for (i = 0; i < 100; i++) {
        q[i * 3] = 0;
        q[i * 3 + 1] = 0;
        q[i * 3 + 2] = 0;
    }
    func_80059C3C();
    *D_80079C68 = 0;
    D_800DEE94 = 0x13;
    *D_80079C6C = 0x13;
    return 1;
}

/* Same as above for command 0x12, with `mode` as the parameter */
int func_80057F70(mode, p)
    int mode;
    unsigned char *p;
{
    int i;
    unsigned char *q;
    int status;

    if (D_800DEE94 != 0xFFFF) {
        return 0;
    }
    status = *D_80079C68;
    if ((status & 8) != 8) {
        return 0;
    }
    D_800DEED4 = p;
    q = p;
    for (i = 0; i < 100; i++) {
        q[i * 3] = 0;
        q[i * 3 + 1] = 0;
        q[i * 3 + 2] = 0;
    }
    func_80059C3C();
    *D_80079C68 = 0;
    *D_80079C70 = mode & 0xFF;
    D_800DEE94 = 0x12;
    *D_80079C6C = 0x12;
    return 1;
}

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
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    func_80059C3C();
    *D_80079C68 = 0;
    *D_80079C6C = 4;
    D_800DEE94 = 4;
    return 1;
}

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
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    func_80059C3C();
    *D_80079C68 = 0;
    *D_80079C6C = 5;
    D_800DEE94 = 5;
    return 1;
}

int func_800581B4(arg)
    unsigned char arg;
{
    switch (D_800DEE94) {
    case 4:
    case 5:
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
        break;
    case 3:
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    func_80059C3C(arg);
    *D_80079C68 = 0;
    if (arg != 0) {
        *D_80079C70 = arg;
    } else {
        *D_80079C70 = 0;
    }
    *D_80079C6C = 3;
    D_800DEE94 = 3;
    return 1;
}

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

int func_8005830C(p, out)
    unsigned char *p;
    unsigned char *out;
{
    int i;
    unsigned char n;
    int status;

    if (D_800DEE94 != 0xFFFF) {
        return 0;
    }
    status = *D_80079C68;
    if ((status & 8) != 8) {
        return 0;
    }
    D_800DEEAC = out;
    D_800DEEB0 = p;
    n = p[1];
    func_80059C3C();
    *D_80079C68 = 0;
    i = 0;
    *D_80079C70 = p[0];
    for (;;) {
        if (n == 0) break;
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
int func_800584B4()
{
    int unused[4];
    struct IntrRegs *regs = D_80079C84;
    unsigned char saved;
    volatile int i;
    unsigned char irq;

    if (!(regs->mask & 4)) {
        return 0;
    }
    D_800DEE90 = regs->stat;
    if (!(D_800DEE90 & 4)) {
        return 0;
    }
    saved = *D_80079C68 & 3;
    *D_80079C68 = 1;
    irq = *D_80079C74 & 7;
    regs->stat = -5;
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
int func_80058658()
{
    int v;

    if (!(D_80079C84->mask & 8)) {
        return 0;
    }
    D_800DEE90 = D_80079C84->stat;
    if (!(D_800DEE90 & 8)) {
        return 0;
    }
    D_80079C84->stat = -9;
    v = *D_80079C7C;
    v = (v & 0xFFFFFF) | 0x88000000;
    *D_80079C7C = v;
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
        case 7:
        case 9:
        case 0x15:
        case 0x1A:
        case 0xCCC:
            return;
        case 8:
        case 0x12:
        case 0x16:
        case 0xFFF:
        case 0xDDD:
            break;
        }
    }
}

/* CD "complete" (INT2) handler */
/* NON_MATCHING: 11/160 words differ: the case 0x1A byte `r` is in $a2 here, $v1 in the ROM */
void func_80058B98()
{
    unsigned char r;
    int i;

    r = *D_80079C6C;
    if (D_800DEE94 == 0x12) {
        func_80059878();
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
        break;
    case 0x1A:
        D_800DEED8[0] = r;
        D_800DEED8[1] = *D_80079C6C;
        D_800DEED8[2] = *D_80079C6C;
        D_800DEED8[3] = *D_80079C6C;
        for (i = 4; i != 8; i += 4) {
            D_800DEED8[i] = *D_80079C6C;
            D_800DEED8[i + 1] = *D_80079C6C;
            D_800DEED8[i + 2] = *D_80079C6C;
            D_800DEED8[i + 3] = *D_80079C6C;
        }
        D_800DEE94 = 0xFFFF;
        func_8005ABD0(0xF0000003, 0x20);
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

/* CD "disk error" (INT5) handler. The three dead locals only size the frame (0x28);
 * D_800DEE94 is promoted to a register, so the resume-command copy is a direct assignment. */
void func_80058E18()
{
    int unused1;
    int unused2;
    int unused3;
    volatile int i;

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
    D_800DEE94 = D_800DEE98;
    D_800DEE98 = 0xFFFF;
    func_8005ABD0(0xF0000003, 0x8000);
}

/* CD "data ready" (INT1) handler */
void func_80058F64()
{
    unsigned char r;

    r = *D_80079C6C;
    D_800DEF00 = r;
    if (D_800DEE94 == 0xF6 || D_800DEE94 == 0xFB || D_800DEE98 == 0xF6 || D_800DEE98 == 0xFB) {
        func_80059550();
        return;
    }
    if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB || D_800DEE98 == 0xE6 || D_800DEE98 == 0xEB) {
        func_80059678();
        return;
    }
    if (D_800DEE94 == 3 || D_800DEE94 == 4 || D_800DEE94 == 5 || D_800DEE94 == 9 || D_800DEE94 == 0xFFFF) {
        func_800596A0(r);
        return;
    }
    func_8005ABD0(0xF0000003, 0x200);
}

/* CD "data end" (INT4) handler */
/* NON_MATCHING: 107/117 words differ: ROM stores D_800DEE94 = state in each arm of the E6/EB and 3/4/5 chains (delay-slot fills); not reproduced */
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

void func_80059230(which)
    int which;
{
    if (which == 0) {
        D_800DEE94 = 0x15;
    } else {
        D_800DEE94 = 0x16;
    }
    func_80059C3C();
    *D_80079C68 = 0;
    *D_80079C6C = D_800DEE94;
}

/* NON_MATCHING: 19/45 words differ: register colouring: ROM puts the D_800DEED0 pointer and the loop counter in $v0 (shared), D_80079C6C in $v1 */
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

void func_8005933C()
{
    int i;
    unsigned char *p;

    i = 0;
    p = D_800DEF04;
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

void func_800593E0(r)
    unsigned char r;
{
    *D_800DEEA4 = r;
    D_800DEE94 = 0xFFFF;
    func_8005ABD0(0xF0000003, 0x20);
}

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

void func_80059550()
{
    if (D_800DEEB4 > 0) {
        D_800DEEC0 = D_800DEEBC;
        D_800DEEB4--;
        func_80059C3C();
        *D_80079C68 = 0;
        *D_80079C68;
        *D_80079C74 = 0;
        *D_80079C74;
        *D_80079C68 = 0;
        *D_80079C74 = 0x80;
        *D_80079C60 = 0x20943;
        *D_80079C64 = 0x132C;
        func_80059BD8(D_800DEEBC, D_800DEEC8);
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

/* NON_MATCHING: 3/38 words differ: ROM has a dead `li $a0,4` (loop variable in the parameter register) before the loop */
void func_800596A0(r)
    unsigned char r;
{
    int i = 4;

    D_800DEEF8[0] = r;
    D_800DEEF8[1] = *D_80079C6C;
    D_800DEEF8[2] = *D_80079C6C;
    D_800DEEF8[3] = *D_80079C6C;
    for (; i < 8; i += 4) {
        D_800DEEF8[i] = *D_80079C6C;
        D_800DEEF8[i + 1] = *D_80079C6C;
        D_800DEEF8[i + 2] = *D_80079C6C;
        D_800DEEF8[i + 3] = *D_80079C6C;
    }
    func_8005ABD0(0xF0000003, 0x40);
}

void func_80059738(r)
    unsigned char r;
{
    unsigned char n;
    int i;

    D_800DEEAC[0] = r;
    n = D_800DEEAC[1] - 1;
    i = 0;
    for (;;) {
        if (n == 0) break;
        D_800DEEAC[i + 2] = *D_80079C6C;
        n--;
        i++;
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

void func_80059878()
{
    int status;

    status = *D_80079C68;
    if ((status & 8) != 8) {
        func_80059C34();
        return;
    }
    D_800DEE94 = 0xF14;
    func_80059C3C();
    *D_80079C68 = 0;
    *D_80079C70 = 0;
    *D_80079C6C = 0x14;
}

void func_800598F4()
{
    D_800DEED4[0] = *D_80079C6C;
    D_800DEED4[1] = *D_80079C6C;
    func_80059C3C();
    *D_80079C68 = 0;
    D_800DEE94 = 0x13;
    *D_80079C6C = 0x13;
}

/* NON_MATCHING: 64/70 words differ: ROM keeps D_800DEEE2 in $v1 across the function and has 3 more instructions (moves); not reproduced */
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

/* NON_MATCHING: 52/89 words differ: register colouring (D_800DEEE4 in $a0 in the ROM) */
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

/* NON_MATCHING: 2/23 words differ: one `lui` (0x1100 constant) scheduled one slot later in the ROM */
void func_80059BD8(addr, size)
    int addr;
    int size;
{
    int v;

    v = *D_80079C7C;
    v = (v & 0xFFFFFF) | 0x880000;
    *D_80079C7C = v;
    v = *D_80079C78;
    v |= 0x8000;
    *D_80079C78 = v;
    D_80079C80->madr = addr;
    D_80079C80->bcr = size | 0x10000;
    D_80079C80->chcr = 0x11000000;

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
int func_80059CB0(mode)
    int mode;
{
    int stat;
    int hblank;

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
void func_80059DD4(target)
    int target;
{
    volatile int timeout;

    timeout = 0x8000;
    if (D_80079DDC < target) {
        while (1) {
            if (timeout-- == 0) {
                func_8005A950(D_80079CCC, target, D_80079DDC);
                return;
            }
            if (D_80079DDC >= target) {
                break;
            }
        }
    }
}
