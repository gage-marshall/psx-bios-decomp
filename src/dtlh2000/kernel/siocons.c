/*
 * DTL-H2000 kernel: the serial console device "sio" on SIO1 (0x1F801050), which the C
 * table's C(0Eh)..C(11h) slots point to (dev_sio_init/open/in_out/ioctl; retail has io_nop
 * there). Input goes through the kernel's character-device queue (_cdevinput/_circgetc), with
 * ^S/^Q flow control. Also the kernel's delay4, which on retail ends event.c.
 */
#include "common.h"

struct sio {                    /* SIO1 at 0x1F801050 */
    unsigned char data, p1, p2, p3;
    unsigned short stat, p4;
    unsigned short mode;        /* 8 */
    unsigned short ctrl;        /* A */
    unsigned short p5;
    unsigned short baud;        /* E */
};

struct ttybuf {
    long flags;
    char *head, *tail;
    char buf[256];
};

struct FCB {                    /* the DTL-H2000 kernel's FCB (see io.c) */
    unsigned long status, unit;
    char *taddr;
    long tlen;
    unsigned long pos, flags, errno;
    void *dcb;
    unsigned long size, lba;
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

/* (no prototypes: sio_getc's int goes to _cdevinput unconverted) */
extern void kbzero();
extern void _cdevinput();
extern void _cdevscan();
extern char _circgetc();
extern int _ioabort();
extern int AddDrv();
extern int io_nop();
extern int C_0F();

extern long kdelay_scratch;
extern struct ttybuf siocons_ttybuf;   /* input queue */

static volatile struct sio *siocons_regs = (struct sio *)0x1F801050;
static long siocons_mode;               /* shadows of the write-only mode/control registers */
static long siocons_ctrl;

int dev_sio_init(void);
int dev_sio_open(struct FCB *f);
int dev_sio_in_out(struct FCB *f, int mode);
int dev_sio_ioctl(struct FCB *f, int cmd, int arg);

/* short delay: four writes */
void delay4(void)
{
    volatile long *p;

    p = &kdelay_scratch;
    *p = 0;
    *p = 0;
    *p = 0;
    *p = 0;
}

int dev_sio_init(void)
{
    volatile int i;

    siocons_regs->ctrl = 0x50;
    i = 1500;
    while (--i > 0)
        ;
    siocons_regs->baud = 0xD8;
    siocons_regs->mode = 0xCE;
    siocons_mode = 0xCE;
    siocons_regs->ctrl = 0x225;
    siocons_ctrl = 0x225;
    siocons_ttybuf.tail = siocons_ttybuf.head = NULL;
    kbzero(siocons_ttybuf.buf, sizeof(siocons_ttybuf.buf));
}

void sio_set_baud(int baud)
{
    volatile int i, j, k;

    i = 1500;
    while (--i > 0)
        ;
    siocons_regs->baud = 0x1FA400 / baud;
    j = 1500;
    while (--j > 0)
        ;
    siocons_regs->ctrl = 0x10;
    k = 1500;
    while (--k > 0)
        ;
    siocons_regs->ctrl = siocons_ctrl;
    siocons_ttybuf.tail = siocons_ttybuf.head = siocons_ttybuf.buf;
}

int dev_sio_open(struct FCB *f)
{
    siocons_regs->ctrl = 0x10;
    sio_set_baud(9600);
    siocons_mode = siocons_regs->mode = siocons_mode;
    siocons_ctrl = siocons_regs->ctrl = siocons_ctrl;
    if (!(f->status & 0x4000))
        f->status |= 0x1000;
    return 0;
}

int sio_getc(void);
void sio_putc();

int dev_sio_in_out(struct FCB *f, int mode)
{
    int n;
    int c;

    n = f->tlen;
    if (mode == 1) {
        if (!(f->status & 0x4000)) {
            while (f->tlen > 0) {
                while ((c = sio_getc()) != 0)
                    _cdevinput(&siocons_ttybuf, c);
                if (!(f->status & 4))
                    while (siocons_ttybuf.tail == siocons_ttybuf.head)
                        _cdevscan();
                if (siocons_ttybuf.tail == siocons_ttybuf.head)
                    return n - f->tlen;
                *f->taddr = _circgetc(&siocons_ttybuf);
                f->tlen--;
                f->taddr++;
            }
        } else {
            while (f->tlen > 0) {
                while ((c = sio_getc()) == 0)
                    ;
                *f->taddr = c;
                f->tlen--;
                f->taddr++;
            }
        }
        return n;
    }
    if (mode == 2 && (f->status & 2)) {
        while (f->tlen-- > 0)
            sio_putc(*f->taddr++);
        return n;
    }
    return _ioabort("siocons bad function");
}

int dev_sio_ioctl(struct FCB *f, int cmd, int arg)
{
    int r;
    int c;

    r = 0;
    switch (cmd) {
    case 0x6602:
        while ((c = sio_getc()) != 0)
            _cdevinput(&siocons_ttybuf, c);
        break;
    case 0x7401:
        if (arg == 0)
            siocons_ttybuf.flags |= 1;
        else
            siocons_ttybuf.flags &= ~1;
        break;
    case 0x7405:
        if (arg != 0)
            siocons_ttybuf.flags |= 4;
        else
            siocons_ttybuf.flags &= ~4;
        break;
    case 0x7406:
        if (arg != 0)
            siocons_ctrl = siocons_regs->ctrl = siocons_ctrl | 2;
        else
            siocons_ctrl = siocons_regs->ctrl = siocons_ctrl & ~2;
        break;
    case 0x7407:
        if (arg != 0)
            siocons_ctrl = siocons_regs->ctrl = siocons_ctrl | 0x20;
        else
            siocons_ctrl = siocons_regs->ctrl = siocons_ctrl & ~0x20;
        break;
    case 0x7408:
        if ((arg & 0xF) < 9)
            siocons_mode = (siocons_mode & ~0xCC) | (((arg & 0xF) - 5) << 2) | (((arg >> 16) & 3) << 6);
        break;
    case 0x7409:
        siocons_mode = (siocons_mode & ~0x30) | ((arg & 3) << 4);
        break;
    case 0x7402:
        siocons_ttybuf.tail = siocons_ttybuf.head = siocons_ttybuf.buf;
        break;
    case 0x7403:
        r = C_0F();
        break;
    case 0x7404:
        sio_set_baud(arg);
        break;
    default:
        f->errno = 22;
        return -1;
    }
    return r;
}

/* a received character | 0x100, or 0 (none, or a receive error: then reset the error) */
int sio_getc(void)
{
    unsigned short stat;
    volatile int i;

    stat = siocons_regs->stat;
    if (stat & 0x38) {
        siocons_regs->ctrl = 0x10;
        i = 300;
        while (--i > 0)
            ;
        return 0;
    }
    if (!(stat & 2))
        return 0;
    return siocons_regs->data | 0x100;
}

void sio_putc(c)
    unsigned char c;
{
    while (siocons_ttybuf.flags & 2)       /* stopped by ^S */
        _cdevscan();
    while (!(siocons_regs->stat & 1))
        _cdevscan();
    siocons_regs->data = c;
}

struct DCB siocons_dcb = {
    "sio", 3, 1, "SIO console",
    dev_sio_init, dev_sio_open, dev_sio_in_out, io_nop, dev_sio_ioctl,
    io_nop, io_nop, io_nop, io_nop, (void *(*)())io_nop, (void *(*)())io_nop,
    io_nop, io_nop, io_nop, io_nop, io_nop,
};

void add_siocons_driver(void)
{
    AddDrv(&siocons_dcb);
}
