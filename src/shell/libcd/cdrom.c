/*
 * shell/libetc: CD-ROM driver of Sony's libcd (cdrom.c/intr.c); VSync (vsync.c) follows
 * in its own object, vsync.c.
 * cd_reg0..C5C are the four CD controller registers (index/status, command/response,
 * parameter/irq-enable, request/irq-flag...), cd_cmd is the command in progress
 * (0xFFFF = idle), cd_cmd_resume the command to resume after a nested one, cd_ready_flag the
 * "ready" flag. The command senders (func_800574xx..func_800583xx) start a CD command and
 * the interrupt handlers cd_int3_handler / cd_int2_handler / cd_int5_handler / cd_int1_handler /
 * cd_int4_handler (dispatched from cd_irq_handler, the CD IRQ) finish it and post the event
 * through B_DeliverEvent (DeliverEvent).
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

extern void printf();
extern void SYS_ExitCriticalSection();
extern void B_DeliverEvent();
extern void B_ReturnFromException();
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
#if defined(SHELL_V20) || defined(SHELL_V1X)
extern void cd_cmd18_result();
#endif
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
#if !defined(SHELL_V20) && !defined(SHELL_V1X)     /* (for cd_ack_irq_flags to cd_cmd_readtoc) */
static volatile unsigned char *cd_reg0 = (volatile unsigned char *)0x1F801800;  /* CD index */
static volatile unsigned char *cd_reg1 = (volatile unsigned char *)0x1F801801;
static volatile unsigned char *cd_reg2 = (volatile unsigned char *)0x1F801802;
static volatile unsigned char *cd_reg3 = (volatile unsigned char *)0x1F801803;
#endif
static int *cd_delay_reg = (int *)0x1F801018;     /* CD delay */
static int *cd_com_delay_reg = (int *)0x1F801020;     /* common delay */
static volatile unsigned char *cd_reg0_b = (volatile unsigned char *)0x1F801800;
static volatile unsigned char *cd_reg1_b = (volatile unsigned char *)0x1F801801;
static volatile unsigned char *cd_reg2_b = (volatile unsigned char *)0x1F801802;
static volatile unsigned char *cd_reg3_b = (volatile unsigned char *)0x1F801803;
static int *cd_dpcr_reg = (int *)0x1F8010F0;     /* DMA control */
static int *cd_dicr_reg = (int *)0x1F8010F4;     /* DMA interrupt */
static struct DmaChan *cd_dma3_regs = (struct DmaChan *)0x1F8010B0;   /* DMA channel 3 (CD) */
static struct IntrRegs *cd_intr_regs = (struct IntrRegs *)0x1F801070;
extern volatile int vsync_count;    /* VSync counter, incremented by the vblank interrupt */
static int cd_irq_stat;
static int cd_cmd;
static int cd_cmd_resume;
static int cd_ready_flag;
static int cd_sector_dma_busy;
static unsigned char *cd_getstat_out;
static unsigned char *cd_getparam_out;
static unsigned char *cd_test_out;
static unsigned char *cd_test_param;
static int cd_read_sectors_left;
static int cd_dma_pending;
static int cd_read_dest;
static int cd_read_last_dest;
static int cd_read_mode;
static int cd_read_sector_words;
static int cd_unused_800deecc;            /* unreferenced */
static unsigned char *cd_getlocl_out;
static unsigned char *cd_toc_out;
#if defined(SHELL_V20) || defined(SHELL_V1X)
static unsigned char *cd_cmd18_out;       /* (v2.0) read only, by cd_cmd18_result */
#endif
static unsigned char *cd_getid_out;
static unsigned char *cd_getid_out2;
static unsigned char cd_error_code0;
static unsigned char cd_error_code1;
static unsigned char cd_toc_first_track;
static unsigned char cd_toc_last_track;
static unsigned char cd_toc_cur_track;
static int cd_init_result;
static int cd_toc_busy;
static int cd_unused_800deef0;
#if !defined(SHELL_V20) && !defined(SHELL_V1X)
static int cd_unused_800deef4;            /* unreferenced */
#endif
static unsigned char cd_report_buf[8];
static unsigned char cd_last_stat;
static unsigned char *cd_getlocp_out;

/* (cd_ack_irq_flags to cd_cmd_readtoc came after v2.0) */
#if !defined(SHELL_V20) && !defined(SHELL_V1X)
void cd_ack_irq_flags()
{
    int i;

    *cd_reg0 = 1;
    *cd_reg3 = 0x1F;
    for (i = 0; i < 4; i++) {
        *(int *)0 = i;
    }
}

void cd_irq_enable_1f()
{
    *cd_reg0 = 1;
    *cd_reg2 = 0x1F;
}

void cd_irq_enable_18()
{
    *cd_reg0 = 1;
    *cd_reg2 = 0x18;
}

/* NON_MATCHING: 2/29: only the status spill slot differs (ROM sp+28, ours sp+24 at the same frame size 40); raw read into a local first and the compiled-out `if (status == 0) ;` rank raw/status above the register pointers, as in the ROM. The response byte is a third variable (ROM: raw $v0, status $v1, response $a0): with an `int r` local the words and registers all match but r's home ranks status's 4th (sp+24); with the response reusing raw the slot is right (sp+28) but raw takes $v1 and status becomes $a3 with an extra `addu $a3,$v0` copy; a dead local moves the spill to sp+28 but grows the frame to 0x30 (the unused-uopt-homes card: atoi, bp_cmd, card_mount). All six declaration orders and dead locals in every position tried */
int cd_wait_response()
{
    int r, raw, status;

    do {
        *cd_reg0 = 1;
        raw = *cd_reg3;
        status = raw & 7;
        if (status == 0) ;
    } while (status == 0);
    cd_ack_irq_flags();
    r = *cd_reg1;
    if (status == 5) {
        return -1;
    }
    return r;
}

/* NON_MATCHING: 2/29: same residue as cd_wait_response (status spill slot sp+28 vs sp+24) */
int cd_wait_response2()
{
    int r, raw, status;

    do {
        *cd_reg0 = 1;
        raw = *cd_reg3;
        status = raw & 7;
        if (status == 0) ;
    } while (status == 0);
    cd_ack_irq_flags();
    r = *cd_reg1;
    if (status == 5) {
        return -1;
    }
    return r;
}

int cd_cmd_readtoc()
{
    int r;

    cd_irq_enable_18();
    *cd_reg0 = 0;
    *cd_reg1 = 0x1E;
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
#endif

void CD_init()
{
    int v;

    cd_init_result = 0;
    cd_toc_busy = 0;
    cd_unused_800deef0 = 0;
    cd_intr_regs->mask = cd_intr_regs->mask & ~4;
    cd_intr_regs->mask = cd_intr_regs->mask & ~8;
    cd_intr_regs->stat = -5;
    cd_intr_regs->stat = -9;
    *cd_dpcr_reg = 0x9099;
    v = *cd_dicr_reg;
    v = (v & 0xFFFFFF) | 0x88000000;
    *cd_dicr_reg = v;
    cd_cmd_resume = 0xFFFF;
    cd_cmd = 0xCCC;
    cd_sector_dma_busy = 0;
    cd_ready_flag = 0;
    cd_ack_irq_flags_init();
    cd_enable_irqs_init();
    cd_intr_regs->stat = -5;
    cd_intr_regs->mask = cd_intr_regs->mask | 4;
    cd_intr_regs->mask = cd_intr_regs->mask | 8;
    SYS_ExitCriticalSection();
    cd_cmd = 0xFFFF;
}

void cd_get_error(a, b)
    unsigned char *a;
    unsigned char *b;
{
    *a = cd_error_code0;
    *b = cd_error_code1;
}

/* CdlSetloc-style commands: 3 parameter bytes from `p` */
int cd_cmd_seekl(p)
    unsigned char *p;
{
    int status;

    switch (cd_cmd) {
    case 0xE6:
    case 0xEB:
        if (cd_ready_flag == 0) {
            return 0;
        }
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    status = *cd_reg0_b;
    if ((status & 8) != 8) {
        return 0;
    }
    if (cd_cmd == 0xE6 || cd_cmd == 0xEB) {
        cd_cmd_resume = cd_cmd;
    }
    cd_clear_param_fifo(cd_cmd, p);
    *cd_reg0_b = 0;
    *cd_reg2_b = p[0];
    *cd_reg2_b = p[1];
    *cd_reg2_b = p[2];
    *cd_reg1_b = 2;
    cd_cmd = 0xF2;
    return 1;
}

int cd_cmd_seekp(p)
    unsigned char *p;
{
    int status;

    switch (cd_cmd) {
    case 3:
    case 4:
    case 5:
    case 0xE6:
    case 0xEB:
        if (cd_ready_flag == 0) {
            return 0;
        }
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    status = *cd_reg0_b;
    if ((status & 8) != 8) {
        return 0;
    }
    if (cd_cmd == 0xE6 || cd_cmd == 0xEB || cd_cmd == 3 || cd_cmd == 4 || cd_cmd == 5) {
        cd_cmd_resume = cd_cmd;
    }
    cd_clear_param_fifo(cd_cmd, p);
    *cd_reg0_b = 0;
    *cd_reg2_b = p[0];
    *cd_reg2_b = p[1];
    *cd_reg2_b = p[2];
    *cd_reg1_b = 2;
    cd_cmd = 0xE2;
    return 1;
}

int cd_cmd_getlocl(p)
    unsigned char *p;
{
    switch (cd_cmd) {
    case 0xE6:
    case 0xEB:
        if (cd_ready_flag == 0) {
            return 0;
        }
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    if (cd_cmd == 0xE6 || cd_cmd == 0xEB) {
        cd_cmd_resume = cd_cmd;
    }
    cd_getlocl_out = p;
    *cd_reg0_b = 0;
    *cd_reg1_b = 0x10;
    cd_cmd = 0x10;
    return 1;
}

int cd_cmd_getlocp(p)
    unsigned char *p;
{
    int ret = 1;

    if (cd_cmd == 0xE6 || cd_cmd == 0xEB) {
        cd_cmd_resume = cd_cmd;
    }
    cd_getlocp_out = p;
    cd_clear_param_fifo();
    *cd_reg0_b = 0;
    *cd_reg1_b = 0x11;
    cd_cmd = 0x11;
    return ret;
}

int cd_cmd_getstat(p)
    unsigned char *p;
{
    if (cd_cmd != 0xFFFF && cd_cmd != 3) {
        *p = cd_last_stat;
        return 0;
    }
    cd_getstat_out = p;
    cd_clear_param_fifo();
    *cd_reg0_b = 0;
    *cd_reg1_b = 1;
    cd_cmd = 1;
    return 1;
}

int cd_cmd_getparam(p)
    unsigned char *p;
{
    if (cd_cmd != 0xFFFF) {
        return 0;
    }
    cd_getparam_out = p;
    cd_clear_param_fifo();
    *cd_reg0_b = 0;
    cd_cmd = 0xF;
    *cd_reg1_b = 0xF;
    return 1;
}

int CdRead(n, addr, mode)
    unsigned char n;
    int addr;
    int mode;
{
    int status;
    int cnt;

    if (cd_cmd != 0xFFFF || n == 0) {
        return 0;
    }
    cnt = n;
    cd_read_sectors_left = cnt;
    cd_read_dest = addr;
    cd_read_mode = mode;
    cd_ready_flag = 0;
    cd_dma_pending = cnt;
    if (mode & 0x10) {
        cd_read_sector_words = 0x246;
    } else if (mode & 0x20) {
        cd_read_sector_words = 0x249;
    } else {
        cd_read_sector_words = 0x200;
    }
    status = *cd_reg0_b;
    if ((status & 8) != 8) {
        return 0;
    }
    cd_clear_param_fifo(n);
    *cd_reg0_b = 0;
    *cd_reg2_b = mode & 0xFF;
    cd_cmd = 0xFE;
    *cd_reg1_b = 0xE;
    return 1;
}

int CdRead2(mode)
    int mode;
{
    int status;

    if (cd_cmd != 0xFFFF) {
        return 0;
    }
    cd_read_mode = mode;
    cd_sector_dma_busy = 0;
    cd_ready_flag = 0;
    if (mode & 0x10) {
        cd_read_sector_words = 0x246;
    } else if (mode & 0x20) {
        cd_read_sector_words = 0x249;
    } else {
        cd_read_sector_words = 0x200;
    }
    status = *cd_reg0_b;
    if ((status & 8) != 8) {
        return 0;
    }
    cd_clear_param_fifo();
    *cd_reg0_b = 0;
    *cd_reg2_b = mode & 0xFF;
    cd_cmd = 0xEE;
    *cd_reg1_b = 0xE;
    return 1;
}

int CdGetSector(a)
    int a;
{
    if (cd_cmd != 0xEB && cd_cmd != 0xE6 && cd_cmd_resume != 0xEB && cd_cmd_resume != 0xE6) {
        return 0;
    }
    if (cd_sector_dma_busy != 0) {
        return 0;
    }
    cd_dma_pending = 1;
    cd_sector_dma_busy = 1;
    cd_clear_param_fifo();
    *cd_reg0_b = 0;
    *cd_reg0_b;
    *cd_reg3_b = 0;
    *cd_reg3_b;
    *cd_reg0_b = 0;
    *cd_reg3_b = 0x80;
    *cd_delay_reg = 0x20943;
    *cd_com_delay_reg = 0x132C;
    cdlib_dma_start(a, cd_read_sector_words);
    return 1;
}

int cd_cmd_setmode(mode)
    int mode;
{
    int status;

    if (cd_cmd != 0xFFFF && cd_cmd != 3) {
        return 0;
    }
    cd_read_mode = mode;
    status = *cd_reg0_b;
    if ((status & 8) != 8) {
        return 0;
    }
    cd_clear_param_fifo();
    *cd_reg0_b = 0;
    *cd_reg2_b = mode & 0xFF;
    cd_cmd_resume = cd_cmd;
    *cd_reg1_b = 0xE;
    cd_cmd = 0xE;
    return 1;
}

int cd_cmd_standby()
{
    if (cd_cmd != 0xFFFF) {
        return 0;
    }
    cd_clear_param_fifo();
    *cd_reg0_b = 0;
    cd_cmd = 7;
    *cd_reg1_b = 7;
    return 1;
}

int cd_cmd_pause()
{
    switch (cd_cmd) {
    case 3:
    case 4:
    case 5:
    case 0xE6:
    case 0xEB:
        if (cd_ready_flag == 0) {
            return 0;
        }
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    if (cd_cmd == 0xE6 || cd_cmd == 0xEB || cd_cmd == 3 || cd_cmd == 4 || cd_cmd == 5) {
        cd_cmd_resume = cd_cmd;
    }
    cd_clear_param_fifo();
    *cd_reg0_b = 0;
    *cd_reg1_b = 9;
    cd_cmd = 9;
    return 1;
}

int cd_cmd_resume_read()
{
    unsigned char cmd;

    switch (cd_cmd_resume) {
    case 0xE6:
        cmd = 6;
        break;
    case 0xEB:
        cmd = 0x1B;
        break;
    default:
        return 0;
    }
    cd_cmd = 0x50;
    cd_clear_param_fifo();
    *cd_reg0_b = 0;
    *cd_reg1_b = cmd;
    return 1;
}

int cd_cmd_stop()
{
    switch (cd_cmd) {
    case 3:
    case 4:
    case 5:
    case 0xE6:
    case 0xEB:
        if (cd_ready_flag == 0) {
            return 0;
        }
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    if (cd_cmd == 0xE6 || cd_cmd == 0xEB || cd_cmd == 3 || cd_cmd == 4 || cd_cmd == 5) {
        cd_cmd_resume = cd_cmd;
    }
    cd_clear_param_fifo();
    *cd_reg0_b = 0;
    *cd_reg1_b = 8;
    cd_cmd = 8;
    return 1;
}

int cd_cmd_mute()
{
    switch (cd_cmd) {
    case 3:
    case 0xE6:
    case 0xEB:
        if (cd_ready_flag == 0) {
            return 0;
        }
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    if (cd_cmd == 0xE6 || cd_cmd == 0xEB || cd_cmd == 3) {
        cd_cmd_resume = cd_cmd;
    }
    cd_clear_param_fifo();
    *cd_reg0_b = 0;
    *cd_reg1_b = 0xB;
    cd_cmd = 0xB;
    return 1;
}

int cd_cmd_demute()
{
    switch (cd_cmd) {
    case 3:
    case 0xE6:
    case 0xEB:
        if (cd_ready_flag == 0) {
            return 0;
        }
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    if (cd_cmd == 0xE6 || cd_cmd == 0xEB || cd_cmd == 3) {
        cd_cmd_resume = cd_cmd;
    }
    cd_clear_param_fifo();
    *cd_reg0_b = 0;
    *cd_reg1_b = 0xC;
    cd_cmd = 0xC;
    return 1;
}

int CdMix(p)
    unsigned char *p;
{
    if (cd_cmd != 0xFFFF) {
        return 0;
    }
    cd_clear_param_fifo();
    *cd_reg0_b = 2;
    *cd_reg2_b = p[0];
    *cd_reg3_b = p[1];
    *cd_reg0_b = 3;
    *cd_reg1_b = p[2];
    *cd_reg2_b = p[3];
    *cd_reg3_b = 0x20;
    return 1;
}

/* Clears the 100-entry, 3-byte-per-entry (minute/second/sector) table at p, then starts command 0x13 */
int CdGetToc(p)
    unsigned char *p;
{
    int i;
    unsigned char *q;
    int status;

    if (cd_cmd != 0xFFFF) {
        return 0;
    }
    status = *cd_reg0_b;
    if ((status & 8) != 8) {
        return 0;
    }
    cd_toc_out = p;
    q = p;
    for (i = 0; i < 100; i++) {
        q[i * 3] = 0;
        q[i * 3 + 1] = 0;
        q[i * 3 + 2] = 0;
    }
    cd_clear_param_fifo();
    *cd_reg0_b = 0;
    cd_cmd = 0x13;
    *cd_reg1_b = 0x13;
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

    if (cd_cmd != 0xFFFF) {
        return 0;
    }
    status = *cd_reg0_b;
    if ((status & 8) != 8) {
        return 0;
    }
    cd_toc_out = p;
    q = p;
    for (i = 0; i < 100; i++) {
        q[i * 3] = 0;
        q[i * 3 + 1] = 0;
        q[i * 3 + 2] = 0;
    }
    cd_clear_param_fifo();
    *cd_reg0_b = 0;
    *cd_reg2_b = mode & 0xFF;
    cd_cmd = 0x12;
    *cd_reg1_b = 0x12;
    return 1;
}

int cd_cmd_forward()
{
    switch (cd_cmd) {
    case 3:
    case 5:
    case 0xE6:
    case 0xEB:
        if (cd_ready_flag == 0) {
            return 0;
        }
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    cd_clear_param_fifo();
    *cd_reg0_b = 0;
    *cd_reg1_b = 4;
    cd_cmd = 4;
    return 1;
}

int cd_cmd_backward()
{
    switch (cd_cmd) {
    case 3:
    case 4:
    case 0xE6:
    case 0xEB:
        if (cd_ready_flag == 0) {
            return 0;
        }
        break;
    case 0xFFFF:
        break;
    default:
        return 0;
    }
    cd_clear_param_fifo();
    *cd_reg0_b = 0;
    *cd_reg1_b = 5;
    cd_cmd = 5;
    return 1;
}

int cd_cmd_play(arg)
    unsigned char arg;
{
    switch (cd_cmd) {
    case 4:
    case 5:
    case 0xE6:
    case 0xEB:
        if (cd_ready_flag == 0) {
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
    *cd_reg0_b = 0;
    if (arg != 0) {
        *cd_reg2_b = arg;
    } else {
        *cd_reg2_b = 0;
    }
    *cd_reg1_b = 3;
    cd_cmd = 3;
    return 1;
}

int cd_cmd_getid(a, b)
    unsigned char *a;
    unsigned char *b;
{
    if (cd_cmd != 0xFFFF && cd_cmd != 3) {
        return 0;
    }
    cd_getid_out = a;
    cd_getid_out2 = b;
    cd_clear_param_fifo();
    *cd_reg0_b = 0;
    *cd_reg1_b = 0x1A;
    cd_cmd = 0x1A;
    return 1;
}

int cd_cmd_test(p, out)
    unsigned char *p;
    unsigned char *out;
{
    int i;
    unsigned char n;
    int status;

    if (cd_cmd != 0xFFFF) {
        return 0;
    }
    status = *cd_reg0_b;
    if ((status & 8) != 8) {
        return 0;
    }
    cd_test_out = out;
    cd_test_param = p;
    n = p[1];
    cd_clear_param_fifo();
    *cd_reg0_b = 0;
    i = 0;
    *cd_reg2_b = p[0];
    for (;;) {
        if (n == 0) break;
        n--;
        *cd_reg2_b = p[2 + i];
        i++;
    }
    cd_cmd = 0x19;
    *cd_reg1_b = 0x19;
    return 1;
}

int cd_get_track_range(a, b)
    unsigned char *a;
    unsigned char *b;
{
    if (cd_cmd != 0xFFFF) {
        return 0;
    }
    *a = cd_toc_first_track;
    *b = cd_toc_last_track;
    return 1;
}

int cd_get_play_report(out)
    unsigned char *out;
{
    int i;

    switch (cd_cmd) {
    default:
        return 0;
    case 3:
    case 4:
    case 5:
        for (i = 0; i < 8; i++) {
            out[i] = cd_report_buf[i];
        }
        return 1;
    }
}

/* CD interrupt: acknowledge it and dispatch on the irq type (1..5) */
int cd_irq_handler()
{
    int unused[4];
    struct IntrRegs *regs = cd_intr_regs;
#ifndef SHELL_V1X
    unsigned char saved;
#endif
    volatile int i;
    unsigned char irq;

    if (!(regs->mask & 4)) {
        return 0;
    }
    cd_irq_stat = regs->stat;
    if (!(cd_irq_stat & 4)) {
        return 0;
    }
#ifndef SHELL_V1X   /* (v1.x: the index register is not saved and restored) */
    saved = *cd_reg0_b & 3;
#endif
    *cd_reg0_b = 1;
    irq = *cd_reg3_b & 7;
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
    *cd_reg0_b = 1;
    *cd_reg3_b = 7;
    for (i = 0; i < 4; i++) {
        *(volatile int *)0 = i;
    }
#ifndef SHELL_V1X
    *cd_reg0_b = saved;
#endif
    return 1;
}

/* DMA3 (CD) interrupt */
int cd_dma_irq_handler()
{
    int v;

    if (!(cd_intr_regs->mask & 8)) {
        return 0;
    }
    cd_irq_stat = cd_intr_regs->stat;
    if (!(cd_irq_stat & 8)) {
        return 0;
    }
    cd_intr_regs->stat = -9;
    v = *cd_dicr_reg;
    v = (v & 0xFFFFFF) | 0x88000000;
    *cd_dicr_reg = v;
    if (--cd_dma_pending == 0) {
        B_DeliverEvent(0xF0000003, 0x10);
    }
    cd_sector_dma_busy = 0;
    return 1;
}

void cd_irq_return()
{
    B_ReturnFromException();
}

void cd_irq_return2()
{
    B_ReturnFromException();
}

void cd_enable_irqs_init()
{
    *cd_reg0_b = 1;
    *cd_reg2_b = 0x1F;
}

void cd_ack_irq_flags_init()
{
    volatile int i;

    *cd_reg0_b = 1;
    *cd_reg3_b = 0x1F;
    for (i = 0; i < 4; i++) {
        *(volatile int *)0 = i;
    }
}

/* CD "acknowledge" (INT3) handler: reads the first response byte and advances the command */
void cd_int3_handler()
{
    unsigned char r;

    if (cd_cmd == 0x10) {
        cd_getlocl_result();
    } else if (cd_cmd == 0x11) {
        cd_getlocp_result();
    } else {
        r = *cd_reg1_b;
        cd_last_stat = r;
        switch (cd_cmd) {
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
            cd_ready_flag = 1;
            break;
        case 5:
        case 3:
        case 4:
            cd_ready_flag = 1;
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
#if defined(SHELL_V20) || defined(SHELL_V1X)
        case 0x18:
            cd_cmd18_result(r);
            break;
#endif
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
            B_DeliverEvent(0xF0000003, 0x200);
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

    r = *cd_reg1_b;
    if (cd_cmd == 0x12) {
        cd_toc_start_gettd();
        return;
    }
    switch (cd_cmd) {
    case 0x16:
    case 9:
    case 0x15:
    case 8:
        if (cd_cmd_resume == 0xE6 || cd_cmd_resume == 0xEB || cd_cmd_resume == 3 || cd_cmd_resume == 4 || cd_cmd_resume == 5) {
            cd_cmd_resume = 0xFFFF;
        }
        cd_cmd = 0xFFFF;
        B_DeliverEvent(0xF0000003, 0x20);
        return;
    case 0xFFF:
        cd_cmd = 0xFFFF;
        B_DeliverEvent(0xF0000003, 0x20);
        return;
    case 0xDDD:
        cd_toc_busy = 0;
        cd_cmd = 0xFFFF;
        B_DeliverEvent(0xF0000003, 0x8000);
        return;
    case 0xCCC:
        cd_init_result = 1;
        cd_cmd = 0xFFFF;
        break;
    case 0x1A:
        cd_getid_out[0] = r;
        for (i = 1; i < 8; i++)
            cd_getid_out[i] = *cd_reg1_b;
        cd_cmd = 0xFFFF;
        B_DeliverEvent(0xF0000003, 0x20);
        return;
    case 0xFFFF:
        B_DeliverEvent(0xF0000003, 0x200);
        return;
    default:
        cd_cmd = 0xFFFF;
        B_DeliverEvent(0xF0000003, 0x20);
        return;
    }
}

/* CD "disk error" (INT5) handler. The three dead locals only size the frame (0x28);
 * cd_cmd is promoted to a register, so the resume-command copy is a direct assignment. */
void cd_int5_handler()
{
    int unused1;
    int unused2;
    int unused3;
    volatile int i;

    cd_error_code0 = *cd_reg1_b;
    cd_error_code1 = *cd_reg1_b;
    if (cd_cmd == 0x1A) {
        cd_getid_out2[0] = cd_error_code0;
        cd_getid_out2[1] = cd_error_code1;
        for (i = 2; i < 4; i++) {
            cd_getid_out2[i] = *cd_reg1_b;
        }
        cd_cmd_resume = 0xFFFF;
        cd_cmd = 0xFFFF;
        B_DeliverEvent(0xF0000003, 0x8000);
        return;
    }
    if (cd_cmd == 0xCCC) {
        cd_init_result = 2;
        cd_cmd = 0xFFFF;
        return;
    }
    cd_toc_busy = 0;
    cd_cmd = cd_cmd_resume;
    cd_cmd_resume = 0xFFFF;
    B_DeliverEvent(0xF0000003, 0x8000);
}

/* CD "data ready" (INT1) handler */
void cd_int1_handler()
{
    unsigned char r;

    r = *cd_reg1_b;
    cd_last_stat = r;
    if (cd_cmd == 0xF6 || cd_cmd == 0xFB || cd_cmd_resume == 0xF6 || cd_cmd_resume == 0xFB) {
        cd_read_sector_ready();
        return;
    }
    if (cd_cmd == 0xE6 || cd_cmd == 0xEB || cd_cmd_resume == 0xE6 || cd_cmd_resume == 0xEB) {
        cd_read2_ready();
        return;
    }
    if (cd_cmd == 3 || cd_cmd == 4 || cd_cmd == 5 || cd_cmd == 9 || cd_cmd == 0xFFFF) {
        cd_report_ready(r);
        return;
    }
    B_DeliverEvent(0xF0000003, 0x200);
}

/* CD "data end" (INT4) handler */
void cd_int4_handler()
{
    if (cd_cmd == 0xF6 || cd_cmd == 0xFB || cd_cmd_resume == 0xF6 || cd_cmd_resume == 0xFB) {
        if (cd_dma_pending >= 0) {
            B_DeliverEvent(0xF0000003, 0x80);
        }
        if (cd_cmd == 0xF6 || cd_cmd == 0xFB) {
            cd_cmd = 0xFFFF;
        } else {
            cd_cmd_resume = 0xFFFF;
        }
    }
    if (cd_cmd == 0xE6 || cd_cmd == 0xEB || cd_cmd_resume == 0xE6 || cd_cmd_resume == 0xEB) {
        B_DeliverEvent(0xF0000003, 0x80);
        if (cd_cmd == 0xE6 || cd_cmd == 0xEB) {
            cd_cmd = 0xFFFF;
        } else {
            cd_cmd_resume = 0xFFFF;
        }
    }
    if (cd_cmd == 3 || cd_cmd == 4 || cd_cmd == 5) {
        B_DeliverEvent(0xF0000003, 0x80);
        cd_cmd = 0xFFFF;
        return;
    }
    if (cd_cmd == 0xFFFF) {
        B_DeliverEvent(0xF0000003, 0x200);
        return;
    }
    B_DeliverEvent(0xF0000003, 0x200);
}

void cd_start_seek(which)
    int which;
{
    if (which == 0) {
        cd_cmd = 0x15;
    } else {
        cd_cmd = 0x16;
    }
    cd_clear_param_fifo();
    *cd_reg0_b = 0;
    *cd_reg1_b = cd_cmd;
}

void cd_getlocl_result()
{
    int i;

    cd_getlocl_out[0] = *cd_reg1_b;
    cd_getlocl_out[1] = *cd_reg1_b;
    cd_getlocl_out[2] = *cd_reg1_b;
    for (i = 0; i < 5; i++)
        *cd_reg1_b;
    if (cd_cmd_resume != 0xFFFF) {
        cd_cmd = cd_cmd_resume;
        cd_cmd_resume = 0xFFFF;
    } else {
        cd_cmd = 0xFFFF;
    }
    B_DeliverEvent(0xF0000003, 0x20);
}

void cd_getlocp_result()
{
    int i;
    unsigned char *p;

    i = 0;
    p = cd_getlocp_out;
    do {
        i += 4;
        p[0] = *cd_reg1_b;
        p[1] = *cd_reg1_b;
        p[2] = *cd_reg1_b;
        p[3] = *cd_reg1_b;
        p += 4;
    } while (i != 8);
    if (cd_cmd_resume != 0xFFFF) {
        cd_cmd = cd_cmd_resume;
        cd_cmd_resume = 0xFFFF;
    } else {
        cd_cmd = 0xFFFF;
    }
    B_DeliverEvent(0xF0000003, 0x20);
}

void cd_getstat_result(r)
    unsigned char r;
{
    *cd_getstat_out = r;
    cd_cmd = 0xFFFF;
    B_DeliverEvent(0xF0000003, 0x20);
}

void cd_getparam_result()
{
    int i;

    i = 0;
    *cd_getparam_out = *cd_reg1_b;
    do {
        *cd_reg1_b;
        i++;
    } while (i != 3);
    cd_cmd = 0xFFFF;
    B_DeliverEvent(0xF0000003, 0x20);
}

void cd_start_read()
{
    cd_clear_param_fifo();
    *cd_reg0_b = 0;
    if (!(cd_read_mode & 0x100)) {
        if (cd_cmd == 0xFE) {
            cd_cmd = 0xF6;
        } else {
            cd_cmd = 0xE6;
        }
        *cd_reg1_b = 6;
        return;
    }
    if (cd_cmd == 0xFE) {
        cd_cmd = 0xFB;
    } else {
        cd_cmd = 0xEB;
    }
    *cd_reg1_b = 0x1B;
}

void cd_read_sector_ready()
{
    if (cd_read_sectors_left > 0) {
        cd_read_last_dest = cd_read_dest;
        cd_read_sectors_left--;
        cd_clear_param_fifo();
        *cd_reg0_b = 0;
        *cd_reg0_b;
        *cd_reg3_b = 0;
        *cd_reg3_b;
        *cd_reg0_b = 0;
        *cd_reg3_b = 0x80;
        *cd_delay_reg = 0x20943;
        *cd_com_delay_reg = 0x132C;
        cdlib_dma_start(cd_read_dest, cd_read_sector_words);
        cd_read_dest += cd_read_sector_words * 4;
        if (cd_read_sectors_left == 0) {
            cd_clear_param_fifo();
            *cd_reg0_b = 0;
            cd_cmd = 0xFFF;
            *cd_reg1_b = 9;
        }
    } else if (cd_read_sectors_left == 0) {
        cd_read_sectors_left -= 1;
    }
}

void cd_read2_ready()
{
    B_DeliverEvent(0xF0000003, 0x40);
}

/* r, then the next seven bytes from the CD-ROM register, into the result buffer (a plain loop:
 * uopt unrolls it by 4, peeling i = 1..3, and its dead unrolled start index survives as li $a0,4) */
void cd_report_ready(r)
    unsigned char r;
{
    int i;

    cd_report_buf[0] = r;
    for (i = 1; i < 8; i++) {
        cd_report_buf[i] = *cd_reg1_b;
    }
    B_DeliverEvent(0xF0000003, 0x40);
}

void cd_test_result(r)
    unsigned char r;
{
    unsigned char n;
    int i;

    cd_test_out[0] = r;
    n = cd_test_out[1] - 1;
    i = 0;
    for (;;) {
        if (n == 0) break;
        cd_test_out[i + 2] = *cd_reg1_b;
        n--;
        i++;
    }
    cd_cmd = 0xFFFF;
    B_DeliverEvent(0xF0000003, 0x20);
}

void cd_mute_done()
{
    cd_cmd = cd_cmd_resume;
    cd_cmd_resume = 0xFFFF;
    B_DeliverEvent(0xF0000003, 0x20);
}

void cd_setmode_done()
{
    cd_cmd = cd_cmd_resume;
    B_DeliverEvent(0xF0000003, 0x20);
}

void cd_resume_done()
{
    cd_cmd = cd_cmd_resume;
    cd_cmd_resume = 0xFFFF;
    B_DeliverEvent(0xF0000003, 0x20);
}

void cd_toc_start_gettd()
{
    int status;

    status = *cd_reg0_b;
    if ((status & 8) != 8) {
        cdlib_nop();
        return;
    }
    cd_cmd = 0xF14;
    cd_clear_param_fifo();
    *cd_reg0_b = 0;
    *cd_reg2_b = 0;
    *cd_reg1_b = 0x14;
}

void cd_toc_end_result()
{
    cd_toc_out[0] = *cd_reg1_b;
    cd_toc_out[1] = *cd_reg1_b;
    cd_clear_param_fifo();
    *cd_reg0_b = 0;
    cd_cmd = 0x13;
    *cd_reg1_b = 0x13;
}

/* NON_MATCHING: 62/70: ROM keeps the BCD value in $v1 (andi at the assignment, no re-narrowing, v=$3 b=$4 w=$5 st=$6 in definition order) with 4 stack words; ours puts v in $4 and re-narrows it for the +1; size 0x108 vs 0x118 */
void cd_toc_gettn_result()
{
    unsigned char a, b, v;
    unsigned char bcd;

    a = *cd_reg1_b;
    v = ((a >> 4) * 10 & 0xFF) + (a & 0xF);
    cd_toc_first_track = v;
    b = *cd_reg1_b;
    cd_toc_last_track = ((b >> 4) * 10 & 0xFF) + (b & 0xF);
    if ((*cd_reg0_b & 8) != 8) {
        cd_toc_cur_track = v;
        cdlib_nop();
        return;
    }
    cd_toc_cur_track = v + 1;
    bcd = (unsigned char)(v / 10 << 4) + v % 10;
    cd_clear_param_fifo();
    *cd_reg0_b = 0;
    *cd_reg2_b = bcd;
    cd_cmd = 0x14;
    *cd_reg1_b = 0x14;
}

void cd_toc_gettd_result()
{
    int st;
    unsigned char bcd;

    if (cd_toc_cur_track == cd_toc_last_track + 2) {
        cd_toc_out[0] = *cd_reg1_b;
        cd_toc_out[1] = *cd_reg1_b;
    } else {
        cd_toc_out[cd_toc_cur_track * 3 - 3] = *cd_reg1_b;
        cd_toc_out[cd_toc_cur_track * 3 - 2] = *cd_reg1_b;
    }
    if ((unsigned)(cd_toc_last_track + 1) < cd_toc_cur_track) {
        cd_cmd = 0xFFFF;
        B_DeliverEvent(0xF0000003, 0x20);
        return;
    }
    st = *cd_reg0_b;
    if ((st & 8) != 8) {
        cdlib_nop();
        return;
    }
    bcd = (unsigned char)(cd_toc_cur_track / 10 << 4) + cd_toc_cur_track % 10;
    if (cd_toc_cur_track == cd_toc_last_track + 1) {
        bcd = 0;
    }
    cd_toc_cur_track++;
    cd_clear_param_fifo();
    *cd_reg0_b = 0;
    *cd_reg2_b = bcd;
    cd_cmd = 0x14;
    *cd_reg1_b = 0x14;
}

#if defined(SHELL_V20) || defined(SHELL_V1X)
/* (v2.0) the 7 result bytes of command 0x18 */
void cd_cmd18_result()
{
    cd_cmd18_out[0] = *cd_reg1_b;
    cd_cmd18_out[1] = *cd_reg1_b;
    cd_cmd18_out[2] = *cd_reg1_b;
    cd_cmd18_out[3] = *cd_reg1_b;
    cd_cmd18_out[4] = *cd_reg1_b;
    cd_cmd18_out[5] = *cd_reg1_b;
    cd_cmd18_out[6] = *cd_reg1_b;
    cd_cmd = 0xFFFF;
    B_DeliverEvent(0xF0000003, 0x20);
}
#endif

void cdlib_dma_start(addr, size)
    int addr;
    int size;
{
    int v;

    v = *cd_dicr_reg;
    v = (v & 0xFFFFFF) | 0x880000;
    *cd_dicr_reg = v;
    v = *cd_dpcr_reg;
    v |= 0x8000;
    *cd_dpcr_reg = v;
    cd_dma3_regs->madr = addr;
    cd_dma3_regs->bcr = size | 0x10000;
    cd_dma3_regs->chcr = 0x11000000;

}

void cdlib_nop()
{
}

void cd_clear_param_fifo()
{
    volatile int i;

    *cd_reg0_b = 1;
    *cd_reg3_b = 0x40;
    for (i = 0; i < 4; i++) {
        *(volatile int *)0 = i;
    }
}
