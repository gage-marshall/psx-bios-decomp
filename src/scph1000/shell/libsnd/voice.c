/*
 * shell/libsnd: the voice code of the v1.x shells (SCPH-1000/3000): an older build of the library
 * than src/shell/libsnd/voice.c, compiled with MIPS cc 2.0 (NEWS-OS CC.200) rather than 2.11, and
 * with SsUtSetReverbDepth setting the reverb depth (SpuSetReverbModeParam) instead of writing the
 * SPU's main volume. Same data and .bss layout. With tools/news/cc200 all but SpuVmKeyOnNow,
 * snd_vm_note_pitch, SsVabOpenHead and SpuVmKeyOn compile to the ROM's code; the default build's
 * 2.11 matches 11 of the 24 functions.
 */
#include "common.h"


/* one allocated voice (0x18 bytes) */
typedef struct {
    short f00;      /* current attribute word / program */
    short age;      /* 0x02: grows every time the voice is passed over */
    short pitch;    /* 0x04 */
    unsigned short spu6;    /* 0x06: voice start address as read back from the SPU */
    short f08;      /* 0x08: note */
    short f0A;      /* 0x0A */
    short f0C;      /* 0x0C */
    short f0E;      /* 0x0E */
    short f10;      /* 0x10 */
    short f12;      /* 0x12 */
    short pri;      /* 0x14 */
    signed char f16;
    signed char state;      /* 0x17: 0 free, 1 playing */
} VOICE;

/* per-channel volume/pan table entry */
typedef struct {
    unsigned short a, b, c, d;
} CHAN;

/* "current note" working state shared by the voice functions */
typedef struct {
    signed char ch;         /* 0x18: channel (0x20 = default) */
    signed char vab;        /* 0x19 */
    signed char note;       /* 0x1A */
    signed char fine;       /* 0x1B */
    signed char vol;        /* 0x1C */
    unsigned char pan;      /* 0x1D */
    signed char prog;       /* 0x1E */
    signed char base;       /* 0x1F: index of the program's first tone */
    signed char f08, f09;   /* 0x20, 0x21 */
    signed char pvol;       /* 0x22: program volume */
    unsigned char ppan;     /* 0x23: program pan */
    signed char ntones;     /* 0x24 */
    signed char tone;       /* 0x25 */
    unsigned char f0E;      /* 0x26 */
    unsigned char tpan;     /* 0x27: tone pan */
    signed char pri;        /* 0x28: tone priority */
    signed char center;     /* 0x29 */
    signed char shift;      /* 0x2A */
    signed char lo, hi;     /* 0x2B, 0x2C: tone note range */
    signed char mode;       /* 0x2D */
    short vag;              /* 0x2E */
    unsigned short voice;   /* 0x30 */
    short regofs;           /* 0x32 */
    short toneix;           /* 0x34 */
} SVMCUR;

/* this file's .bss (0x3C0 bytes, as in the later library). The voice/channel tables and the VAB state in
 * between are used through their extern names; bss_* reserve their place. */
static signed char snd_voice_count;          /* number of voices; static: uopt then keeps it in a register across the scans (SpuVmAlloc) */
extern VOICE snd_voices[];
extern CHAN snd_channels[];
extern short snd_vab_count;                /* VABs open */
extern unsigned char snd_vab_state[];      /* VAB state: 0 free, 1 loaded, 2 opened */
extern int snd_vab_body_src[];
extern unsigned short snd_adsr2_bias;
static char snd_voice_tables_space[0x358];        /* snd_voices voices .. snd_adsr2_bias */
/* file-local .bss (static): the stores to both words then share one lui, as in the ROM */
static int snd_reverb_param[2];
extern int snd_unused_800dee04;
/* file-local .bss: the stores to both halves share one lui */
static short snd_main_vol_init[2];
static int snd_unused_800dee0c, snd_unused_800dee10, snd_unused_800dee14;    /* unreferenced */
/* file-local .bss: the stores to its fields share one lui, and uopt knows the char stores
   through pointers can't alias it, so it hoists ntones/base/note out of the tone loops
   (snd_vm_collect_tones) */
static SVMCUR snd_vm_cur;
static char snd_vab_tables_space[0x28];         /* snd_vab_hdr_tbl .. snd_malloc_tbl */
extern int snd_vab_hdr_tbl[];
extern int snd_vab_prog_tbl[];
extern int snd_vab_tone_tbl[];
extern int snd_vab_spu_addr[];
extern int snd_vab_body_size[];
extern char snd_malloc_tbl[];
short snd_progs_per_vab = 0x80;         /* programs per VAB: 0x40 or 0x80 (the ROM reloads it: not static) */
volatile unsigned short *snd_spu_regs = (unsigned short *)0x1F801C00;   /* SPU voice registers */
short snd_mono_flag = 0;
unsigned short snd_pitch_table[193] = {   /* pitch steps: 12 semitones x 16 fine steps, then 2.0 */
    0x1000, 0x100E, 0x101D, 0x102C, 0x103B, 0x104A, 0x1059, 0x1068,
    0x1078, 0x1087, 0x1096, 0x10A5, 0x10B5, 0x10C4, 0x10D4, 0x10E3,
    0x10F3, 0x1103, 0x1113, 0x1122, 0x1132, 0x1142, 0x1152, 0x1162,
    0x1172, 0x1182, 0x1193, 0x11A3, 0x11B3, 0x11C4, 0x11D4, 0x11E5,
    0x11F5, 0x1206, 0x1216, 0x1227, 0x1238, 0x1249, 0x125A, 0x126B,
    0x127C, 0x128D, 0x129E, 0x12AF, 0x12C1, 0x12D2, 0x12E3, 0x12F5,
    0x1306, 0x1318, 0x132A, 0x133C, 0x134D, 0x135F, 0x1371, 0x1383,
    0x1395, 0x13A7, 0x13BA, 0x13CC, 0x13DE, 0x13F1, 0x1403, 0x1416,
    0x1428, 0x143B, 0x144E, 0x1460, 0x1473, 0x1486, 0x1499, 0x14AC,
    0x14BF, 0x14D3, 0x14E6, 0x14F9, 0x150D, 0x1520, 0x1534, 0x1547,
    0x155B, 0x156F, 0x1583, 0x1597, 0x15AB, 0x15BF, 0x15D3, 0x15E7,
    0x15FB, 0x1610, 0x1624, 0x1638, 0x164D, 0x1662, 0x1676, 0x168B,
    0x16A0, 0x16B5, 0x16CA, 0x16DF, 0x16F4, 0x170A, 0x171F, 0x1734,
    0x174A, 0x175F, 0x1775, 0x178B, 0x17A1, 0x17B6, 0x17CC, 0x17E2,
    0x17F9, 0x180F, 0x1825, 0x183B, 0x1852, 0x1868, 0x187F, 0x1896,
    0x18AC, 0x18C3, 0x18DA, 0x18F1, 0x1908, 0x191F, 0x1937, 0x194E,
    0x1965, 0x197D, 0x1995, 0x19AC, 0x19C4, 0x19DC, 0x19F4, 0x1A0C,
    0x1A24, 0x1A3C, 0x1A55, 0x1A6D, 0x1A85, 0x1A9E, 0x1AB7, 0x1ACF,
    0x1AE8, 0x1B01, 0x1B1A, 0x1B33, 0x1B4C, 0x1B66, 0x1B7F, 0x1B98,
    0x1BB2, 0x1BCC, 0x1BE5, 0x1BFF, 0x1C19, 0x1C33, 0x1C4D, 0x1C67,
    0x1C82, 0x1C9C, 0x1CB7, 0x1CD1, 0x1CEC, 0x1D07, 0x1D22, 0x1D3D,
    0x1D58, 0x1D73, 0x1D8E, 0x1DA9, 0x1DC5, 0x1DE0, 0x1DFC, 0x1E18,
    0x1E34, 0x1E50, 0x1E6C, 0x1E88, 0x1EA4, 0x1EC1, 0x1EDD, 0x1EFA,
    0x1F16, 0x1F33, 0x1F50, 0x1F6D, 0x1F8A, 0x1FA7, 0x1FC5, 0x1FE2,
    0x2000,
};
short snd_vm_init_flag = 0;
extern int snd_cur_vab_hdr;
/* program attributes of the current VAB (0x10 bytes per program) */
typedef struct {
    unsigned char tones, mvol, prior, mode, mpan, pad5[3];
    int first;                  /* 0x08: index of the program's first tone */
    unsigned short vagend_a;    /* 0x0C */
    unsigned short vagend_b;    /* 0x0E */
} ProgAtr;
extern ProgAtr *snd_cur_prog_tbl;
/* tone attributes of the current VAB (0x20 bytes per tone) */
typedef struct {
    unsigned char pri, mode, vol, pan, center, shift, min, max;
    unsigned char vib[8];
    unsigned short adsr1, adsr2;
    short prog, vag;
    short reserved[4];
} VagAtr;
extern VagAtr *snd_cur_tone_tbl;
extern unsigned short snd_kon_lo;
extern unsigned short snd_kon_hi;
extern unsigned short snd_koff_lo;
extern unsigned short snd_koff_hi;
extern unsigned short snd_eon_lo;
extern unsigned short snd_eon_hi;

extern void SpuSetReverb();
extern void SpuSetReverbModeParam();
extern int SpuWrite();
extern void SpuSetTransferMode();
extern void SpuSetTransferStartAddr();
extern int SpuIsTransferCompleted();
extern void spu_set_transfer_pending();
extern int spu_transfer_pending();
extern void SpuInitMalloc();
extern int SpuMalloc();
extern void SpuFree();
extern int SpuVmAlloc();
extern void SpuVmKeyOnNow();
extern void snd_vm_set_voice_regs();
extern int SpuVmVSetUp();
extern int SpuVmSeKeyOff();
extern short SsVabTransBody();
extern short SsVabOpenHead();
extern void SpuVmKeyOffNow();
extern int snd_vm_collect_tones();
extern unsigned short snd_vm_note_pitch();
extern unsigned short snd_vm_note2pitch();
extern void SpuVmFlush();

/* NON_MATCHING: compiler: this libsnd was built with MIPS cc 2.0 (NEWS-OS CC.200), which compiles this function to the ROM's code (tools/news/cc200); 2.11 schedules/allocates differently */
void SpuVmInit(n)
    char n;
{
    unsigned short i;
    CHAN *c;
    unsigned short m;

    spu_set_transfer_pending(0);
    snd_vm_init_flag = 0;
    snd_adsr2_bias = 0;
    SpuInitMalloc(0x20, snd_malloc_tbl);
    snd_vab_count = 0;
    i = 0;
    do {
        snd_vab_state[i] = 0;
        i++;
    } while (i == 0);
    m = n;
    if (m >= 0x18)
        snd_voice_count = 0x18;
    else
        snd_voice_count = m;
    for (i = 0; i < snd_voice_count; i++) {
        snd_voices[i].age = 0x18;
        snd_voices[i].f00 = 0xFF;
        snd_voices[i].state = 0;
        snd_voices[i].pitch = 0;
        snd_voices[i].spu6 = 0;
        snd_voices[i].f0A = 0xFF;
        snd_voices[i].f0C = 0;
        snd_voices[i].f0E = 0;
        snd_voices[i].f10 = 0xFF;
        snd_vm_cur.voice = i;
    }
    for (i = 0; i < 0x21; i++) {
        c = &snd_channels[i];
        c->a = 0x7F;
        c->b = 0x7F;
        c->c = 0x7F;
        c->d = 0x40;
    }
    snd_kon_lo = 0;
    snd_kon_hi = 0;
    snd_koff_lo = 0;
    snd_eon_lo = 0;
    snd_eon_hi = 0;
    snd_reverb_param[0] = 0;
    snd_main_vol_init[0] = 0x3FFF;
    snd_main_vol_init[1] = 0x3FFF;
    snd_unused_800dee04 = 0;
}

/* pick a voice to use: a free one, else steal the best candidate; 0x63 = none */
int SpuVmAlloc()
{
    unsigned short a, b, c, d;
    unsigned char best, best2;
    unsigned char i;

    a = 0xFFFF;
    b = 0xFFFF;
    c = 0xFFFF;
    d = 0xFFFF;
    best = 0x63;
    best2 = 0x63;
    for (i = 0; i < snd_voice_count; i++) {
        if (snd_voices[i].state == 0) {
            if (snd_voices[i].spu6 == 0)
                return i;
            if (snd_voices[i].pri < a) {
                a = snd_voices[i].pri;
                c = snd_voices[i].spu6;
                best = i;
            } else if (a == snd_voices[i].pri && snd_voices[i].spu6 < c) {
                c = snd_voices[i].spu6;
                best = i;
            }
        } else if (best == 0x63 && snd_vm_cur.pri >= snd_voices[i].pri) {
            if (snd_voices[i].pri < b) {
                d = snd_voices[i].spu6;
                b = snd_voices[i].pri;
                best2 = i;
            } else if (b == snd_voices[i].pri && snd_voices[i].spu6 < d) {
                d = snd_voices[i].spu6;
                best2 = i;
            }
        }
        snd_voices[i].age++;
    }
    if (best != 0x63)
        return best;
    if (best2 != 0x63)
        return best2;
    d = 0;
    best2 = snd_voice_count;
    for (i = 0; i < snd_voice_count; i++) {
        if (snd_vm_cur.pri >= snd_voices[i].pri && d < snd_voices[i].age) {
            d = snd_voices[i].age;
            best2 = i;
        }
    }
    return best2;
}

/* NON_MATCHING: register allocation (cc 2.0 too: pitch narrowed in place in $a1 in the ROM, into a temporary here); 2.11 differs more */
void SpuVmKeyOnNow(nvoices, pitch)
    int nvoices;
    unsigned short pitch;
{
    unsigned l, r, lv, rv;
    unsigned short lo, hi;
    int vox;
    int voice;
    VOICE *v;

    lv = snd_channels[snd_vm_cur.ch].b * 0x3FFF * snd_vm_cur.vol / 16129;
    rv = snd_channels[snd_vm_cur.ch].c * 0x3FFF * snd_vm_cur.vol / 16129;
    lv = lv * snd_vm_cur.pvol / 127;
    rv = rv * snd_vm_cur.pvol / 127;
    if (snd_vm_cur.tpan < 0x40) {
        l = lv;
        r = rv * snd_vm_cur.tpan >> 6;
    } else {
        l = lv * (0x7F - snd_vm_cur.tpan) >> 6;
        r = rv;
    }
    if (snd_vm_cur.ppan < 0x40) {
        r = r * snd_vm_cur.ppan >> 6;
    } else {
        l = l * (0x7F - snd_vm_cur.ppan) >> 6;
    }
    if (snd_vm_cur.pan < 0x40) {
        r = r * snd_vm_cur.pan >> 6;
    } else {
        l = l * (0x7F - snd_vm_cur.pan) >> 6;
    }
    if (snd_mono_flag == 1) {
        if (l < r)
            l = r;
        else
            r = l;
    }
    voice = (short)snd_vm_cur.voice;
    v = &snd_voices[voice];
    vox = (voice * 8) & 0xFFFF;
    snd_spu_regs[vox + 2] = pitch;
    l = l * l / 0x3FFF;
    r = r * r / 0x3FFF;
    snd_spu_regs[vox] = l;
    snd_spu_regs[vox + 1] = r;
    v->pitch = pitch;
    v->state = 1;
    if (voice < 0x10) {
        lo = 1 << voice;
        hi = 0;
    } else {
        lo = 0;
        hi = 1 << (voice + 0x10);
    }
    if (snd_vm_cur.mode & 4) {
        snd_eon_lo |= lo;
        snd_eon_hi |= hi;
    } else {
        snd_eon_lo &= ~lo;
        snd_eon_hi &= ~hi;
    }
    snd_kon_lo |= lo;
    snd_kon_hi |= hi;
}

void SpuVmKeyOffNow(unused)
    int unused;
{
    unsigned short lo, hi;
    VOICE *v;

    if (snd_vm_cur.voice < 0x10) {
        lo = 1 << snd_vm_cur.voice;
        hi = 0;
    } else {
        lo = 0;
        hi = 1 << (snd_vm_cur.voice + 0x10);
    }
    v = &snd_voices[snd_vm_cur.voice];
    v->pitch = 0;
    v->state = 0;
    v->f00 = 0;
    snd_koff_lo |= lo;
    snd_koff_hi |= hi;
}

/* pitch table lookup for the current note */
/* NON_MATCHING: compiler: the later library's matching source (the remainder local m puts n/oct in the
   ROM's $a2/$a3); what is left is MIPS cc 2.0's scheduling, as in the rest of this file */
unsigned short snd_vm_note_pitch()
{
    short n, oct;
    unsigned short fine;
    unsigned short p;
    short m;

    n = snd_vm_cur.note - snd_vm_cur.center + 0x3C;
    fine = snd_vm_cur.shift / 8;
    m = n % 12;
    oct = n / 12;
    if (fine >= 0x10)
        fine = 0xF;
    p = snd_pitch_table[m * 0x10 + fine];
    oct = oct - 5;
    if (oct > 0)
        p = p << oct;
    else if (oct < 0)
        p = p >> -oct;
    return p;
}

/* collect the tones of the current program that cover the current note */
/* NON_MATCHING: compiler: this libsnd was built with MIPS cc 2.0 (NEWS-OS CC.200), which compiles this function to the ROM's code (tools/news/cc200); 2.11 schedules/allocates differently */
int snd_vm_collect_tones(prog, tones)
    char *prog;
    char *tones;
{
    int n;
    signed char i;
    n = 0;
    for (i = 0; i < snd_vm_cur.ntones; i++) {
        if (snd_cur_tone_tbl[snd_vm_cur.base * 0x10 + i].min <= snd_vm_cur.note && snd_vm_cur.note <= snd_cur_tone_tbl[snd_vm_cur.base * 0x10 + i].max) {
            tones[n] = snd_cur_tone_tbl[snd_vm_cur.base * 0x10 + i].vag;
            prog[n] = i;
            n = (n + 1) & 0xFF;
        }
    }
    return n;
}

/* program the SPU voice registers (start address, ADSR) for the current tone */
/* NON_MATCHING: compiler: this libsnd was built with MIPS cc 2.0 (NEWS-OS CC.200), which compiles this function to the ROM's code (tools/news/cc200); 2.11 schedules/allocates differently */
void snd_vm_set_voice_regs()
{
    int tone, vag;

    snd_vm_cur.regofs = (short)snd_vm_cur.voice * 8;
    tone = snd_vm_cur.base * 0x10 + snd_vm_cur.tone;
    vag = snd_vm_cur.vag;
    snd_vm_cur.toneix = tone;
    if ((vag & 1) > 0)
        snd_spu_regs[snd_vm_cur.regofs + 3] = snd_cur_prog_tbl[(vag - 1) / 2].vagend_a;
    else
        snd_spu_regs[snd_vm_cur.regofs + 3] = snd_cur_prog_tbl[(vag - 1) / 2].vagend_b;
    snd_spu_regs[snd_vm_cur.regofs + 4] = snd_cur_tone_tbl[tone].adsr1;
    snd_spu_regs[snd_vm_cur.regofs + 5] = snd_cur_tone_tbl[tone].adsr2 + snd_adsr2_bias;
}

/* select VAB vab / program prog as the current one; -1 if not available */
/* NON_MATCHING: compiler: this libsnd was built with MIPS cc 2.0 (NEWS-OS CC.200), which compiles this function to the ROM's code (tools/news/cc200); 2.11 schedules/allocates differently */
int SpuVmVSetUp(vab, prog)
    short vab;
    short prog;
{
    if (vab > 0 || vab < 0 || snd_vab_state[vab] != 1 || prog >= snd_progs_per_vab)
        return -1;
    snd_cur_vab_hdr = snd_vab_hdr_tbl[vab];
    snd_cur_prog_tbl = (ProgAtr *)snd_vab_prog_tbl[vab];
    snd_cur_tone_tbl = (VagAtr *)snd_vab_tone_tbl[vab];
    snd_vm_cur.vab = vab;
    snd_vm_cur.prog = prog;
    snd_vm_cur.base = snd_cur_prog_tbl[prog].first;
    return 0;
}

/* key on: allocate a voice for every tone of the program that covers the note */
#define TONE(f) (snd_cur_tone_tbl[(snd_vm_cur.base * 0x10 + snd_vm_cur.tone) & 0xFFFF].f)
#define PROG(f) (snd_cur_prog_tbl[prog].f)

/* NON_MATCHING: compiler: this libsnd was built with MIPS cc 2.0 (NEWS-OS CC.200), which compiles this function to the ROM's code (tools/news/cc200); 2.11 schedules/allocates differently */
int SpuVmSeKeyOn(ch, vab, prog, note, vol, pan)
    short ch, vab, prog;
    unsigned short note;
    unsigned short vol, pan;
{
    int unused[2];
    char tonebuf[0x80];
    char progbuf[0x80];
    int result;
    unsigned char ntones, i;

    if (SpuVmVSetUp(vab, prog) != 0)
        return -1;
    snd_vm_cur.ch = ch;
    snd_vm_cur.note = note;
    snd_vm_cur.fine = 0;
    snd_vm_cur.vol = vol;
    snd_vm_cur.pan = pan;
    snd_vm_cur.pvol = PROG(mvol); snd_vm_cur.ppan = PROG(mpan); snd_vm_cur.ntones = PROG(tones);
    result = 0;
    if (snd_vm_cur.base >= *(unsigned short *)(snd_cur_vab_hdr + 0x12))
        return -1;
    if (vol == 0) {
        SpuVmSeKeyOff(ch, vab, prog, note);
    } else {
        ntones = snd_vm_collect_tones(progbuf, tonebuf);
        for (i = 0; i < ntones; i++) {
            snd_vm_cur.vag = (unsigned char)tonebuf[i];
            snd_vm_cur.tone = progbuf[i];
            snd_vm_cur.pri = TONE(pri);
            snd_vm_cur.f0E = TONE(vol);
            snd_vm_cur.tpan = TONE(pan);
            snd_vm_cur.center = TONE(center);
            snd_vm_cur.shift = TONE(shift);
            snd_vm_cur.mode = TONE(mode);
            snd_vm_cur.lo = TONE(min);
            snd_vm_cur.hi = TONE(max);
            if ((short)(snd_vm_cur.voice = SpuVmAlloc()) < snd_voice_count) {
                snd_voices[(short)snd_vm_cur.voice].state = 1;
                snd_voices[(short)snd_vm_cur.voice].age = 0;
                snd_voices[(short)snd_vm_cur.voice].f0A = snd_vm_cur.ch;
                snd_voices[(short)snd_vm_cur.voice].f12 = snd_vm_cur.vab;
                snd_voices[(short)snd_vm_cur.voice].f0C = snd_vm_cur.base;
                snd_voices[(short)snd_vm_cur.voice].f0E = prog;
                snd_voices[(short)snd_vm_cur.voice].f10 = snd_vm_cur.tone;
                snd_voices[(short)snd_vm_cur.voice].f08 = note;
                snd_voices[(short)snd_vm_cur.voice].pri = snd_vm_cur.pri;
                snd_voices[(short)snd_vm_cur.voice].f00 = snd_vm_cur.vag;
                snd_vm_set_voice_regs();
                SpuVmKeyOnNow(ntones, snd_vm_note_pitch() & 0xFFFF);
                result = (result << 4) | (short)snd_vm_cur.voice;
            }
        }
    }
    return result;
}

/* key off every voice playing this channel/program/note/VAB */
int SpuVmSeKeyOff(ch, vab, prog, note)
    short ch, vab, prog;
    unsigned short note;
{
    unsigned char i, count;
    int n;

    n = snd_voice_count;
    count = 0;
    for (i = 0; i < n; i++) {
        if (note == snd_voices[i].f08 && prog == snd_voices[i].f0E && ch == snd_voices[i].f0A && vab == snd_voices[i].f12) {
            snd_vm_cur.voice = i;
            SpuVmKeyOffNow(0);
            count++;
        }
    }
    return count;
}

/* latch the SPU key-on/key-off state accumulated by the functions above */
/* NON_MATCHING: compiler: this libsnd was built with MIPS cc 2.0 (NEWS-OS CC.200), which compiles this function to the ROM's code (tools/news/cc200); 2.11 schedules/allocates differently */
void SpuVmFlush()
{
    unsigned char i;

    i = 0;
    while (i < snd_voice_count) {
        snd_voices[i].spu6 = snd_spu_regs[i * 8 + 6];
        i++;
    }
    snd_koff_lo &= ~snd_kon_lo;
    snd_koff_hi &= ~snd_kon_hi;
    snd_spu_regs[0xC6] = snd_koff_lo;
    snd_spu_regs[0xC7] = snd_koff_hi;
    snd_spu_regs[0xC4] = snd_kon_lo;
    snd_spu_regs[0xC5] = snd_kon_hi;
    snd_spu_regs[0xCC] = snd_eon_lo;
    snd_spu_regs[0xCD] = snd_eon_hi;
    snd_koff_lo = 0;
    snd_koff_hi = 0;
    snd_kon_lo = 0;
    snd_kon_hi = 0;
}

/* close a VAB */
void SsVabClose(vab)
    short vab;
{
    if (vab >= 0 && vab <= 0) {
        if (snd_vab_state[vab] == 1) {
            SpuFree(snd_vab_spu_addr[vab]);
            snd_vab_state[vab] = 0;
            snd_vab_count--;
        }
    }
}

/* open and transfer a VAB: claim a slot, validate "VABp"/"VAB " header, transfer the body */
short SsVabOpen(vab, unused)
    int vab;
    int unused;
{
    short id;

    id = SsVabOpenHead(vab, -1);
    if (id != -1)
        id = SsVabTransBody(snd_vab_body_src[id], id);
    return id;
}

/* open a VAB header: claim a slot, check the id and sizes, compute the SPU addresses */
/* NON_MATCHING: register allocation and frame, as in the later library (cc 2.0 closer than 2.11) */
short SsVabOpenHead(vab, id)
    char *vab;
    short id;
{
    short slot;
    unsigned char ntones;
    int sizes[0x100];
    int total, i, acc;
    char *prog;
    unsigned short *vagsz;
    int body;
    int magic;

    if (spu_transfer_pending(vab) == 1)
        return -1;
    spu_set_transfer_pending(1);
    if (id > 0) {
        spu_set_transfer_pending(0);
        return -1;
    }
    if (id == -1) {
        for (i = 0; i < 1; i++) {
            if (snd_vab_state[i] == 0) {
                snd_vab_state[i] = 1;
                snd_vab_count++;
                slot = i;
                break;
            }
        }
    } else {
        if (snd_vab_state[id] != 0)
            ;
        else {
            snd_vab_state[id] = 1;
            snd_vab_count++;
            slot = id;
        }
    }
    if (slot > 0) {
        snd_vab_state[id] = 0;
        spu_set_transfer_pending(0);
        snd_vab_count--;
        return -1;
    }
    snd_vab_hdr_tbl[slot] = (int)vab;
    snd_cur_vab_hdr = (int)vab;
    magic = *(int *)vab;
    if (magic != 0x56414220 && magic != 0x56414270) {
        snd_vab_state[id] = 0;
        spu_set_transfer_pending(0);
        snd_vab_count--;
        return -1;
    }
    if (magic == 0x56414220 || *(int *)(vab + 4) < 5)
        snd_progs_per_vab = 0x40;
    else
        snd_progs_per_vab = 0x80;
    if ((unsigned)snd_progs_per_vab < *(unsigned short *)(vab + 0x12)) {
        snd_vab_state[id] = 0;
        spu_set_transfer_pending(0);
        snd_vab_count--;
        return -1;
    }
    prog = vab + 0x20;
    snd_vab_prog_tbl[slot] = (int)prog;
    snd_cur_prog_tbl = (ProgAtr *)prog;
    vagsz = (unsigned short *)&snd_cur_prog_tbl[snd_progs_per_vab];
    acc = 0;
    for (i = 0; i < snd_progs_per_vab; i++) {
        snd_cur_prog_tbl[i].first = acc;
        if (snd_cur_prog_tbl[i].tones != 0)
            acc++;
    }
    snd_vab_tone_tbl[slot] = (int)vagsz;
    snd_cur_tone_tbl = (VagAtr *)vagsz;
    ntones = *(unsigned char *)(snd_cur_vab_hdr + 0x16);
    vagsz = (unsigned short *)((int)vagsz + (*(unsigned short *)(snd_cur_vab_hdr + 0x12) << 9));
    total = 0;
    for (i = 0; i < 0x100; i++, vagsz++) {
        if (ntones >= i) {
            if (*(int *)(snd_cur_vab_hdr + 4) < 5)
                sizes[i] = *vagsz * 4;
            else
                sizes[i] = *vagsz * 8;
            total += sizes[i];
        }
    }
    snd_vab_body_src[slot] = (int)vagsz;
    body = SpuMalloc(total, total, vagsz, 0x100);
    if (body == -1) {
        snd_vab_state[id] = 0;
        spu_set_transfer_pending(0);
        snd_vab_count--;
        return -1;
    }
    if ((unsigned)(body + total) >= 0x80001) {
        snd_vab_state[id] = 0;
        spu_set_transfer_pending(0);
        snd_vab_count--;
        return -1;
    }
    snd_vab_spu_addr[slot] = body;
    acc = 0;
    i = 0;
    do {
        acc += sizes[i];
        if (i % 2 == 0)
            snd_cur_prog_tbl[i / 2].vagend_a = (unsigned)(body + acc) >> 3;
        else
            snd_cur_prog_tbl[i / 2].vagend_b = (unsigned)(body + acc) >> 3;
        i++;
    } while (ntones >= i);
    snd_vab_body_size[slot] = acc;
    snd_vab_state[slot] = 2;
    return slot;
}

/* transfer the VAB body to SPU RAM */
/* NON_MATCHING: compiler: this libsnd was built with MIPS cc 2.0 (NEWS-OS CC.200), which compiles this function to the ROM's code (tools/news/cc200); 2.11 schedules/allocates differently */
short SsVabTransBody(body, id)
    int body;
    short id;
{
    int addr;

    if (id >= 2 || id < 0)
        return -1;
    if (snd_vab_state[id] != 2)
        return -1;
    addr = snd_vab_spu_addr[id];
    SpuSetTransferMode(1);
    SpuSetTransferStartAddr(addr);
    if (SpuWrite(body, snd_vab_body_size[id]) != snd_vab_body_size[id])
        return -1;
    snd_vab_state[id] = 1;
    return id;
}

short SsVabTransCompleted(a)
    short a;
{
    return SpuIsTransferCompleted(a);
}

/* pitch table lookup for note n with fine shift f of the current tone */
/* NON_MATCHING: compiler: this libsnd was built with MIPS cc 2.0 (NEWS-OS CC.200), which compiles this function to the ROM's code (tools/news/cc200); 2.11 schedules/allocates differently */
unsigned short snd_vm_note2pitch(n, f)
    unsigned short n;
    unsigned short f;
{
    short t, a, oct;
    int hi;
    unsigned short p;

    t = snd_vm_cur.base * 0x10 + snd_vm_cur.tone;
    a = (f + snd_cur_tone_tbl[t].shift) >> 3;
    hi = 0;
    if (a >= 0x10) {
        hi = 1;
        a -= 0x10;
    }
    hi = (short)(hi + (short)(n - snd_cur_tone_tbl[t].center + 0x3C));
    oct = (short)(hi / 12) - 5;
    p = snd_pitch_table[(short)(hi % 12) * 0x10 + a];
    if (oct > 0)
        p = p << oct;
    else if (oct < 0)
        p = p >> -oct;
    return p;
}

/* simple key on: vab, prog, tone, note, fine, volume left/right */
/* NON_MATCHING: as in the later library: the ROM keeps snd_vm_cur.vag in a register (stored on both paths of its test) and tone in $a1 (cc 2.0 and 2.11 alike) */
short SpuVmKeyOn(vab, prog, tone, note, fine, voll, volr)
    short vab, prog, tone, note, fine, voll, volr;
{
    short v;

    if (SpuVmVSetUp(vab, prog) != 0)
        return -1;
    snd_vm_cur.ch = 0x20;
    snd_vm_cur.note = note;
    snd_vm_cur.fine = fine;
    snd_vm_cur.tone = tone;
    if (voll == volr) {
        snd_vm_cur.pan = 0x40;
        snd_vm_cur.vol = voll;
    } else if (volr < voll) {
        snd_vm_cur.pan = volr * 64 / voll;
        snd_vm_cur.vol = voll;
    } else {
        snd_vm_cur.pan = 0x7F - (signed char)(voll * 64 / volr);
        snd_vm_cur.vol = volr;
    }
    snd_vm_cur.pri = snd_cur_tone_tbl[(short)(snd_vm_cur.base * 0x10 + (signed char)tone)].pri;
    if (snd_cur_tone_tbl[(short)(snd_vm_cur.base * 0x10 + (signed char)tone)].vag == 0)
        return -1;
    snd_vm_cur.vag = snd_cur_tone_tbl[(short)(snd_vm_cur.base * 0x10 + (signed char)tone)].vag;
    v = SpuVmAlloc();
    if (snd_voice_count == v)
        return -1;
    snd_vm_cur.voice = v;
    snd_voices[v].f0A = 0x20;
    snd_voices[v].f12 = vab;
    snd_voices[v].f0C = snd_vm_cur.base;
    snd_voices[v].f0E = prog;
    snd_voices[v].f10 = (tone << 24) >> 24;
    snd_voices[v].f00 = snd_vm_cur.vag;
    snd_voices[v].state = 1;
    snd_voices[v].age = 0;
    snd_voices[v].f08 = note;
    snd_vm_set_voice_regs();
    SpuVmKeyOnNow(1, snd_vm_note2pitch((unsigned short)note, (unsigned short)fine));
    return v;
}

/* key off a voice if it still matches */
/* NON_MATCHING: compiler: this libsnd was built with MIPS cc 2.0 (NEWS-OS CC.200), which compiles this function to the ROM's code (tools/news/cc200); 2.11 schedules/allocates differently */
int SpuVmKeyOff(v, vab, prog, tone, note)
    short v, vab, prog, tone, note;
{
    VOICE *vp;

    vp = &snd_voices[v];
    if (vp->state == 1 && vab == vp->f12 && prog == vp->f0E && tone == vp->f10 && note == vp->f08) {
        snd_vm_cur.voice = v;
        SpuVmKeyOffNow(0, vab, prog, tone);
        return 0;
    }
    return -1;
}

void SsUtReverbOn()
{
    SpuSetReverb(1);
}

void SsUtReverbOff()
{
    SpuSetReverb(0);
}

short SsUtSetReverbType(n)
    short n;
{
    if (n >= 0 && n < 10) {
        snd_reverb_param[0] = 1;
        snd_reverb_param[1] = n;
        SpuSetReverbModeParam(snd_reverb_param);
        return n;
    }
    return -1;
}

/* main volume left/right, scaled from 0..127 */
void SsUtSetReverbDepth(l, r)
    short l, r;
{
    snd_reverb_param[0] = 6;            /* mask: depth left and right */
    snd_main_vol_init[0] = l * 0x7FFF / 127;
    snd_main_vol_init[1] = r * 0x7FFF / 127;
    SpuSetReverbModeParam(snd_reverb_param);
}

void SsUtFlush()
{
    SpuVmFlush();
}
