/*
 * DTL-H2000: "tty" console on the dev board's host link ("atcons": the PC/AT side's console).
 * Input and output go through the link's data port at 1F802000h (status at +0: bit 4 a byte
 * waiting, bit 3 ready to send; data at +2), handshaken through the control port at 1F802030h.
 * Its own object (code and data 16-byte aligned); needs -signed.
 */
#include "common.h"

struct FCB {
    unsigned long status, unit;
    char *taddr;
    long tlen;
    unsigned long pos, flags, errno;
    void *dcb;
    unsigned long size, lba, fileid;
};

struct DIRENTRY;

struct DCB {                    /* device control block */
    char *name;
    long flags, ssize;
    char *desc;
    int (*init)(), (*open)(), (*inout)(), (*close)(), (*ioctl)(), (*read)(), (*write)();
    int (*erase)(), (*undelete)();
    struct DIRENTRY *(*firstfile)(), *(*nextfile)();
    int (*format)(), (*chdir)(), (*rename)(), (*remove)(), (*testdevice)();
};

struct ttybuf {                 /* input queue, 0x10C bytes */
    long flags;
    char *head, *tail;
    char buf[256];
};

extern int dev_ok();            /* return 0 */
extern int B_AddDrv(struct DCB *dcb);
extern void C__cdevinput(struct ttybuf *q, int c);
extern void C__cdevscan(void);
extern int C__circgetc(struct ttybuf *q);
extern int C__ioabort(char *msg);
extern void delay4_rom();       /* bus settle delay after a port access */

static volatile unsigned char *atcons_port;     /* data port */
static volatile unsigned char *atcons_ctl;      /* control port */
extern struct ttybuf atcons_ttybuf;

int atcons_init();
int atcons_open();
int atcons_inout();
int atcons_ioctl();
int atcons_getc(void);
void atcons_putc(char c);

int atcons_init(void)
{
    volatile char dummy;

    atcons_port = (volatile unsigned char *)0x1F802000;
    atcons_ctl = (volatile unsigned char *)0x1F802030;
    atcons_ctl[2] &= 0xFE;
    delay4_rom();
    dummy = atcons_port[2];
    atcons_ctl[0] = 0x20;
    atcons_ctl[2] |= 0x10;
    delay4_rom();
    atcons_ttybuf.tail = 0;
    atcons_ttybuf.head = 0;
}

int atcons_open(struct FCB *fcb)
{
    fcb->status |= 0x1000;
    atcons_ttybuf.head = atcons_ttybuf.tail = atcons_ttybuf.buf;
    return 0;
}

int atcons_inout(struct FCB *fcb, int cmd)
{
    struct ttybuf *q;           /* unused (left over from the DUART driver's per-unit queue) */
    int c, n;

    n = fcb->tlen;
    if (cmd == 1) {
        while (fcb->tlen > 0) {
            while ((c = atcons_getc()) != 0)
                C__cdevinput(&atcons_ttybuf, c);
            if (!(fcb->status & 4))
                while (atcons_ttybuf.tail == atcons_ttybuf.head)
                    C__cdevscan();
            if (atcons_ttybuf.tail == atcons_ttybuf.head)
                return n - fcb->tlen;
            *fcb->taddr = C__circgetc(&atcons_ttybuf);
            fcb->taddr++;
            fcb->tlen--;
        }
        return n;
    }
    if (cmd == 2 && (fcb->status & 2)) {
        while (fcb->tlen-- > 0)
            atcons_putc(*fcb->taddr++);
        return n;
    }
    return C__ioabort("tty(atcons) bad function");
}

int atcons_ioctl(struct FCB *fcb, int cmd, int arg)
{
    struct ttybuf *q;           /* unused */
    int c, r;

    r = 0;
    switch (cmd) {
    case 0x6602:            /* poll input */
        while ((c = atcons_getc()) != 0)
            C__cdevinput(&atcons_ttybuf, c);
        break;
    case 0x7401:
        if (arg)
            atcons_ttybuf.flags |= 1;
        else
            atcons_ttybuf.flags &= ~1;
        break;
    case 0x7402:            /* flush */
        atcons_ttybuf.head = atcons_ttybuf.tail = atcons_ttybuf.buf;
        break;
    case 0x7403:            /* reset */
        r = atcons_open(fcb);
        break;
    default:
        fcb->errno = 22;
        return -1;
    }
    return r;
}

/* read a character: 0x100 | c, or 0 */
int atcons_getc(void)
{
    int c;

    if (atcons_port[0] & 0x10) {
        c = atcons_port[2];
        atcons_ctl[0] = 0x20;
        atcons_ctl[2] |= 0x10;
        delay4_rom();
        return c | 0x100;
    }
    return 0;
}

void atcons_putc(char c)
{
    while (atcons_ttybuf.flags & 2)
        C__cdevscan();
    while (!(atcons_port[0] & 8))
        C__cdevscan();
    atcons_port[2] = c;
    atcons_ctl[2] |= 0x10;
    delay4_rom();
}

struct DCB atcons_dcb = {
    "tty", 3, 1, "CONSOLE",
    atcons_init, atcons_open, atcons_inout, dev_ok, atcons_ioctl, dev_ok,
    dev_ok, dev_ok, dev_ok,
    (struct DIRENTRY *(*)())dev_ok, (struct DIRENTRY *(*)())dev_ok, dev_ok,
    dev_ok, dev_ok, dev_ok, dev_ok,
};

void add_atcons_driver(void)
{
    B_AddDrv(&atcons_dcb);
}
