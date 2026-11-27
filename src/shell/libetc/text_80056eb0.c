/*
 * shell/libetc: CD-ROM driver of Sony's libcd (cdrom.c/intr.c); VSync (vsync.c) follows
 * in its own object, text_80059cb0.c.
 * D_80079C50..C5C are the four CD controller registers (index/status, command/response,
 * parameter/irq-enable, request/irq-flag...), D_800DEE94 is the command in progress
 * (0xFFFF = idle), D_800DEE98 the command to resume after a nested one, D_800DEE9C the
 * "ready" flag. The command senders (func_800574xx..func_800583xx) start a CD command and
 * the interrupt handlers cd_int3_handler / cd_int2_handler / cd_int5_handler / cd_int1_handler /
 * cd_int4_handler (dispatched from cd_irq_handler, the CD IRQ) finish it and post the event
 * through func_8005ABD0 (DeliverEvent).
 */
#include "common.h"

struct IntrRegs {
    volatile int stat;
    volatile int mask;
};

struct DmaChan {            /* DMA channel registers (memory-mapped) */
    volatile int madr;
    volatile int bcr;
    volatile int chcr;
};

extern void func_8005A950();
extern void SYS_ExitCriticalSection();
extern void func_8005ABD0();
extern void func_8005ABE0();
extern void cd_enable_irqs_init();
extern void cd_ack_irq_flags_init();
extern void cd_start_seek();
extern void cd_getlocl_result();
extern void cd_getlocp_result();
extern void cd_getstat_result();
extern void cd_getparam_result();
extern void cd_start_read();
extern void cd_read_sector_ready();
extern void cd_read2_ready();
extern void cd_report_ready();
extern void cd_test_result();
extern void cd_mute_done();
extern void cd_setmode_done();
extern void cd_resume_done();
extern void cd_toc_start_gettd();
extern void cd_toc_end_result();
extern void cd_toc_gettn_result();
extern void cd_toc_gettd_result();
extern void cdlib_dma_start();
extern void cdlib_nop();
extern void cd_clear_param_fifo();
extern void cd_int1_handler();
extern void cd_int2_handler();
extern void cd_int3_handler();
extern void cd_int4_handler();
extern void cd_int5_handler();

/* The register pointers and the driver state are file-local (static) in the original: the
 * compiler then keeps them in registers across stores through other pointers. */
static volatile unsigned char *D_80079C50 = (volatile unsigned char *)0x1F801800;  /* CD index */
static volatile unsigned char *D_80079C54 = (volatile unsigned char *)0x1F801801;
static volatile unsigned char *D_80079C58 = (volatile unsigned char *)0x1F801802;
static volatile unsigned char *D_80079C5C = (volatile unsigned char *)0x1F801803;
static int *D_80079C60 = (int *)0x1F801018;     /* CD delay */
static int *D_80079C64 = (int *)0x1F801020;     /* common delay */
static volatile unsigned char *D_80079C68 = (volatile unsigned char *)0x1F801800;
static volatile unsigned char *D_80079C6C = (volatile unsigned char *)0x1F801801;
static volatile unsigned char *D_80079C70 = (volatile unsigned char *)0x1F801802;
static volatile unsigned char *D_80079C74 = (volatile unsigned char *)0x1F801803;
static int *D_80079C78 = (int *)0x1F8010F0;     /* DMA control */
static int *D_80079C7C = (int *)0x1F8010F4;     /* DMA interrupt */
static struct DmaChan *D_80079C80 = (struct DmaChan *)0x1F8010B0;   /* DMA channel 3 (CD) */
static struct IntrRegs *D_80079C84 = (struct IntrRegs *)0x1F801070;
extern volatile int D_80079DDC;    /* VSync counter, incremented by the vblank interrupt */
static int D_800DEE90;
static int D_800DEE94;
static int D_800DEE98;
static int D_800DEE9C;
static int D_800DEEA0;
static unsigned char *D_800DEEA4;
static unsigned char *D_800DEEA8;
static unsigned char *D_800DEEAC;
static unsigned char *D_800DEEB0;
static int D_800DEEB4;
static int D_800DEEB8;
static int D_800DEEBC;
static int D_800DEEC0;
static int D_800DEEC4;
static int D_800DEEC8;
static int D_800DEECC;            /* unreferenced */
static unsigned char *D_800DEED0;
static unsigned char *D_800DEED4;
static unsigned char *D_800DEED8;
static unsigned char *D_800DEEDC;
static unsigned char D_800DEEE0;
static unsigned char D_800DEEE1;
static unsigned char D_800DEEE2;
static unsigned char D_800DEEE3;
static unsigned char D_800DEEE4;
static int D_800DEEE8;
static int D_800DEEEC;
static int D_800DEEF0;
static int D_800DEEF4;            /* unreferenced */
static unsigned char D_800DEEF8[8];
static unsigned char D_800DEF00;
static unsigned char *D_800DEF04;

void cd_ack_irq_flags()
{
    int i;

    *D_80079C50 = 1;
    *D_80079C5C = 0x1F;
    for (i = 0; i < 4; i++) {
        *(int *)0 = i;
    }
}

void cd_irq_enable_1f()
{
    *D_80079C50 = 1;
    *D_80079C58 = 0x1F;
}

void cd_irq_enable_18()
{
    *D_80079C50 = 1;
    *D_80079C58 = 0x18;
}

/* NON_MATCHING: 2/29 (was 15): only the status spill slot differs (ROM sp+28, ours sp+24 at the same frame size 40); raw read into a local first and the compiled-out `if (status == 0) ;` rank raw/status above the register pointers, as in the ROM */
int cd_wait_response()
{
    int r, raw, status;

    do {
        *D_80079C50 = 1;
        raw = *D_80079C5C;
        status = raw & 7;
        if (status == 0) ;
    } while (status == 0);
    cd_ack_irq_flags();
    r = *D_80079C54;
    if (status == 5) {
        return -1;
    }
    return r;
}

/* NON_MATCHING: 2/29 (was 15): same residue as cd_wait_response (status spill slot sp+28 vs sp+24) */
int cd_wait_response2()
{
    int r, raw, status;

    do {
        *D_80079C50 = 1;
        raw = *D_80079C5C;
        status = raw & 7;
        if (status == 0) ;
    } while (status == 0);
    cd_ack_irq_flags();
    r = *D_80079C54;
    if (status == 5) {
        return -1;
    }
    return r;
}

int cd_cmd_readtoc()
{
    int r;

    cd_irq_enable_18();
    *D_80079C50 = 0;
    *D_80079C54 = 0x1E;
    if (cd_wait_response() < 0) {
        cd_irq_enable_1f();
        return -1;
    }
    r = cd_wait_response2();
    if (r < 0) {
        cd_irq_enable_1f();
        return -1;
    }
    if (r & 0x1D) {
        cd_irq_enable_1f();
        return -1;
    }
    cd_irq_enable_1f();
    return 0;
}

void CD_init()
{
    int v;

    D_800DEEE8 = 0;
    D_800DEEEC = 0;
    D_800DEEF0 = 0;
    D_80079C84->mask = D_80079C84->mask & ~4;
    D_80079C84->mask = D_80079C84->mask & ~8;
    D_80079C84->stat = -5;
    D_80079C84->stat = -9;
    *D_80079C78 = 0x9099;
    v = *D_80079C7C;
    v = (v & 0xFFFFFF) | 0x88000000;
    *D_80079C7C = v;
    D_800DEE98 = 0xFFFF;
    D_800DEE94 = 0xCCC;
    D_800DEEA0 = 0;
    D_800DEE9C = 0;
    cd_ack_irq_flags_init();
    cd_enable_irqs_init();
    D_80079C84->stat = -5;
    D_80079C84->mask = D_80079C84->mask | 4;
    D_80079C84->mask = D_80079C84->mask | 8;
    SYS_ExitCriticalSection();
    D_800DEE94 = 0xFFFF;
}

void cd_get_error(a, b)
    unsigned char *a;
    unsigned char *b;
{
    *a = D_800DEEE0;
    *b = D_800DEEE1;
}

/* CdlSetloc-style commands: 3 parameter bytes from `p` */
int cd_cmd_seekl(p)
    unsigned char *p;
{
    int status;

    switch (D_800DEE94) {
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    status = *D_80079C68;
    if ((status & 8) != 8) {
        return 0;
    }
    if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB) {
        D_800DEE98 = D_800DEE94;
    }
    cd_clear_param_fifo(D_800DEE94, p);
    *D_80079C68 = 0;
    *D_80079C70 = p[0];
    *D_80079C70 = p[1];
    *D_80079C70 = p[2];
    *D_80079C6C = 2;
    D_800DEE94 = 0xF2;
    return 1;
}

int cd_cmd_seekp(p)
    unsigned char *p;
{
    int status;

    switch (D_800DEE94) {
    case 3:
    case 4:
    case 5:
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    status = *D_80079C68;
    if ((status & 8) != 8) {
        return 0;
    }
    if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB || D_800DEE94 == 3 || D_800DEE94 == 4 || D_800DEE94 == 5) {
        D_800DEE98 = D_800DEE94;
    }
    cd_clear_param_fifo(D_800DEE94, p);
    *D_80079C68 = 0;
    *D_80079C70 = p[0];
    *D_80079C70 = p[1];
    *D_80079C70 = p[2];
    *D_80079C6C = 2;
    D_800DEE94 = 0xE2;
    return 1;
}

int cd_cmd_getlocl(p)
    unsigned char *p;
{
    switch (D_800DEE94) {
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB) {
        D_800DEE98 = D_800DEE94;
    }
    D_800DEED0 = p;
    *D_80079C68 = 0;
    *D_80079C6C = 0x10;
    D_800DEE94 = 0x10;
    return 1;
}

int cd_cmd_getlocp(p)
    unsigned char *p;
{
    int ret = 1;

    if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB) {
        D_800DEE98 = D_800DEE94;
    }
    D_800DEF04 = p;
    cd_clear_param_fifo();
    *D_80079C68 = 0;
    *D_80079C6C = 0x11;
    D_800DEE94 = 0x11;
    return ret;
}

int cd_cmd_getstat(p)
    unsigned char *p;
{
    if (D_800DEE94 != 0xFFFF && D_800DEE94 != 3) {
        *p = D_800DEF00;
        return 0;
    }
    D_800DEEA4 = p;
    cd_clear_param_fifo();
    *D_80079C68 = 0;
    *D_80079C6C = 1;
    D_800DEE94 = 1;
    return 1;
}

int cd_cmd_getparam(p)
    unsigned char *p;
{
    if (D_800DEE94 != 0xFFFF) {
        return 0;
    }
    D_800DEEA8 = p;
    cd_clear_param_fifo();
    *D_80079C68 = 0;
    D_800DEE94 = 0xF;
    *D_80079C6C = 0xF;
    return 1;
}

int CdRead(n, addr, mode)
    unsigned char n;
    int addr;
    int mode;
{
    int status;
    int cnt;

    if (D_800DEE94 != 0xFFFF || n == 0) {
        return 0;
    }
    cnt = n;
    D_800DEEB4 = cnt;
    D_800DEEBC = addr;
    D_800DEEC4 = mode;
    D_800DEE9C = 0;
    D_800DEEB8 = cnt;
    if (mode & 0x10) {
        D_800DEEC8 = 0x246;
    } else if (mode & 0x20) {
        D_800DEEC8 = 0x249;
    } else {
        D_800DEEC8 = 0x200;
    }
    status = *D_80079C68;
    if ((status & 8) != 8) {
        return 0;
    }
    cd_clear_param_fifo(n);
    *D_80079C68 = 0;
    *D_80079C70 = mode & 0xFF;
    D_800DEE94 = 0xFE;
    *D_80079C6C = 0xE;
    return 1;
}

int CdRead2(mode)
    int mode;
{
    int status;

    if (D_800DEE94 != 0xFFFF) {
        return 0;
    }
    D_800DEEC4 = mode;
    D_800DEEA0 = 0;
    D_800DEE9C = 0;
    if (mode & 0x10) {
        D_800DEEC8 = 0x246;
    } else if (mode & 0x20) {
        D_800DEEC8 = 0x249;
    } else {
        D_800DEEC8 = 0x200;
    }
    status = *D_80079C68;
    if ((status & 8) != 8) {
        return 0;
    }
    cd_clear_param_fifo();
    *D_80079C68 = 0;
    *D_80079C70 = mode & 0xFF;
    D_800DEE94 = 0xEE;
    *D_80079C6C = 0xE;
    return 1;
}

int CdGetSector(a)
    int a;
{
    if (D_800DEE94 != 0xEB && D_800DEE94 != 0xE6 && D_800DEE98 != 0xEB && D_800DEE98 != 0xE6) {
        return 0;
    }
    if (D_800DEEA0 != 0) {
        return 0;
    }
    D_800DEEB8 = 1;
    D_800DEEA0 = 1;
    cd_clear_param_fifo();
    *D_80079C68 = 0;
    *D_80079C68;
    *D_80079C74 = 0;
    *D_80079C74;
    *D_80079C68 = 0;
    *D_80079C74 = 0x80;
    *D_80079C60 = 0x20943;
    *D_80079C64 = 0x132C;
    cdlib_dma_start(a, D_800DEEC8);
    return 1;
}

int cd_cmd_setmode(mode)
    int mode;
{
    int status;

    if (D_800DEE94 != 0xFFFF && D_800DEE94 != 3) {
        return 0;
    }
    D_800DEEC4 = mode;
    status = *D_80079C68;
    if ((status & 8) != 8) {
        return 0;
    }
    cd_clear_param_fifo();
    *D_80079C68 = 0;
    *D_80079C70 = mode & 0xFF;
    D_800DEE98 = D_800DEE94;
    *D_80079C6C = 0xE;
    D_800DEE94 = 0xE;
    return 1;
}

int cd_cmd_standby()
{
    if (D_800DEE94 != 0xFFFF) {
        return 0;
    }
    cd_clear_param_fifo();
    *D_80079C68 = 0;
    D_800DEE94 = 7;
    *D_80079C6C = 7;
    return 1;
}

int cd_cmd_pause()
{
    switch (D_800DEE94) {
    case 3:
    case 4:
    case 5:
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB || D_800DEE94 == 3 || D_800DEE94 == 4 || D_800DEE94 == 5) {
        D_800DEE98 = D_800DEE94;
    }
    cd_clear_param_fifo();
    *D_80079C68 = 0;
    *D_80079C6C = 9;
    D_800DEE94 = 9;
    return 1;
}

int cd_cmd_resume_read()
{
    unsigned char cmd;

    switch (D_800DEE98) {
    case 0xE6:
        cmd = 6;
        break;
    case 0xEB:
        cmd = 0x1B;
        break;
    default:
        return 0;
    }
    D_800DEE94 = 0x50;
    cd_clear_param_fifo();
    *D_80079C68 = 0;
    *D_80079C6C = cmd;
    return 1;
}

int cd_cmd_stop()
{
    switch (D_800DEE94) {
    case 3:
    case 4:
    case 5:
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB || D_800DEE94 == 3 || D_800DEE94 == 4 || D_800DEE94 == 5) {
        D_800DEE98 = D_800DEE94;
    }
    cd_clear_param_fifo();
    *D_80079C68 = 0;
    *D_80079C6C = 8;
    D_800DEE94 = 8;
    return 1;
}

int cd_cmd_mute()
{
    switch (D_800DEE94) {
    case 3:
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB || D_800DEE94 == 3) {
        D_800DEE98 = D_800DEE94;
    }
    cd_clear_param_fifo();
    *D_80079C68 = 0;
    *D_80079C6C = 0xB;
    D_800DEE94 = 0xB;
    return 1;
}

int cd_cmd_demute()
{
    switch (D_800DEE94) {
    case 3:
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB || D_800DEE94 == 3) {
        D_800DEE98 = D_800DEE94;
    }
    cd_clear_param_fifo();
    *D_80079C68 = 0;
    *D_80079C6C = 0xC;
    D_800DEE94 = 0xC;
    return 1;
}

int CdMix(p)
    unsigned char *p;
{
    if (D_800DEE94 != 0xFFFF) {
        return 0;
    }
    cd_clear_param_fifo();
    *D_80079C68 = 2;
    *D_80079C70 = p[0];
    *D_80079C74 = p[1];
    *D_80079C68 = 3;
    *D_80079C6C = p[2];
    *D_80079C70 = p[3];
    *D_80079C74 = 0x20;
    return 1;
}

/* Clears the 100-entry, 3-byte-per-entry (minute/second/sector) table at p, then starts command 0x13 */
int CdGetToc(p)
    unsigned char *p;
{
    int i;
    unsigned char *q;
    int status;

    if (D_800DEE94 != 0xFFFF) {
        return 0;
    }
    status = *D_80079C68;
    if ((status & 8) != 8) {
        return 0;
    }
    D_800DEED4 = p;
    q = p;
    for (i = 0; i < 100; i++) {
        q[i * 3] = 0;
        q[i * 3 + 1] = 0;
        q[i * 3 + 2] = 0;
    }
    cd_clear_param_fifo();
    *D_80079C68 = 0;
    D_800DEE94 = 0x13;
    *D_80079C6C = 0x13;
    return 1;
}

/* Same as above for command 0x12, with `mode` as the parameter */
int CdGetToc2(mode, p)
    int mode;
    unsigned char *p;
{
    int i;
    unsigned char *q;
    int status;

    if (D_800DEE94 != 0xFFFF) {
        return 0;
    }
    status = *D_80079C68;
    if ((status & 8) != 8) {
        return 0;
    }
    D_800DEED4 = p;
    q = p;
    for (i = 0; i < 100; i++) {
        q[i * 3] = 0;
        q[i * 3 + 1] = 0;
        q[i * 3 + 2] = 0;
    }
    cd_clear_param_fifo();
    *D_80079C68 = 0;
    *D_80079C70 = mode & 0xFF;
    D_800DEE94 = 0x12;
    *D_80079C6C = 0x12;
    return 1;
}

int cd_cmd_forward()
{
    switch (D_800DEE94) {
    case 3:
    case 5:
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    cd_clear_param_fifo();
    *D_80079C68 = 0;
    *D_80079C6C = 4;
    D_800DEE94 = 4;
    return 1;
}

int cd_cmd_backward()
{
    switch (D_800DEE94) {
    case 3:
    case 4:
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    cd_clear_param_fifo();
    *D_80079C68 = 0;
    *D_80079C6C = 5;
    D_800DEE94 = 5;
    return 1;
}

int cd_cmd_play(arg)
    unsigned char arg;
{
    switch (D_800DEE94) {
    case 4:
    case 5:
    case 0xE6:
    case 0xEB:
        if (D_800DEE9C == 0) {
            return 0;
        }
        break;
    case 3:
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    cd_clear_param_fifo(arg);
    *D_80079C68 = 0;
    if (arg != 0) {
        *D_80079C70 = arg;
    } else {
        *D_80079C70 = 0;
    }
    *D_80079C6C = 3;
    D_800DEE94 = 3;
    return 1;
}

int cd_cmd_getid(a, b)
    unsigned char *a;
    unsigned char *b;
{
    if (D_800DEE94 != 0xFFFF && D_800DEE94 != 3) {
        return 0;
    }
    D_800DEED8 = a;
    D_800DEEDC = b;
    cd_clear_param_fifo();
    *D_80079C68 = 0;
    *D_80079C6C = 0x1A;
    D_800DEE94 = 0x1A;
    return 1;
}

int cd_cmd_test(p, out)
    unsigned char *p;
    unsigned char *out;
{
    int i;
    unsigned char n;
    int status;

    if (D_800DEE94 != 0xFFFF) {
        return 0;
    }
    status = *D_80079C68;
    if ((status & 8) != 8) {
        return 0;
    }
    D_800DEEAC = out;
    D_800DEEB0 = p;
    n = p[1];
    cd_clear_param_fifo();
    *D_80079C68 = 0;
    i = 0;
    *D_80079C70 = p[0];
    for (;;) {
        if (n == 0) break;
        n--;
        *D_80079C70 = p[2 + i];
        i++;
    }
    D_800DEE94 = 0x19;
    *D_80079C6C = 0x19;
    return 1;
}

int cd_get_track_range(a, b)
    unsigned char *a;
    unsigned char *b;
{
    if (D_800DEE94 != 0xFFFF) {
        return 0;
    }
    *a = D_800DEEE2;
    *b = D_800DEEE3;
    return 1;
}

int cd_get_play_report(out)
    unsigned char *out;
{
    int i;

    switch (D_800DEE94) {
    default:
        return 0;
    case 3:
    case 4:
    case 5:
        for (i = 0; i < 8; i++) {
            out[i] = D_800DEEF8[i];
        }
        return 1;
    }
}

/* CD interrupt: acknowledge it and dispatch on the irq type (1..5) */
int cd_irq_handler()
{
    int unused[4];
    struct IntrRegs *regs = D_80079C84;
    unsigned char saved;
    volatile int i;
    unsigned char irq;

    if (!(regs->mask & 4)) {
        return 0;
    }
    D_800DEE90 = regs->stat;
    if (!(D_800DEE90 & 4)) {
        return 0;
    }
    saved = *D_80079C68 & 3;
    *D_80079C68 = 1;
    irq = *D_80079C74 & 7;
    regs->stat = -5;
    switch (irq) {
    case 1:
        cd_int1_handler();
        break;
    case 2:
        cd_int2_handler();
        break;
    case 3:
        cd_int3_handler();
        break;
    case 4:
        cd_int4_handler();
        break;
    case 5:
        cd_int5_handler();
        break;
    }
    *D_80079C68 = 1;
    *D_80079C74 = 7;
    for (i = 0; i < 4; i++) {
        *(volatile int *)0 = i;
    }
    *D_80079C68 = saved;
    return 1;
}

/* DMA3 (CD) interrupt */
int cd_dma_irq_handler()
{
    int v;

    if (!(D_80079C84->mask & 8)) {
        return 0;
    }
    D_800DEE90 = D_80079C84->stat;
    if (!(D_800DEE90 & 8)) {
        return 0;
    }
    D_80079C84->stat = -9;
    v = *D_80079C7C;
    v = (v & 0xFFFFFF) | 0x88000000;
    *D_80079C7C = v;
    if (--D_800DEEB8 == 0) {
        func_8005ABD0(0xF0000003, 0x10);
    }
    D_800DEEA0 = 0;
    return 1;
}

void cd_irq_return()
{
    func_8005ABE0();
}

void cd_irq_return2()
{
    func_8005ABE0();
}

void cd_enable_irqs_init()
{
    *D_80079C68 = 1;
    *D_80079C70 = 0x1F;
}

void cd_ack_irq_flags_init()
{
    volatile int i;

    *D_80079C68 = 1;
    *D_80079C74 = 0x1F;
    for (i = 0; i < 4; i++) {
        *(volatile int *)0 = i;
    }
}

/* CD "acknowledge" (INT3) handler: reads the first response byte and advances the command */
void cd_int3_handler()
{
    unsigned char r;

    if (D_800DEE94 == 0x10) {
        cd_getlocl_result();
    } else if (D_800DEE94 == 0x11) {
        cd_getlocp_result();
    } else {
        r = *D_80079C6C;
        D_800DEF00 = r;
        switch (D_800DEE94) {
        case 0xF2:
            cd_start_seek(0);
            break;
        case 0xE2:
            cd_start_seek(1);
            break;
        case 0xF6:
        case 0xE6:
        case 0xFB:
        case 0xEB:
            D_800DEE9C = 1;
            break;
        case 5:
        case 3:
        case 4:
            D_800DEE9C = 1;
            break;
        case 1:
            cd_getstat_result(r);
            break;
        case 0xF:
            cd_getparam_result(r);
            break;
        case 0xFE:
        case 0xEE:
            cd_start_read(r);
            break;
        case 0x50:
            cd_resume_done(r);
            break;
        case 0xB:
        case 0xC:
            cd_mute_done(r);
            break;
        case 0xF14:
            cd_toc_end_result(r);
            break;
        case 0x14:
            cd_toc_gettd_result(r);
            break;
        case 0xE:
        case 0x17:
            cd_setmode_done(r);
            break;
        case 0x13:
            cd_toc_gettn_result(r);
            break;
        case 0x19:
            cd_test_result(r);
            break;
        case 0xFFFF:
            func_8005ABD0(0xF0000003, 0x200);
            break;
        case 7:
        case 9:
        case 0x15:
        case 0x1A:
        case 0xCCC:
            return;
        case 8:
        case 0x12:
        case 0x16:
        case 0xFFF:
        case 0xDDD:
            break;
        }
    }
}

/* CD "complete" (INT2) handler */
void cd_int2_handler()
{
    unsigned char r;
    int i;

    r = *D_80079C6C;
    if (D_800DEE94 == 0x12) {
        cd_toc_start_gettd();
        return;
    }
    switch (D_800DEE94) {
    case 0x16:
    case 9:
    case 0x15:
    case 8:
        if (D_800DEE98 == 0xE6 || D_800DEE98 == 0xEB || D_800DEE98 == 3 || D_800DEE98 == 4 || D_800DEE98 == 5) {
            D_800DEE98 = 0xFFFF;
        }
        D_800DEE94 = 0xFFFF;
        func_8005ABD0(0xF0000003, 0x20);
        return;
    case 0xFFF:
        D_800DEE94 = 0xFFFF;
        func_8005ABD0(0xF0000003, 0x20);
        return;
    case 0xDDD:
        D_800DEEEC = 0;
        D_800DEE94 = 0xFFFF;
        func_8005ABD0(0xF0000003, 0x8000);
        return;
    case 0xCCC:
        D_800DEEE8 = 1;
        D_800DEE94 = 0xFFFF;
        break;
    case 0x1A:
        D_800DEED8[0] = r;
        for (i = 1; i < 8; i++)
            D_800DEED8[i] = *D_80079C6C;
        D_800DEE94 = 0xFFFF;
        func_8005ABD0(0xF0000003, 0x20);
        return;
    case 0xFFFF:
        func_8005ABD0(0xF0000003, 0x200);
        return;
    default:
        D_800DEE94 = 0xFFFF;
        func_8005ABD0(0xF0000003, 0x20);
        return;
    }
}

/* CD "disk error" (INT5) handler. The three dead locals only size the frame (0x28);
 * D_800DEE94 is promoted to a register, so the resume-command copy is a direct assignment. */
void cd_int5_handler()
{
    int unused1;
    int unused2;
    int unused3;
    volatile int i;

    D_800DEEE0 = *D_80079C6C;
    D_800DEEE1 = *D_80079C6C;
    if (D_800DEE94 == 0x1A) {
        D_800DEEDC[0] = D_800DEEE0;
        D_800DEEDC[1] = D_800DEEE1;
        for (i = 2; i < 4; i++) {
            D_800DEEDC[i] = *D_80079C6C;
        }
        D_800DEE98 = 0xFFFF;
        D_800DEE94 = 0xFFFF;
        func_8005ABD0(0xF0000003, 0x8000);
        return;
    }
    if (D_800DEE94 == 0xCCC) {
        D_800DEEE8 = 2;
        D_800DEE94 = 0xFFFF;
        return;
    }
    D_800DEEEC = 0;
    D_800DEE94 = D_800DEE98;
    D_800DEE98 = 0xFFFF;
    func_8005ABD0(0xF0000003, 0x8000);
}

/* CD "data ready" (INT1) handler */
void cd_int1_handler()
{
    unsigned char r;

    r = *D_80079C6C;
    D_800DEF00 = r;
    if (D_800DEE94 == 0xF6 || D_800DEE94 == 0xFB || D_800DEE98 == 0xF6 || D_800DEE98 == 0xFB) {
        cd_read_sector_ready();
        return;
    }
    if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB || D_800DEE98 == 0xE6 || D_800DEE98 == 0xEB) {
        cd_read2_ready();
        return;
    }
    if (D_800DEE94 == 3 || D_800DEE94 == 4 || D_800DEE94 == 5 || D_800DEE94 == 9 || D_800DEE94 == 0xFFFF) {
        cd_report_ready(r);
        return;
    }
    func_8005ABD0(0xF0000003, 0x200);
}

/* CD "data end" (INT4) handler */
void cd_int4_handler()
{
    if (D_800DEE94 == 0xF6 || D_800DEE94 == 0xFB || D_800DEE98 == 0xF6 || D_800DEE98 == 0xFB) {
        if (D_800DEEB8 >= 0) {
            func_8005ABD0(0xF0000003, 0x80);
        }
        if (D_800DEE94 == 0xF6 || D_800DEE94 == 0xFB) {
            D_800DEE94 = 0xFFFF;
        } else {
            D_800DEE98 = 0xFFFF;
        }
    }
    if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB || D_800DEE98 == 0xE6 || D_800DEE98 == 0xEB) {
        func_8005ABD0(0xF0000003, 0x80);
        if (D_800DEE94 == 0xE6 || D_800DEE94 == 0xEB) {
            D_800DEE94 = 0xFFFF;
        } else {
            D_800DEE98 = 0xFFFF;
        }
    }
    if (D_800DEE94 == 3 || D_800DEE94 == 4 || D_800DEE94 == 5) {
        func_8005ABD0(0xF0000003, 0x80);
        D_800DEE94 = 0xFFFF;
        return;
    }
    if (D_800DEE94 == 0xFFFF) {
        func_8005ABD0(0xF0000003, 0x200);
        return;
    }
    func_8005ABD0(0xF0000003, 0x200);
}

void cd_start_seek(which)
    int which;
{
    if (which == 0) {
        D_800DEE94 = 0x15;
    } else {
        D_800DEE94 = 0x16;
    }
    cd_clear_param_fifo();
    *D_80079C68 = 0;
    *D_80079C6C = D_800DEE94;
}

void cd_getlocl_result()
{
    int i;

    D_800DEED0[0] = *D_80079C6C;
    D_800DEED0[1] = *D_80079C6C;
    D_800DEED0[2] = *D_80079C6C;
    for (i = 0; i < 5; i++)
        *D_80079C6C;
    if (D_800DEE98 != 0xFFFF) {
        D_800DEE94 = D_800DEE98;
        D_800DEE98 = 0xFFFF;
    } else {
        D_800DEE94 = 0xFFFF;
    }
    func_8005ABD0(0xF0000003, 0x20);
}

void cd_getlocp_result()
{
    int i;
    unsigned char *p;

    i = 0;
    p = D_800DEF04;
    do {
        i += 4;
        p[0] = *D_80079C6C;
        p[1] = *D_80079C6C;
        p[2] = *D_80079C6C;
        p[3] = *D_80079C6C;
        p += 4;
    } while (i != 8);
    if (D_800DEE98 != 0xFFFF) {
        D_800DEE94 = D_800DEE98;
        D_800DEE98 = 0xFFFF;
    } else {
        D_800DEE94 = 0xFFFF;
    }
    func_8005ABD0(0xF0000003, 0x20);
}

void cd_getstat_result(r)
    unsigned char r;
{
    *D_800DEEA4 = r;
    D_800DEE94 = 0xFFFF;
    func_8005ABD0(0xF0000003, 0x20);
}

void cd_getparam_result()
{
    int i;

    i = 0;
    *D_800DEEA8 = *D_80079C6C;
    do {
        *D_80079C6C;
        i++;
    } while (i != 3);
    D_800DEE94 = 0xFFFF;
    func_8005ABD0(0xF0000003, 0x20);
}

void cd_start_read()
{
    cd_clear_param_fifo();
    *D_80079C68 = 0;
    if (!(D_800DEEC4 & 0x100)) {
        if (D_800DEE94 == 0xFE) {
            D_800DEE94 = 0xF6;
        } else {
            D_800DEE94 = 0xE6;
        }
        *D_80079C6C = 6;
        return;
    }
    if (D_800DEE94 == 0xFE) {
        D_800DEE94 = 0xFB;
    } else {
        D_800DEE94 = 0xEB;
    }
    *D_80079C6C = 0x1B;
}

void cd_read_sector_ready()
{
    if (D_800DEEB4 > 0) {
        D_800DEEC0 = D_800DEEBC;
        D_800DEEB4--;
        cd_clear_param_fifo();
        *D_80079C68 = 0;
        *D_80079C68;
        *D_80079C74 = 0;
        *D_80079C74;
        *D_80079C68 = 0;
        *D_80079C74 = 0x80;
        *D_80079C60 = 0x20943;
        *D_80079C64 = 0x132C;
        cdlib_dma_start(D_800DEEBC, D_800DEEC8);
        D_800DEEBC += D_800DEEC8 * 4;
        if (D_800DEEB4 == 0) {
            cd_clear_param_fifo();
            *D_80079C68 = 0;
            D_800DEE94 = 0xFFF;
            *D_80079C6C = 9;
        }
    } else if (D_800DEEB4 == 0) {
        D_800DEEB4 -= 1;
    }
}

void cd_read2_ready()
{
    func_8005ABD0(0xF0000003, 0x40);
}

/* r, then the next seven bytes from the CD-ROM register, into the result buffer (a plain loop:
 * uopt unrolls it by 4, peeling i = 1..3, and its dead unrolled start index survives as li $a0,4) */
void cd_report_ready(r)
    unsigned char r;
{
    int i;

    D_800DEEF8[0] = r;
    for (i = 1; i < 8; i++) {
        D_800DEEF8[i] = *D_80079C6C;
    }
    func_8005ABD0(0xF0000003, 0x40);
}

void cd_test_result(r)
    unsigned char r;
{
    unsigned char n;
    int i;

    D_800DEEAC[0] = r;
    n = D_800DEEAC[1] - 1;
    i = 0;
    for (;;) {
        if (n == 0) break;
        D_800DEEAC[i + 2] = *D_80079C6C;
        n--;
        i++;
    }
    D_800DEE94 = 0xFFFF;
    func_8005ABD0(0xF0000003, 0x20);
}

void cd_mute_done()
{
    D_800DEE94 = D_800DEE98;
    D_800DEE98 = 0xFFFF;
    func_8005ABD0(0xF0000003, 0x20);
}

void cd_setmode_done()
{
    D_800DEE94 = D_800DEE98;
    func_8005ABD0(0xF0000003, 0x20);
}

void cd_resume_done()
{
    D_800DEE94 = D_800DEE98;
    D_800DEE98 = 0xFFFF;
    func_8005ABD0(0xF0000003, 0x20);
}

void cd_toc_start_gettd()
{
    int status;

    status = *D_80079C68;
    if ((status & 8) != 8) {
        cdlib_nop();
        return;
    }
    D_800DEE94 = 0xF14;
    cd_clear_param_fifo();
    *D_80079C68 = 0;
    *D_80079C70 = 0;
    *D_80079C6C = 0x14;
}

void cd_toc_end_result()
{
    D_800DEED4[0] = *D_80079C6C;
    D_800DEED4[1] = *D_80079C6C;
    cd_clear_param_fifo();
    *D_80079C68 = 0;
    D_800DEE94 = 0x13;
    *D_80079C6C = 0x13;
}

/* NON_MATCHING: 62/70 (was 64): ROM keeps the BCD value in $v1 (andi at the assignment, no re-narrowing, v=$3 b=$4 w=$5 st=$6 in definition order) with 4 stack words; ours puts v in $4 and re-narrows it for the +1; size 0x108 vs 0x118 */
void cd_toc_gettn_result()
{
    unsigned char a, b, v;
    unsigned char bcd;

    a = *D_80079C6C;
    v = ((a >> 4) * 10 & 0xFF) + (a & 0xF);
    D_800DEEE2 = v;
    b = *D_80079C6C;
    D_800DEEE3 = ((b >> 4) * 10 & 0xFF) + (b & 0xF);
    if ((*D_80079C68 & 8) != 8) {
        D_800DEEE4 = v;
        cdlib_nop();
        return;
    }
    D_800DEEE4 = v + 1;
    bcd = (unsigned char)(v / 10 << 4) + v % 10;
    cd_clear_param_fifo();
    *D_80079C68 = 0;
    *D_80079C70 = bcd;
    D_800DEE94 = 0x14;
    *D_80079C6C = 0x14;
}

void cd_toc_gettd_result()
{
    int st;
    unsigned char bcd;

    if (D_800DEEE4 == D_800DEEE3 + 2) {
        D_800DEED4[0] = *D_80079C6C;
        D_800DEED4[1] = *D_80079C6C;
    } else {
        D_800DEED4[D_800DEEE4 * 3 - 3] = *D_80079C6C;
        D_800DEED4[D_800DEEE4 * 3 - 2] = *D_80079C6C;
    }
    if ((unsigned)(D_800DEEE3 + 1) < D_800DEEE4) {
        D_800DEE94 = 0xFFFF;
        func_8005ABD0(0xF0000003, 0x20);
        return;
    }
    st = *D_80079C68;
    if ((st & 8) != 8) {
        cdlib_nop();
        return;
    }
    bcd = (unsigned char)(D_800DEEE4 / 10 << 4) + D_800DEEE4 % 10;
    if (D_800DEEE4 == D_800DEEE3 + 1) {
        bcd = 0;
    }
    D_800DEEE4++;
    cd_clear_param_fifo();
    *D_80079C68 = 0;
    *D_80079C70 = bcd;
    D_800DEE94 = 0x14;
    *D_80079C6C = 0x14;
}

void cdlib_dma_start(addr, size)
    int addr;
    int size;
{
    int v;

    v = *D_80079C7C;
    v = (v & 0xFFFFFF) | 0x880000;
    *D_80079C7C = v;
    v = *D_80079C78;
    v |= 0x8000;
    *D_80079C78 = v;
    D_80079C80->madr = addr;
    D_80079C80->bcr = size | 0x10000;
    D_80079C80->chcr = 0x11000000;

}

void cdlib_nop()
{
}

void cd_clear_param_fifo()
{
    volatile int i;

    *D_80079C68 = 1;
    *D_80079C74 = 0x40;
    for (i = 0; i < 4; i++) {
        *(volatile int *)0 = i;
    }
}
