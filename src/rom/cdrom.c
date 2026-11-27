/*
 * WIP: replaces asm/rom/text_4610.s (kernel table setup + low-level CD-ROM driver) and owns
 * its .data (strings, register pointers, an unreferenced table) and BSS 0xA0009150..0xA00091F0
 * (driver state, file statics). Also needs the empty function at 0xBFC06540 split out.
 */
#include "common.h"

/*
 * Kernel table allocation (EvCB / TCB) and the low-level CD-ROM driver: command state
 * machine run from the CD and DMA3 interrupt handlers, delivering HwCdRom events.
 */

#define HwCdRom 0xF0000003
#define EvSpDACK  0x0010
#define EvSpCOMP  0x0020
#define EvSpDR    0x0040
#define EvSpDE    0x0080
#define EvSpERROR 0x8000
#define EvSpTIMOUT 0x0100
#define EvSpUNKNOWN 0x0200

struct INTRQ {
    struct INTRQ *next;
    int (*func2)();
    int (*func1)();
    int pad;
};

struct TCBS {
    long status;
    long pad[47];
};

extern int printf();
extern void bzero(void *p, int n);
extern void *B_alloc_kernel_memory(int size);
extern void B_DeliverEvent(unsigned long class, long spec);
extern void B_UnDeliverEvent(unsigned long class, long spec);
extern void B_ReturnFromException(void);
extern void C_SysEnqIntRP(int prio, struct INTRQ *q);
extern void C_SysDeqIntRP();
extern void EnterCriticalSection(void);
extern void ExitCriticalSection(void);

/* kernel tables */
extern void *D_A0000100;    /* ExCB */
extern long D_A0000104;
extern void *D_A0000108;    /* PCB */
extern long D_A000010C;
extern void *D_A0000110;    /* TCB */
extern long D_A0000114;
extern void *D_A0000120;    /* EvCB */
extern long D_A0000124;

/* driver state: file statics, 0xA0009150..0xA00091F0 */
static long D_A0009150;     /* last I_STAT */
static long D_A0009154;     /* current command state */
static long D_A0009158;     /* pending state */
static long D_A000915C;     /* data ready */
static long D_A0009160;
static unsigned char *D_A0009164;   /* CdAsyncGetStatus result */
static unsigned char *D_A0009168;
static long D_A000916C;     /* unused */
static long D_A0009170;     /* unused */
static unsigned char *D_A0009174;
static long D_A0009178;     /* unused */
static long D_A000917C;     /* sectors left to transfer */
static long D_A0009180;     /* sectors left (DMA) */
static long D_A0009184;     /* unused */
static long D_A0009188;     /* transfer address */
static long D_A000918C;
static long D_A0009190;     /* mode */
static long D_A0009194;     /* unused */
static long D_A0009198;     /* sector size, words */
static long D_A000919C;     /* unused */
static unsigned char *D_A00091A0;
static unsigned char *D_A00091A4;
static long D_A00091A8;     /* unused */
static unsigned char *D_A00091AC;
static unsigned char *D_A00091B0;
static unsigned char D_A00091B4, D_A00091B5;    /* INT5 error codes */
static unsigned char D_A00091B6, D_A00091B7, D_A00091B8;   /* first/last/current track */
static long D_A00091BC;     /* unused */
static long D_A00091C0;     /* unused */
static long D_A00091C4, D_A00091C8, D_A00091CC;
static struct INTRQ D_A00091D0[2];   /* CD, DMA */
extern unsigned char D_A000B930[8];
extern long D_A000B938[2];  /* auto-abort: CD, DMA */

char D_BFC0DF20[] = "\nConfiguration : EvCB\t0x%02x\t\t";
char D_BFC0DF40[] = "TCB\t0x%02x\n";

static volatile long *DMA3_MADR = (long *)0x1F801018;
static volatile long *DMA3_BCR = (long *)0x1F801020;
static volatile unsigned char *CD_INDEX = (unsigned char *)0x1F801800;
static volatile unsigned char *CD_REG1 = (unsigned char *)0x1F801801;
static volatile unsigned char *CD_REG2 = (unsigned char *)0x1F801802;
static volatile unsigned char *CD_REG3 = (unsigned char *)0x1F801803;
static volatile long *DMA_DPCR = (long *)0x1F8010F0;
static volatile long *DMA_DICR = (long *)0x1F8010F4;
static volatile long *DMA3 = (long *)0x1F8010B0;
static volatile long *I_REG = (long *)0x1F801070;    /* I_STAT, I_MASK */
static long D_BFC0DF78[12] = {      /* unreferenced */
    0x51BD00, 0x49D400, 0x51BD00, 0x4F1A00, 0x51BD00, 0x4F1A00,
    0x51BD00, 0x51BD00, 0x4F1A00, 0x51BD00, 0x4F1A00, 0x51BD00,
};

int CdromIoIrqFunc1(void);
int CdromDmaIrqFunc1(void);
void CdromIoIrqFunc2(void);
void CdromDmaIrqFunc2(void);
void func_BFC050FC(void);
void func_BFC05120(void);
void func_BFC05194(void);
void func_BFC05558(void);
void func_BFC057B0(void);
void func_BFC0593C(void);
void func_BFC05A44(void);
void func_BFC05C18(int seek);
void func_BFC05C50(void);
void func_BFC05D04(void);
void func_BFC05DB0(unsigned char c);
void func_BFC05DF4(void);
void func_BFC05E58(void);
void func_BFC05F08(void);
void func_BFC06010(void);
void func_BFC06038(unsigned char c);
void func_BFC060DC(unsigned char c);
void func_BFC0615C(void);
void func_BFC061A0(void);
void func_BFC061D4(void);
void func_BFC06218(void);
void func_BFC06288(void);
void func_BFC062CC(void);
void func_BFC063CC(void);
void func_BFC064D8(void);
void func_BFC06548(void);
void func_BFC065C0(long addr, long words);
void func_BFC0661C(void);

/* ExCB table: n entries of 8 bytes */
int func_BFC04610(int n)
{
    void *p;

    n *= 8;
    if ((p = B_alloc_kernel_memory(n)) == NULL)
        return 0;
    bzero(p, n);
    D_A0000100 = p;
    D_A0000104 = n;
    return n;
}

/* EvCB table */
int func_BFC04678(int n)
{
    int cnt;
    long *p, *q, *e;

    printf(D_BFC0DF20, n);
    cnt = n;
    n *= 28;
    if ((p = B_alloc_kernel_memory(n)) == NULL)
        return 0;
    D_A0000124 = n;
    D_A0000120 = p;
    e = (long *)((char *)p + cnt * 28);
    for (q = p; q < e; q = (long *)((char *)q + 28))
        q[1] = 0;
    return n;
}

/* PCB and TCB tables */
int func_BFC0472C(int npcb, int ntcb)
{
    int cpcb, ctcb;
    long *pcb, *q;
    struct TCBS *tcb, *t, *te;

    printf(D_BFC0DF40, ntcb);
    cpcb = npcb;
    D_A000010C = npcb *= 4;
    ctcb = ntcb;
    D_A0000114 = ntcb *= sizeof(struct TCBS);
    if ((pcb = B_alloc_kernel_memory(npcb)) == NULL)
        return 0;
    if ((tcb = B_alloc_kernel_memory(ntcb)) == NULL)
        return 0;
    for (q = pcb; q < pcb + cpcb; q++)
        *q = 0;
    te = tcb + ctcb;
    for (t = tcb; t < te; t++)
        t->status = 0x1000;
    tcb->status = 0x4000;
    *pcb = (long)tcb;
    D_A0000108 = pcb;
    D_A0000110 = tcb;
    return npcb + ntcb;
}

void EnqueueCdIntr(void)
{
    struct INTRQ *q;

    q = D_A00091D0;
    q->next = NULL;
    q->func2 = (int (*)())CdromIoIrqFunc2;
    q->func1 = CdromIoIrqFunc1;
    C_SysEnqIntRP(0, q);
    q++;
    q->next = NULL;
    q->func2 = (int (*)())CdromDmaIrqFunc2;
    q->func1 = CdromDmaIrqFunc1;
    C_SysEnqIntRP(0, q);
}

void DequeueCdIntr(void)
{
    struct INTRQ *q;

    q = D_A00091D0;
    C_SysDeqIntRP(0, q);
    q++;
    C_SysDeqIntRP(0, q);
}

int CdInitSubFunc(void)
{
    long v;
    int i;

    D_A00091C4 = 0;
    D_A00091C8 = 0;
    D_A00091CC = 0;
    EnterCriticalSection();
    I_REG[1] &= ~4;
    I_REG[1] &= ~8;
    I_REG[0] = ~4;
    I_REG[0] = ~8;
    D_A000B938[1] = 1;
    D_A000B938[0] = 1;
    *DMA_DPCR = 0x9099;
    v = *DMA_DICR & 0xFFFFFF;
    v |= 0x88000000;
    *DMA_DICR = v;
    D_A0009158 = 0xFFFF;
    D_A0009154 = 0xCCC;
    D_A0009160 = 0;
    D_A000915C = 0;
    func_BFC05120();
    func_BFC050FC();
    I_REG[0] = ~4;
    I_REG[1] |= 4;
    I_REG[1] |= 8;
    ExitCriticalSection();
    *CD_INDEX = 0;
    i = 30000;
    *CD_REG1 = 0x0A;            /* Init */
    for (;;) {
        if (D_A00091C4 == 1)
            return 1;
        if (i == 0 || D_A00091C4 == 2)
            return 0;
        i--;
    }
}

void CdromGetInt5errCode(unsigned char *a, unsigned char *b)
{
    *a = D_A00091B4;
    *b = D_A00091B5;
}

int CdAsyncSeekL(unsigned char *msf)
{
    unsigned char st;

    switch (D_A0009154) {
    case 0xE6:
    case 0xEB:
        if (D_A000915C == 0)
            return 0;
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    if (((st = *CD_INDEX) & 0x10) != 0x10)
        return 0;
    func_BFC064D8();
    if (D_A0009154 == 0xE6 || D_A0009154 == 0xEB)
        D_A0009158 = D_A0009154;
    *CD_INDEX = 0;
    *CD_REG2 = msf[0];
    *CD_REG2 = msf[1];
    *CD_REG2 = msf[2];
    *CD_REG1 = 2;       /* Setloc */
    D_A0009154 = 0xF2;
    return 1;
}

int CdAsyncGetStatus(unsigned char *status)
{
    if (D_A0009154 != 0xFFFF)
        return 0;
    func_BFC06548();
    D_A0009164 = status;
    *CD_INDEX = 0;
    D_A0009154 = 1;
    *CD_REG1 = 1;               /* Getstat */
    return 1;
}

int CdAsyncReadSector(int count, long addr, int mode)
{
    unsigned char st;

    if (D_A0009154 != 0xFFFF || count <= 0)
        return 0;
    func_BFC06548();
    D_A0009180 = count;
    D_A000917C = count;
    D_A0009188 = addr;
    D_A0009190 = mode;
    D_A000915C = 0;
    if (mode & 0x10)
        D_A0009198 = 0x246;
    else if (mode & 0x20)
        D_A0009198 = 0x249;
    else
        D_A0009198 = 0x200;
    if (((st = *CD_INDEX) & 0x10) != 0x10)
        return 0;
    *CD_INDEX = 0;
    *CD_REG2 = mode & 0xFF;
    D_A0009154 = 0xFE;
    *CD_REG1 = 0x0E;            /* Setmode */
    return 1;
}

int CdAsyncSetMode(int mode)
{
    unsigned char st;

    if (D_A0009154 != 0xFFFF)
        return 0;
    func_BFC06548();
    D_A0009190 = mode;
    if (((st = *CD_INDEX) & 0x10) != 0x10)
        return 0;
    *CD_INDEX = 0;
    *CD_REG2 = mode & 0xFF;
    D_A0009154 = 0x0E;
    *CD_REG1 = 0x0E;
    return 1;
}

int CdromIoIrqFunc1(void)
{
    int unused[7];
    volatile int i;
    int st;
    unsigned char irq, bits;

    if (!(I_REG[1] & 4))
        return 0;
    if (!((D_A0009150 = I_REG[0]) & 4))
        return 0;
    *CD_INDEX = 1;
    st = *CD_REG3;
    if ((irq = st & 7) != 0) {
        *CD_INDEX = 1;
        *CD_REG3 = 7;
        for (i = 0; i < 4; i++)
            *(volatile int *)0 = i;
    }
    if ((bits = st & 0x18) != 0) {
        *CD_INDEX = 1;
        *CD_REG3 = bits;
        for (i = 0; i < 4; i++)
            *(volatile int *)0 = i;
    }
    switch (irq) {
    case 1:
        func_BFC0593C();
        return 1;
    case 2:
        func_BFC05558();
        return 1;
    case 3:
        func_BFC05194();
        return 1;
    case 4:
        func_BFC05A44();
        return 1;
    case 5:
        func_BFC057B0();
        return 1;
    }
    if (bits == 0)
        return 1;
    /* unhandled interrupt bits: reported only in a debug build */
    return 1;
}


int CdromDmaIrqFunc1(void)
{
    long v;

    if (!(I_REG[1] & 8))
        return 0;
    if (!((D_A0009150 = I_REG[0]) & 8))
        return 0;
    v = (*DMA_DICR & 0xFFFFFF) | 0x88000000;
    *DMA_DICR = v;
    if (--D_A0009180 == 0)
        B_DeliverEvent(HwCdRom, EvSpDACK);
    D_A0009160 = 0;
    return 1;
}

void CdromIoIrqFunc2(void)
{
    if (D_A000B938[0]) {
        I_REG[0] = ~4;
        B_ReturnFromException();
    }
}

void CdromDmaIrqFunc2(void)
{
    if (D_A000B938[1]) {
        I_REG[0] = ~8;
        B_ReturnFromException();
    }
}

long SetCdromIrqAutoAbort(int which, long flag)
{
    long old;

    old = D_A000B938[which];
    D_A000B938[which] = flag;
    return old;
}

void func_BFC050FC(void)
{
    *CD_INDEX = 1;
    *CD_REG2 = 0x1F;
}

void func_BFC05120(void)
{
    int unused;
    volatile int i;

    *CD_INDEX = 1;
    *CD_REG3 = 0x1F;
    for (i = 0; i < 4; i++)
        *(volatile int *)0 = i;
}

/* INT3: command acknowledged */
void func_BFC05194(void)
{
    unsigned char c;

    if (D_A0009154 == 0x10) {
        func_BFC05C50();
        return;
    }
    if (D_A0009154 == 0x11) {
        func_BFC05D04();
        return;
    }
    c = *CD_REG1;
    switch (D_A0009154) {
    case 0xF2:
        func_BFC05C18(0);
        break;
    case 0xE2:
        func_BFC05C18(1);
        break;
    case 0xF6:
    case 0xE6:
    case 0xFB:
    case 0xEB:
        D_A000915C = 1;
        break;
    case 0x05:
    case 0x03:
    case 0x04:
        D_A000915C = 1;
        B_DeliverEvent(HwCdRom, EvSpCOMP);
        break;
    case 0x01:
        func_BFC05DB0(c);
        break;
    case 0x0F:
        func_BFC05DF4();
        break;
    case 0xFE:
    case 0xEE:
        func_BFC05E58();
        break;
    case 0x50:
        func_BFC061D4();
        break;
    case 0x0B:
    case 0x0C:
        func_BFC0615C();
        break;
    case 0xF14:
        func_BFC06288();
        break;
    case 0x14:
        func_BFC063CC();
        break;
    case 0x0E:
    case 0x17:
        func_BFC061A0();
        break;
    case 0x13:
        func_BFC062CC();
        break;
    case 0x19:
        func_BFC060DC(c);
        break;
    case 0x08:
    case 0x12:
    case 0x16:
    case 0xDDD:
    case 0xFFF:
    case 0x07:
    case 0x09:
    case 0x15:
    case 0x1A:
    case 0xCCC:
        break;
    case 0xFFFF:
        B_DeliverEvent(HwCdRom, EvSpUNKNOWN);
        break;
    }
}

/* INT2: command complete */
void func_BFC05558(void)
{
    int i;

    *CD_REG1;
    if (D_A0009154 == 0x12) {
        func_BFC06218();
        return;
    }
    switch (D_A0009154) {
    case 0x16:
    case 0x09:
    case 0x15:
    case 0x08:
        if (D_A0009158 == 0xE6 || D_A0009158 == 0xEB || D_A0009158 == 3 || D_A0009158 == 4 || D_A0009158 == 5)
            D_A0009158 = 0xFFFF;
        D_A0009154 = 0xFFFF;
        B_DeliverEvent(HwCdRom, EvSpCOMP);
        break;
    case 0xFFF:
        D_A0009154 = 0xFFFF;
        B_DeliverEvent(HwCdRom, EvSpCOMP);
        break;
    case 0xDDD:
        D_A00091C8 = 0;
        D_A0009154 = 0xFFFF;
        B_DeliverEvent(HwCdRom, EvSpERROR);
        break;
    case 0xCCC:
        D_A00091C4 = 1;
        D_A0009154 = 0xFFFF;
        break;
    case 0x1A:
        for (i = 0; i < 4; i++)
            D_A00091AC[i] = *CD_REG1;
        D_A0009154 = 0xFFFF;
        B_DeliverEvent(HwCdRom, EvSpCOMP);
        break;
    case 0xFFFF:
        B_DeliverEvent(HwCdRom, EvSpUNKNOWN);
        break;
    default:
        D_A0009154 = 0xFFFF;
        B_DeliverEvent(HwCdRom, EvSpCOMP);
        break;
    }
}

/* INT5: error */
void func_BFC057B0(void)
{
    int unused[2];
    volatile int i;

    D_A00091B4 = *CD_REG1;
    D_A00091B5 = *CD_REG1;
    if (D_A0009154 == 0x1A) {
        D_A00091B0[0] = D_A00091B4;
        D_A00091B0[1] = D_A00091B5;
        for (i = 2; i < 4; i++)
            D_A00091B0[i] = *CD_REG1;
        D_A0009158 = 0xFFFF;
        D_A0009154 = 0xFFFF;
        B_DeliverEvent(HwCdRom, EvSpERROR);
        return;
    }
    if (D_A0009154 == 0xCCC) {
        D_A00091C4 = 2;
        return;
    }
    if (D_A00091C8) {
        D_A00091C8 = 0;
        D_A0009158 = 0xFFFF;
        D_A0009154 = 0xFFFF;
        B_DeliverEvent(HwCdRom, EvSpERROR);
        return;
    }
    D_A00091C8 = 1;
    D_A0009158 = 0xFFFF;
    *CD_INDEX = 0;
    D_A0009154 = 0xDDD;
    *CD_REG1 = 0x0A;            /* Init */
}

/* INT1: data ready */
void func_BFC0593C(void)
{
    unsigned char c;

    c = *CD_REG1;
    if (D_A0009154 == 0xF6 || D_A0009154 == 0xFB || D_A0009158 == 0xF6 || D_A0009158 == 0xFB) {
        func_BFC05F08();
        return;
    }
    if (D_A0009154 == 0xE6 || D_A0009154 == 0xEB || D_A0009158 == 0xE6 || D_A0009158 == 0xEB) {
        func_BFC06010();
        return;
    }
    if (D_A0009154 == 3 || D_A0009154 == 4 || D_A0009154 == 5) {
        func_BFC06038(c);
        return;
    }
    if (D_A0009154 == 0xFFFF) {
        B_DeliverEvent(HwCdRom, EvSpUNKNOWN);
        return;
    }
    B_DeliverEvent(HwCdRom, EvSpUNKNOWN);
}

/* INT4: data end */
void func_BFC05A44(void)
{
    if (D_A0009154 == 0xF6 || D_A0009154 == 0xFB || D_A0009158 == 0xF6 || D_A0009158 == 0xFB) {
        if (D_A0009180 > 0)
            B_DeliverEvent(HwCdRom, EvSpDE);
        if (D_A0009154 == 0xF6 || D_A0009154 == 0xFB)
            D_A0009154 = 0xFFFF;
        else
            D_A0009158 = 0xFFFF;
    }
    if (D_A0009154 == 0xE6 || D_A0009154 == 0xEB || D_A0009158 == 0xE6 || D_A0009158 == 0xEB) {
        B_DeliverEvent(HwCdRom, EvSpDE);
        if (D_A0009154 == 0xE6 || D_A0009154 == 0xEB)
            D_A0009154 = 0xFFFF;
        else
            D_A0009158 = 0xFFFF;
    }
    if (D_A0009154 == 3 || D_A0009154 == 4 || D_A0009154 == 5) {
        B_DeliverEvent(HwCdRom, EvSpDE);
        D_A0009154 = 0xFFFF;
        return;
    }
    /* both arms identical: the other arm is compiled-out code in retail */
    if (D_A0009154 == 0xFFFF) {
        B_DeliverEvent(HwCdRom, EvSpUNKNOWN);
        return;
    }
    B_DeliverEvent(HwCdRom, EvSpUNKNOWN);
}

void func_BFC05C18(int seek)
{
    unsigned char cmd;

    if (seek == 0)
        cmd = 0x15;             /* SeekL */
    else
        cmd = 0x16;             /* SeekP */
    *CD_INDEX = 0;
    *CD_REG1 = cmd;
    D_A0009154 = cmd;
}

void func_BFC05C50(void)
{
    int i;

    D_A00091A0[0] = *CD_REG1;
    D_A00091A0[1] = *CD_REG1;
    D_A00091A0[2] = *CD_REG1;
    for (i = 0; i < 5; i++)
        *CD_REG1;
    if (D_A0009158 != 0xFFFF) {
        D_A0009154 = D_A0009158;
        D_A0009158 = 0xFFFF;
    } else {
        D_A0009154 = 0xFFFF;
    }
    B_DeliverEvent(HwCdRom, EvSpCOMP);
}

void func_BFC05D04(void)
{
    int i;

    for (i = 0; i < 5; i++)
        *CD_REG1;
    D_A00091A0[0] = *CD_REG1;
    D_A00091A0[1] = *CD_REG1;
    D_A00091A0[2] = *CD_REG1;
    if (D_A0009158 != 0xFFFF) {
        D_A0009154 = D_A0009158;
        D_A0009158 = 0xFFFF;
    } else {
        D_A0009154 = 0xFFFF;
    }
    B_DeliverEvent(HwCdRom, EvSpCOMP);
}

void func_BFC05DB0(unsigned char c)
{
    *D_A0009164 = c;
    D_A0009154 = 0xFFFF;
    B_DeliverEvent(HwCdRom, EvSpCOMP);
}

void func_BFC05DF4(void)
{
    int i;

    *D_A0009168 = *CD_REG1;
    for (i = 0; i < 3; i++)
        *CD_REG1;
    D_A0009154 = 0xFFFF;
    B_DeliverEvent(HwCdRom, EvSpCOMP);
}

void func_BFC05E58(void)
{
    *CD_INDEX = 0;
    if (!(D_A0009190 & 0x100)) {
        if (D_A0009154 == 0xFE)
            D_A0009154 = 0xF6;
        else
            D_A0009154 = 0xE6;
        *CD_REG1 = 6;           /* ReadN */
        return;
    }
    if (D_A0009154 == 0xFE)
        D_A0009154 = 0xFB;
    else
        D_A0009154 = 0xEB;
    *CD_REG1 = 0x1B;            /* ReadS */
}

void func_BFC05F08(void)
{
    if (D_A000917C > 0) {
        D_A000918C = D_A0009188;
        *CD_INDEX = 0;
        *CD_INDEX;
        *CD_REG3 = 0;
        *CD_REG3;
        *CD_INDEX = 0;
        *CD_REG3 = 0x80;
        *DMA3_MADR = 0x20943;
        *DMA3_BCR = 0x132C;
        D_A000917C--;
        func_BFC065C0(D_A0009188, D_A0009198);
        D_A0009188 += D_A0009198 * 4;
        if (D_A000917C == 0) {
            *CD_INDEX = 0;
            D_A0009154 = 0xFFF;
            *CD_REG1 = 9;       /* Pause */
        }
    } else if (D_A000917C == 0) {
        D_A000917C--;
    }
}

void func_BFC06010(void)
{
    B_DeliverEvent(HwCdRom, EvSpDR);
}

void func_BFC06038(unsigned char c)
{
    int i;

    D_A000B930[0] = c;
    for (i = 1; i < 8; i++)
        D_A000B930[i] = *CD_REG1;
    B_DeliverEvent(HwCdRom, EvSpDR);
}

void func_BFC060DC(unsigned char c)
{
    unsigned char n;
    int i;

    D_A0009174[0] = c;
    n = D_A0009174[1] - 1;
    i = 0;
    for (;;) {
        if (n == 0)
            break;
        D_A0009174[i + 2] = *CD_REG1;
        n--;
        i++;
    }
    D_A0009154 = 0xFFFF;
    B_DeliverEvent(HwCdRom, EvSpCOMP);
}

void func_BFC0615C(void)
{
    D_A0009154 = D_A0009158;
    D_A0009158 = 0xFFFF;
    B_DeliverEvent(HwCdRom, EvSpCOMP);
}

void func_BFC061A0(void)
{
    D_A0009154 = 0xFFFF;
    B_DeliverEvent(HwCdRom, EvSpCOMP);
}

void func_BFC061D4(void)
{
    D_A0009154 = D_A0009158;
    D_A0009158 = 0xFFFF;
    B_DeliverEvent(HwCdRom, EvSpCOMP);
}

void func_BFC06218(void)
{
    unsigned char st;

    if (((st = *CD_INDEX) & 0x10) != 0x10) {
        func_BFC0661C();
        return;
    }
    D_A0009154 = 0xF14;
    *CD_INDEX = 0;
    *CD_REG2 = 0;
    *CD_REG1 = 0x14;            /* GetTD */
}

void func_BFC06288(void)
{
    D_A00091A4[0] = *CD_REG1;
    D_A00091A4[1] = *CD_REG1;
    *CD_INDEX = 0;
    D_A0009154 = 0x13;
    *CD_REG1 = 0x13;            /* GetTN */
}

#define BCD2BIN(x) ((unsigned char)(((x) >> 4) * 10) + ((x) & 0xF))
#define BIN2BCD(x) ((unsigned char)(((x) / 10) * 16) + (x) % 10)

/* NON_MATCHING: the ROM keeps first/last in $a0/$a1 and multiplies them in place (as1's
 * `mul rd,rs,10` macro through $at). 2.11 only leaves `x *= 10` to as1 when x is a
 * register-resident parameter; our locals get folded into shift sequences (3 words shorter).
 * K&R/ANSI parameter forms reproduce the macro but home the parameters to the stack. */
void func_BFC062CC(void)
{
    unsigned c, st;
    unsigned char first, last;

    /* BCD to binary; the ROM compiler promotes unsigned char to unsigned (srl, divu) */
    c = *CD_REG1;
    first = c >> 4;
    first *= 10;
    first += c & 0xF;
    D_A00091B6 = first;
    c = *CD_REG1;
    last = c >> 4;
    last *= 10;
    last += c & 0xF;
    D_A00091B7 = last;
    if (((st = *CD_INDEX) & 0x10) != 0x10) {
        D_A00091B8 = first;
        func_BFC0661C();
        return;
    }
    *CD_INDEX = 0;
    *CD_REG2 = BIN2BCD(first);
    D_A0009154 = 0x14;
    *CD_REG1 = 0x14;
    D_A00091B8 = first + 1;
}

/* NON_MATCHING: register numbering and the order of two li only */
void func_BFC063CC(void)
{
    unsigned char st;

    /* D_A00091B8 is used directly (no local copy): uopt keeps it in a register and
     * writes it back last */
    D_A00091A4[D_A00091B8 * 3 - 3] = *CD_REG1;
    D_A00091A4[D_A00091B8 * 3 - 2] = *CD_REG1;
    if (D_A00091B7 < D_A00091B8) {
        D_A0009154 = 0xFFFF;
        B_DeliverEvent(HwCdRom, EvSpCOMP);
        return;
    }
    if (((st = *CD_INDEX) & 0x10) != 0x10) {
        func_BFC0661C();
        return;
    }
    *CD_INDEX = 0;
    *CD_REG2 = BIN2BCD(D_A00091B8) & 0xFF;
    D_A0009154 = 0x14;
    *CD_REG1 = 0x14;
    D_A00091B8++;
}

void func_BFC064D8(void)
{
    B_UnDeliverEvent(HwCdRom, EvSpCOMP);
    B_UnDeliverEvent(HwCdRom, EvSpDE);
    B_UnDeliverEvent(HwCdRom, EvSpERROR);
    B_UnDeliverEvent(HwCdRom, EvSpTIMOUT);
    B_UnDeliverEvent(HwCdRom, EvSpUNKNOWN);
}

void func_BFC06540(void)
{
}

void func_BFC06548(void)
{
    B_UnDeliverEvent(HwCdRom, EvSpDR);
    B_UnDeliverEvent(HwCdRom, EvSpDACK);
    B_UnDeliverEvent(HwCdRom, EvSpCOMP);
    B_UnDeliverEvent(HwCdRom, EvSpDE);
    B_UnDeliverEvent(HwCdRom, EvSpERROR);
    B_UnDeliverEvent(HwCdRom, EvSpTIMOUT);
    B_UnDeliverEvent(HwCdRom, EvSpUNKNOWN);
}

void func_BFC065C0(long addr, long words)
{
    long v;

    v = (*DMA_DICR & 0xFFFFFF) | 0x880000;
    *DMA_DICR = v;
    v = *DMA_DPCR | 0x8000;
    *DMA_DPCR = v;
    DMA3[0] = addr;
    DMA3[1] = words | 0x10000;
    DMA3[2] = 0x11000000;
}

void func_BFC0661C(void)
{
    D_A00091C8 = 1;
    D_A00091B4 = 1;
    D_A00091B5 = 0x80;
    D_A0009158 = 0xFFFF;
    D_A0009154 = 0xDDD;
    *CD_INDEX = 0;
    *CD_REG1 = 0x0A;
}
