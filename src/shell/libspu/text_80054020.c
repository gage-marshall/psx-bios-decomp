/*
 * shell: Sony SPU library core (libspu): SPU initialisation, the register-level helpers
 * (poll-with-timeout, transfer by PIO) and the command dispatcher spu_ioctl that the
 * Spu set/get API calls into. spu_regs points at the SPU register block (0x1F801C00);
 * word index = register offset / 2.
 */
#include "common.h"

#define SPU_POLL_LIMIT 0x1389   /* "SPU : Timeout" after this many polls */

/* this file's .data (ROM 0x617D0) */
static int spu_init_done = 0;                      /* initialised flag */
static char spu_dev_name[] = "spu0";
static int spu_unused_800797dc = 0;                      /* unreferenced */
static volatile unsigned short *spu_regs = (volatile unsigned short *)0x1F801C00;  /* SPU registers */
static volatile unsigned long *spu_dma4_madr_reg = (volatile unsigned long *)0x1F8010C0;    /* DMA 4 (SPU): madr, */
static volatile unsigned long *spu_dma4_bcr_reg = (volatile unsigned long *)0x1F8010C4;    /*   bcr, */
static volatile unsigned long *spu_dma4_chcr_reg = (volatile unsigned long *)0x1F8010C8;    /*   chcr (unreferenced) */
static volatile unsigned long *spu_dpcr_reg = (volatile unsigned long *)0x1F8010F0;    /* DMA control, */
static volatile unsigned long *spu_dicr_reg = (volatile unsigned long *)0x1F8010F4;    /*   interrupt, */
static volatile unsigned long *spu_delay_reg = (volatile unsigned long *)0x1F801014;    /*   SPU bus delay */
static unsigned short spu_init_ram_block[8] = {                                              /* initial sound-RAM block */
    0x0707, 0x0707, 0x0707, 0x0707, 0x0707, 0x0707, 0x0707, 0x0707
};
static char spu_timeout_fmt_reset[] = "SPU : Timeout [%s]\n";
static char spu_wait_reset[] = "wait (reset)";
static char spu_timeout_fmt_dmaf_start[] = "SPU : Timeout [%s]\n";
static char spu_wait_dmaf_start[] = "wait (dmaf clear/W [start])";
static char spu_timeout_fmt_tsa[] = "SPU : Timeout [%s]\n";
static char spu_wait_tsa[] = "wait (tsa/W-I/O)";
static char spu_timeout_fmt_wrdy[] = "SPU : Timeout [%s]\n";
static char spu_wait_wrdy[] = "wait (wrdy H -> L)";
static char spu_timeout_fmt_dmaf[] = "SPU : Timeout [%s]\n";
static char spu_wait_dmaf[] = "wait (dmaf clear/W)";
static char spu_timeout_fmt_ioctl1[] = "SPU : Timeout [%s]\n";
static char spu_wait_ioctl_tsa1[] = "wait (ioctl/tsa-1)";
static char spu_timeout_fmt_ioctl2[] = "SPU : Timeout [%s]\n";
static char spu_wait_ioctl_tsa2[] = "wait (ioctl/tsa-2)";
static char spu_bad_ioctl_fmt[] = "libspu: not supported ioctl (%d)\n";
extern int spu_dev, spu_reverb_switch, spu_transfer_mode, spu_transfer_event, spu_transfer_idle;
static int spu_poll_count;          /* last poll count */
static unsigned short spu_trans_addr;
static int spu_transfer_mode_arg;
static int spu_unused_800dee6c;          /* unreferenced */
static int spu_unused_800dee70;
extern int spu_reverb_type, spu_reverb_depth_l, spu_reverb_depth_r;
extern short spu_reverb_vol_l, spu_reverb_vol_r;

extern void func_8005A950();    /* printf */
extern int func_8005AA10();     /* OpenEvent */
extern void func_8005AA20();    /* EnableEvent */
extern void SYS_ExitCriticalSection();
extern void SYS_EnterCriticalSection();
extern int _spu_init();
extern int spu_open();
extern void _spu_write();
extern int spu_ioctl();
extern void spu_delay();
extern int spu_set_reverb_regs();
extern int spu_set_common_attr();
extern int spu_get_common_attr();

typedef struct {
    unsigned short vl, vr, pitch, addr, adsr1, adsr2, adsrx, loop;
} SPUVOICE;

/* SpuCommonAttr as used by the dispatcher */
typedef struct {
    unsigned long mask;
    short mvolL, mvolR;
    short mvolxL, mvolxR;
    short cdL, cdR;
    long cdReverb;
    long cdMix;
    short extL, extR;
    long extReverb;
    long extMix;
} CATTR;

void spu_set_input_volume(which, left, right)
    char which;
    short left, right;
{
    int unused;
    struct {
        long mask;
        char pad0[8];
        short l0, r0;
        char pad1[8];
        short l1, r1;
        char pad2[0x14];
    } a;

    if (which == 0) {
        a.l0 = left;
        a.mask = 0x30;
        a.r0 = right;
    }
    if (which == 1) {
        a.l1 = left;
        a.mask = 0xC0;
        a.r1 = right;
    }
    spu_ioctl(0, 0x100, &a.mask);
}

void SpuInit()
{
    int one;
    int r;

    _spu_init();
    r = spu_open(spu_dev_name, 3);
    spu_dev = r;
    spu_reverb_type = 0;
    spu_reverb_vol_l = 0;
    spu_reverb_vol_r = 0;
    spu_reverb_depth_l = 0;
    spu_reverb_depth_r = 0;
    spu_reverb_switch = 0;
    spu_transfer_mode = 0;
    one = 1;
    spu_ioctl(r, 0x21, &one);
    spu_transfer_idle = 1;
    if (spu_init_done == 0) {
        spu_init_done = 1;
        SYS_EnterCriticalSection();
        spu_transfer_event = func_8005AA10(0xF0000009, 0x20, 0x2000, 0);
        func_8005AA20(spu_transfer_event);
        SYS_ExitCriticalSection();
    }
}

/* busy-wait delay (the product is never used) */
void spu_delay()
{
    volatile int i;
    volatile int x;

    for (i = 0; i < 0xF0; i++)
        x = x * 3;
}

/* Poll-with-timeout on the SPU status, then reset the SPU: common registers, the 24 voices (volume 0,
 * pitch 0x3FFF, start address 0x200), key-off. The voice loop index is `n << 3`: written `n * 8` it
 * gets strength-reduced, the ROM computes each voice address from n. spu_regs is used directly
 * (no local copy; uopt keeps it in $s0 and reloads it after calls). */
/* NON_MATCHING: 158/159; the ROM stores the poll count register (not $zero) on the already-ready path */
int _spu_init()
{
    volatile unsigned short *v;
    int i;
    int n;

    spu_transfer_mode_arg = 0;
    spu_unused_800dee70 = 0;
    spu_trans_addr = 0;
    *spu_dpcr_reg |= 0xB0000;
    spu_regs[0xD5] = 0x8000;
    spu_delay();
    i = 0;
    if ((spu_regs[0xD7] & 0x7FF) == 0) {
        spu_poll_count = i;
    } else {
        for (;;) {
            i++;
            if (i >= SPU_POLL_LIMIT) {
                spu_poll_count = i;
                func_8005A950(spu_timeout_fmt_reset, spu_wait_reset);
                break;
            }
            if ((spu_regs[0xD7] & 0x7FF) == 0) {
                spu_poll_count = i;
                break;
            }
        }
    }
    spu_regs[0xC0] = 0;
    spu_regs[0xC1] = 0;
    spu_regs[0xC2] = 0;
    spu_regs[0xC3] = 0;
    spu_regs[0xC6] = 0xFFFF;
    spu_regs[0xC7] = 0xFFFF;
    spu_regs[0xC8] = 0;
    spu_regs[0xC9] = 0;
    spu_regs[0xCA] = 0;
    spu_regs[0xCB] = 0;
    spu_regs[0xCC] = 0;
    spu_regs[0xCD] = 0;
    spu_regs[0xD8] = 0;
    spu_regs[0xD9] = 0;
    spu_regs[0xDA] = 0;
    spu_regs[0xDB] = 0;
    spu_regs[0xD6] = 4;
    spu_trans_addr = 0x200;
    _spu_write(spu_init_ram_block, 0x10);
    spu_unused_800dee70 = 0;
    for (n = 0; n < 0x18; n++) {
        v = spu_regs + (n << 3);
        v[0] = 0;
        v[1] = 0;
        v[2] = 0x3FFF;
        v[4] = 0;
        v[5] = 0;
        v[3] = 0x200;
    }
    spu_regs[0xC4] |= 0xFFFF;
    spu_regs[0xC5] |= 0xFF;
    spu_delay();
    spu_delay();
    spu_delay();
    spu_delay();
    spu_regs[0xC6] |= 0xFFFF;
    spu_regs[0xC7] |= 0xFF;
    spu_delay();
    spu_delay();
    spu_delay();
    spu_delay();
    spu_regs[0xD5] = 0xC000;
    return 0;
}

int spu_open(a, b)
    int a, b;
{
    return 3;
}

/* NON_MATCHING: 38/46 differ; poll-loop layout (ROM rotates the loop and duplicates the exit
 * store, with `sw i` not `sw $zero`; see docs/toolchain.md "Open: libspu poll-loop store") and
 * the ROM keeps spu in $v1 / i in $a3 where we get other temps. Logic is identical. */
int spu_write_block(src, len)
    unsigned short *src;
    unsigned long len;
{
    unsigned short status, x;
    int i;

    status = spu_regs[0xD7];
    status &= 0x7FF;
    x = spu_regs[0xD5];
    x &= 0xFFCF;
    spu_regs[0xD5] = x;
    i = 0;
    while (status != (spu_regs[0xD7] & 0x7FF)) {
        if (++i >= SPU_POLL_LIMIT) {
            spu_poll_count = i;
            func_8005A950(spu_timeout_fmt_dmaf_start, spu_wait_dmaf_start);
            goto done;
        }
    }
    spu_poll_count = i;
done:
    _spu_write(src, len);
    return len;
}

/* NON_MATCHING: 77/140 differ; same poll-loop residue in the last loop, plus s-register order
 * (ROM: src $s0, spu $s1, i $s2; ours: i $s0, src $s1, spu $s2) and j/x temps ($v1/$v0).
 * The dead int unused[4] reproduces the ROM's 0x58 frame. */
void _spu_write(src, len)
    unsigned short *src;
    unsigned long len;
{
    int unused[4];
    unsigned short status, x;
    int i, j, chunk;

    status = spu_regs[0xD7];
    status &= 0x7FF;
    spu_regs[0xD3] = spu_trans_addr;
    spu_delay();
    i = 0;
    while (status != (spu_regs[0xD7] & 0x7FF)) {
        if (++i >= SPU_POLL_LIMIT) {
            spu_poll_count = i;
            func_8005A950(spu_timeout_fmt_tsa, spu_wait_tsa);
            break;
        }
    }
    while (len != 0) {
        if (len > 0x40)
            chunk = 0x40;
        else
            chunk = len;
        for (j = 0; j < chunk; j += 2) {
            spu_regs[0xD4] = *src;
            src += 1;
        }
        x = spu_regs[0xD5];
        x &= 0xFFCF;
        x |= 0x10;
        spu_regs[0xD5] = x;
        spu_delay();
        i = 0;
        while (spu_regs[0xD7] & 0x400) {
            if (++i >= SPU_POLL_LIMIT) {
                spu_poll_count = i;
                func_8005A950(spu_timeout_fmt_wrdy, spu_wait_wrdy);
                break;
            }
        }
        spu_delay();
        spu_delay();
        len -= chunk;
    }
    x = spu_regs[0xD5];
    x &= 0xFFCF;
    spu_regs[0xD5] = x;
    i = 0;
    while (status != (spu_regs[0xD7] & 0x7FF)) {
        if (++i >= SPU_POLL_LIMIT) {
            spu_poll_count = i;
            func_8005A950(spu_timeout_fmt_dmaf, spu_wait_dmaf);
            return;
        }
    }
    spu_poll_count = i;
}

/* Command dispatcher. Status/shift are read once (status as the polled SPU status, shift = transfer
 * mode); spu_regs is re-read after each call since the compiler reloads the global. The ROM has
 * the same cases as before; the odd `x &= m` / `& 0xFFFF` forms reproduce its 16-bit narrowing. Residue:
 * temp register numbering (the ROM keeps the data local in $a1) and `sw $0` vs `sw $v0` for spu_poll_count = i
 * on the already-ready path. */
/* NON_MATCHING: temp register numbering and the spu_poll_count store (see above) */
int spu_ioctl(unused, cmd, arg)
    int unused;
    unsigned long cmd;
    long *arg;
{
    int pad[2];   /* dead: the ROM frame has 8 bytes more */
    unsigned short status, tmp, x;
    int shift;
    long v;
    int i, sh;

    status = spu_regs[0xD7] & 0x7FF;
    shift = (spu_regs[0xD6] & 0xE) >> 1;
    switch (cmd) {
    case 0x0:
        _spu_init();
        break;
    case 0x1:
        if (arg == NULL)
            spu_regs[0xD5] = spu_regs[0xD5] | 0x4000;
        else
            spu_regs[0xD5] = spu_regs[0xD5] & 0xBFFF;
        break;
    case 0x2:
        if (spu_regs[0xD5] & 0x4000)
            *arg = 0;
        else
            *arg = 1;
        break;
    case 0x10:
        if (arg == NULL) {
            x = spu_regs[0xD5];
            x &= 0xFFBF;
            spu_regs[0xD5] = x;
        } else {
            x = spu_regs[0xD5];
            x |= 0x40;
            spu_regs[0xD5] = x;
        }
        break;
    case 0x16:
        if (spu_regs[0xD5] & 0x40)
            *arg = 1;
        else
            *arg = 0;
        break;
    case 0x29:
    case 0x20:
        tmp = (unsigned short)*arg & 0xFFFF;
        spu_regs[0xD3] = tmp;
        spu_trans_addr = tmp;
        spu_delay();
        spu_delay();
        i = 0;
        if (status == (spu_regs[0xD7] & 0x7FF)) {
            spu_poll_count = i;
        } else {
            for (;;) {
                i++;
                if (i >= SPU_POLL_LIMIT) {
                    spu_poll_count = i;
                    func_8005A950(spu_timeout_fmt_ioctl1, spu_wait_ioctl_tsa1);
                    break;
                }
                if (status == (spu_regs[0xD7] & 0x7FF)) {
                    spu_poll_count = i;
                    break;
                }
            }
        }
        break;
    case 0x2A:
    case 0x28:
        v = *arg;
        sh = shift + 1;
        if (shift != 0 && v % shift != 0)
            v += shift;
        tmp = v >> sh;
        tmp &= 0xFFFF;
        spu_regs[0xD3] = tmp;
        spu_trans_addr = tmp;
        spu_delay();
        spu_delay();
        spu_delay();
        i = 0;
        if (status == (spu_regs[0xD7] & 0x7FF)) {
            spu_poll_count = i;
        } else {
            for (;;) {
                i++;
                if (i >= SPU_POLL_LIMIT) {
                    spu_poll_count = i;
                    func_8005A950(spu_timeout_fmt_ioctl2, spu_wait_ioctl_tsa2);
                    break;
                }
                if (status == (spu_regs[0xD7] & 0x7FF)) {
                    spu_poll_count = i;
                    break;
                }
            }
        }
        break;
    case 0x2B:
        v = *arg;
        sh = shift + 1;
        if (shift != 0 && v % shift != 0)
            v += shift;
        tmp = v >> sh;
        tmp &= 0xFFFF;
        spu_trans_addr = tmp;
        break;
    case 0x2C:
        tmp = spu_trans_addr;
        *(unsigned short *)arg = tmp;
        break;
    case 0x2D:
        tmp = spu_trans_addr;
        *arg = tmp << (shift + 1);
        break;
    case 0x2E:
    case 0x21:
        spu_transfer_mode_arg = *arg;
        break;
    case 0x2F:
        *arg = spu_transfer_mode_arg;
        break;
    case 0x22:
        x = spu_regs[0xD5];
        x &= 0xFFCF;
        spu_regs[0xD5] = x;
        spu_delay();
        break;
    case 0x24:
        x = (spu_regs[0xD6] & 0xE) >> 1;
        tmp = *arg;
        if (x != tmp) {
            x = spu_regs[0xD6] & 1;
            spu_regs[0xD6] = (tmp << 1) | x;
        }
        break;
    case 0x25:
        *(unsigned short *)arg = (spu_regs[0xD6] & 0xE) >> 1;
        break;
    case 0x60:
        x = spu_regs[0xD5];
        x &= 0xFF7F;
        x |= ((unsigned short)*arg & 1) << 7;
        spu_regs[0xD5] = x;
        break;
    case 0x6A:
        if (spu_regs[0xD5] & 0x80)
            *arg = 1;
        else
            *arg = 0;
        break;
    case 0x61:
        spu_regs[0xD1] = (unsigned short)*arg & 0xFFFF;
        break;
    case 0x68:
        v = *arg;
        sh = shift + 1;
        if (shift != 0 && v % shift != 0)
            v += shift;
        spu_regs[0xD1] = (v >> sh) & 0xFFFF;
        break;
    case 0x62:
        *(unsigned short *)arg = spu_regs[0xD1] & 0xFFFF;
        break;
    case 0x69:
        x = spu_regs[0xD1] & 0xFFFF;
        *arg = x << (shift + 1);
        break;
    case 0x63:
        spu_set_reverb_regs(arg);
        break;
    case 0x65:
        x = spu_regs[0xCC];
        x |= *arg & 0xFFFF;
        spu_regs[0xCC] = x;
        x = spu_regs[0xCD];
        x |= (unsigned short)(((unsigned long)*arg >> 16) & 0xFF);
        spu_regs[0xCD] = x;
        break;
    case 0x66:
        *arg = ((spu_regs[0xCD] & 0xFF) << 16) | (spu_regs[0xCC] & 0xFFFF);
        break;
    case 0x67:
        x = spu_regs[0xCC];
        x &= (unsigned short)~(*arg & 0xFFFF);
        spu_regs[0xCC] = x;
        x = spu_regs[0xCD];
        x &= (unsigned short)~(((unsigned long)*arg >> 16) & 0xFF);
        spu_regs[0xCD] = x;
        break;
    case 0x100:
        spu_set_common_attr(arg);
        break;
    case 0x101:
        spu_get_common_attr(arg);
        break;
    default:
        func_8005A950(spu_bad_ioctl_fmt);
        break;
    }
    return 0;
}

/* SpuReverbAttr -> reverb register block (mask bit n writes field n) */
int spu_set_reverb_regs(a)
    long *a;
{
    unsigned long mask;
    int all;

    mask = a[0];
    if (mask == 0)
        all = 1;
    else
        all = 0;
    if (all || (mask & 1))
        spu_regs[0xE0] = ((unsigned short *)a)[2];
    if (all || (mask & 2))
        spu_regs[0xE1] = ((unsigned short *)a)[3];
    if (all || (mask & 4))
        spu_regs[0xE2] = ((unsigned short *)a)[4];
    if (all || (mask & 8))
        spu_regs[0xE3] = ((unsigned short *)a)[5];
    if (all || (mask & 0x10))
        spu_regs[0xE4] = ((unsigned short *)a)[6];
    if (all || (mask & 0x20))
        spu_regs[0xE5] = ((unsigned short *)a)[7];
    if (all || (mask & 0x40))
        spu_regs[0xE6] = ((unsigned short *)a)[8];
    if (all || (mask & 0x80))
        spu_regs[0xE7] = ((unsigned short *)a)[9];
    if (all || (mask & 0x100))
        spu_regs[0xE8] = ((unsigned short *)a)[10];
    if (all || (mask & 0x200))
        spu_regs[0xE9] = ((unsigned short *)a)[11];
    if (all || (mask & 0x400))
        spu_regs[0xEA] = ((unsigned short *)a)[12];
    if (all || (mask & 0x800))
        spu_regs[0xEB] = ((unsigned short *)a)[13];
    if (all || (mask & 0x1000))
        spu_regs[0xEC] = ((unsigned short *)a)[14];
    if (all || (mask & 0x2000))
        spu_regs[0xED] = ((unsigned short *)a)[15];
    if (all || (mask & 0x4000))
        spu_regs[0xEE] = ((unsigned short *)a)[16];
    if (all || (mask & 0x8000))
        spu_regs[0xEF] = ((unsigned short *)a)[17];
    if (all || (mask & 0x10000))
        spu_regs[0xF0] = ((unsigned short *)a)[18];
    if (all || (mask & 0x20000))
        spu_regs[0xF1] = ((unsigned short *)a)[19];
    if (all || (mask & 0x40000))
        spu_regs[0xF2] = ((unsigned short *)a)[20];
    if (all || (mask & 0x80000))
        spu_regs[0xF3] = ((unsigned short *)a)[21];
    if (all || (mask & 0x100000))
        spu_regs[0xF4] = ((unsigned short *)a)[22];
    if (all || (mask & 0x200000))
        spu_regs[0xF5] = ((unsigned short *)a)[23];
    if (all || (mask & 0x400000))
        spu_regs[0xF6] = ((unsigned short *)a)[24];
    if (all || (mask & 0x800000))
        spu_regs[0xF7] = ((unsigned short *)a)[25];
    if (all || (mask & 0x1000000))
        spu_regs[0xF8] = ((unsigned short *)a)[26];
    if (all || (mask & 0x2000000))
        spu_regs[0xF9] = ((unsigned short *)a)[27];
    if (all || (mask & 0x4000000))
        spu_regs[0xFA] = ((unsigned short *)a)[28];
    if (all || (mask & 0x8000000))
        spu_regs[0xFB] = ((unsigned short *)a)[29];
    if (all || (mask & 0x10000000))
        spu_regs[0xFC] = ((unsigned short *)a)[30];
    if (all || (mask & 0x20000000))
        spu_regs[0xFD] = ((unsigned short *)a)[31];
    if (all || (mask & 0x40000000))
        spu_regs[0xFE] = ((unsigned short *)a)[32];
    if (all || (mask & 0x80000000))
        spu_regs[0xFF] = ((unsigned short *)a)[33];
    return 0;
}

/* SpuCommonAttr -> common register block (mask bit n writes field n). The 16-bit field inserts are
 * (unsigned short) casts of the shifted value; a[4], a[5] (the volume copies) are signed shorts. */
int spu_set_common_attr(a)
    long *a;
{
    unsigned long mask;
    int all;

    mask = a[0];
    if (mask == 0)
        all = 1;
    else
        all = 0;
    if (all || (mask & 1))
        spu_regs[0xC0] = ((unsigned short *)a)[2];
    if (all || (mask & 2))
        spu_regs[0xC1] = ((unsigned short *)a)[3];
    if (all || (mask & 4))
        spu_regs[0xC2] = ((short *)a)[4];
    if (all || (mask & 8))
        spu_regs[0xC3] = ((short *)a)[5];
    if (all || (mask & 0x10))
        spu_regs[0xD8] = ((unsigned short *)a)[6];
    if (all || (mask & 0x20))
        spu_regs[0xD9] = ((unsigned short *)a)[7];
    if (all || (mask & 0x100)) {
        if (a[4] == 0)
            spu_regs[0xD5] = spu_regs[0xD5] & 0xFFFB;
        else
            spu_regs[0xD5] = spu_regs[0xD5] | 4;
    }
    if (all || (mask & 0x400)) {
        if (a[5] == 0)
            spu_regs[0xD5] = spu_regs[0xD5] & 0xFFFE;
        else
            spu_regs[0xD5] = spu_regs[0xD5] | 1;
    }
    if (all || (mask & 0x40))
        spu_regs[0xDA] = ((unsigned short *)a)[12];
    if (all || (mask & 0x80))
        spu_regs[0xDB] = ((unsigned short *)a)[13];
    if (all || (mask & 0x200)) {
        if (a[7] == 0)
            spu_regs[0xD5] = spu_regs[0xD5] & 0xFFF7;
        else
            spu_regs[0xD5] = spu_regs[0xD5] | 8;
    }
    if (all || (mask & 0x800)) {
        if (a[8] == 0)
            spu_regs[0xD5] = spu_regs[0xD5] & 0xFFFD;
        else
            spu_regs[0xD5] = spu_regs[0xD5] | 2;
    }
    if (all || (mask & 0x1000)) {
        spu_regs[0xD5] = spu_regs[0xD5] & 0xC0FF;
        spu_regs[0xD5] = spu_regs[0xD5] | (unsigned short)((((unsigned short *)a)[18] & 0x3F) << 8);
    }
    if (all || (mask & 0x2000)) {
        spu_regs[0xD5] = spu_regs[0xD5] & 0xFF7F;
        spu_regs[0xD5] = spu_regs[0xD5] | (unsigned short)((((unsigned short *)a)[19] & 1) << 7);
    }
    if (all || (mask & 0x4000)) {
        spu_regs[0xD6] = spu_regs[0xD6] & 0xFFF1;
        spu_regs[0xD6] = spu_regs[0xD6] | (unsigned short)((((unsigned short *)a)[20] & 7) << 1);
    }
    if (all || (mask & 0x8000)) {
        spu_regs[0xD6] = spu_regs[0xD6] & 0xFFFE;
        spu_regs[0xD6] = spu_regs[0xD6] | (unsigned short)(((unsigned short *)a)[21] & 1);
    }
    return 0;
}

int spu_get_common_attr(a)
    long *a;
{
    short *w;
    unsigned short *u;

    w = (short *)a;
    u = (unsigned short *)a;
    w[2] = spu_regs[0xC0] & 0xFFFF;
    w[3] = spu_regs[0xC1] & 0xFFFF;
    w[4] = spu_regs[0xC2] & 0xFFFF;
    w[5] = spu_regs[0xC3] & 0xFFFF;
    w[6] = spu_regs[0xD8] & 0xFFFF;
    w[7] = spu_regs[0xD9] & 0xFFFF;
    if (spu_regs[0xD5] & 4)
        a[4] = 1;
    else
        a[4] = 0;
    if (spu_regs[0xD5] & 1)
        a[5] = 1;
    else
        a[5] = 0;
    w[12] = spu_regs[0xDA] & 0xFFFF;
    w[13] = spu_regs[0xDB] & 0xFFFF;
    if (spu_regs[0xD5] & 8)
        a[7] = 1;
    else
        a[7] = 0;
    if (spu_regs[0xD5] & 2)
        a[8] = 1;
    else
        a[8] = 0;
    w[18] = (spu_regs[0xD5] & 0x3F00) >> 8;
    if (spu_regs[0xD5] & 0x80)
        u[19] = 1;
    else
        u[19] = 0;
    w[20] = (spu_regs[0xD6] & 0xE) >> 1;
    if (spu_regs[0xD6] & 1)
        u[21] = 1;
    else
        u[21] = 0;
    a[11] = ((spu_regs[0xCF] & 0xFFFF) << 16) + (spu_regs[0xCE] & 0xFFFF);
    w[24] = spu_regs[0xD7] & 0xFFFF;
    return 0;
}

unsigned long spu_write_adpcm(unused, data)
    int unused;
    unsigned char *data;
{
    unsigned long sp18;
    unsigned long size;
    unsigned char *p;

    p = data;
    size = 0;
    for (;;) {
        size += 0x10;
        if (p[1] & 1)
            break;
        p += 0x10;
    }
    sp18 = size;
    spu_write_block(data, size);
    return size;
}
