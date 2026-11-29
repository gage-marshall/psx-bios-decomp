/*
 * Low-level CD-ROM driver; owns its .data (register pointers, an unreferenced table) and
 * BSS 0xA0009150..0xA00091F0 (driver state, file statics). Also needs the empty function at
 * 0xBFC06540 split out. (The kernel table allocators that used to open this file are alloc.c:
 * the DTL-H2000 links them as an object of their own.)
 */
#include "common.h"

/*
 * The low-level CD-ROM driver: command state machine run from the CD and DMA3 interrupt
 * handlers, delivering HwCdRom events.
 */

#define HwCdRom 0xF0000003
#define EvSpDACK  0x0010
#define EvSpCOMP  0x0020
#define EvSpDR    0x0040
#define EvSpDE    0x0080
#define EvSpERROR 0x8000
#define EvSpTIMOUT 0x0100
#define EvSpUNKNOWN 0x0200     /* the documented "unknown command" spec: an unsolicited interrupt with no command in progress */

struct INTRQ {
    struct INTRQ *next;
    int (*func2)();
    int (*func1)();
    int pad;
};

extern void B_DeliverEvent(unsigned long class, long spec);
extern void B_UnDeliverEvent(unsigned long class, long spec);
extern void B_ReturnFromException(void);
extern void C_SysEnqIntRP(int prio, struct INTRQ *q);
extern void C_SysDeqIntRP();
extern void EnterCriticalSection(void);
extern void ExitCriticalSection(void);

/* driver state: file statics, 0xA0009150..0xA00091F0 */
static long cd_last_istat;     /* last I_STAT */
static long cd_state;     /* current command state */
static long cd_pending_state;     /* pending state */
static long cd_data_ready;     /* data ready */
static long cd_dma_flag;
static unsigned char *cd_status_ptr;   /* CdAsyncGetStatus result */
static unsigned char *cd_resp_first_buf;
static long cd_xfer_buf;       /* CdAsyncXfer buffer (DTL-H2000; unused in retail) */
static long cd_unused_170;     /* unused */
static unsigned char *cd_resp_bytes_buf;
static unsigned char *cd_test_param;   /* CdAsyncTest parameters (DTL-H2000) */
static long cd_sectors_left;     /* sectors left to transfer */
static long cd_dma_sectors_left;     /* sectors left (DMA) */
static long cd_xfer_busy;      /* CdAsyncXfer in progress (DTL-H2000; unused in retail) */
static long cd_xfer_addr;     /* transfer address */
static long cd_dma_last_addr;
static long cd_mode;     /* mode */
static long cd_xfer_count;     /* CdAsyncXfer sectors (DTL-H2000) */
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
#ifndef BIOS_DTLH2000   /* the DTL-H2000's cdfs.c sets up the CD interrupts itself */
static struct INTRQ cd_intrq[2];   /* CD, DMA */
#endif
extern unsigned char cd_resp_dr8_buf[8];
extern long cd_auto_abort[2];  /* auto-abort: CD, DMA */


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
#ifdef BIOS_DTLH2000
void cd_undeliver_nodr(void);
void cd_xfer_start(void);
void cd_xfer_sector(int last);
#endif

#ifndef BIOS_DTLH2000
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
#endif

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

#ifdef BIOS_DTLH2000
/* the DTL-H2000 driver also has the rest of the libcd command set (retail keeps only what the
 * file system needs; the shell's libcd has them all) */
int CdAsyncSeekP(unsigned char *msf)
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
    cd_state = 0xE2;
    return 1;
}

int CdAsyncGetLocL(unsigned char *buf)
{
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
    cd_undeliver_comp();
    if (cd_state == 0xE6 || cd_state == 0xEB)
        cd_pending_state = cd_state;
    cd_getloc_buf = buf;
    *CD_INDEX = 0;
    *CD_REG1 = 0x10;            /* GetlocL */
    cd_state = 0x10;
    return 1;
}

int CdAsyncGetLocP(unsigned char *buf)
{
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
    cd_undeliver_comp();
    if (cd_state == 0xE6 || cd_state == 0xEB)
        cd_pending_state = cd_state;
    cd_getloc_buf = buf;
    *CD_INDEX = 0;
    *CD_REG1 = 0x11;            /* GetlocP */
    cd_state = 0x11;
    return 1;
}
#endif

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

#ifdef BIOS_DTLH2000
int CdAsyncGetParam(unsigned char *buf)
{
    if (cd_state != 0xFFFF)
        return 0;
    cd_undeliver_all();
    cd_resp_first_buf = buf;
    *CD_INDEX = 0;
    cd_state = 0x0F;
    *CD_REG1 = 0x0F;            /* Getparam */
    return 1;
}
#endif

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

#ifdef BIOS_DTLH2000
/* start continuous reading; CdAsyncGetSector then fetches each sector */
int CdAsyncReadSector2(int mode)
{
    unsigned char st;

    if (cd_state != 0xFFFF)
        return 0;
    cd_undeliver_all();
    cd_mode = mode;
    cd_dma_flag = 0;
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
    cd_state = 0xEE;
    *CD_REG1 = 0x0E;            /* Setmode */
    return 1;
}

int CdAsyncGetSector(long addr)
{
    if (cd_state != 0xEB && cd_state != 0xE6 && cd_pending_state != 0xEB && cd_pending_state != 0xE6)
        return 0;
    if (cd_dma_flag != 0)
        return 0;
    cd_undeliver_nodr();
    cd_dma_sectors_left = 1;
    cd_dma_flag = 1;
    *CD_INDEX = 0;
    *CD_INDEX;
    *CD_REG3 = 0;
    *CD_REG3;
    *CD_INDEX = 0;
    *CD_REG3 = 0x80;
    *DMA3_MADR = 0x20943;
    *DMA3_BCR = 0x132C;
    cd_dma_start(addr, cd_sector_words);
    return 1;
}
#endif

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

#ifdef BIOS_DTLH2000
int CdAsyncStandby(void)
{
    if (cd_state != 0xFFFF)
        return 0;
    cd_undeliver_all();
    *CD_INDEX = 0;
    cd_state = 7;
    *CD_REG1 = 7;               /* MotorOn (libcd's cd_cmd_standby) */
    return 1;
}

int CdAsyncPause(void)
{
    switch (cd_state) {
    case 3:
    case 4:
    case 5:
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
    cd_undeliver_comp();
    if (cd_state == 0xE6 || cd_state == 0xEB || cd_state == 3 || cd_state == 4 || cd_state == 5)
        cd_pending_state = cd_state;
    *CD_INDEX = 0;
    *CD_REG1 = 9;               /* Pause */
    cd_state = 9;
    return 1;
}

/* resume the read that a Pause interrupted */
int CdAsyncResume(void)
{
    unsigned char cmd;

    switch (cd_pending_state) {
    case 0xE6:
        cmd = 6;                /* ReadN */
        break;
    case 0xEB:
        cmd = 0x1B;             /* ReadS */
        break;
    default:
        return 0;
    }
    cd_undeliver_comp();
    cd_state = 0x50;
    *CD_INDEX = 0;
    *CD_REG1 = cmd;
    return 1;
}

int CdAsyncStop(void)
{
    switch (cd_state) {
    case 3:
    case 4:
    case 5:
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
    cd_undeliver_comp();
    if (cd_state == 0xE6 || cd_state == 0xEB || cd_state == 3 || cd_state == 4 || cd_state == 5)
        cd_pending_state = cd_state;
    *CD_INDEX = 0;
    *CD_REG1 = 8;               /* Stop */
    cd_state = 8;
    return 1;
}

int CdAsyncMute(void)
{
    switch (cd_state) {
    case 3:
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
    cd_undeliver_comp();
    if (cd_state == 0xE6 || cd_state == 0xEB || cd_state == 3)
        cd_pending_state = cd_state;
    *CD_INDEX = 0;
    *CD_REG1 = 0x0B;               /* Mute */
    cd_state = 0x0B;
    return 1;
}

int CdAsyncDemute(void)
{
    switch (cd_state) {
    case 3:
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
    cd_undeliver_comp();
    if (cd_state == 0xE6 || cd_state == 0xEB || cd_state == 3)
        cd_pending_state = cd_state;
    *CD_INDEX = 0;
    *CD_REG1 = 0x0C;               /* Demute */
    cd_state = 0x0C;
    return 1;
}

/* CD audio volume to the SPU: vol[0] L->L, vol[1] L->R, vol[2] R->R, vol[3] R->L */
int CdMix(unsigned char *vol)
{
    if (cd_state != 0xFFFF)
        return 0;
    *CD_INDEX = 2;
    *CD_REG2 = vol[0];
    *CD_REG3 = vol[1];
    *CD_INDEX = 3;
    *CD_REG1 = vol[2];
    *CD_REG2 = vol[3];
    *CD_REG3 = 0x20;            /* apply */
    return 1;
}

int CdAsyncGetToc(unsigned char *toc)
{
    unsigned char st;
    int i;

    if (cd_state != 0xFFFF)
        return 0;
    if (((st = *CD_INDEX) & 0x10) != 0x10)
        return 0;
    cd_undeliver_all();
    cd_toc_buf = toc;
    for (i = 0; i < 99; i++) {
        toc[i * 3] = 0;
        toc[i * 3 + 1] = 0;
        toc[i * 3 + 2] = 0;
    }
    *CD_INDEX = 0;
    *CD_REG2 = 1;
    cd_state = 0x12;
    *CD_REG1 = 0x12;            /* SetSession 1, then the TOC */
    return 1;
}

int CdAsyncGetToc2(int session, unsigned char *toc)
{
    unsigned char st;
    int i;

    if (cd_state != 0xFFFF)
        return 0;
    if (((st = *CD_INDEX) & 0x10) != 0x10)
        return 0;
    cd_undeliver_all();
    cd_toc_buf = toc;
    for (i = 0; i < 99; i++) {
        toc[i * 3] = 0;
        toc[i * 3 + 1] = 0;
        toc[i * 3 + 2] = 0;
    }
    *CD_INDEX = 0;
    *CD_REG2 = session & 0xFF;
    cd_state = 0x12;
    *CD_REG1 = 0x12;            /* SetSession */
    return 1;
}

int CdAsyncForward(void)
{
    switch (cd_state) {
    case 3:
    case 5:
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
    cd_undeliver_comp();
    *CD_INDEX = 0;
    *CD_REG1 = 4;               /* Forward */
    cd_state = 4;
    return 1;
}

int CdAsyncBackward(void)
{
    switch (cd_state) {
    case 3:
    case 4:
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
    cd_undeliver_comp();
    *CD_INDEX = 0;
    *CD_REG1 = 5;               /* Backward */
    cd_state = 5;
    return 1;
}

int CdAsyncPlay(void)
{
    switch (cd_state) {
    case 4:
    case 5:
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
    cd_undeliver_comp();
    *CD_INDEX = 0;
    *CD_REG1 = 3;               /* Play */
    cd_state = 3;
    return 1;
}

/*
 * DTL-H2000 only (A(8Eh)): uploads a disc image into the board's CD-ROM drive emulator, the
 * card that replaces the DTL-H2010 drive (the "CD-ROM Emulator Software" of the dev kit's
 * manual; host files can also be read as if from CD through the kernel's separate "sim"
 * device). The image is raw sectors without their 16-byte sync+header (size a multiple of
 * 0x920): a Getstat starts it (state 0x100), then the debug drive's firmware requests each
 * next record through the CD interrupt (cd_xfer_sector skips each record's 8-byte head,
 * pushes 0x900 bytes and skips the last 0x18; it polls the parameter-ready bit 0x40 and
 * re-inits the drive after 30000 misses). Completion is EvSpCOMP. nocash lists this A-table
 * entry as "CdAsyncGetStatSpecial(r4,r5)".
 */
int CdAsyncXfer(long buf, int size)
{
    if (cd_state != 0xFFFF)
        return 0;
    if (size % 0x920 != 0)
        return 0;
    cd_undeliver_all();
    cd_xfer_count = size / 0x920;
    cd_xfer_buf = buf;
    *CD_INDEX = 0;
    cd_state = 0x100;
    *CD_REG1 = 1;
    return 1;
}

int CdAsyncXferEnd(void)
{
    if (cd_state != 0x100 || cd_state != 0xFFFF)   /* (sic): never true */
        return 0;
    *CD_INDEX = 1;
    *CD_REG3 = 0x20;
    cd_state = 0xFFFF;
    return 1;
}

int CdAsyncGetID(unsigned char *buf, unsigned char *err)
{
    if (cd_state != 0xFFFF)
        return 0;
    cd_undeliver_all();
    cd_int2_resp_buf = buf;
    cd_int5_resp_buf = err;
    *CD_INDEX = 0;
    cd_state = 0x1A;
    *CD_REG1 = 0x1A;            /* GetID */
    return 1;
}

/* param: sub-function, count, parameters */
int CdAsyncTest(unsigned char *param, unsigned char *resp)
{
    unsigned char st;
    unsigned char n;
    int i;

    if (cd_state != 0xFFFF)
        return 0;
    if (((st = *CD_INDEX) & 0x10) != 0x10)
        return 0;
    cd_undeliver_all();
    cd_resp_bytes_buf = resp;
    cd_test_param = param;
    n = param[1];
    *CD_INDEX = 0;
    *CD_REG2 = param[0];
    i = 0;
    for (;;) {
        if (n == 0)
            break;
        *CD_REG2 = param[i + 2];
        n--;
        i++;
    }
    cd_state = 0x19;
    *CD_REG1 = 0x19;            /* Test */
    return 1;
}

int CdGetTrackRange(unsigned char *first, unsigned char *last)
{
    if (cd_state != 0xFFFF)
        return 0;
    *first = cd_first_track;
    *last = cd_last_track;
    return 1;
}

int CdGetReport(unsigned char *buf)
{
    int i;

    if (cd_state != 0xFFFF)
        return 0;
    for (i = 0; i < 8; i++)
        buf[i] = cd_resp_dr8_buf[i];
    return 1;
}
#endif

int CdromIoIrqFunc1(void)
{
#ifdef BIOS_DTLH2000
    int unused[5];
    int st;
    unsigned char irq;
    volatile int i;     /* declared after st and irq: two words lower than in the retail build */
    unsigned char bits;
#else
    int unused[7];
    volatile int i;
    int st;
    unsigned char irq, bits;
#endif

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
#ifdef BIOS_DTLH2000
    switch (irq) {
    case 1:
        cd_int1();
        break;
    case 2:
        cd_int2();
        break;
    case 3:
        cd_int3();
        break;
    case 4:
        cd_int4();
        break;
    case 5:
        cd_int5();
        break;
    default:
        if (bits == 0)
            break;
        break;
    }
    if (bits != 0) {            /* CdAsyncXfer: the drive wants the next sector */
        if (bits & 0x10)
            cd_xfer_sector(0);
        else
            cd_xfer_sector(1);
    }
    return 1;
#else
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
#endif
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
#ifdef BIOS_DTLH2000
    case 0x100:
        cd_xfer_start();
        break;
#endif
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

#ifdef BIOS_DTLH2000
void cd_xfer_start(void)
{
    *CD_INDEX = 1;
    *CD_REG3 = 0x20;
    *CD_INDEX = 3;
    *CD_REG3 = 0;
    cd_xfer_busy = 1;
    *CD_INDEX = 0;
    *CD_REG3 = 0;
    *CD_INDEX = 0;
    *CD_REG3 = 0x20;
    *CD_INDEX = 2;
    *CD_REG1 = *(unsigned char *)cd_xfer_buf;
    cd_irq_enable();
    cd_irq_ack_all();
    I_REG[0] = ~4;
    cd_xfer_sector(0);
}

/* send the next sector (0x900 bytes after an 8-byte header) through the parameter FIFO */
void cd_xfer_sector(int last)
{
    int i, n;
    unsigned char st;

    if (cd_xfer_count > 0) {
        cd_xfer_buf += 8;
        *CD_INDEX = 0;
        *CD_REG3 = 0;
        *CD_INDEX = 0;
        *CD_REG3 = 0x60;
        *CD_INDEX = 1;
        cd_xfer_count--;
        for (i = 0; i < 0x900; i++) {
            n = 30000;
            while (((st = *CD_INDEX) & 0x40) != 0x40) {
                if (n == 0) {
                    cd_send_init();
                    return;
                }
                n--;
            }
            *CD_REG1 = ((unsigned char *)cd_xfer_buf)[i];
        }
        cd_xfer_buf += 0x918;
        return;
    }
    if (last) {
        *CD_INDEX = 0;
        *CD_REG3 = 0;
    }
    if (cd_xfer_count == 0 && cd_xfer_busy == 1) {
        *CD_INDEX = 0;
        *CD_REG3 = 0;
        cd_xfer_busy = 0;
        cd_state = 0xFFFF;
        B_DeliverEvent(HwCdRom, EvSpCOMP);
    }
}
#endif

void cd_undeliver_comp(void)
{
    B_UnDeliverEvent(HwCdRom, EvSpCOMP);
    B_UnDeliverEvent(HwCdRom, EvSpDE);
    B_UnDeliverEvent(HwCdRom, EvSpERROR);
    B_UnDeliverEvent(HwCdRom, EvSpTIMOUT);
    B_UnDeliverEvent(HwCdRom, EvSpUNKNOWN);
}

#ifdef BIOS_DTLH2000
void cd_undeliver_nodr(void)
{
    B_UnDeliverEvent(HwCdRom, EvSpDACK);
    B_UnDeliverEvent(HwCdRom, EvSpCOMP);
    B_UnDeliverEvent(HwCdRom, EvSpDE);
    B_UnDeliverEvent(HwCdRom, EvSpERROR);
    B_UnDeliverEvent(HwCdRom, EvSpTIMOUT);
    B_UnDeliverEvent(HwCdRom, EvSpUNKNOWN);
}
#else
void cd_nop(void)       /* emptied: the DTL-H2000 has cd_undeliver_nodr here */
{
}
#endif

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
