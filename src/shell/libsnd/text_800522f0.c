/*
 * libsnd (Sony sound library), the part the shell links: voice allocation, VAB loading and
 * key-on/off. Follows libgpu's otag.c in the ROM.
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

/* "current note" working state shared by the voice functions (0x800DEE18) */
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

/* this file's .bss (0x800DEAA0..0x800DEE60). The voice/channel tables and the VAB state in
 * between are used through their extern names; bss_* reserve their place. */
static signed char D_800DEAA0;          /* number of voices; static: uopt then keeps it in a register across the scans (SpuVmAlloc) */
extern VOICE D_800DEAA8[];
extern CHAN D_800DECE8[];
extern short D_800DEDF0;                /* VABs open */
extern unsigned char D_800DEDF2[];      /* VAB state: 0 free, 1 loaded, 2 opened */
extern int D_800DEDF4[];
extern unsigned short D_800DEDF8;
static char bss_800DEAA8[0x358];        /* D_800DEAA8 voices .. D_800DEDF8 */
/* file-local .bss (static): the stores to both words then share one lui, as in the ROM */
static int D_800DEE00[2];
extern int D_800DEE04;
/* file-local .bss: the stores to both halves share one lui */
static short D_800DEE08[2];
static int bss_800DEE0C, bss_800DEE10, bss_800DEE14;    /* unreferenced */
/* file-local .bss: the stores to its fields share one lui, and uopt knows the char stores
   through pointers can't alias it, so it hoists ntones/base/note out of the tone loops
   (snd_vm_collect_tones) */
static SVMCUR D_800DEE18;
static char bss_800DEE38[0x28];         /* D_800DEE38 .. D_800DEE50 */
extern int D_800DEE38[];
extern int D_800DEE3C[];
extern int D_800DEE40[];
extern int D_800DEE44[];
extern int D_800DEE48[];
extern char D_800DEE50[];
extern short D_800797C0;
extern short D_80079630;   /* the ROM reloads it: not static */                /* programs per VAB: 0x40 or 0x80 */
extern volatile unsigned short *D_80079634;     /* SPU voice registers */
extern short D_80079638;
extern unsigned short D_8007963C[];     /* pitch table, 12 x 16 */
extern int D_80079F38;
/* program attributes of the current VAB (0x10 bytes per program) */
typedef struct {
    unsigned char tones, mvol, prior, mode, mpan, pad5[3];
    int first;                  /* 0x08: index of the program's first tone */
    unsigned short vagend_a;    /* 0x0C */
    unsigned short vagend_b;    /* 0x0E */
} ProgAtr;
extern ProgAtr *D_80079F3C;
/* tone attributes of the current VAB (0x20 bytes per tone) */
typedef struct {
    unsigned char pri, mode, vol, pan, center, shift, min, max;
    unsigned char vib[8];
    unsigned short adsr1, adsr2;
    short prog, vag;
    short reserved[4];
} VagAtr;
extern VagAtr *D_80079F40;
extern unsigned short D_80079F4C;
extern unsigned short D_80079F4E;
extern unsigned short D_80079F50;
extern unsigned short D_80079F52;
extern unsigned short D_80079F54;
extern unsigned short D_80079F56;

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

void SpuVmInit(n)
    char n;
{
    unsigned short i;
    CHAN *c;
    unsigned short m;

    spu_set_transfer_pending(0);
    D_800797C0 = 0;
    D_800DEDF8 = 0;
    SpuInitMalloc(0x20, D_800DEE50);
    D_800DEDF0 = 0;
    i = 0;
    do {
        D_800DEDF2[i] = 0;
        i++;
    } while (i == 0);
    m = n;
    if (m >= 0x18)
        D_800DEAA0 = 0x18;
    else
        D_800DEAA0 = m;
    for (i = 0; i < D_800DEAA0; i++) {
        D_800DEAA8[i].age = 0x18;
        D_800DEAA8[i].f00 = 0xFF;
        D_800DEAA8[i].state = 0;
        D_800DEAA8[i].pitch = 0;
        D_800DEAA8[i].spu6 = 0;
        D_800DEAA8[i].f0A = 0xFF;
        D_800DEAA8[i].f0C = 0;
        D_800DEAA8[i].f0E = 0;
        D_800DEAA8[i].f10 = 0xFF;
        D_800DEE18.voice = i;
    }
    for (i = 0; i < 0x21; i++) {
        c = &D_800DECE8[i];
        c->a = 0x7F;
        c->b = 0x7F;
        c->c = 0x7F;
        c->d = 0x40;
    }
    D_80079F4C = 0;
    D_80079F4E = 0;
    D_80079F50 = 0;
    D_80079F54 = 0;
    D_80079F56 = 0;
    D_800DEE00[0] = 0;
    D_800DEE08[0] = 0x3FFF;
    D_800DEE08[1] = 0x3FFF;
    D_800DEE04 = 0;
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
    for (i = 0; i < D_800DEAA0; i++) {
        if (D_800DEAA8[i].state == 0) {
            if (D_800DEAA8[i].spu6 == 0)
                return i;
            if (D_800DEAA8[i].pri < a) {
                a = D_800DEAA8[i].pri;
                c = D_800DEAA8[i].spu6;
                best = i;
            } else if (a == D_800DEAA8[i].pri && D_800DEAA8[i].spu6 < c) {
                c = D_800DEAA8[i].spu6;
                best = i;
            }
        } else if (best == 0x63 && D_800DEE18.pri >= D_800DEAA8[i].pri) {
            if (D_800DEAA8[i].pri < b) {
                d = D_800DEAA8[i].spu6;
                b = D_800DEAA8[i].pri;
                best2 = i;
            } else if (b == D_800DEAA8[i].pri && D_800DEAA8[i].spu6 < d) {
                d = D_800DEAA8[i].spu6;
                best2 = i;
            }
        }
        D_800DEAA8[i].age++;
    }
    if (best != 0x63)
        return best;
    if (best2 != 0x63)
        return best2;
    d = 0;
    best2 = D_800DEAA0;
    for (i = 0; i < D_800DEAA0; i++) {
        if (D_800DEE18.pri >= D_800DEAA8[i].pri && d < D_800DEAA8[i].age) {
            d = D_800DEAA8[i].age;
            best2 = i;
        }
    }
    return best2;
}

/* NON_MATCHING: 8/201 differing, same size: only vox/&VOICE temps are swapped ($a3/$a2 vs $a2/$a3; the ROM has vox in $a3, the VOICE address in $a2). Fixed this pass: `l = l * l / 0x3FFF; r = r * r / 0x3FFF;` written back into l/r (product reuses their registers), and no `& 0xFFFF` on lo/hi (the unsigned short store already narrows; the extra mask doubled the andi) */
void SpuVmKeyOnNow(nvoices, pitch)
    int nvoices;
    unsigned short pitch;
{
    unsigned l, r, lv, rv;
    unsigned short lo, hi;
    int vox;
    int voice;

    lv = D_800DECE8[D_800DEE18.ch].b * 0x3FFF * D_800DEE18.vol / 16129;
    rv = D_800DECE8[D_800DEE18.ch].c * 0x3FFF * D_800DEE18.vol / 16129;
    lv = lv * D_800DEE18.pvol / 127;
    rv = rv * D_800DEE18.pvol / 127;
    if (D_800DEE18.tpan < 0x40) {
        l = lv;
        r = rv * D_800DEE18.tpan >> 6;
    } else {
        l = lv * (0x7F - D_800DEE18.tpan) >> 6;
        r = rv;
    }
    if (D_800DEE18.ppan < 0x40) {
        r = r * D_800DEE18.ppan >> 6;
    } else {
        l = l * (0x7F - D_800DEE18.ppan) >> 6;
    }
    if (D_800DEE18.pan < 0x40) {
        r = r * D_800DEE18.pan >> 6;
    } else {
        l = l * (0x7F - D_800DEE18.pan) >> 6;
    }
    if (D_80079638 == 1) {
        if (l < r)
            l = r;
        else
            r = l;
    }
    voice = (short)D_800DEE18.voice;
    vox = (voice * 8) & 0xFFFF;
    D_80079634[vox + 2] = pitch;
    l = l * l / 0x3FFF;
    r = r * r / 0x3FFF;
    D_80079634[vox] = l;
    D_80079634[vox + 1] = r;
    D_800DEAA8[voice].pitch = pitch;
    D_800DEAA8[voice].state = 1;
    if (voice < 0x10) {
        lo = 1 << voice;
        hi = 0;
    } else {
        lo = 0;
        hi = 1 << (voice + 0x10);
    }
    if (D_800DEE18.mode & 4) {
        D_80079F54 |= lo;
        D_80079F56 |= hi;
    } else {
        D_80079F54 &= ~lo;
        D_80079F56 &= ~hi;
    }
    D_80079F4C |= lo;
    D_80079F4E |= hi;
}

void SpuVmKeyOffNow(unused)
    int unused;
{
    unsigned short lo, hi;
    VOICE *v;

    if (D_800DEE18.voice < 0x10) {
        lo = 1 << D_800DEE18.voice;
        hi = 0;
    } else {
        lo = 0;
        hi = 1 << (D_800DEE18.voice + 0x10);
    }
    v = &D_800DEAA8[D_800DEE18.voice];
    v->pitch = 0;
    v->state = 0;
    v->f00 = 0;
    D_80079F50 |= lo;
    D_80079F52 |= hi;
}

/* pitch table lookup for the current note */
/* NON_MATCHING: 17/54 differing, same size (unchanged with D_800DEE18 static); only the n/oct temp registers are swapped ($a2/$a3) (ROM: n in $a2, oct in $a3; ours the reverse; reordering/typing/compiled-out uses did not flip it). unsigned short fine gives the ROM's sltiu/andi copies; oct = n / 12 before the fine clamp gives the hoisted div. Also tried: decl orders, int/short n and oct, a separate quotient var, dead `if (n)` uses, 6 compiled-out n forms x 4 positions: none flips them */
unsigned short snd_vm_note_pitch()
{
    short n, oct;
    unsigned short fine;
    unsigned short p;
    n = D_800DEE18.note - D_800DEE18.center + 0x3C;
    fine = D_800DEE18.shift / 8;
    oct = n / 12;
    if (fine >= 0x10)
        fine = 0xF;
    p = D_8007963C[(short)(n % 12) * 0x10 + fine];
    oct = oct - 5;
    if (oct > 0)
        p = p << oct;
    else if (oct < 0)
        p = p >> -oct;
    return p;
}

/* collect the tones of the current program that cover the current note */
int snd_vm_collect_tones(prog, tones)
    char *prog;
    char *tones;
{
    int n;
    signed char i;
    n = 0;
    for (i = 0; i < D_800DEE18.ntones; i++) {
        if (D_80079F40[D_800DEE18.base * 0x10 + i].min <= D_800DEE18.note && D_800DEE18.note <= D_80079F40[D_800DEE18.base * 0x10 + i].max) {
            tones[n] = D_80079F40[D_800DEE18.base * 0x10 + i].vag;
            prog[n] = i;
            n = (n + 1) & 0xFF;
        }
    }
    return n;
}

/* program the SPU voice registers (start address, ADSR) for the current tone */
void snd_vm_set_voice_regs()
{
    short v8;
    int tone, vag;
    v8 = (short)D_800DEE18.voice * 8;
    if (v8 == 0) ;      /* compiled out: keeps v8 computed at the top */
    tone = D_800DEE18.base * 0x10 + D_800DEE18.tone;
    vag = D_800DEE18.vag;
    D_800DEE18.toneix = tone;
    if ((vag & 1) > 0)
        D_80079634[v8 + 3] = D_80079F3C[(vag - 1) / 2].vagend_a;
    else
        D_80079634[v8 + 3] = D_80079F3C[(vag - 1) / 2].vagend_b;
    D_80079634[v8 + 4] = D_80079F40[tone].adsr1;
    D_80079634[v8 + 5] = D_80079F40[tone].adsr2 + D_800DEDF8;
    D_800DEE18.regofs = v8;
}

/* NON_MATCHING: 9/51 differing, 4 bytes long (was 13/51). The ROM stores vab and prog back to back under one lui (after computing prog*16 first); ours schedules the vab store into the F3C load's delay slot and re-emits the lui for the next store. Store order vab, base, prog is the best of all orders and pointer-local forms tried. */
/* select VAB vab / program prog as the current one; -1 if not available */
int SpuVmVSetUp(vab, prog)
    short vab;
    short prog;
{
    if (vab > 0 || vab < 0 || D_800DEDF2[vab] != 1 || prog >= D_80079630)
        return -1;
    D_80079F38 = D_800DEE38[vab];
    D_80079F3C = (ProgAtr *)D_800DEE3C[vab];
    D_80079F40 = (VagAtr *)D_800DEE40[vab];
    D_800DEE18.vab = vab;
    D_800DEE18.base = D_80079F3C[prog].first;
    D_800DEE18.prog = prog;
    return 0;
}

/* key on: allocate a voice for every tone of the program that covers the note */
#define TONE(f) (D_80079F40[(D_800DEE18.base * 0x10 + t) & 0xFFFF].f)
#define PROG(f) (D_80079F3C[prog].f)

/* NON_MATCHING: 170/187 (positional; most of it is one shift), size 0x2f4 vs 0x2ec, frame matches. tbase/tv locals dropped (static D_800DEE18 is read directly), `ntones = f()` without `& 0xFF` (the extra andi). Remaining: ROM has i in $s0 and t in $s1 (ours reversed; decl order and compiled-out i/t uses do not flip it); the ROM hoists vol/pan loads and the F3C load above the first field stores so all five stores sit under one lui, ours emits ch/note/fine first */
int SpuVmSeKeyOn(ch, vab, prog, note, vol, pan)
    short ch, vab, prog;
    unsigned short note;
    unsigned short vol, pan;
{
    char tonebuf[0x80];
    char progbuf[0x80];
    int result;
    unsigned char ntones, i;
    signed char t;

    if (SpuVmVSetUp(vab, prog) != 0)
        return -1;
    D_800DEE18.ch = ch; D_800DEE18.note = note; D_800DEE18.fine = 0; D_800DEE18.vol = vol; D_800DEE18.pan = pan;
    D_800DEE18.pvol = PROG(mvol); D_800DEE18.ppan = PROG(mpan); D_800DEE18.ntones = PROG(tones);
    result = 0;
    if (D_800DEE18.base >= *(unsigned short *)(D_80079F38 + 0x12))
        return -1;
    if (vol == 0) {
        SpuVmSeKeyOff(ch, vab, prog, note);
    } else {
        ntones = snd_vm_collect_tones(progbuf, tonebuf);
        for (i = 0; i < ntones; i++) {
            D_800DEE18.vag = (unsigned char)tonebuf[i];
            t = progbuf[i];
            D_800DEE18.pri = TONE(pri);
            D_800DEE18.f0E = TONE(vol);
            D_800DEE18.tpan = TONE(pan);
            D_800DEE18.center = TONE(center);
            D_800DEE18.shift = TONE(shift);
            D_800DEE18.mode = TONE(mode);
            D_800DEE18.lo = TONE(min);
            D_800DEE18.hi = TONE(max);
            D_800DEE18.voice = SpuVmAlloc();
            if ((short)D_800DEE18.voice >= D_800DEAA0) {
                D_800DEE18.tone = t;
            } else {
                D_800DEAA8[(short)D_800DEE18.voice].state = 1;
                D_800DEAA8[(short)D_800DEE18.voice].age = 0;
                D_800DEAA8[(short)D_800DEE18.voice].f12 = D_800DEE18.vab;
                D_800DEAA8[(short)D_800DEE18.voice].f0C = D_800DEE18.base;
                D_800DEAA8[(short)D_800DEE18.voice].f0A = D_800DEE18.ch;
                D_800DEAA8[(short)D_800DEE18.voice].f10 = t;
                D_800DEAA8[(short)D_800DEE18.voice].f08 = note;
                D_800DEAA8[(short)D_800DEE18.voice].f0E = prog;
                D_800DEAA8[(short)D_800DEE18.voice].pri = D_800DEE18.pri;
                D_800DEAA8[(short)D_800DEE18.voice].f00 = D_800DEE18.vag;
                D_800DEE18.tone = t;
                snd_vm_set_voice_regs();
                SpuVmKeyOnNow(ntones, snd_vm_note_pitch() & 0xFFFF);
                result = (result << 4) | (short)D_800DEE18.voice;
            }
        }
    }
    return result;
}

/* key off every voice playing this channel/program/note/VAB */
/* NON_MATCHING: only the saved registers for the voice count and the VOICE base are swapped ($s2/$s3); note unsigned short, i/count unsigned char, count++ */
int SpuVmSeKeyOff(ch, vab, prog, note)
    short ch, vab, prog;
    unsigned short note;
{
    unsigned char i, count;
    int n;

    n = D_800DEAA0;
    count = 0;
    for (i = 0; i < n; i++) {
        if (note == D_800DEAA8[i].f08 && prog == D_800DEAA8[i].f0E && ch == D_800DEAA8[i].f0A && vab == D_800DEAA8[i].f12) {
            D_800DEE18.voice = i;
            SpuVmKeyOffNow(0);
            count++;
        }
    }
    return count;
}

/* latch the SPU key-on/key-off state accumulated by the functions above */
void SpuVmFlush()
{
    unsigned char i;

    i = 0;
    while (i < D_800DEAA0) {
        D_800DEAA8[i].spu6 = D_80079634[i * 8 + 6];
        i++;
    }
    D_80079F50 &= ~D_80079F4C;
    D_80079F52 &= ~D_80079F4E;
    D_80079634[0xC6] = D_80079F50;
    D_80079634[0xC7] = D_80079F52;
    D_80079634[0xC4] = D_80079F4C;
    D_80079634[0xC5] = D_80079F4E;
    D_80079634[0xCC] = D_80079F54;
    D_80079634[0xCD] = D_80079F56;
    D_80079F50 = 0;
    D_80079F52 = 0;
    D_80079F4C = 0;
    D_80079F4E = 0;
}

/* close a VAB */
void SsVabClose(vab)
    short vab;
{
    if (vab >= 0 && vab <= 0) {
        if (D_800DEDF2[vab] == 1) {
            SpuFree(D_800DEE44[vab]);
            D_800DEDF2[vab] = 0;
            D_800DEDF0--;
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
        id = SsVabTransBody(D_800DEDF4[id], id);
    return id;
}

/* open a VAB header: claim a slot, check the id and sizes, compute the SPU addresses */
/* NON_MATCHING: frame now 1096 as the ROM (dead `int unused[2]` was missing, plus the `magic` local so the magic compare is variable-first). Remaining: ROM allocates id/slot/ntones in $a1(9)/$t2/$t0 and total in $a1, ours one register higher with total in $t0; merging total into acc was worse */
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
            if (D_800DEDF2[i] == 0) {
                D_800DEDF2[i] = 1;
                D_800DEDF0++;
                slot = i;
                break;
            }
        }
    } else {
        if (D_800DEDF2[id] != 0)
            ;
        else {
            D_800DEDF2[id] = 1;
            D_800DEDF0++;
            slot = id;
        }
    }
    if (slot > 0) {
        D_800DEDF2[id] = 0;
        spu_set_transfer_pending(0);
        D_800DEDF0--;
        return -1;
    }
    D_800DEE38[slot] = (int)vab;
    D_80079F38 = (int)vab;
    magic = *(int *)vab;
    if (magic != 0x56414220 && magic != 0x56414270) {
        D_800DEDF2[id] = 0;
        spu_set_transfer_pending(0);
        D_800DEDF0--;
        return -1;
    }
    if (magic == 0x56414220 || *(int *)(vab + 4) < 5)
        D_80079630 = 0x40;
    else
        D_80079630 = 0x80;
    if ((unsigned)D_80079630 < *(unsigned short *)(vab + 0x12)) {
        D_800DEDF2[id] = 0;
        spu_set_transfer_pending(0);
        D_800DEDF0--;
        return -1;
    }
    prog = vab + 0x20;
    D_800DEE3C[slot] = (int)prog;
    D_80079F3C = (ProgAtr *)prog;
    vagsz = (unsigned short *)&D_80079F3C[D_80079630];
    acc = 0;
    for (i = 0; i < D_80079630; i++) {
        D_80079F3C[i].first = acc;
        if (D_80079F3C[i].tones != 0)
            acc++;
    }
    D_800DEE40[slot] = (int)vagsz;
    D_80079F40 = (VagAtr *)vagsz;
    ntones = *(unsigned char *)(D_80079F38 + 0x16);
    vagsz = (unsigned short *)((int)vagsz + (*(unsigned short *)(D_80079F38 + 0x12) << 9));
    total = 0;
    for (i = 0; i < 0x100; i++, vagsz++) {
        if (ntones >= i) {
            if (*(int *)(D_80079F38 + 4) < 5)
                sizes[i] = *vagsz * 4;
            else
                sizes[i] = *vagsz * 8;
            total += sizes[i];
        }
    }
    D_800DEDF4[slot] = (int)vagsz;
    body = SpuMalloc(total, total, vagsz, 0x100);
    if (body == -1) {
        D_800DEDF2[id] = 0;
        spu_set_transfer_pending(0);
        D_800DEDF0--;
        return -1;
    }
    if ((unsigned)(body + total) >= 0x80001) {
        D_800DEDF2[id] = 0;
        spu_set_transfer_pending(0);
        D_800DEDF0--;
        return -1;
    }
    D_800DEE44[slot] = body;
    acc = 0;
    i = 0;
    do {
        acc += sizes[i];
        if (i % 2 == 0)
            D_80079F3C[i / 2].vagend_a = (unsigned)(body + acc) >> 3;
        else
            D_80079F3C[i / 2].vagend_b = (unsigned)(body + acc) >> 3;
        i++;
    } while (ntones >= i);
    D_800DEE48[slot] = acc;
    D_800DEDF2[slot] = 2;
    return slot;
}

/* transfer the VAB body to SPU RAM */
short SsVabTransBody(body, id)
    int body;
    short id;
{
    int addr;

    if (id >= 2 || id < 0)
        return -1;
    if (D_800DEDF2[id] != 2)
        return -1;
    addr = D_800DEE44[id];
    SpuSetTransferMode(1);
    SpuSetTransferStartAddr(addr);
    if (SpuWrite(body, D_800DEE48[id]) != D_800DEE48[id])
        return -1;
    D_800DEDF2[id] = 1;
    return id;
}

short SsVabTransCompleted(a)
    short a;
{
    return SpuIsTransferCompleted(a);
}

/* pitch table lookup for note n with fine shift f of the current tone */
unsigned short snd_vm_note2pitch(n, f)
    unsigned short n;
    unsigned short f;
{
    short t, a, oct;
    int hi;
    unsigned short p;

    t = D_800DEE18.base * 0x10 + D_800DEE18.tone;
    a = (f + D_80079F40[t].shift) >> 3;
    hi = 0;
    if (a >= 0x10) {
        hi = 1;
        a -= 0x10;
    }
    hi = (short)(hi + (short)(n - D_80079F40[t].center + 0x3C));
    oct = (short)(hi / 12) - 5;
    p = D_8007963C[(short)(hi % 12) * 0x10 + a];
    if (oct > 0)
        p = p << oct;
    else if (oct < 0)
        p = p >> -oct;
    return p;
}

/* simple key on: vab, prog, tone, note, fine, volume left/right */
/* NON_MATCHING: 50/147, same size, frame 56 as the ROM. `(tone << 24) >> 24` for the f10 store stops the (signed char)tone CSE across the call (no spill); the vag null test first, then the store from a repeated load. Remaining: the ROM keeps vag in $a0 and tone in $a1 (ours $v1/$a0) and stores vag on both paths of the branch (delay slot) */
short SpuVmKeyOn(vab, prog, tone, note, fine, voll, volr)
    short vab, prog, tone, note, fine, voll, volr;
{
    short v;

    if (SpuVmVSetUp(vab, prog) != 0)
        return -1;
    D_800DEE18.ch = 0x20;
    D_800DEE18.note = note;
    D_800DEE18.fine = fine;
    D_800DEE18.tone = tone;
    if (voll == volr) {
        D_800DEE18.pan = 0x40;
        D_800DEE18.vol = voll;
    } else if (volr < voll) {
        D_800DEE18.pan = volr * 64 / voll;
        D_800DEE18.vol = voll;
    } else {
        D_800DEE18.pan = 0x7F - (signed char)(voll * 64 / volr);
        D_800DEE18.vol = volr;
    }
    D_800DEE18.pri = D_80079F40[(short)(D_800DEE18.base * 0x10 + (signed char)tone)].pri;
    if (D_80079F40[(short)(D_800DEE18.base * 0x10 + (signed char)tone)].vag == 0)
        return -1;
    D_800DEE18.vag = D_80079F40[(short)(D_800DEE18.base * 0x10 + (signed char)tone)].vag;
    v = SpuVmAlloc();
    if (D_800DEAA0 == v)
        return -1;
    D_800DEE18.voice = v;
    D_800DEAA8[v].f0A = 0x20;
    D_800DEAA8[v].f12 = vab;
    D_800DEAA8[v].f0C = D_800DEE18.base;
    D_800DEAA8[v].f0E = prog;
    D_800DEAA8[v].f10 = (tone << 24) >> 24;
    D_800DEAA8[v].f00 = D_800DEE18.vag;
    D_800DEAA8[v].state = 1;
    D_800DEAA8[v].age = 0;
    D_800DEAA8[v].f08 = note;
    snd_vm_set_voice_regs();
    SpuVmKeyOnNow(1, snd_vm_note2pitch((unsigned short)note, (unsigned short)fine));
    return v;
}

/* key off a voice if it still matches */
int SpuVmKeyOff(v, vab, prog, tone, note)
    short v, vab, prog, tone, note;
{
    VOICE *vp;

    vp = &D_800DEAA8[v];
    if (vp->state == 1 && vab == vp->f12 && prog == vp->f0E && tone == vp->f10 && note == vp->f08) {
        D_800DEE18.voice = v;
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
        D_800DEE00[0] = 1;
        D_800DEE00[1] = n;
        SpuSetReverbModeParam(D_800DEE00);
        return n;
    }
    return -1;
}

/* main volume left/right, scaled from 0..127 */
void SsUtSetReverbDepth(l, r)
    short l, r;
{
    D_80079634[0xC2] = l * 0x7FFF / 127;
    D_80079634[0xC3] = r * 0x7FFF / 127;
}

void SsUtFlush()
{
    SpuVmFlush();
}
