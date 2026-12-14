/*
 * DTL-H2000: CCS target mode and the file loader (the source's own name, from its messages:
 * fiload.c). The ROM monitor's "ccs" command hands the board to the host PC: it polls the
 * host link at 1F802000h (status byte at +0: bit 0 a halfword waiting, bit 2 ready to send,
 * bit 4 the host gave up; data halfword at +4) for command packets, and answers them: status,
 * identification, memory and register access, Motorola S-record downloads. Text lines the
 * host sends are run as monitor commands. Code, data and .bss its own (16-byte aligned).
 */
#include "common.h"

struct ccsport {                /* the host link's data port */
    volatile unsigned char stat;
    unsigned char pad[3];
    volatile unsigned short data;
};

extern int printf();
extern int strlen(char *s);
extern int setjmp();
extern int get_sr(void);
extern void set_sr(int sr);
extern void FlushCache(void);
extern void delay4_rom();
extern int B_read(int fd, char *buf, int n);
extern void mon_exec(char *line);              /* the monitor: run a command line (monloop.c) */
extern unsigned long srec_hex(char *s, int n);          /* n hex digits to a number (srec.c) */
extern unsigned long srec_swap(unsigned long x);        /* swap the bytes of a word (srec.c) */
extern long mon_jmpbuf[];                       /* the monitor's command jmp_buf */
extern unsigned long mon_regs[];              /* the monitor's register image */
extern char cd_sector_buf[];                    /* reused as the line buffer */

#define line cd_sector_buf
#define DEBUG 0

int ccs_status_mode = 0;
int ccs_status_code = 0;
int ccs_status_addr = 0;

static volatile int ccs_srec_head;      /* S0 / S7 record addresses of a line download */
static volatile int ccs_srec_entry;
static volatile int ccs_unused;
static volatile int ccs_running;        /* poll for packets while set */
static volatile int ccs_done;           /* the last command line has been run */
static volatile int ccs_alive;          /* the host is still there */
static volatile int ccs_verbose;        /* echo commands on the console */
static volatile unsigned char *ccs_stat_port;
static volatile unsigned char *ccs_ctl_port;
static volatile unsigned long *ccs_istat;
static volatile unsigned char *ccs_hs_port;     /* handshake */
static struct ccsport *ccs_port;

int ccs_status();
int ccs_ident();
int ccs_memory();
int ccs_register();
int ccs_peek();
int ccs_srec_load();
int ccs_getline();
int ccs_srec_line();
int srec_sum_ok();
int send();
int rec();
void ccs_error();
void ccs_reset_link();
void ccs_target();
void ccs_loop();
void ccs_poll();

void ccs_init_ports(void)
{
    ccs_stat_port = (volatile unsigned char *)0x1F802040;
    ccs_ctl_port = (volatile unsigned char *)0x1F802042;
    ccs_istat = (volatile unsigned long *)0x1F801070;
    ccs_hs_port = (volatile unsigned char *)0x1F802030;
    ccs_port = (struct ccsport *)0x1F802000;
}

/* run the command line the host sent, if not done yet */
void ccs_run_line(void)
{
    int unused;
    int sr;

    if (ccs_done == 0) {
        if (ccs_verbose) {
            printf("RC>");
            printf("%s\n", line);
        }
        sr = get_sr();
        mon_exec(line);
        if (ccs_verbose)
            printf("RC>Done.\n");
        ccs_done = 1;
        set_sr(sr);
    }
}

/* monitor command "ccs" */
void cmd_ccs(long *args)
{
    long a;

    a = 0;
    if (args[0] >= 2)
        a = args[5];
    ccs_target(a);
}

void ccs_restart(void)
{
    ccs_verbose = 0;
    ccs_reset_link();
    ccs_loop();
}

void ccs_target(int arg)
{
    printf("CCS Taregt mode\n");
    ccs_verbose = 1;
    ccs_loop();
    printf("Exit from CCS Target mode\n");
}

void ccs_loop(void)
{
    char c;

    ccs_init_ports();
    ccs_done = ccs_running = ccs_alive = 1;
    while (ccs_running)
        ccs_poll();
    FlushCache();
    if (ccs_alive != 1)
        B_read(0, &c, 1);
}

/* read and execute one command packet */
/* NON_MATCHING: the ROM re-reads the command byte from the stack at each node of the switch, and its frame is 16 bytes bigger (packet at sp+0x44). 2026-11-30: declaring the packet first plus a dead int[4] gives the ROM's frame and packet slot
   (17 edits/35 registers), but a switch on a byte of the packet is loaded once whatever its form
   (union, unsigned char/short arrays, volatile casts; probes: a volatile local, a struct field,
   an address-taken local all load once), so the per-node re-reads are not a plain switch.
   2026-12-14: the first switch and everything before the second already match; the tree is
   ccom's own for these eleven cases. ccom always copies a switch operand to a 4-byte temporary
   (every operand kind probed) and uopt keeps that in $v0; rewriting ccom's u-code by hand so the
   tree nodes load pkt.b[0] directly gives the ROM's per-node `lbu`s, so the ROM's uopt saw (or
   made) that form. Not the cause: -O1, -O0, -Olimit, the -std modes, -varargs, -float, the operand's
   expression (& 0xFF, % 256, casts, the word's low byte), a separate or unmarked temporary. */
void ccs_poll(void)
{
    struct ccsport *port;
    unsigned char stat;
    int len, n;
    unsigned short *p;
    union {
        unsigned short w[6];
        unsigned char b[12];
    } pkt;

    port = ccs_port;
    if (!((stat = port->stat) & 1)) {
        if (stat & 0x10)
            ccs_running = ccs_alive = 0;
        ccs_run_line();
        return;
    }
    pkt.w[0] = port->data;
    switch (pkt.b[0] >> 5) {
    case 0:
        len = 6;
        break;
    case 1:
        len = 10;
        break;
    case 5:
        len = 12;
        break;
    default:
        ccs_running = 0;
        return;
    }
    p = &pkt.w[1];
    for (n = (len - 2) / 2; n > 0; n--) {
        while (!((stat = port->stat) & 1)) {
            if (stat & 0x10) {
                ccs_running = ccs_alive = 0;
                ccs_run_line();
                return;
            }
        }
        *p++ = port->data;
    }
    switch (pkt.b[0]) {
    case 0x00:
        break;
    case 0x19:
        ccs_running = 0;
        break;
    case 0x12:
        ccs_ident((unsigned char *)&pkt);
        break;
    case 0x03:
        ccs_status((unsigned char *)&pkt);
        break;
    case 0x0A:
        ccs_srec_line((unsigned char *)&pkt);
        break;
    case 0x2B:
        ccs_srec_load((unsigned char *)&pkt);
        break;
    case 0x08:
        ccs_peek((unsigned char *)&pkt);
        break;
    case 0x21:
        ccs_register((unsigned char *)&pkt);
        break;
    case 0x22:
        ccs_memory((unsigned char *)&pkt);
        break;
    case 0x28:
    case 0x2A:
        break;
    default:
        ccs_error("illigal command");
        break;
    }
    ccs_run_line();
}

static struct {
    long a, b;
    char name[8];
} ccs_id = { 3, 11, { 'S', 'O', 'N', 'Y', '-', 'C', 'E', 'P' } };

int ccs_ident(unsigned char *pkt)
{
    int n, len;

    n = 16;
    if ((len = (int)pkt[4] % 256) < 16)
        n = len;
    return send(&ccs_id, n) == n ? 0 : -1;
}

int ccs_status(unsigned char *pkt)
{
    unsigned char r[4];

    r[0] = ((ccs_status_mode & 7) << 4) + (ccs_status_code & 0xF) + 0x80;
    r[1] = (ccs_status_addr >> 16) & 0x1F;
    r[2] = (ccs_status_addr >> 8) & 0xFF;
    r[3] = ccs_status_addr & 0xFF;
    return send(r, 4) == 4 ? 0 : -1;
}

int ccs_memory(unsigned char *pkt)
{
    char *addr;
    int len;

    addr = (char *)(((pkt[2] & 0xFF) << 24) + (pkt[3] & 0xFF) * 0x10000 + ((pkt[4] & 0xFF) << 8) + (pkt[5] & 0xFF));
    len = (pkt[6] & 0xFF) * 0x10000 + ((pkt[7] & 0xFF) << 8) + (pkt[8] & 0xFF);
    if (pkt[9] & 0x80)
        return send(addr, len) == len ? 0 : -1;
    return rec(addr, len) == len ? 0 : -1;
}

int ccs_register(unsigned char *pkt)
{
    int r;
    unsigned long *p;

    r = (((int)pkt[6] % 256) << 8) + (int)pkt[7] % 256;
    if (pkt[9] & 0x80) {
        p = &mon_regs[r];
        pkt[2] = (*p >> 24) & 0xFF;
        pkt[3] = (*p >> 16) & 0xFF;
        pkt[4] = (*p >> 8) & 0xFF;
        pkt[5] = *p & 0xFF;
        return send(&pkt[2], 4) == 4 ? 0 : -1;
    }
    p = &mon_regs[r];
    *p = ((pkt[2] & 0xFF) << 24) + ((pkt[3] & 0xFF) << 16) + ((pkt[4] & 0xFF) << 8) + (pkt[5] & 0xFF);
    if (ccs_verbose)
        printf("reg[%d]=%08x\n", r, *p);
    return 0;
}

int ccs_peek(unsigned char *pkt)
{
    char *addr;
    int n;

    n = (int)pkt[4] % 256;
    addr = (char *)(((pkt[1] & 0x1F) << 12) + (pkt[2] << 8) + pkt[3] + 0xA0000000);
    return send(addr, n) == n ? 0 : -1;
}

static unsigned char hexval[128] = {
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 0, 0, 0, 0, 0, 0,
    0, 10, 11, 12, 13, 14, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 10, 11, 12, 13, 14, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
};

/* download S-records: the packet gives the total length of the lines that follow */
int ccs_srec_load(unsigned char *pkt)
{
    int unused[3];
    int n, i, cnt;
    unsigned char *p, *q;

    n = (((int)pkt[7] % 256) << 8) + (int)pkt[8] % 256;
    while (n > 0) {
        if (ccs_getline(line) == -1)
            break;
        n -= strlen(line);
        if (line[0] != 'S') {
            printf("Header error\n");
            continue;
        }
        switch (line[1]) {
        case '0':
            mon_regs[28] = srec_hex(&line[4], 8);
            break;
        case '7':
            mon_regs[32] = srec_hex(&line[4], 8);
            break;
        case '3':
            cnt = ((srec_hex(&line[2], 2) - 9) >> 2) + 1, i = 0;
            q = (unsigned char *)&line[12];
            p = (unsigned char *)srec_hex(&line[4], 8);
            for (; i < cnt; i++) {
                p[3] = (hexval[q[0]] << 4) + hexval[q[1]];
                p[2] = (hexval[q[2]] << 4) + hexval[q[3]];
                p[1] = (hexval[q[4]] << 4) + hexval[q[5]];
                p[0] = (hexval[q[6]] << 4) + hexval[q[7]];
                p += 4;
                q += 8;
            }
            if ((unsigned long)p % 10240 == 0)
                printf(".");
            break;
        default:
            printf("LineType error\n");
            break;
        }
        if (DEBUG)
            printf("%s\n", line);
    }
    return n == 0 ? 0 : -1;
}

/* read a line from the host, up to and including the '\n' */
int ccs_getline(char *buf)
{
    unsigned char stat;
    int c;
    int n;

    n = 0;
    do {
        *buf = 0;
        while (!((stat = ccs_port->stat) & 1))
            if (stat & 0x10)
                ccs_running = ccs_alive = 0;
        c = ccs_port->data & 0xFF;
        *buf++ = c;
        n++;
    } while ((unsigned char)c != '\n' && (unsigned char)c != 0);
    return n;
}

/* one S-record line in a packet */
int ccs_srec_line(unsigned char *pkt)
{
    int unused;
    int n, r, c;
    char *cp, *bp;
    char *why;

    n = (int)pkt[4] % 256;
    r = rec(line, n);
    line[n - 1] = 0;
    if (line[0] == 0)
        return 0;
    if (line[0] != 'S') {
        why = "head";
        goto bad;
    }
    cp = &line[2];
    if (!srec_sum_ok(cp)) {
        why = "sum";
        goto bad;
    }
    switch (line[1]) {
    case '0':
        if (strlen(line) != 14) {
            why = "0";
            goto bad;
        }
        ccs_srec_head = srec_hex(&line[4], 8);
        break;
    case '7':
        if (strlen(line) != 14) {
            why = "7";
            goto bad;
        }
        ccs_srec_entry = srec_hex(&line[4], 8);
        break;
    case '3':
        c = srec_hex(cp, 2);
        if (strlen(line) != c * 2 + 4) {
            why = "3";
            goto bad;
        }
        cp = (char *)srec_hex(&line[4], 8);
        n = (c - 9) / 4 + 1;
        c = 0;
        if (n > 0) {
            bp = &line[12];
            do {
            *(unsigned long *)cp = srec_swap(srec_hex(bp, 8));
            cp += 4;
            bp += 8;
            } while (++c != n);
        }
        if ((unsigned long)cp % 10240 == 0)
            printf("$");
        break;
    default:
        why = "default";
        goto bad;
    }
    return r == n ? 0 : -1;
bad:
    ccs_error("%s\n", why);
}

void ccs_nop(void)
{
}

/* an S-record's bytes from the count on, checksum included, add up to 0xFF */
int srec_sum_ok(char *p)
{
    int sum;

    sum = 0;
    while (*p != '\n' && *p != 0) {
        sum += srec_hex(p, 2) & 0xFF;
        p += 2;
    }
    return (sum & 0xFF) == 0xFF;
}

#define WAIT(bit) \
    while (!((stat = ccs_port->stat) & (bit))) \
        if (stat & 0x10) \
            ccs_running = ccs_alive = 0

/* send a 4 KB block */
int send_block(unsigned short *p)
{
    unsigned char stat;
    int i;

    WAIT(4);
    for (i = 0; i < 0x800; i++)
        ccs_port->data = *p++;
    WAIT(4);
    return 0x800;
}

/* receive a 4 KB block */
int rec_block(unsigned short *p)
{
    unsigned char stat;
    int i;

    WAIT(2);
    for (i = 0; i < 0x800; i++)
        *p++ = ccs_port->data;
    return 0x800;
}

int send_words(unsigned short *p, int n)
{
    unsigned char stat;
    int i;

    WAIT(4);
    for (i = 0; i < n; i++)
        ccs_port->data = *p++;
    return n;
}

void send_pad(int n)
{
    while (n--) {
        ccs_port->data = 0;
    }
}

int rec_words(unsigned short *p, int n)
{
    unsigned char stat;
    int i;

    WAIT(2);
    for (i = 0; i < n; i++)
        *p++ = ccs_port->data;
    return n;
}

void rec_skip(int n)
{
    while (n--)
        ccs_port->data;
}

/* send len bytes in 4 KB blocks, the last one padded */
int send(char *addr, int len)
{
    int unused[2];
    unsigned short *p;
    int n;

    if ((long)addr & 1) {
        printf("fiload.c: send() address alinment error !\n");
        return 0;
    }
    p = (unsigned short *)addr;
    for (n = (len + 1) / 2; n > 0; ) {
        if (n >= 0x800) {
            send_block(p);
            n -= 0x800;
            p += 0x800;
        } else {
            send_words(p, n);
            send_pad(0x800 - n);
            n = 0;
        }
    }
    return len;
}

/* receive len bytes in 4 KB blocks, the rest of the last one skipped */
int rec(char *addr, int len)
{
    int unused[2];
    unsigned short *p;
    int n;

    if ((long)addr & 1) {
        printf("fiload.c: rec() address alinment error !\n");
        return 0;
    }
    p = (unsigned short *)addr;
    for (n = (len + 1) / 2; n > 0; ) {
        if (n >= 0x800) {
            rec_block(p);
            n -= 0x800;
            p += 0x800;
        } else {
            rec_words(p, n);
            rec_skip(0x800 - n);
            n = 0;
        }
    }
    return len;
}

void ccs_error(char *msg)
{
    setjmp(mon_jmpbuf);
}

void ccs_reset_link(void)
{
    ccs_hs_port[0] = 0x10;
    delay4_rom();
    ccs_port->data = 0x504F;
    ccs_hs_port[2] |= 0x10;
}
