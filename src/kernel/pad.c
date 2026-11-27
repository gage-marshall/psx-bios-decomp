/*
 * Kernel PAD + memory-card SIO driver (-signed); from
 * 0x13ED0 on (pad_irq_regs/pad_wait_vblank are padvbl.c). Owns .rdata 0x16770, .data
 * 0x16D30..0x16DF0 and the kernel .bss 0x74A0..0x75BA (bss.yaml). The unused_* statics
 * fill gaps of the ROM layout (unreferenced statics, which the compiler still emits).
 */
#include "common.h"

/* Kernel controller (PAD) and memory card low-level driver over SIO0. */

struct INTRQ {
    struct INTRQ *next;
    int (*func2)();
    int (*func1)();
    int pad;
};

struct sio {                    /* SIO0 at 0x1F801040 */
    unsigned char data, p1, p2, p3;
    unsigned short stat, p4;
    unsigned short mode;        /* 8 */
    unsigned short ctrl;        /* A */
    unsigned short p5;
    unsigned short baud;        /* E */
};

extern int A_printf();
extern void ChangeClearRCnt(int n, int flag);
extern struct INTRQ *SysDeqIntRP(int prio, struct INTRQ *q);
extern int SysEnqIntRP(int prio, struct INTRQ *q);
extern char *kbzero(void *p, int n);     /* kernel bzero */
extern void k_EnterCriticalSection(void);                /* enter critical */
extern void k_ExitCriticalSection(void);                /* exit critical */
long PAD_dr(void);
int sio_card_vblank(void);

static char *pad_version = "PS-X Control PAD Driver  Ver 3.0";
static volatile struct sio *sio_regs = (struct sio *)0x1F801040;
#ifdef BIOS_DTLH2000
static volatile struct sio *sio1_regs = (struct sio *)0x1F801050;   /* SIO1, set up with SIO0 */
#endif
static volatile long *sio_irq_regs = (long *)0x1F801070;
#ifdef BIOS_DTLH2000
static volatile long *pad_rcnt_regs = (long *)0x1F801100;   /* unreferenced */
#endif

extern long pad_autoclear;                 /* auto-clear PAD irq */
extern void A_bufs_cb_4(void);
extern void sio_fast_xfer_start(void);
extern void A_bufs_cb_0(void), A_bufs_cb_1(void), A_bufs_cb_2(void), A_bufs_cb_3(void);
extern void DeliverEvent(long class, long spec);
extern void UnDeliverEvent(unsigned long class, long spec);
extern void sio_fast_xfer_setup(unsigned char *buf, volatile unsigned char *st, long *chk);

/* .bss, in ROM address order (0x74A8..) */
static long sio_port_select;
static long sio_card_unused_74a4;
static struct INTRQ pad_intrq;
static long pads_enabled;             /* pads enabled */
static long cards_enabled;             /* cards enabled */
#ifndef BIOS_DTLH2000
static long sio_new_card;
#endif
static unsigned short *pad_result;   /* PAD_dr result: buttons of pad 1, pad 2 */
static unsigned char *pad_bufs[2];
static char *pad_buf[2];
static long pad_buf_sizes[2];
static long pad_buflen[2];
#ifdef BIOS_DTLH2000
/* the DTL-H2000 kernel has no memory card driver: no card statics; the PAD replies are
 * plain globals there (common, at the end of the kernel bss) */
static unsigned long pad_status[2];
static long sio_new_card;
unsigned char pad1_reply[34];           /* pad 1 reply */
unsigned char pad2_reply[34];           /* pad 2 reply */
#else
static long unused_000074E8[4];
static unsigned long pad_status[2];
static long sio_card_chan[2];          /* card: channel per port */
static long sio_card_sector[2];          /* card: sector */
static long unused_00007510;
static long sio_card_irq_count;
static long unused_00007518;
static long sio_card_port;             /* card: current port */
static long sio_card_quiet;
static long unused_00007524;
static int (*sio_card_state_fn[2])();      /* card: transfer state function */
static long unused_00007530[4];
static struct INTRQ sio_card_intrq;
static unsigned char *sio_card_buf[2];    /* card: buffer */
static unsigned char sio_card_sendbyte[2];      /* card read: byte to send */
static unsigned char sio_card_timeout;
static long sio_card_sum[2];         /* card: checksum */
static volatile unsigned char sio_card_status[2]; /* (updated by the SIO interrupt) card: status (1 idle, 2 read, 4 write, 8 info) */
static long sio_card_flag;
static unsigned char pad1_reply[34];    /* pad 1 reply */
static unsigned char pad2_reply[34];    /* pad 2 reply */
#endif
extern int sio_fast_xfer_install(void);
extern int sio_fast_xfer_active(void);
int sio_card_handler(void);
int sio_card_verifier(void);
int sio_card_write_step(void);
int sio_card_read_step(void);
int sio_card_info_step(void);

void pad_delay(volatile int n);
int pad_poll(int port);
int pad_vblank_verifier(void);
int pad_set_buffers(char *b0, int n0, char *b1, int n1);
void pad_enable(void);
void pad_disable(void);

#ifndef BIOS_DTLH2000
long ChangeClearPAD(long flag)
{
    long old;

    old = pad_autoclear;
    pad_autoclear = flag;
    return old;
}
#endif

void pad_sio_init(void)
{
    volatile struct sio *s;

    s = sio_regs;
    s->ctrl = 0x40;
#ifdef BIOS_DTLH2000
    sio1_regs->ctrl = 0x40;
    s->baud = 0x43;
#else
    s->baud = 0x88;
#endif
    s->mode = 0x0D;
    s->ctrl = 0;
    pad_delay(10);
    s->ctrl = 2;
    pad_delay(10);
    s->ctrl = 0x2002;
    pad_delay(10);
    s->ctrl = 0;
#ifndef BIOS_DTLH2000
    sio_new_card = 0;
#endif
}

/* busy-wait */
void pad_delay(volatile int n)
{
    while (n--)
        ;
}

/* wait for /ACK (IRQ7), at most 80 polls */
#define WAIT_ACK()                              \
    if (!(*I & 0x80)) {                         \
        do {                                    \
            if (t++ > 80)                      \
                goto fail;                      \
        } while (!(*I & 0x80));                 \
    }

#define SEND(b)                                 \
    sio_regs->ctrl |= 0x10;                     \
    *I = ~0x80;                                 \
    t = 0

/* poll the pad on port: returns 0, or 0xFFFF if nothing answered */
int pad_poll(int port)
{
    register char *out;
    unsigned char *in;
    char n;
    char c;
    register int sel;
    register int enable;
    register volatile long *I;
    volatile int t;
    t = 0;
    enable = 0;
    *pad_bufs[port] = 0xFF;
    if (port == 0)
        sel = 0;
    else
        sel = 0x2000;
    sio_regs->ctrl = sel | 2;
    out = pad_buf[port];
    in = pad_bufs[port] + 1;
    if (*out != 0 && out != NULL)
        enable = -1;
#ifndef BIOS_DTLH2000
    sio_regs->data;
#endif
    out++;
    pad_delay(40);
    sio_regs->ctrl = sel | 0x1003;
    sio_port_select = sel;
    while (!(sio_regs->stat & 1))
        ;
    sio_regs->data = 0x01;
    pad_delay(20);
    I = sio_irq_regs;
    SEND();
    while (!(sio_regs->stat & 2))
        ;
    sio_regs->data;
    pad_delay(40);
    WAIT_ACK();
    sio_regs->data = 0x42;
    pad_delay(25);
    SEND();
    while (!(sio_regs->stat & 2))
        ;
    c = sio_regs->data;
    *in++ = c;
    n = c & 0xF;
    if (n == 0)
        n = 16;
    WAIT_ACK();
    sio_regs->data = 0;
    pad_delay(20);
    SEND();
    while (!(sio_regs->stat & 2))
        ;
    c = sio_regs->data;
    if (c == 0x5A) {
        for (; n > 0; n--) {
            WAIT_ACK();
            sio_regs->data = *out++ != 0 && enable != 0;
            pad_delay(10);
            SEND();
            while (!(sio_regs->stat & 2)) {
                if (*I & 0x80) {
                    while (!(sio_regs->stat & 2))
                        ;
                    sio_regs->data;
                    goto fail;
                }
            }
            c = sio_regs->data;
            *in++ = c;
            WAIT_ACK();
            sio_regs->data = *out++ != 0 && enable != 0;
            pad_delay(10);
            SEND();
            while (!(sio_regs->stat & 2))
                ;
            c = sio_regs->data;
            *in++ = c;
        }
        *pad_bufs[port] = 0;
        sio_regs->ctrl = 0;
        return 0;
    }
fail:
    *pad_bufs[port] = 0xFF;
    if (port != 0)
        sio_regs->ctrl = 2;
    else
        sio_regs->ctrl = 0x2002;
    pad_delay(10);
    sio_regs->ctrl = 0;
    return 0xFFFF;
}

int pad_vblank_handler(void)
{
#ifdef BIOS_DTLH2000
    if (pads_enabled) {
        pad_poll(0);
        pad_poll(1);
    }
    if (pad_result != NULL)
        PAD_dr();
    *sio_irq_regs = ~1;
#else
    if (pads_enabled) {
        pad_poll(0);
        pad_poll(1);
        if (pad_result != NULL)
            PAD_dr();
    }
    if (pad_autoclear)
        *sio_irq_regs = ~1;
    if (cards_enabled)
        sio_card_vblank();
#endif
    return 0;
}

int pad_vblank_verifier(void)
{
    if (!(sio_irq_regs[1] & 1) || !(sio_irq_regs[0] & 1))
        return 0;
    return 1;
}

void pad_setup_intrq(void)
{
    pad_intrq.func2 = pad_vblank_handler;
    pad_intrq.func1 = pad_vblank_verifier;
    pad_intrq.next = NULL;
    pad_intrq.pad = 0;
}

int InitPAD2(unsigned char *buf0, int n0, unsigned char *buf1, int n1)
{
    A_printf("%s\n", pad_version);
    pad_result = NULL;
#ifdef BIOS_DTLH2000
    pad_sio_init();
#endif
    pad_disable();
    pad_set_buffers(NULL, 0, NULL, 0);
    pad_bufs[0] = buf0;
    pad_bufs[1] = buf1;
    pad_buf_sizes[0] = n0;
    pad_buf_sizes[1] = n1;
    kbzero(buf0, n0);
    kbzero(buf1, n1);
    pad_setup_intrq();
    pad_enable();
    return 1;
}

#ifndef BIOS_DTLH2000
volatile unsigned char sio_card_cur_port = 0;
#endif

int pad_set_buffers(char *b0, int n0, char *b1, int n1)
{
    pad_buf[0] = b0;
    pad_buf[1] = b1;
    pad_buflen[0] = n0;
    pad_buflen[1] = n1;
    return 1;
}

int StartPAD2(void)
{
    pad_sio_init();
    k_EnterCriticalSection();
    SysDeqIntRP(2, &pad_intrq);
    SysEnqIntRP(2, &pad_intrq);
    sio_irq_regs[0] = ~1;
    sio_irq_regs[1] |= 1;
#ifndef BIOS_DTLH2000
    ChangeClearPAD(1);
#endif
    ChangeClearRCnt(3, 0);
    k_ExitCriticalSection();
    return 1;
}

void StopPAD2(void)
{
    k_EnterCriticalSection();
    ChangeClearRCnt(3, 1);
    SysDeqIntRP(2, &pad_intrq);
    k_ExitCriticalSection();
}

void pad_enable(void)
{
    pads_enabled = 1;
}

void pad_disable(void)
{
    pads_enabled = 0;
}

#ifndef BIOS_DTLH2000   /* the memory card driver (not in the DTL-H2000 kernel) */
int StartCARD2(void)
{
    pad_sio_init();
    k_EnterCriticalSection();
    SysDeqIntRP(2, &pad_intrq);
    SysEnqIntRP(2, &pad_intrq);
    sio_irq_regs[1] |= 1;
    ChangeClearPAD(1);
    ChangeClearRCnt(3, 0);
    cards_enabled = 1;
    k_ExitCriticalSection();
    return 1;
}

int StopCARD2(void)
{
    k_EnterCriticalSection();
    ChangeClearRCnt(3, 1);
    SysDeqIntRP(2, &pad_intrq);
    cards_enabled = 0;
    k_ExitCriticalSection();
    return 1;
}

void _new_card(void)
{
    sio_new_card = 1;
}

long sio_card_set_flag(long flag)
{
    long old;

    old = sio_card_flag;
    sio_card_flag = flag;
    return old;
}

void sio_card_nop(void)
{
}

/* card SIO interrupt: run the state function of the current port */
int sio_card_handler(void)
{
    int sel;

    if (sio_card_cur_port == 0)
        sel = 0;
    else
        sel = 0x2000;
    sio_regs->ctrl = sio_regs->ctrl | sel | 0x12;
    sio_card_irq_count++;
    sio_port_select = sel;
    switch ((unsigned)(*sio_card_state_fn[sio_card_cur_port])()) {
    case 0:                     /* continue */
        goto cont;
    case 1:                     /* done */
        sio_card_unused_74a4 = 0;
        goto done;
    case -1:
    default:                    /* error */
        goto err;
    }
cont:
        sio_irq_regs[0] = ~0x80;
        sio_irq_regs[1] |= 0x80;
        return 0;
err:
        sio_card_timeout = 0;
        sio_regs->ctrl = 0;
        if (sio_card_quiet == 0) {
            sio_new_card = 0;
            sio_card_status[sio_card_cur_port] = 0x21;
            sio_card_port = sio_card_cur_port;
            A_bufs_cb_1();
            DeliverEvent(0xF0000011, 0x8000);
        }
        sio_card_irq_count = 0;
        sio_card_quiet = 0;
        SysDeqIntRP(1, &sio_card_intrq);
        sio_irq_regs[0] = ~0x80;
        sio_irq_regs[1] &= ~0x80;
        return 0;
done:
    sio_card_timeout = 0;
    sio_regs->ctrl = 0;
    sio_card_irq_count = 0;
    SysDeqIntRP(1, &sio_card_intrq);
    sio_irq_regs[0] = ~0x80;
    sio_irq_regs[1] &= ~0x80;
    if (sio_card_quiet == 0) {
        sio_new_card = 0;
        sio_card_status[sio_card_cur_port] = 1;
        sio_card_port = sio_card_cur_port;
        A_bufs_cb_0();
        DeliverEvent(0xF0000011, 0x0004);
    }
    return 0;
}

int sio_card_verifier(void)
{
    if (!(sio_irq_regs[1] & 0x80) || !(sio_irq_regs[0] & 0x80))
        return 0;
    if (sio_fast_xfer_active() & 1)
        return 0;
    return 1;
}

int sio_card_vblank(void)
{
    struct INTRQ *r;

    UnDeliverEvent(0xF0000011, 0x0004);
    UnDeliverEvent(0xF0000011, 0x8000);
    UnDeliverEvent(0xF0000011, 0x0100);
    UnDeliverEvent(0xF0000011, 0x0200);
    UnDeliverEvent(0xF0000011, 0x2000);
    if (sio_card_timeout) {           /* timeout */
        sio_card_timeout = 0;
        sio_card_unused_74a4 = 0;
        sio_card_irq_count = 0;
        sio_irq_regs[0] = ~0x80;
        sio_irq_regs[1] &= ~0x80;
        sio_regs->ctrl = 0;
        sio_new_card = 0;
        sio_card_status[sio_card_cur_port] = 0x11;
        sio_card_port = sio_card_cur_port;
        A_bufs_cb_2();
        DeliverEvent(0xF0000011, 0x0100);
        r = SysDeqIntRP(1, &sio_card_intrq);
        sio_regs->ctrl = 0x40;
        sio_regs->baud = 0x88;
        sio_regs->mode = 0x0D;
        sio_regs->ctrl = 0;
        return (int)r;
    }
    sio_card_cur_port = 1 - sio_card_cur_port;
    if (sio_card_status[sio_card_cur_port] & 1)
        return 0;
    sio_fast_xfer_setup(sio_card_buf[sio_card_cur_port], &sio_card_status[sio_card_cur_port], &sio_card_sum[sio_card_cur_port]);
    SysDeqIntRP(1, &sio_card_intrq);
    SysEnqIntRP(1, &sio_card_intrq);
    sio_card_irq_count = 0;
    sio_card_quiet = 0;
    return sio_card_handler();
}

/* card write, one step per SIO interrupt: 1 if done, 0 to continue, -1 on error */
int sio_card_write_step(void)
{
    int unused;
    unsigned char c;
    unsigned char t;            /* card status byte saved in case 3 */
    volatile struct sio *s;
    int port, sel;
    unsigned int sector;

    port = sio_card_cur_port;
    sector = (unsigned short)sio_card_sector[port];
    switch (sio_card_irq_count) {
    case 1:
        if (port == 0)
            sel = 0;
        else
            sel = 0x2000;
        s = sio_regs;
        s->ctrl = sel | 0x1003;
        s->data;
        sio_card_timeout = 1;
        s->data = (char)(sio_card_chan[port] & 0xF) + 0x81;
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        sio_port_select = sel;
        break;
    case 2:
        s = sio_regs;
        s->data;
        s->data = 'W';
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        break;
    case 3:
        s = sio_regs;
        c = s->data;
        s->data = 0;
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        pad_status[port] = c;
        if (sio_new_card)
            break;
        if (c & 8) {
            sio_new_card = 0;
            sio_card_status[port] = 1;
            sio_card_port = sio_card_cur_port;
            A_bufs_cb_3();
            DeliverEvent(0xF0000011, 0x2000);
            sio_card_quiet = 1;
            return -1;
        }
        break;
    case 4:
        s = sio_regs;
        c = s->data;
        s->data = 0;
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        if (c == 0x5A)
            break;
        return -1;
    case 5:
        s = sio_regs;
        c = s->data;
        s->data = (sector >> 8) & 0xFF;
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        if (c != 0x5D)
            return -1;
        sio_card_sum[port] = (sector >> 8) & 0xFF;
        break;
    case 6:
        s = sio_regs;
        s->data;
        s->data = sector & 0xFF;
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        sio_card_sum[port] ^= sector & 0xFF;
        sio_fast_xfer_start();        /* the 128 data bytes go out from the IRQ handler */
        break;
    case 7:
        s = sio_regs;
        s->data;
        s->data;
        s->data = sio_card_sum[port];
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        break;
    case 8:
        s = sio_regs;
        s->data;
        s->data = 0;
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        break;
    case 9:
        s = sio_regs;
        c = s->data;
        s->data = 0;
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        if (c == 0x5C)
            break;
        return -1;
    case 10:
        s = sio_regs;
        c = s->data;
        s->data = 0;
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        if (c != 0x5D)
            return -1;
        while (!(s->stat & 2))
            ;
        c = s->data;
        if (!sio_new_card && ((t = pad_status[port]) & 4)) {
            sio_new_card = 0;
            sio_card_port = sio_card_cur_port;
            sio_card_status[sio_card_cur_port] = 1;
            A_bufs_cb_4();
            DeliverEvent(0xF0000011, 0x8001);
            sio_card_quiet = 1;
        }
        switch (c) {
        case 'G':
            return 1;
        case 'N':
            return -1;
        case 0xFF:
            return -1;
        default:
            return -1;
        }
    default:
        return -1;
    }
    return 0;
}

/* card read, one step per SIO interrupt: 1 if done, 0 to continue, -1 on error */
int sio_card_read_step(void)
{
    volatile struct sio *s;
    int port, sel;
    unsigned int sector;
    unsigned char *buf;
    unsigned char c, hi;

    port = sio_card_cur_port;
    sector = (unsigned short)sio_card_sector[port];
    buf = sio_card_buf[port];
    switch (sio_card_irq_count) {
    case 1:
        if (port == 0)
            sel = 0;
        else
            sel = 0x2000;
        s = sio_regs;
        s->ctrl = sel | 0x1003;
        s->data;
        s->data = (char)(sio_card_chan[port] & 0xF) + 0x81;
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        sio_card_timeout = 1;
        sio_port_select = sel;
        break;
    case 2:
        s = sio_regs;
        s->data;
        s->data = 'R';
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        break;
    case 3:
        s = sio_regs;
        c = s->data;
        s->data = 0;
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        if (sio_new_card)
            break;
        if (c & 8) {
            sio_new_card = 0;
            sio_card_status[port] = 1;
            sio_card_port = sio_card_cur_port;
            A_bufs_cb_3();
            DeliverEvent(0xF0000011, 0x2000);
            sio_card_quiet = 1;
            return -1;
        }
        break;
    case 4:
        s = sio_regs;
        c = s->data;
        s->data = 0;
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        if (c == 0x5A)
            break;
        return -1;
    case 5:
        s = sio_regs;
        c = s->data;
        s->data = (sector >> 8) & 0xFF;
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        if (c == 0x5D)
            break;
        return -1;
    case 6:
        s = sio_regs;
        s->data;
        s->data = sector & 0xFF;
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        break;
    case 7:
        s = sio_regs;
        s->data;
        s->data = 0;
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        break;
    case 8:
        s = sio_regs;
        c = s->data;
        s->data = 0;
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        if (c == 0x5C)
            break;
        return -1;
    case 9:
        s = sio_regs;
        c = s->data;
        s->data = 0;
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        if (c == 0x5D)
            break;
        return -1;
    case 10:
        s = sio_regs;
        c = s->data;
        s->data = 0;
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        hi = sector >> 8;
        if (c != hi)
            return -1;
        sio_card_sum[port] = (unsigned char)(sector & 0xFF) ^ (hi & 0xFF);
        sio_card_sendbyte[port] = 0;
        break;
    case 11:
        s = sio_regs;
        c = s->data;
        s->data = sio_card_sendbyte[port];
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        if (c != (unsigned char)sector)
            return -1;
        sio_fast_xfer_start();        /* the 128 data bytes come in from the IRQ handler */
        break;
    case 12:
        s = sio_regs;
        c = s->data;
        s->data = 0;
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        buf[127] = c;
        sio_card_sum[port] ^= buf[127];
        break;
    case 13:
        s = sio_regs;
        c = s->data;
        s->data = 0;
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        if (c != sio_card_sum[port])
            return -1;
        while (!(s->stat & 2))
            ;
        c = s->data;
        if (c != 'G')
            return -1;
        return 1;
    default:
        return -1;
    }
    return 0;
}

/* card "info" transfer, one step per SIO interrupt: 1 if done, 0 to continue, -1 on error */
int sio_card_info_step(void)
{
    volatile struct sio *s;
    int port, sel;
    int c;

    port = sio_card_cur_port;
    switch (sio_card_irq_count) {
    case 1:
        if (port == 0)
            sel = 0;
        else
            sel = 0x2000;
        s = sio_regs;
        s->ctrl = sel | 0x1003;
        s->data;
        s->data = (char)(sio_card_chan[port] & 0xF) + 0x81;
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        sio_card_timeout = 1;
        sio_port_select = sel;
        break;
    case 2:
        s = sio_regs;
        s->data;
        s->data = 'R';
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        break;
    case 3:
        s = sio_regs;
        c = s->data;
        s->data = 0;
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        if (sio_new_card)
            break;
        if (c & 4) {
            sio_new_card = 0;
            sio_card_status[port] = 1;
            sio_card_port = sio_card_cur_port;
            A_bufs_cb_1();
            DeliverEvent(0xF0000011, 0x8000);
            sio_card_quiet = 1;
            return -1;
        }
        if (c & 8) {
            sio_new_card = 0;
            sio_card_status[port] = 1;
            sio_card_port = sio_card_cur_port;
            A_bufs_cb_3();
            DeliverEvent(0xF0000011, 0x2000);
            sio_card_quiet = 1;
            return -1;
        }
        break;
    case 4:
        s = sio_regs;
        c = s->data;
        s->data = 0;
        s->ctrl |= 0x10;
        *sio_irq_regs = ~0x80;
        if (c != 0x5A)
            return -1;
        return 1;
    default:
        return -1;
    }
    return 0;
}

void InitCARD2(long pads)
{
    pad_setup_intrq();
    sio_card_timeout = 0;
    sio_card_cur_port = 0;
    sio_card_status[0] = 1;
    sio_card_status[1] = 1;
    sio_card_intrq.func2 = sio_card_handler;
    sio_card_intrq.func1 = sio_card_verifier;
    sio_card_intrq.next = NULL;
    sio_card_intrq.pad = 0;
    sio_fast_xfer_install();
    sio_card_set_flag(1);
    pads_enabled = pads;
}

long _card_chan(void)
{
    return sio_card_chan[sio_card_port];
}

int _card_read(int chan, int sector, unsigned char *buf)
{
    volatile unsigned char *st;
    int port;
    int c;

    port = chan / 16;
    st = &sio_card_status[port];
    c = *st;
    if (!(c & 1) || sector < 0 || sector > 0x400)
        return 0;
    sio_card_irq_count = 0;
    sio_card_unused_74a4 = 0;
    sio_card_chan[port] = chan;
    sio_card_buf[port] = buf;
    sio_card_state_fn[port] = sio_card_read_step;
    sio_card_sector[port] = sector;
    *st = 2;
    return 1;
}

int _card_write(int chan, int sector, unsigned char *buf)
{
    volatile unsigned char *st;
    int port;
    int c;

    port = chan / 16;
    st = &sio_card_status[port];
    c = *st;
    if (!(c & 1) || sector < 0 || sector > 0x400)
        return 0;
    sio_card_irq_count = 0;
    sio_card_unused_74a4 = 0;
    sio_card_chan[port] = chan;
    sio_card_buf[port] = buf;
    sio_card_state_fn[port] = sio_card_write_step;
    sio_card_sector[port] = sector;
    *st = 4;
    return 1;
}

int _card_info_subfunc(int chan)
{
    volatile unsigned char *st;
    int port;
    int c;

    port = chan / 16;
    st = &sio_card_status[port];
    c = *st;
    if (!(c & 1))
        return 0;
    sio_card_irq_count = 0;
    sio_card_unused_74a4 = 0;
    sio_card_chan[port] = chan;
    sio_card_buf[port] = 0;
    sio_card_state_fn[port] = sio_card_info_step;
    sio_card_sector[port] = 0;
    *st = 8;
    return 1;
}

unsigned char _card_status(int port)
{
    return sio_card_status[port];
}

unsigned char _card_wait(int port)
{
    volatile unsigned char *st;
    unsigned char c;

    st = &sio_card_status[port];
    do
        c = *st;
    while (!(c & 1));
    return *st;
}
#endif

long PAD_init2(unsigned long type, unsigned short *buf, long a, long b)
{
    int i;

    if (type == 0x10000001) {
        A_printf("TYPE : Dual cross key  ->  not supported!\n");
        return 0;
    }
    if (type == 0x20000000 || type == 0x20000001) {
#ifdef BIOS_DTLH2000
        A_printf("TYPE : 6 free button\n");
#else
        A_printf("TYPE : 6 free button or flying-V form\n");
#endif
        for (i = 0; i < 34; i++) {
            pad2_reply[i] = 0xFF;
            pad1_reply[i] = 0xFF;
        }
        InitPAD2(pad1_reply, 34, pad2_reply, 34);
        pad_result = buf;
        StartPAD2();
        return 2;
    }
    A_printf("TYPE : Unknown (%d)  ->  not supported!\n");    /* sic: no argument */
    return 0;
}

long PAD_dr(void)
{
    *(long *)pad_result = -1;
#ifdef BIOS_DTLH2000
    /* digital pads only */
    if (pad1_reply[0] == 0)
        pad_result[0] = (pad1_reply[2] << 8) | (pad1_reply[3] & 0xFF);
    if (pad2_reply[0] == 0)
        pad_result[1] = (pad2_reply[2] << 8) | (pad2_reply[3] & 0xFF);
#else
    if (pad1_reply[0] == 0 && (pad1_reply[1] == 0x41 || 0x23 == pad1_reply[1])) {
        pad_result[0] = (pad1_reply[2] << 8) | (pad1_reply[3] & 0xFF);
        if (0x23 == pad1_reply[1]) {
            pad_result[0] |= 0x7C7;
            if (pad1_reply[5] > 0x10U)
                pad_result[0] &= ~0x40;
            if (pad1_reply[6] > 0x10U)
                pad_result[0] &= ~0x80;
        }
    }
    if (pad2_reply[0] == 0 && (pad2_reply[1] == 0x41 || 0x23 == pad2_reply[1])) {
        pad_result[1] = (pad2_reply[2] << 8) | (pad2_reply[3] & 0xFF);
        if (0x23 == pad2_reply[1]) {
            pad_result[1] |= 0x7C7;
            if (pad2_reply[5] > 0x10U)
                pad_result[1] &= ~0x40;
            if (pad2_reply[6] > 0x10U)
                pad_result[1] &= ~0x80;
        }
    }
#endif
    return *(long *)pad_result;
}

