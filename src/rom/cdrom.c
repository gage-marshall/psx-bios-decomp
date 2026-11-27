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
extern void *excb_table;    /* ExCB */
extern long excb_size;
extern void *pcb_table;    /* PCB */
extern long pcb_size;
extern void *tcb_table;    /* TCB */
extern long tcb_size;
extern void *evcb_table;    /* EvCB */
extern long evcb_size;

/* driver state: file statics, 0xA0009150..0xA00091F0 */
static long cd_last_istat;     /* last I_STAT */
static long cd_state;     /* current command state */
static long cd_pending_state;     /* pending state */
static long cd_data_ready;     /* data ready */
static long cd_dma_flag;
static unsigned char *cd_status_ptr;   /* CdAsyncGetStatus result */
static unsigned char *cd_resp_first_buf;
static long cd_unused_16c;     /* unused */
static long cd_unused_170;     /* unused */
static unsigned char *cd_resp_bytes_buf;
static long cd_unused_178;     /* unused */
static long cd_sectors_left;     /* sectors left to transfer */
static long cd_dma_sectors_left;     /* sectors left (DMA) */
static long cd_unused_184;     /* unused */
static long cd_xfer_addr;     /* transfer address */
static long cd_dma_last_addr;
static long cd_mode;     /* mode */
static long cd_unused_194;     /* unused */
static long cd_sector_words;     /* sector size, words */
static long cd_unused_19c;     /* unused */
static unsigned char *cd_getloc_buf;
static unsigned char *cd_toc_buf;
static long cd_unused_1a8;     /* unused */
static unsigned char *cd_int2_resp_buf;
static unsigned char *cd_int5_resp_buf;
static unsigned char cd_int5_code1, cd_int5_code2;    /* INT5 error codes */
static unsigned char cd_first_track, cd_last_track, cd_cur_track;   /* first/last/current track */
static long cd_unused_1bc;     /* unused */
static long cd_unused_1c0;     /* unused */
static long cd_init_state, cd_init_busy, cd_unused_91cc;
static struct INTRQ cd_intrq[2];   /* CD, DMA */
extern unsigned char cd_resp_dr8_buf[8];
extern long cd_auto_abort[2];  /* auto-abort: CD, DMA */

char cdrom_config_evcb_fmt[] = "\nConfiguration : EvCB\t0x%02x\t\t";
char cdrom_config_tcb_fmt[] = "TCB\t0x%02x\n";
static int cd_unused_word = 0;          /* unreferenced */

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
static long cd_unused_table[12] = {      /* unreferenced */
    0x51BD00, 0x49D400, 0x51BD00, 0x4F1A00, 0x51BD00, 0x4F1A00,
    0x51BD00, 0x51BD00, 0x4F1A00, 0x51BD00, 0x4F1A00, 0x51BD00,
};

int CdromIoIrqFunc1(void);
int CdromDmaIrqFunc1(void);
void CdromIoIrqFunc2(void);
void CdromDmaIrqFunc2(void);
void cd_irq_enable(void);
void cd_irq_ack_all(void);
void cd_int3(void);
void cd_int2(void);
void cd_int5(void);
void cd_int1(void);
void cd_int4(void);
void cd_send_seek(int seek);
void cd_resp_getlocl(void);
void cd_resp_getlocp(void);
void cd_resp_status(unsigned char c);
void cd_resp_first(void);
void cd_send_read(void);
void cd_dma_sector(void);
void cd_deliver_dr(void);
void cd_resp_dr8(unsigned char c);
void cd_resp_bytes(unsigned char c);
void cd_resp_done_next(void);
void cd_resp_done(void);
void cd_resp_done_next2(void);
void cd_send_gettd(void);
void cd_toc_start(void);
void cd_toc_gettn(void);
void cd_toc_gettd(void);
void cd_undeliver_comp(void);
void cd_undeliver_all(void);
void cd_dma_start(long addr, long words);
void cd_send_init(void);

/* ExCB table: n entries of 8 bytes */
int alloc_excb(int n)
{
    void *p;

    n *= 8;
    if ((p = B_alloc_kernel_memory(n)) == NULL)
        return 0;
    bzero(p, n);
    excb_table = p;
    excb_size = n;
    return n;
}

/* EvCB table */
int alloc_evcb(int n)
{
    int cnt;
    long *p, *q, *e;

    printf(cdrom_config_evcb_fmt, n);
    cnt = n;
    n *= 28;
    if ((p = B_alloc_kernel_memory(n)) == NULL)
        return 0;
    evcb_size = n;
    evcb_table = p;
    e = (long *)((char *)p + cnt * 28);
    for (q = p; q < e; q = (long *)((char *)q + 28))
        q[1] = 0;
    return n;
}

/* PCB and TCB tables */
int alloc_pcb_tcb(int npcb, int ntcb)
{
    int cpcb, ctcb;
    long *pcb, *q;
    struct TCBS *tcb, *t, *te;

    printf(cdrom_config_tcb_fmt, ntcb);
    cpcb = npcb;
    pcb_size = npcb *= 4;
    ctcb = ntcb;
    tcb_size = ntcb *= sizeof(struct TCBS);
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
    pcb_table = pcb;
    tcb_table = tcb;
    return npcb + ntcb;
}

void EnqueueCdIntr(void)
{
    struct INTRQ *q;

    q = cd_intrq;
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

    q = cd_intrq;
    C_SysDeqIntRP(0, q);
    q++;
    C_SysDeqIntRP(0, q);
}

int CdInitSubFunc(void)
{
    long v;
    int i;

    cd_init_state = 0;
    cd_init_busy = 0;
    cd_unused_91cc = 0;
    EnterCriticalSection();
    I_REG[1] &= ~4;
    I_REG[1] &= ~8;
    I_REG[0] = ~4;
    I_REG[0] = ~8;
    cd_auto_abort[1] = 1;
    cd_auto_abort[0] = 1;
    *DMA_DPCR = 0x9099;
    v = *DMA_DICR & 0xFFFFFF;
    v |= 0x88000000;
    *DMA_DICR = v;
    cd_pending_state = 0xFFFF;
    cd_state = 0xCCC;
    cd_dma_flag = 0;
    cd_data_ready = 0;
    cd_irq_ack_all();
    cd_irq_enable();
    I_REG[0] = ~4;
    I_REG[1] |= 4;
    I_REG[1] |= 8;
    ExitCriticalSection();
    *CD_INDEX = 0;
    i = 30000;
    *CD_REG1 = 0x0A;            /* Init */
    for (;;) {
        if (cd_init_state == 1)
            return 1;
        if (i == 0 || cd_init_state == 2)
            return 0;
        i--;
    }
}

void CdromGetInt5errCode(unsigned char *a, unsigned char *b)
{
    *a = cd_int5_code1;
    *b = cd_int5_code2;
}

int CdAsyncSeekL(unsigned char *msf)
{
    unsigned char st;

    switch (cd_state) {
    case 0xE6:
    case 0xEB:
        if (cd_data_ready == 0)
            return 0;
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    if (((st = *CD_INDEX) & 0x10) != 0x10)
        return 0;
    cd_undeliver_comp();
    if (cd_state == 0xE6 || cd_state == 0xEB)
        cd_pending_state = cd_state;
    *CD_INDEX = 0;
    *CD_REG2 = msf[0];
    *CD_REG2 = msf[1];
    *CD_REG2 = msf[2];
    *CD_REG1 = 2;       /* Setloc */
    cd_state = 0xF2;
    return 1;
}

int CdAsyncGetStatus(unsigned char *status)
{
    if (cd_state != 0xFFFF)
        return 0;
    cd_undeliver_all();
    cd_status_ptr = status;
    *CD_INDEX = 0;
    cd_state = 1;
    *CD_REG1 = 1;               /* Getstat */
    return 1;
}

int CdAsyncReadSector(int count, long addr, int mode)
{
    unsigned char st;

    if (cd_state != 0xFFFF || count <= 0)
        return 0;
    cd_undeliver_all();
    cd_dma_sectors_left = count;
    cd_sectors_left = count;
    cd_xfer_addr = addr;
    cd_mode = mode;
    cd_data_ready = 0;
    if (mode & 0x10)
        cd_sector_words = 0x246;
    else if (mode & 0x20)
        cd_sector_words = 0x249;
    else
        cd_sector_words = 0x200;
    if (((st = *CD_INDEX) & 0x10) != 0x10)
        return 0;
    *CD_INDEX = 0;
    *CD_REG2 = mode & 0xFF;
    cd_state = 0xFE;
    *CD_REG1 = 0x0E;            /* Setmode */
    return 1;
}

int CdAsyncSetMode(int mode)
{
    unsigned char st;

    if (cd_state != 0xFFFF)
        return 0;
    cd_undeliver_all();
    cd_mode = mode;
    if (((st = *CD_INDEX) & 0x10) != 0x10)
        return 0;
    *CD_INDEX = 0;
    *CD_REG2 = mode & 0xFF;
    cd_state = 0x0E;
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
    if (!((cd_last_istat = I_REG[0]) & 4))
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
        cd_int1();
        return 1;
    case 2:
        cd_int2();
        return 1;
    case 3:
        cd_int3();
        return 1;
    case 4:
        cd_int4();
        return 1;
    case 5:
        cd_int5();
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
    if (!((cd_last_istat = I_REG[0]) & 8))
        return 0;
    v = (*DMA_DICR & 0xFFFFFF) | 0x88000000;
    *DMA_DICR = v;
    if (--cd_dma_sectors_left == 0)
        B_DeliverEvent(HwCdRom, EvSpDACK);
    cd_dma_flag = 0;
    return 1;
}

void CdromIoIrqFunc2(void)
{
    if (cd_auto_abort[0]) {
        I_REG[0] = ~4;
        B_ReturnFromException();
    }
}

void CdromDmaIrqFunc2(void)
{
    if (cd_auto_abort[1]) {
        I_REG[0] = ~8;
        B_ReturnFromException();
    }
}

long SetCdromIrqAutoAbort(int which, long flag)
{
    long old;

    old = cd_auto_abort[which];
    cd_auto_abort[which] = flag;
    return old;
}

void cd_irq_enable(void)
{
    *CD_INDEX = 1;
    *CD_REG2 = 0x1F;
}

void cd_irq_ack_all(void)
{
    int unused;
    volatile int i;

    *CD_INDEX = 1;
    *CD_REG3 = 0x1F;
    for (i = 0; i < 4; i++)
        *(volatile int *)0 = i;
}

/* INT3: command acknowledged */
void cd_int3(void)
{
    unsigned char c;

    if (cd_state == 0x10) {
        cd_resp_getlocl();
        return;
    }
    if (cd_state == 0x11) {
        cd_resp_getlocp();
        return;
    }
    c = *CD_REG1;
    switch (cd_state) {
    case 0xF2:
        cd_send_seek(0);
        break;
    case 0xE2:
        cd_send_seek(1);
        break;
    case 0xF6:
    case 0xE6:
    case 0xFB:
    case 0xEB:
        cd_data_ready = 1;
        break;
    case 0x05:
    case 0x03:
    case 0x04:
        cd_data_ready = 1;
        B_DeliverEvent(HwCdRom, EvSpCOMP);
        break;
    case 0x01:
        cd_resp_status(c);
        break;
    case 0x0F:
        cd_resp_first();
        break;
    case 0xFE:
    case 0xEE:
        cd_send_read();
        break;
    case 0x50:
        cd_resp_done_next2();
        break;
    case 0x0B:
    case 0x0C:
        cd_resp_done_next();
        break;
    case 0xF14:
        cd_toc_start();
        break;
    case 0x14:
        cd_toc_gettd();
        break;
    case 0x0E:
    case 0x17:
        cd_resp_done();
        break;
    case 0x13:
        cd_toc_gettn();
        break;
    case 0x19:
        cd_resp_bytes(c);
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
void cd_int2(void)
{
    int i;

    *CD_REG1;
    if (cd_state == 0x12) {
        cd_send_gettd();
        return;
    }
    switch (cd_state) {
    case 0x16:
    case 0x09:
    case 0x15:
    case 0x08:
        if (cd_pending_state == 0xE6 || cd_pending_state == 0xEB || cd_pending_state == 3 || cd_pending_state == 4 || cd_pending_state == 5)
            cd_pending_state = 0xFFFF;
        cd_state = 0xFFFF;
        B_DeliverEvent(HwCdRom, EvSpCOMP);
        break;
    case 0xFFF:
        cd_state = 0xFFFF;
        B_DeliverEvent(HwCdRom, EvSpCOMP);
        break;
    case 0xDDD:
        cd_init_busy = 0;
        cd_state = 0xFFFF;
        B_DeliverEvent(HwCdRom, EvSpERROR);
        break;
    case 0xCCC:
        cd_init_state = 1;
        cd_state = 0xFFFF;
        break;
    case 0x1A:
        for (i = 0; i < 4; i++)
            cd_int2_resp_buf[i] = *CD_REG1;
        cd_state = 0xFFFF;
        B_DeliverEvent(HwCdRom, EvSpCOMP);
        break;
    case 0xFFFF:
        B_DeliverEvent(HwCdRom, EvSpUNKNOWN);
        break;
    default:
        cd_state = 0xFFFF;
        B_DeliverEvent(HwCdRom, EvSpCOMP);
        break;
    }
}

/* INT5: error */
void cd_int5(void)
{
    int unused[2];
    volatile int i;

    cd_int5_code1 = *CD_REG1;
    cd_int5_code2 = *CD_REG1;
    if (cd_state == 0x1A) {
        cd_int5_resp_buf[0] = cd_int5_code1;
        cd_int5_resp_buf[1] = cd_int5_code2;
        for (i = 2; i < 4; i++)
            cd_int5_resp_buf[i] = *CD_REG1;
        cd_pending_state = 0xFFFF;
        cd_state = 0xFFFF;
        B_DeliverEvent(HwCdRom, EvSpERROR);
        return;
    }
    if (cd_state == 0xCCC) {
        cd_init_state = 2;
        return;
    }
    if (cd_init_busy) {
        cd_init_busy = 0;
        cd_pending_state = 0xFFFF;
        cd_state = 0xFFFF;
        B_DeliverEvent(HwCdRom, EvSpERROR);
        return;
    }
    cd_init_busy = 1;
    cd_pending_state = 0xFFFF;
    *CD_INDEX = 0;
    cd_state = 0xDDD;
    *CD_REG1 = 0x0A;            /* Init */
}

/* INT1: data ready */
void cd_int1(void)
{
    unsigned char c;

    c = *CD_REG1;
    if (cd_state == 0xF6 || cd_state == 0xFB || cd_pending_state == 0xF6 || cd_pending_state == 0xFB) {
        cd_dma_sector();
        return;
    }
    if (cd_state == 0xE6 || cd_state == 0xEB || cd_pending_state == 0xE6 || cd_pending_state == 0xEB) {
        cd_deliver_dr();
        return;
    }
    if (cd_state == 3 || cd_state == 4 || cd_state == 5) {
        cd_resp_dr8(c);
        return;
    }
    if (cd_state == 0xFFFF) {
        B_DeliverEvent(HwCdRom, EvSpUNKNOWN);
        return;
    }
    B_DeliverEvent(HwCdRom, EvSpUNKNOWN);
}

/* INT4: data end */
void cd_int4(void)
{
    if (cd_state == 0xF6 || cd_state == 0xFB || cd_pending_state == 0xF6 || cd_pending_state == 0xFB) {
        if (cd_dma_sectors_left > 0)
            B_DeliverEvent(HwCdRom, EvSpDE);
        if (cd_state == 0xF6 || cd_state == 0xFB)
            cd_state = 0xFFFF;
        else
            cd_pending_state = 0xFFFF;
    }
    if (cd_state == 0xE6 || cd_state == 0xEB || cd_pending_state == 0xE6 || cd_pending_state == 0xEB) {
        B_DeliverEvent(HwCdRom, EvSpDE);
        if (cd_state == 0xE6 || cd_state == 0xEB)
            cd_state = 0xFFFF;
        else
            cd_pending_state = 0xFFFF;
    }
    if (cd_state == 3 || cd_state == 4 || cd_state == 5) {
        B_DeliverEvent(HwCdRom, EvSpDE);
        cd_state = 0xFFFF;
        return;
    }
    /* both arms identical: the other arm is compiled-out code in retail */
    if (cd_state == 0xFFFF) {
        B_DeliverEvent(HwCdRom, EvSpUNKNOWN);
        return;
    }
    B_DeliverEvent(HwCdRom, EvSpUNKNOWN);
}

void cd_send_seek(int seek)
{
    unsigned char cmd;

    if (seek == 0)
        cmd = 0x15;             /* SeekL */
    else
        cmd = 0x16;             /* SeekP */
    *CD_INDEX = 0;
    *CD_REG1 = cmd;
    cd_state = cmd;
}

void cd_resp_getlocl(void)
{
    int i;

    cd_getloc_buf[0] = *CD_REG1;
    cd_getloc_buf[1] = *CD_REG1;
    cd_getloc_buf[2] = *CD_REG1;
    for (i = 0; i < 5; i++)
        *CD_REG1;
    if (cd_pending_state != 0xFFFF) {
        cd_state = cd_pending_state;
        cd_pending_state = 0xFFFF;
    } else {
        cd_state = 0xFFFF;
    }
    B_DeliverEvent(HwCdRom, EvSpCOMP);
}

void cd_resp_getlocp(void)
{
    int i;

    for (i = 0; i < 5; i++)
        *CD_REG1;
    cd_getloc_buf[0] = *CD_REG1;
    cd_getloc_buf[1] = *CD_REG1;
    cd_getloc_buf[2] = *CD_REG1;
    if (cd_pending_state != 0xFFFF) {
        cd_state = cd_pending_state;
        cd_pending_state = 0xFFFF;
    } else {
        cd_state = 0xFFFF;
    }
    B_DeliverEvent(HwCdRom, EvSpCOMP);
}

void cd_resp_status(unsigned char c)
{
    *cd_status_ptr = c;
    cd_state = 0xFFFF;
    B_DeliverEvent(HwCdRom, EvSpCOMP);
}

void cd_resp_first(void)
{
    int i;

    *cd_resp_first_buf = *CD_REG1;
    for (i = 0; i < 3; i++)
        *CD_REG1;
    cd_state = 0xFFFF;
    B_DeliverEvent(HwCdRom, EvSpCOMP);
}

void cd_send_read(void)
{
    *CD_INDEX = 0;
    if (!(cd_mode & 0x100)) {
        if (cd_state == 0xFE)
            cd_state = 0xF6;
        else
            cd_state = 0xE6;
        *CD_REG1 = 6;           /* ReadN */
        return;
    }
    if (cd_state == 0xFE)
        cd_state = 0xFB;
    else
        cd_state = 0xEB;
    *CD_REG1 = 0x1B;            /* ReadS */
}

void cd_dma_sector(void)
{
    if (cd_sectors_left > 0) {
        cd_dma_last_addr = cd_xfer_addr;
        *CD_INDEX = 0;
        *CD_INDEX;
        *CD_REG3 = 0;
        *CD_REG3;
        *CD_INDEX = 0;
        *CD_REG3 = 0x80;
        *DMA3_MADR = 0x20943;
        *DMA3_BCR = 0x132C;
        cd_sectors_left--;
        cd_dma_start(cd_xfer_addr, cd_sector_words);
        cd_xfer_addr += cd_sector_words * 4;
        if (cd_sectors_left == 0) {
            *CD_INDEX = 0;
            cd_state = 0xFFF;
            *CD_REG1 = 9;       /* Pause */
        }
    } else if (cd_sectors_left == 0) {
        cd_sectors_left--;
    }
}

void cd_deliver_dr(void)
{
    B_DeliverEvent(HwCdRom, EvSpDR);
}

void cd_resp_dr8(unsigned char c)
{
    int i;

    cd_resp_dr8_buf[0] = c;
    for (i = 1; i < 8; i++)
        cd_resp_dr8_buf[i] = *CD_REG1;
    B_DeliverEvent(HwCdRom, EvSpDR);
}

void cd_resp_bytes(unsigned char c)
{
    unsigned char n;
    int i;

    cd_resp_bytes_buf[0] = c;
    n = cd_resp_bytes_buf[1] - 1;
    i = 0;
    for (;;) {
        if (n == 0)
            break;
        cd_resp_bytes_buf[i + 2] = *CD_REG1;
        n--;
        i++;
    }
    cd_state = 0xFFFF;
    B_DeliverEvent(HwCdRom, EvSpCOMP);
}

void cd_resp_done_next(void)
{
    cd_state = cd_pending_state;
    cd_pending_state = 0xFFFF;
    B_DeliverEvent(HwCdRom, EvSpCOMP);
}

void cd_resp_done(void)
{
    cd_state = 0xFFFF;
    B_DeliverEvent(HwCdRom, EvSpCOMP);
}

void cd_resp_done_next2(void)
{
    cd_state = cd_pending_state;
    cd_pending_state = 0xFFFF;
    B_DeliverEvent(HwCdRom, EvSpCOMP);
}

void cd_send_gettd(void)
{
    unsigned char st;

    if (((st = *CD_INDEX) & 0x10) != 0x10) {
        cd_send_init();
        return;
    }
    cd_state = 0xF14;
    *CD_INDEX = 0;
    *CD_REG2 = 0;
    *CD_REG1 = 0x14;            /* GetTD */
}

void cd_toc_start(void)
{
    cd_toc_buf[0] = *CD_REG1;
    cd_toc_buf[1] = *CD_REG1;
    *CD_INDEX = 0;
    cd_state = 0x13;
    *CD_REG1 = 0x13;            /* GetTN */
}

#define BCD2BIN(x) ((unsigned char)(((x) >> 4) * 10) + ((x) & 0xF))
#define BIN2BCD(x) ((unsigned char)(((x) / 10) * 16) + (x) % 10)

/* NON_MATCHING: the ROM keeps first/last in $a0/$a1 and multiplies them in place (as1's
 * `mul rd,rs,10` macro through $at). 2.11 only leaves `x *= 10` to as1 when x is a
 * register-resident parameter; our locals get folded into shift sequences (3 words shorter).
 * K&R/ANSI parameter forms reproduce the macro but home the parameters to the stack. */
void cd_toc_gettn(void)
{
    unsigned c, st;
    unsigned char first, last;

    /* BCD to binary; the ROM compiler promotes unsigned char to unsigned (srl, divu) */
    c = *CD_REG1;
    first = c >> 4;
    first *= 10;
    first += c & 0xF;
    cd_first_track = first;
    c = *CD_REG1;
    last = c >> 4;
    last *= 10;
    last += c & 0xF;
    cd_last_track = last;
    if (((st = *CD_INDEX) & 0x10) != 0x10) {
        cd_cur_track = first;
        cd_send_init();
        return;
    }
    *CD_INDEX = 0;
    *CD_REG2 = BIN2BCD(first);
    cd_state = 0x14;
    *CD_REG1 = 0x14;
    cd_cur_track = first + 1;
}

/* NON_MATCHING: 7 words, one register swap: `unsigned char bcd` gives the ROM's `andi`, but it
 * lands in $a0 where the ROM narrows in place in $v0 and keeps the CD_REG1 pointer in $a0 (ours
 * $a2). Tried: no local / cast store (16), check after the store (19), bcd before the index
 * store (11), cd_cur_track++ moved (7-9), no st (20) */
void cd_toc_gettd(void)
{
    unsigned char st;
    unsigned char bcd;

    /* cd_cur_track is used directly (no local copy): uopt keeps it in a register and
     * writes it back last */
    cd_toc_buf[cd_cur_track * 3 - 3] = *CD_REG1;
    cd_toc_buf[cd_cur_track * 3 - 2] = *CD_REG1;
    if (cd_last_track < cd_cur_track) {
        cd_state = 0xFFFF;
        B_DeliverEvent(HwCdRom, EvSpCOMP);
        return;
    }
    if (((st = *CD_INDEX) & 0x10) != 0x10) {
        cd_send_init();
        return;
    }
    *CD_INDEX = 0;
    bcd = BIN2BCD(cd_cur_track);
    if (bcd == 0)               /* compiled out; keeps bcd in a register of its own */
        ;
    *CD_REG2 = bcd;
    cd_cur_track++;
    cd_state = 0x14;
    *CD_REG1 = 0x14;
}

void cd_undeliver_comp(void)
{
    B_UnDeliverEvent(HwCdRom, EvSpCOMP);
    B_UnDeliverEvent(HwCdRom, EvSpDE);
    B_UnDeliverEvent(HwCdRom, EvSpERROR);
    B_UnDeliverEvent(HwCdRom, EvSpTIMOUT);
    B_UnDeliverEvent(HwCdRom, EvSpUNKNOWN);
}

void cd_nop(void)
{
}

void cd_undeliver_all(void)
{
    B_UnDeliverEvent(HwCdRom, EvSpDR);
    B_UnDeliverEvent(HwCdRom, EvSpDACK);
    B_UnDeliverEvent(HwCdRom, EvSpCOMP);
    B_UnDeliverEvent(HwCdRom, EvSpDE);
    B_UnDeliverEvent(HwCdRom, EvSpERROR);
    B_UnDeliverEvent(HwCdRom, EvSpTIMOUT);
    B_UnDeliverEvent(HwCdRom, EvSpUNKNOWN);
}

void cd_dma_start(long addr, long words)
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

void cd_send_init(void)
{
    cd_init_busy = 1;
    cd_int5_code1 = 1;
    cd_int5_code2 = 0x80;
    cd_pending_state = 0xFFFF;
    cd_state = 0xDDD;
    *CD_INDEX = 0;
    *CD_REG1 = 0x0A;
}
