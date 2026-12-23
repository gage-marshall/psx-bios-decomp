/*
 * DTL-H SCN2681 DUART tty; needs -signed; owns its .data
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
extern void post_code(int step);
extern void delay4_rom();            /* bus settle delay after a DUART access */
extern int dev_ok();
extern long rom_header[];               /* ROM header: date, version */
extern char rom_banner[];               /* "CEX-3000/1001/1002 by K.S." */

extern long duart_baud[2];              /* baud rate per channel */
extern volatile struct duart *duart_regs[2];
extern int duart_baud_dirty;
extern struct ttybuf duart_ttybuf[2];

volatile struct duart *duart_dev = (struct duart *)0x1F802020;

int duart_set_baud(unsigned int ch);
int duart_baud_code(long baud);
int duart_getc(unsigned int ch);
void duart_putc(char c, unsigned int ch);

#define DELAY(n) for (d = (n); --d > 0; )

int dev_tty_init(void)
{
    volatile struct duart *u;

    duart_dev->acr = 0x80;
    delay4_rom();
    ((volatile unsigned char *)duart_dev)[13] = 0;
    delay4_rom();
    duart_dev->imr = 0;
    delay4_rom();
    duart_regs[0] = u = duart_dev;
    u->cr = 0x0A;
    delay4_rom();
    u->cr = 0x20;
    delay4_rom();
    u->cr = 0x30;
    delay4_rom();
    u->cr = 0x40;
    delay4_rom();
    u->cr = 0x50;
    delay4_rom();
    duart_regs[1] = duart_dev + 1;
    u = duart_regs[1];
    u->cr = 0x0A;
    delay4_rom();
    u->cr = 0x20;
    delay4_rom();
    u->cr = 0x30;
    delay4_rom();
    u->cr = 0x40;
    delay4_rom();
    u->cr = 0x50;
    delay4_rom();
    duart_ttybuf[0].tail = 0;
    duart_ttybuf[0].head = 0;
    bzero(duart_ttybuf[0].buf, 256);
    duart_ttybuf[1].tail = 0;
    duart_ttybuf[1].head = 0;
    bzero(duart_ttybuf[1].buf, 256);
    duart_baud_dirty = 0;
}

int dev_tty_open(struct FCB *fcb)
{
    volatile struct duart *u;
    unsigned int ch;
    int unused;                 /* dead local (frame gap) */

    ch = fcb->unit;
    post_code(0xC);
    if (ch >= 2) {
        fcb->errno = 6;
        return -1;
    }
    fcb->status |= 0x1000;
    u = duart_regs[ch];
    u->cr = 0x0A;
    delay4_rom();
    u->cr = 0x20;
    delay4_rom();
    u->cr = 0x30;
    delay4_rom();
    u->cr = 0x40;
    delay4_rom();
    u->cr = 0x50;
    delay4_rom();
    u->cr = 0x05;
    delay4_rom();
    duart_baud[ch] = 9600;
    duart_set_baud(ch);
    duart_baud_dirty = 1;
    return 0;
}

int dev_tty_in_out(struct FCB *fcb, int cmd)
{
    struct ttybuf *q;
    int c, n;

    n = fcb->tlen;
    if (cmd == 1) {
        q = &duart_ttybuf[fcb->unit];
        while (fcb->tlen != 0) {
            while ((c = duart_getc(fcb->unit)) != 0)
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
            duart_putc(*fcb->taddr++, fcb->unit);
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

    q = &duart_ttybuf[fcb->unit];
    r = 0;
    switch (cmd) {
    case 0x6602:            /* FIONREAD-ish: poll input */
        while ((c = duart_getc(fcb->unit)) != 0)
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
/* NON_MATCHING: every instruction and register is the ROM's, and every frame slot is the ROM's
 * relative to the top of the frame; only the frame is 8 bytes smaller (0x50 vs 0x58), so all
 * $sp offsets are 8 low. This is the POPS BIOS's tty_set_baud (github.com/shoui520/psp2,
 * duart_tty.c): `code |= code << 4` with no separate sr, duart_baud[ch] indexed at both uses,
 * the drain loop on an `sr` byte, both delays block-scoped volatiles (POPS: a DELAY macro).
 * What the 8 bytes are (2026-12-14, u-code edits; docs/codegen-patterns.md, "Frame bigger below
 * the saved registers"): ugen adds 4 bytes per memory location uopt marks with a VREG line, and
 * the ROM needs three. `ch` is one; mr2 non-volatile (as here; same code as volatile) is the
 * second. The third has to be the saved &duart_baud[ch] at sp+0x30: replacing uopt's
 * `RSTR A M -40 .. 12` before the call with `VREG A M -40; LOD A R 12; STR A M -40` (a store to
 * a variable's home, keeping the RLOD after the call) gives the ROM byte for byte. No C found
 * that makes uopt emit that: a pointer local for the entry is always merged with the CSE'd
 * address and spilled by RSTR (any type, position or `register`; assigned before, in or after
 * the call's argument; one pointer reused for the tty buffer or for cnt; `bp = base; bp += ch`).
 * It stays a variable only when the index can change across the call (a global index: store
 * at the definition, VREG, frame 0x58) and then it is not reloaded into $v1 after the call.
 * Also without effect: mr1 non-volatile in any form (folds to the constant), dead locals,
 * struct or volatile parameter, a struct argument, static/void/int-parameter definitions,
 * dead K&R parameters, a double local, unreachable five- to eight-argument calls.
 * 2026-12-23: ugen's area below the saved registers is 20 + 4 * (distinct locations with a VREG
 * in uopt's output); the draft has two (ch, mr2), the ROM needs a third, and any extra VREG line
 * put into the u-code by hand gives frame 0x58. uopt only emits VREG at a real LOD/STR of a
 * register candidate or of a spilled CSE temporary, never for RSTR/RLOD or volatile accesses.
 * A pointer copy survives copy propagation only when its source is reassigned in or after the
 * using block (`q = bp; ... bp = 0; ... *q`), and then as a register move with bp still spilled
 * by RSTR/RLOD. Also without effect (about 600 compiles): the pointer in nine types at five
 * assignment and three declaration positions, two- and three-pointer chains, the tty buffer
 * pointer reused, compiler flags (-g3, -Olimit, -float, -varargs, -std), register volatile,
 * mr2 volatile or by ?:, unused labels, do/while(0), switch(0), goto, the call in the test. */
int duart_set_baud(unsigned int ch)
{
    int code;
    volatile struct duart *u;
    int cnt;
    unsigned char sr;
    volatile unsigned char mr1;
    unsigned char mr2;

    code = duart_baud_code(duart_baud[ch]);
    if (code < 0)
        return;
    code |= code << 4;
    u = duart_regs[ch];
    if (duart_baud[ch] == 110)
        mr2 = 0x0F;
    else
        mr2 = 0x07;
    mr1 = 0x93;
    u->sr = code;
    delay4_rom();
    u->cr = 0x10;
    delay4_rom();
    u->mr = mr1;
    delay4_rom();
    u->mr = mr2;
    delay4_rom();
    ((volatile unsigned char *)duart_dev)[14] = 1;
    delay4_rom();
    post_code(ch + 10);
    {
        volatile int d;

        for (d = 30000; --d > 0; )
            ;
    }
    cnt = 999;
    for (sr = u->sr; sr & 1; sr = u->sr) {
        {
            volatile int d;

            for (d = 300; --d > 0; )
                ;
        }
        u->data;
        if (--cnt <= 0)
            break;
    }
    u->cr = 0x50;
    delay4_rom();
    u->cr = 0x40;
    delay4_rom();
    duart_ttybuf[ch].head = duart_ttybuf[ch].tail = duart_ttybuf[ch].buf;
    post_code(0xB);
}


/* CSR code for a baud rate (ACR bit 7 set), -1 if unsupported */
int duart_baud_code(long baud)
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

static long duart_baud_table[7] = { 110, 300, 1200, 2400, 4800, 9600, 19200 };

/* previous baud rate in the table (a BREAK on the line steps down); 19200 if unknown */
long duart_prev_baud(long baud)
{
    int i;

    for (i = 1; i < 7; i++)
        if (baud == duart_baud_table[i])
            return duart_baud_table[i - 1];
    return duart_baud_table[6];
}

/* read a character from channel ch: 0x100 | c, or 0 */
int duart_getc(unsigned int ch)
{
    volatile struct duart *u;
    int sr;
    long *baud;
    int c;
    volatile int d1, d2;

    u = duart_regs[ch];
    sr = u->sr;
    if (!(sr & 1))
        return 0;
    if (sr & 0x10) {            /* overrun: drain (sr counts the tries) */
        sr = 9999;
        while (u->sr & 1) {
            for (d1 = 30; --d1 > 0; )
                ;
            u->data;
            for (d2 = 30; --d2 > 0; )
                ;
            if (--sr <= 0)
                break;
        }
        u->cr = 0x40;
        delay4_rom();
        return 0;
    }
    if (sr & 0xC0) {            /* break / framing error: next baud rate */
        u->cr = 0x50;
        delay4_rom();
        u->cr = 0x40;
        delay4_rom();
        baud = &duart_baud[ch];
        *baud = duart_prev_baud(*baud);
        delay4_rom();
        duart_baud_dirty = 1;
        duart_set_baud(ch);
        printf(" \n\n%s baud rate set to %d\n\n", baud != duart_baud ? "s2681(1)" : "s2681(0)", *baud);
        return 0;
    }
    c = u->data;
    {
        volatile int d3;

        for (d3 = 30; --d3 > 0; )
            ;
    }
    return c | 0x100;
}

void duart_putc(char c, unsigned int ch)
{
    volatile struct duart *u;
    struct ttybuf *q;
    int n;
    volatile int d1, d2;

    q = &duart_ttybuf[ch];
    n = 1000;
    while (q->flags & 2)
        C__cdevscan();
    u = duart_regs[ch];
    while (--n > 0 && !(u->sr & 4))
        C__cdevscan();
    if (n > 0) {
        for (d1 = 30; --d1 > 0; )
            ;
        u->data = c;
        delay4_rom();
        for (d2 = 30; --d2 > 0; )
            ;
    }
}

struct DCB duart_tty_dcb = {
    "tty", 3, 1, "CONSOLE",
    dev_tty_init, dev_tty_open, dev_tty_in_out, dev_ok, dev_tty_ioctl, dev_ok,
    dev_ok, dev_ok, dev_ok,
    (void *(*)())dev_ok, (void *(*)())dev_ok, dev_ok,
    dev_ok, dev_ok, dev_ok, dev_ok,
};

void AddDuartTtyDevice(void)
{
    B_AddDrv(&duart_tty_dcb);
}

#ifndef ROM_V1      /* GetSystemInfo (A(B4h)) came with v2.1 */
static int duart_unused[2] = { 0, 0 };     /* unreferenced */
static short duart_csr_table[16] = { 0, 0, 0, 0, 0, 0, 0, 0x400, 0, 0x200, 0, 0, 1, 1, 1, 0 };

long GetSystemInfo(unsigned int index)
{
    long r;

    r = 0;
    switch (index) {
    case 0:
    case 1:
        r = rom_header[index];
        break;
    case 2:
        r = (long)rom_banner;
        break;
    case 5:
        r = *(long *)0x60 << 10;
        break;
    case 3: case 4: case 6: case 7: case 8: case 9: case 10: case 11: case 12: case 13: case 14:
        r = duart_csr_table[index];
        break;
    }
    return r;
}
#endif
