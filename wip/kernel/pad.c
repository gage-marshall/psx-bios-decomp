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
extern char *func_00002150(void *p, int n);     /* kernel bzero */
extern void func_00006B80(void);                /* enter critical */
extern void func_00006B90(void);                /* exit critical */
extern void PAD_dr(void);
extern void func_00005000(void);

static volatile long *D_00007220 = (long *)0x1F801070;

void func_00004390(void)
{
    while (!(*D_00007220 & 1))
        ;
    *D_00007220 = ~1;
}

static char *D_00007230 = "PS-X Control PAD Driver  Ver 3.0";
static volatile struct sio *D_00007258 = (struct sio *)0x1F801040;
static volatile long *D_0000725C = (long *)0x1F801070;

extern long D_8914;                 /* auto-clear PAD irq */
static struct INTRQ D_000074A8;
static long D_000074B8;             /* pads enabled */
static long D_000074BC;             /* cards enabled */
static long D_000074C0;
static void *D_000074C4;
static unsigned char *D_000074C8[2];
static char *D_000074D0[2];
static long D_000074D8[2];
static long D_000074E0[2];

void func_0000445C(volatile int n);
void func_00004498(int port);
int func_00004A4C(void);
int func_00004B70(char *b0, int n0, char *b1, int n1);
void func_00004C54(void);
void func_00004C64(void);

long ChangeClearPAD(long flag)
{
    long old;

    old = D_8914;
    D_8914 = flag;
    return old;
}

void func_000043E8(void)
{
    volatile struct sio *s;

    s = D_00007258;
    s->ctrl = 0x40;
    s->baud = 0x88;
    s->mode = 0x0D;
    s->ctrl = 0;
    func_0000445C(10);
    s->ctrl = 2;
    func_0000445C(10);
    s->ctrl = 0x2002;
    func_0000445C(10);
    s->ctrl = 0;
    D_000074C0 = 0;
}

/* busy-wait */
void func_0000445C(volatile int n)
{
    while (n--)
        ;
}

int func_000049BC(void)
{
    if (D_000074B8) {
        func_00004498(0);
        func_00004498(1);
        if (D_000074C4 != NULL)
            PAD_dr();
    }
    if (D_8914)
        *D_0000725C = ~1;
    if (D_000074BC)
        func_00005000();
    return 0;
}

int func_00004A4C(void)
{
    if (!(D_0000725C[1] & 1) || !(D_0000725C[0] & 1))
        return 0;
    return 1;
}

void func_00004A94(void)
{
    D_000074A8.func2 = func_000049BC;
    D_000074A8.func1 = func_00004A4C;
    D_000074A8.next = NULL;
    D_000074A8.pad = 0;
}

int InitPAD2(unsigned char *buf0, int n0, unsigned char *buf1, int n1)
{
    A_printf("%s\n", D_00007230);
    D_000074C4 = NULL;
    func_00004C64();
    func_00004B70(NULL, 0, NULL, 0);
    D_000074C8[0] = buf0;
    D_000074C8[1] = buf1;
    D_000074D8[0] = n0;
    D_000074D8[1] = n1;
    func_00002150(buf0, n0);
    func_00002150(buf1, n1);
    func_00004A94();
    func_00004C54();
    return 1;
}

int func_00004B70(char *b0, int n0, char *b1, int n1)
{
    D_000074D0[0] = b0;
    D_000074D0[1] = b1;
    D_000074E0[0] = n0;
    D_000074E0[1] = n1;
    return 1;
}

int StartPAD2(void)
{
    func_000043E8();
    func_00006B80();
    SysDeqIntRP(2, &D_000074A8);
    SysEnqIntRP(2, &D_000074A8);
    D_0000725C[0] = ~1;
    D_0000725C[1] |= 1;
    ChangeClearPAD(1);
    ChangeClearRCnt(3, 0);
    func_00006B90();
    return 1;
}

void StopPAD2(void)
{
    func_00006B80();
    ChangeClearRCnt(3, 1);
    SysDeqIntRP(2, &D_000074A8);
    func_00006B90();
}

void func_00004C54(void)
{
    D_000074B8 = 1;
}

void func_00004C64(void)
{
    D_000074B8 = 0;
}
