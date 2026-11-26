/*
 * WIP: replaces asm/rom/text_c890.s (DTL-H SCN2681 DUART tty; needs -signed); owns its .data
 * (DUART base, baud table {110..19200} at 0xE54C, strings, DCB, GetSystemInfo short table)
 * and the GetSystemInfo jump table in .rdata.
 * 8/11 match. Open: CD80, D11C, D34C.
 */
#include "common.h"

/*
 * "tty" device on the DTL-H dev board's SCN2681 DUART (1F802020h). Retail units have no
 * DUART, but the driver is still in the ROM (selected by the boot tty flag).
 */

struct FCB {
    unsigned long status, unit;
    char *taddr;
    unsigned long tlen, pos, flags, errno;
    void *dcb;
    unsigned long size, lba, fileid;
};

struct DCB {
    char *name;
    long flags, ssize;
    char *desc;
    int (*init)(), (*open)(), (*inout)(), (*close)(), (*ioctl)(), (*read)(), (*write)();
    int (*erase)(), (*undelete)();
    void *(*firstfile)(), *(*nextfile)();
    int (*format)(), (*chdir)(), (*rename)(), (*remove)(), (*testdevice)();
};

struct duart {                  /* one channel; registers on odd... every byte */
    unsigned char mr;           /* 0: MR1/MR2 */
    unsigned char sr;           /* 1: SR (read) / CSR (write) */
    unsigned char cr;           /* 2: CR */
    unsigned char data;         /* 3: RHR / THR */
    unsigned char acr;          /* 4: ACR (channel A block only) */
    unsigned char imr;          /* 5: IMR */
    unsigned char r6, r7;
};

struct ttybuf {                 /* input queue, 0x10C bytes */
    long flags;
    char *head, *tail;
    char buf[256];
};

extern int printf();
extern void bzero(void *p, int n);
extern int B_AddDrv(struct DCB *dcb);
extern void C__cdevinput(struct ttybuf *q, int c);
extern void C__cdevscan(void);
extern int C__circgetc(struct ttybuf *q);
extern int C__ioabort(char *msg);
extern void func_BFC01A60(int step);
extern void func_BFC03990();            /* bus settle delay after a DUART access */
extern int func_BFC06FDC();
extern long D_BFC00100[];               /* ROM header: date, version */
extern char D_BFC0012C[];               /* "CEX-3000/1001/1002 by K.S." */

extern long D_A000A020[2];              /* baud rate per channel */
extern volatile struct duart *D_A000A028[2];
extern int D_A000A030;
extern struct ttybuf D_A000BF48[2];

volatile struct duart *D_BFC0E530 = (struct duart *)0x1F802020;

int func_BFC0CD80(unsigned int ch);
int func_BFC0CF84(long baud);
int func_BFC0D11C(unsigned int ch);
void func_BFC0D34C(char c, unsigned int ch);

#define DELAY(n) for (d = (n); --d > 0; )

int dev_tty_init(void)
{
    volatile struct duart *u;

    D_BFC0E530->acr = 0x80;
    func_BFC03990();
    ((volatile unsigned char *)D_BFC0E530)[13] = 0;
    func_BFC03990();
    D_BFC0E530->imr = 0;
    func_BFC03990();
    D_A000A028[0] = u = D_BFC0E530;
    u->cr = 0x0A;
    func_BFC03990();
    u->cr = 0x20;
    func_BFC03990();
    u->cr = 0x30;
    func_BFC03990();
    u->cr = 0x40;
    func_BFC03990();
    u->cr = 0x50;
    func_BFC03990();
    D_A000A028[1] = D_BFC0E530 + 1;
    u = D_A000A028[1];
    u->cr = 0x0A;
    func_BFC03990();
    u->cr = 0x20;
    func_BFC03990();
    u->cr = 0x30;
    func_BFC03990();
    u->cr = 0x40;
    func_BFC03990();
    u->cr = 0x50;
    func_BFC03990();
    D_A000BF48[0].tail = 0;
    D_A000BF48[0].head = 0;
    bzero(D_A000BF48[0].buf, 256);
    D_A000BF48[1].tail = 0;
    D_A000BF48[1].head = 0;
    bzero(D_A000BF48[1].buf, 256);
    D_A000A030 = 0;
}

int dev_tty_open(struct FCB *fcb)
{
    volatile struct duart *u;
    unsigned int ch;
    int unused;                 /* dead local (frame gap) */

    ch = fcb->unit;
    func_BFC01A60(0xC);
    if (ch >= 2) {
        fcb->errno = 6;
        return -1;
    }
    fcb->status |= 0x1000;
    u = D_A000A028[ch];
    u->cr = 0x0A;
    func_BFC03990();
    u->cr = 0x20;
    func_BFC03990();
    u->cr = 0x30;
    func_BFC03990();
    u->cr = 0x40;
    func_BFC03990();
    u->cr = 0x50;
    func_BFC03990();
    u->cr = 0x05;
    func_BFC03990();
    D_A000A020[ch] = 9600;
    func_BFC0CD80(ch);
    D_A000A030 = 1;
    return 0;
}

int dev_tty_in_out(struct FCB *fcb, int cmd)
{
    struct ttybuf *q;
    int c, n;

    n = fcb->tlen;
    if (cmd == 1) {
        q = &D_A000BF48[fcb->unit];
        while (fcb->tlen != 0) {
            while ((c = func_BFC0D11C(fcb->unit)) != 0)
                C__cdevinput(q, c);
            if (!(fcb->status & 4))
                while (q->head == q->tail)
                    C__cdevscan();
            if (q->head == q->tail)
                return n - fcb->tlen;
            *fcb->taddr = C__circgetc(q);
            fcb->taddr++;
            fcb->tlen--;
        }
        return n;
    }
    if (cmd == 2 && (fcb->status & 2)) {
        while (fcb->tlen-- != 0)
            func_BFC0D34C(*fcb->taddr++, fcb->unit);
        return n;
    }
    return C__ioabort("tty(s2681) bad function");
}

int dev_tty_ioctl(struct FCB *fcb, int cmd, int arg)
{
    int c;
    struct ttybuf *q;
    int r;
    char x[4];      /* stands in for an unidentified temp: the ROM frame has room for one */

    q = &D_A000BF48[fcb->unit];
    r = 0;
    switch (cmd) {
    case 0x6602:            /* FIONREAD-ish: poll input */
        while ((c = func_BFC0D11C(fcb->unit)) != 0)
            C__cdevinput(q, c);
        break;
    case 0x7401:
        if (arg)
            q->flags |= 1;
        else
            q->flags &= ~1;
        break;
    case 0x7402:            /* flush */
        q->head = q->tail = q->buf;
        break;
    case 0x7403:            /* reset */
        r = dev_tty_open(fcb);
        break;
    default:
        fcb->errno = 22;
        return -1;
    }
    return r;
}

/* program the baud rate of channel ch */
/* NON_MATCHING: save/spill area 8 bytes higher in the ROM; code kept in $4 */
int func_BFC0CD80(unsigned int ch)
{
    int unused[2];
    volatile struct duart *u;
    long *baud;
    volatile int d1, d2;
    volatile unsigned char mr1;
    unsigned char mr2;
    int code;
    unsigned char stat;         /* status register sample */
    int n, sr;

    baud = &D_A000A020[ch];
    if ((code = func_BFC0CF84(*baud)) < 0)
        return;
    u = D_A000A028[ch];
    sr = code | (code << 4);
    if (*baud == 110)
        mr2 = 0x0F;
    else
        mr2 = 0x07;
    mr1 = 0x93;
    u->sr = sr;
    func_BFC03990();
    u->cr = 0x10;
    func_BFC03990();
    u->mr = mr1;
    func_BFC03990();
    u->mr = mr2;
    func_BFC03990();
    ((volatile unsigned char *)D_BFC0E530)[14] = 1;
    func_BFC03990();
    func_BFC01A60(ch + 10);
    for (d1 = 30000; --d1 > 0; )
        ;
    n = 999;
    while ((stat = u->sr) & 1) {
        for (d2 = 300; --d2 > 0; )
            ;
        u->data;
        if (--n <= 0)
            break;
    }
    u->cr = 0x50;
    func_BFC03990();
    u->cr = 0x40;
    func_BFC03990();
    D_A000BF48[ch].tail = D_A000BF48[ch].head = D_A000BF48[ch].buf;
    func_BFC01A60(0xB);
}


/* CSR code for a baud rate (ACR bit 7 set), -1 if unsupported */
int func_BFC0CF84(long baud)
{
    int code;

    switch (baud) {
    case 75:
        code = 0;
        break;
    case 110:
        code = 1;
        break;
    case 134:
        code = 2;
        break;
    case 150:
        code = 3;
        break;
    case 300:
        code = 4;
        break;
    case 600:
        code = 5;
        break;
    case 1200:
        code = 6;
        break;
    case 2400:
        code = 8;
        break;
    case 4800:
        code = 9;
        break;
    case 1800:
        code = 10;
        break;
    case 9600:
        code = 11;
        break;
    case 19200:
        code = 12;
        break;
    default:
        code = -1;
        break;
    }
    return code;
}

static long D_BFC0E54C[7] = { 110, 300, 1200, 2400, 4800, 9600, 19200 };

/* previous baud rate in the table (a BREAK on the line steps down); 19200 if unknown */
long func_BFC0D0CC(long baud)
{
    int i;

    for (i = 1; i < 7; i++)
        if (baud == D_BFC0E54C[i])
            return D_BFC0E54C[i - 1];
    return D_BFC0E54C[6];
}

/* read a character from channel ch: 0x100 | c, or 0 */
/* NON_MATCHING: one spill slot (baud at sp+36 in the ROM, 32 here) */
int func_BFC0D11C(unsigned int ch)
{
    volatile struct duart *u;
    int sr;
    long *baud;
    int c;
    volatile int d1, d2;
    int n;
    volatile int d3;

    u = D_A000A028[ch];
    sr = u->sr;
    if (!(sr & 1))
        return 0;
    if (sr & 0x10) {            /* overrun: drain */
        n = 9999;
        while (u->sr & 1) {
            for (d1 = 30; --d1 > 0; )
                ;
            u->data;
            for (d2 = 30; --d2 > 0; )
                ;
            if (--n <= 0)
                break;
        }
        u->cr = 0x40;
        func_BFC03990();
        return 0;
    }
    if (sr & 0xC0) {            /* break / framing error: next baud rate */
        u->cr = 0x50;
        func_BFC03990();
        u->cr = 0x40;
        func_BFC03990();
        baud = &D_A000A020[ch];
        *baud = func_BFC0D0CC(*baud);
        func_BFC03990();
        D_A000A030 = 1;
        func_BFC0CD80(ch);
        printf(" \n\n%s baud rate set to %d\n\n", baud != D_A000A020 ? "s2681(1)" : "s2681(0)", *baud);
        return 0;
    }
    c = u->data;
    for (d3 = 30; --d3 > 0; )
        ;
    return c | 0x100;
}

void func_BFC0D34C(char c, unsigned int ch)
{
    volatile struct duart *u;
    struct ttybuf *q;
    int n;
    volatile int d1, d2;

    q = &D_A000BF48[ch];
    n = 1000;
    while (q->flags & 2)
        C__cdevscan();
    u = D_A000A028[ch];
    while (--n > 0 && !(u->sr & 4))
        C__cdevscan();
    if (n > 0) {
        for (d1 = 30; --d1 > 0; )
            ;
        u->data = c;
        func_BFC03990();
        for (d2 = 30; --d2 > 0; )
            ;
    }
}

struct DCB D_BFC0E59C = {
    "tty", 3, 1, "CONSOLE",
    dev_tty_init, dev_tty_open, dev_tty_in_out, func_BFC06FDC, dev_tty_ioctl, func_BFC06FDC,
    func_BFC06FDC, func_BFC06FDC, func_BFC06FDC,
    (void *(*)())func_BFC06FDC, (void *(*)())func_BFC06FDC, func_BFC06FDC,
    func_BFC06FDC, func_BFC06FDC, func_BFC06FDC, func_BFC06FDC,
};

void AddDuartTtyDevice(void)
{
    B_AddDrv(&D_BFC0E59C);
}

static short D_BFC0E600[16] = { 0, 0, 0, 0, 0, 0, 0, 0x400, 0, 0x200, 0, 0, 1, 1, 1, 0 };

long GetSystemInfo(unsigned int index)
{
    long r;

    r = 0;
    switch (index) {
    case 0:
    case 1:
        r = D_BFC00100[index];
        break;
    case 2:
        r = (long)D_BFC0012C;
        break;
    case 5:
        r = *(long *)0x60 << 10;
        break;
    case 3: case 4: case 6: case 7: case 8: case 9: case 10: case 11: case 12: case 13: case 14:
        r = D_BFC0E600[index];
        break;
    }
    return r;
}
