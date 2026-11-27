/*
 * libgpu: ordering-table debug helpers (primitive code -> name/length lookup, DrawOTag
 * and DumpOTag with packet length checking). The remainder of the file is the start of
 * libsnd (Sony sound library): voice allocation, VAB loading and key-on/off.
 */
#include "common.h"

#define getaddr(p)  ((*(u32 *)(p) << 8) >> 8)
#define getlen(p)   (*(u32 *)(p) >> 24)
#define nextprim(p) ((u32 *)(getaddr(p) | 0x80000000))

extern void (*D_80079338)();            /* library printf hook */
extern char *D_800794EC[];              /* primitive names, indexed by (code - 0x20) / 4 */
extern unsigned char D_800795AC[];      /* primitive lengths, same index */
extern char D_800795C4[], D_800795C8[];
extern char D_800795CC[], D_800795DC[], D_800795E4[], D_800795F0[], D_800795F4[];
extern char D_80079600[], D_80079608[];

extern void func_8004F398();
extern char *func_80051F60();
extern int func_80051FC0();
extern int func_80052258();

char *func_80051F60(code)
    u8 code;
{
    if (code == 2)
        return D_800795C4;
    if (code >= 0x20 && code < 0x80)
        return D_800794EC[(code - 0x20) >> 2];
    return D_800795C8;
}

int func_80051FC0(code)
    u8 code;
{
    if (code == 2)
        return 3;
    if (code >= 0x20 && code < 0x80)
        return D_800795AC[(code - 0x20) >> 2];
    return 0;
}

/* NON_MATCHING: ROM keeps the incoming pointer in $s0 and does not copy-propagate it into the first load (37/44 instructions) */
void func_80052014(ot)
    u32 *ot;
{
    u32 *p;

    p = ot;
    while (getaddr(p) != 0xFFFFFF) {
        if (getlen(p) & 0xFF)
            func_8004F398(p);
        p = nextprim(p);
    }
    if (getlen(p) & 0xFF)
        func_8004F398(p);
}

/* NON_MATCHING: same copy-propagation difference as func_80052014; ROM is 5 instructions shorter (101/101 instructions) */
void func_800520C4(ot)
    u32 *ot;
{
    u32 *p;
    int n;

    p = ot;
    n = 1;
    D_80079338(D_800795CC, 0);
    while (getaddr(p) != 0xFFFFFF) {
        if ((getlen(p) & 0xFF) == 0) {
            if (getlen(nextprim(p)) & 0xFF) {
                D_80079338(D_800795DC, n);
                p = nextprim(p);
            } else {
                p = nextprim(p);
            }
            n++;
        } else {
            func_80052258(D_800795E4, p);
            D_80079338(D_800795F0, func_80051F60(((u8 *)p)[7]));
            p = nextprim(p);
        }
    }
    func_80052258(D_800795F4, p);
    D_80079338(D_80079600, func_80051F60(((u8 *)p)[7]));
}

int func_80052258(where, p)
    char *where;
    u32 *p;
{
    int len;

    len = func_80051FC0(((u8 *)p)[7]);
    if (len != 0 && len != (getlen(p) & 0xFF)) {
        D_80079338(D_80079608, where, p, func_80051F60(((u8 *)p)[7]), getlen(p) & 0xFF);
        return -1;
    }
    return 0;
}

/* ---- libsnd (voice allocation, VAB loading, key on/off) ---- */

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

extern signed char D_800DEAA0;          /* number of voices */
extern VOICE D_800DEAA8[];
extern CHAN D_800DECE8[];
extern short D_800DEDF0;                /* VABs open */
extern unsigned char D_800DEDF2[];      /* VAB state: 0 free, 1 loaded, 2 opened */
extern int D_800DEDF4[];
extern unsigned short D_800DEDF8;
extern int D_800DEE00[2];
extern int D_800DEE04;
extern short D_800DEE08, D_800DEE0A;
extern SVMCUR D_800DEE18;
extern int D_800DEE38[], D_800DEE3C[], D_800DEE40[], D_800DEE44[], D_800DEE48[];
extern char D_800DEE50[];
extern short D_800797C0;
extern short D_80079630;                /* programs per VAB: 0x40 or 0x80 */
extern volatile unsigned short *D_80079634;     /* SPU voice registers */
extern short D_80079638;
extern unsigned short D_8007963C[];     /* pitch table, 12 x 16 */
extern int D_80079F38, D_80079F3C, D_80079F40;
extern unsigned short D_80079F4C, D_80079F4E, D_80079F50, D_80079F52, D_80079F54, D_80079F56;

extern void func_800558A0();
extern void func_800558F0();
extern int func_80055F00();
extern void func_80055F50();
extern void func_80055FC0();
extern int func_80056050();
extern void func_800560F0();
extern int func_80056118();
extern void func_80056354();
extern int func_800563C0();
extern void func_80056D70();
extern int func_8005247C();
extern void func_80052668();
extern void func_80052BA0();
extern int func_80052CCC();
extern int func_80053084();
extern short func_8005388C();
extern short func_80053398();
extern void func_8005298C();
extern int func_80052AF4();
extern unsigned short func_80052A1C();
extern unsigned short func_80053994();
extern void func_80053190();

/* NON_MATCHING: loop/register shape differs (voice init loop), 4 bytes size difference (66/99 instructions) */
void func_800522F0(n)
    char n;
{
    unsigned short i;
    VOICE *v;
    CHAN *c;
    int nv;

    func_800560F0(0);
    D_800797C0 = 0;
    D_800DEDF8 = 0;
    func_80056354(0x20, D_800DEE50);
    D_800DEDF0 = 0;
    i = 0;
    do {
        D_800DEDF2[i] = 0;
        i++;
    } while (i == 0);
    if ((unsigned short)n >= 0x18)
        nv = 0x18;
    else
        nv = n;
    D_800DEAA0 = nv;
    for (i = 0; i < nv; i++) {
        v = &D_800DEAA8[i];
        v->age = 0x18;
        v->f00 = 0xFF;
        v->state = 0;
        v->pitch = 0;
        v->spu6 = 0;
        v->f0A = 0xFF;
        v->f0C = 0;
        v->f0E = 0;
        v->f10 = 0xFF;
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
    D_800DEE08 = 0x3FFF;
    D_800DEE0A = 0x3FFF;
    D_800DEE04 = 0;
}

/* pick a voice to use: a free one, else steal the best candidate; 0x63 = none */
/* NON_MATCHING: ROM scans with different register/branch structure (ROM is 13 instructions longer); logic believed equivalent (107/123 instructions) */
int func_8005247C()
{
    unsigned a, b, c, d;
    unsigned best, best2;
    unsigned i;
    VOICE *v;
    int n;

    n = D_800DEAA0;
    a = 0xFFFF;
    b = 0xFFFF;
    c = 0xFFFF;
    d = 0xFFFF;
    best = 0x63;
    best2 = 0x63;
    for (i = 0; i < n; i++) {
        v = &D_800DEAA8[i];
        if (v->state == 0) {
            if (v->spu6 == 0)
                return i;
            if ((unsigned)v->pri < a) {
                a = v->pri;
                c = v->spu6;
                best = i;
            } else if (a == v->pri && v->spu6 < c) {
                c = v->spu6;
                best = i;
            }
        } else if (best == 0x63 && D_800DEE18.pri >= v->pri) {
            if ((unsigned)v->pri < b) {
                d = v->spu6;
                b = v->pri;
                best2 = i;
            } else if (b == v->pri && v->spu6 < d) {
                d = v->spu6;
                best2 = i;
            }
        }
        v->age++;
    }
    if (best != 0x63)
        return best;
    d = 0;
    if (best2 == 0x63) {
        best2 = n;
        for (i = 0; i < n; i++) {
            v = &D_800DEAA8[i];
            if (D_800DEE18.pri >= v->pri && d < v->age) {
                d = v->age;
                best2 = i;
            }
        }
    }
    return best2;
}

/* NON_MATCHING: ROM keeps channel entry/volume temporaries in different registers and reloads D_800DEE18 fields; logic equivalent (163/201 instructions) */
void func_80052668(nvoices, pitch)
    int nvoices;
    unsigned short pitch;
{
    CHAN *ch;
    unsigned l, r;
    int lo, hi;
    int vox;

    ch = &D_800DECE8[D_800DEE18.ch];
    l = ch->b * 0x3FFF * D_800DEE18.vol / 16129 * D_800DEE18.pvol / 127;
    r = ch->c * 0x3FFF * D_800DEE18.vol / 16129 * D_800DEE18.pvol / 127;
    if (D_800DEE18.tpan < 0x40) {
        r = r * D_800DEE18.tpan >> 6;
    } else {
        l = l * (0x7F - D_800DEE18.tpan) >> 6;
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
    vox = ((short)D_800DEE18.voice * 8) & 0xFFFF;
    D_80079634[vox + 2] = pitch;
    D_80079634[vox] = l * l / 0x3FFF;
    D_80079634[vox + 1] = r * r / 0x3FFF;
    D_800DEAA8[(short)D_800DEE18.voice].pitch = pitch;
    D_800DEAA8[(short)D_800DEE18.voice].state = 1;
    if ((short)D_800DEE18.voice < 0x10) {
        lo = (1 << (short)D_800DEE18.voice) & 0xFFFF;
        hi = 0;
    } else {
        lo = 0;
        hi = (1 << ((short)D_800DEE18.voice + 0x10)) & 0xFFFF;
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

void func_8005298C(unused)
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
/* NON_MATCHING: 2 instructions: the ROM computes the fine index with a different shift/clamp sequence (52/54 instructions) */
unsigned short func_80052A1C()
{
    short n, oct;
    int fine;
    unsigned short p;

    n = D_800DEE18.note - D_800DEE18.center + 0x3C;
    fine = (D_800DEE18.shift / 8) & 0xFFFF;
    if (fine >= 0x10)
        fine = 0xF;
    oct = (short)(n / 12) - 5;
    p = D_8007963C[(short)(n % 12) * 0x10 + fine];
    if (oct > 0)
        p = p << oct;
    else if (oct < 0)
        p = p >> -oct;
    return p;
}

/* collect the tones of the current program that cover the current note */
/* NON_MATCHING: signed char loop counter / table address arithmetic scheduled differently (35/43 instructions) */
int func_80052AF4(prog, tones)
    char *prog;
    char *tones;
{
    int n;
    signed char i;
    char *t;

    n = 0;
    for (i = 0; i < D_800DEE18.ntones; i++) {
        t = (char *)D_80079F40 + ((D_800DEE18.base * 0x10) << 5) + (i << 5);
        if (D_800DEE18.note >= (unsigned char)t[6] && (unsigned char)t[7] >= D_800DEE18.note) {
            tones[n] = t[0x16];
            prog[n] = i;
            n = (n + 1) & 0xFF;
        }
    }
    return n;
}

/* program the SPU voice registers (start address, ADSR) for the current tone */
/* NON_MATCHING: register allocation of the voice register offset (78/75 instructions) */
void func_80052BA0()
{
    short v8;
    short tone;

    v8 = D_800DEE18.voice * 8;
    tone = D_800DEE18.base * 0x10 + D_800DEE18.tone;
    D_800DEE18.toneix = tone;
    if ((D_800DEE18.vag & 1) > 0)
        D_80079634[v8 + 3] = *(unsigned short *)(D_80079F3C + ((D_800DEE18.vag - 1) / 2) * 0x10 + 0xC);
    else
        D_80079634[v8 + 3] = *(unsigned short *)(D_80079F3C + ((D_800DEE18.vag - 1) / 2) * 0x10 + 0xE);
    D_80079634[v8 + 4] = *(unsigned short *)(D_80079F40 + (tone << 5) + 0x10);
    D_80079634[v8 + 5] = *(short *)(D_80079F40 + (tone << 5) + 0x12) + D_800DEDF8;
    D_800DEE18.regofs = v8;
}

/* select VAB vab / program prog as the current one; -1 if not available */
/* NON_MATCHING: the ROM addresses the three D_800DEE18 fields through one shared lui; the compiler here emits one lui per store (14/51 instructions) */
int func_80052CCC(vab, prog)
    short vab;
    short prog;
{
    if (vab > 0 || vab < 0 || D_800DEDF2[vab] != 1 || prog >= D_80079630)
        return -1;
    D_80079F38 = D_800DEE38[vab];
    D_80079F3C = D_800DEE3C[vab];
    D_80079F40 = D_800DEE40[vab];
    D_800DEE18.vab = vab;
    D_800DEE18.prog = prog;
    D_800DEE18.base = *(int *)(D_80079F3C + prog * 0x10 + 8);
    return 0;
}

/* key on: allocate a voice for every tone of the program that covers the note */
/* NON_MATCHING: register allocation / hidden extra locals; the same shared-lui difference as func_80052CCC (184/187 instructions) */
int func_80052D98(ch, vab, prog, note, vol, pan)
    short ch, vab, prog;
    int note;
    unsigned short vol, pan;
{
    char tonebuf[0x80];
    char progbuf[0x80];
    int result;
    int ntones;
    unsigned i;
    signed char t, tv, tbase;
    char *tp, *pp;
    int v;
    VOICE *vp;

    if (func_80052CCC(vab, prog) != 0)
        return -1;
    D_800DEE18.ch = ch;
    D_800DEE18.note = note;
    D_800DEE18.fine = 0;
    D_800DEE18.vol = vol;
    D_800DEE18.pan = pan;
    pp = (char *)(D_80079F3C + prog * 0x10);
    D_800DEE18.pvol = pp[1];
    D_800DEE18.ppan = pp[4];
    D_800DEE18.ntones = pp[0];
    result = 0;
    if (D_800DEE18.base >= *(unsigned short *)(D_80079F38 + 0x12))
        return -1;
    if (vol == 0) {
        func_80053084(ch, vab, prog, note);
    } else {
        ntones = func_80052AF4(progbuf, tonebuf, prog) & 0xFF;
        tbase = D_800DEE18.base;
        tv = D_800DEE18.vab;
        for (i = 0; i < ntones; i++) {
            D_800DEE18.vag = (unsigned char)tonebuf[i];
            t = progbuf[i];
            tp = (char *)D_80079F40 + (((tbase * 0x10 + t) & 0xFFFF) << 5);
            D_800DEE18.pri = *(unsigned char *)tp;
            D_800DEE18.f0E = tp[2];
            D_800DEE18.tpan = tp[3];
            D_800DEE18.center = tp[4];
            D_800DEE18.shift = tp[5];
            D_800DEE18.mode = tp[1];
            D_800DEE18.lo = tp[6];
            D_800DEE18.hi = tp[7];
            v = func_8005247C();
            D_800DEE18.voice = v;
            if (v >= D_800DEAA0) {
                D_800DEE18.tone = t;
            } else {
                vp = &D_800DEAA8[D_800DEE18.voice];
                vp->state = 1;
                vp->age = 0;
                vp->f12 = tv;
                vp->f0C = tbase;
                vp->f0A = D_800DEE18.ch;
                vp->f10 = t;
                vp->f08 = note;
                vp->f0E = prog;
                vp->pri = D_800DEE18.pri;
                vp->f00 = D_800DEE18.vag;
                D_800DEE18.tone = t;
                func_80052BA0();
                func_80052668(ntones, func_80052A1C() & 0xFFFF);
                result = (result << 4) | D_800DEE18.voice;
                tbase = D_800DEE18.base;
            }
        }
    }
    return result;
}

/* key off every voice playing this channel/program/note/VAB */
/* NON_MATCHING: loop uses a different induction variable in the ROM (56/67 instructions) */
int func_80053084(ch, vab, prog, note)
    short ch, vab, prog;
    char note;
{
    int n, i;
    int count;
    VOICE *v;

    n = D_800DEAA0;
    count = 0;
    for (i = 0; i < n; i++) {
        v = &D_800DEAA8[i];
        if (note == v->f08 && prog == v->f0E && ch == v->f0A && vab == v->f12) {
            D_800DEE18.voice = i;
            func_8005298C(0);
            count = (count + 1) & 0xFF;
        }
    }
    return count;
}

/* latch the SPU key-on/key-off state accumulated by the functions above */
/* NON_MATCHING: ROM reads the SPU registers with a pointer walk, here indexed (65/76 instructions) */
void func_80053190()
{
    unsigned i;

    for (i = 0; i < D_800DEAA0; i++)
        D_800DEAA8[i].spu6 = D_80079634[i * 8 + 6];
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
void func_800532C0(vab)
    short vab;
{
    if (vab >= 0 && vab <= 0) {
        if (D_800DEDF2[vab] == 1) {
            func_80056D70(D_800DEE44[vab]);
            D_800DEDF2[vab] = 0;
            D_800DEDF0--;
        }
    }
}

/* open and transfer a VAB: claim a slot, validate "VABp"/"VAB " header, transfer the body */
short func_8005333C(vab, unused)
    int vab;
    int unused;
{
    short id;

    id = func_80053398(vab, -1);
    if (id != -1)
        id = func_8005388C(D_800DEDF4[id], id);
    return id;
}

/* open a VAB header: claim a slot, check the id and sizes, compute the SPU addresses */
/* NON_MATCHING: frame layout (sizes[] array and slot spills) and branch tails differ (312/317 instructions) */
short func_80053398(vab, id)
    char *vab;
    short id;
{
    int sizes[0x100];
    short slot;
    unsigned char ntones;
    int total, i, acc;
    char *prog;
    unsigned short *vagsz;
    int body;

    if (func_80056118(vab) == 1)
        return -1;
    func_800560F0(1, 1);
    if (id > 0) {
        func_800560F0(0, 1);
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
        if (D_800DEDF2[id] != 0) {
            slot = 0;
        } else {
            D_800DEDF2[id] = 1;
            D_800DEDF0++;
            slot = id;
        }
    }
    if (slot > 0) {
        D_800DEDF2[id] = 0;
        func_800560F0(0);
        D_800DEDF0--;
        return -1;
    }
    D_800DEE38[slot] = (int)vab;
    D_80079F38 = (int)vab;
    if (*(int *)vab != 0x56414220 && *(int *)vab != 0x56414270) {
        D_800DEDF2[id] = 0;
        func_800560F0(0);
        D_800DEDF0--;
        return -1;
    }
    if (*(int *)vab == 0x56414220 || *(int *)(vab + 4) < 5)
        D_80079630 = 0x40;
    else
        D_80079630 = 0x80;
    if ((unsigned)D_80079630 < *(unsigned short *)(vab + 0x12)) {
        D_800DEDF2[id] = 0;
        func_800560F0(0);
        D_800DEDF0--;
        return -1;
    }
    prog = vab + 0x20;
    D_800DEE3C[slot] = (int)prog;
    D_80079F3C = (int)prog;
    acc = 0;
    for (i = 0; i < D_80079630; i++) {
        *(int *)(D_80079F3C + i * 0x10 + 8) = acc;
        if (*(unsigned char *)(D_80079F3C + i * 0x10) != 0)
            acc++;
    }
    D_800DEE40[slot] = (int)prog + D_80079630 * 0x10;
    D_80079F40 = D_800DEE40[slot];
    ntones = *(unsigned char *)(D_80079F38 + 0x16);
    vagsz = (unsigned short *)(D_80079F40 + (*(unsigned short *)(D_80079F38 + 0x12) << 9));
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
    body = func_800563C0(total, total, vagsz, 0x100);
    if (body == -1) {
        D_800DEDF2[id] = 0;
        func_800560F0(0);
        D_800DEDF0--;
        return -1;
    }
    if ((unsigned)(body + total) >= 0x80001) {
        D_800DEDF2[id] = 0;
        func_800560F0(0);
        D_800DEDF0--;
        return -1;
    }
    D_800DEE44[slot] = body;
    acc = 0;
    i = 0;
    do {
        acc += sizes[i];
        if (i % 2 == 0)
            *(unsigned short *)(D_80079F3C + (i / 2) * 0x10 + 0xC) = (unsigned)(body + acc) >> 3;
        else
            *(unsigned short *)(D_80079F3C + (i / 2) * 0x10 + 0xE) = (unsigned)(body + acc) >> 3;
        i++;
    } while (ntones >= i);
    D_800DEE48[slot] = acc;
    D_800DEDF2[slot] = 2;
    return slot;
}

/* transfer the VAB body to SPU RAM */
short func_8005388C(body, id)
    int body;
    short id;
{
    int addr;

    if (id >= 2 || id < 0)
        return -1;
    if (D_800DEDF2[id] != 2)
        return -1;
    addr = D_800DEE44[id];
    func_80055F50(1);
    func_80055FC0(addr);
    if (func_80055F00(body, D_800DEE48[id]) != D_800DEE48[id])
        return -1;
    D_800DEDF2[id] = 1;
    return id;
}

short func_8005396C(a)
    short a;
{
    return func_80056050(a);
}

/* pitch table lookup for note n with fine shift f of the current tone */
unsigned short func_80053994(n, f)
    unsigned short n;
    unsigned short f;
{
    short t, a, oct;
    int hi;
    unsigned short p;

    t = D_800DEE18.base * 0x10 + D_800DEE18.tone;
    a = (f + *(unsigned char *)(D_80079F40 + (t << 5) + 5)) >> 3;
    hi = 0;
    if (a >= 0x10) {
        hi = 1;
        a -= 0x10;
    }
    hi = (short)(hi + (short)(n - *(unsigned char *)(D_80079F40 + (t << 5) + 4) + 0x3C));
    oct = (short)(hi / 12) - 5;
    p = D_8007963C[(short)(hi % 12) * 0x10 + a];
    if (oct > 0)
        p = p << oct;
    else if (oct < 0)
        p = p >> -oct;
    return p;
}

/* simple key on: vab, prog, tone, note, fine, volume left/right */
/* NON_MATCHING: frame layout and the shared-lui difference on D_800DEE18 fields (153/147 instructions) */
short func_80053AA4(vab, prog, tone, note, fine, voll, volr)
    short vab, prog, tone, note, fine, voll, volr;
{
    short v;
    char *tp;

    if (func_80052CCC(vab, prog) != 0)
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
    tp = (char *)D_80079F40 + ((short)(D_800DEE18.base * 0x10 + (signed char)tone) << 5);
    D_800DEE18.pri = *(unsigned char *)tp;
    D_800DEE18.vag = *(short *)(tp + 0x16);
    if (D_800DEE18.vag == 0)
        return -1;
    v = func_8005247C(D_800DEE18.vag, tone);
    if (D_800DEAA0 == v)
        return -1;
    D_800DEE18.voice = v;
    D_800DEAA8[v].f0A = 0x20;
    D_800DEAA8[v].f12 = vab;
    D_800DEAA8[v].f0C = D_800DEE18.base;
    D_800DEAA8[v].f0E = prog;
    D_800DEAA8[v].f10 = (signed char)tone;
    D_800DEAA8[v].f00 = D_800DEE18.vag;
    D_800DEAA8[v].state = 1;
    D_800DEAA8[v].age = 0;
    D_800DEAA8[v].f08 = note;
    func_80052BA0();
    func_80052668(1, func_80053994(note, fine));
    return v;
}

/* key off a voice if it still matches */
int func_80053CF0(v, vab, prog, tone, note)
    short v, vab, prog, tone, note;
{
    VOICE *vp;

    vp = &D_800DEAA8[v];
    if (vp->state == 1 && vab == vp->f12 && prog == vp->f0E && tone == vp->f10 && note == vp->f08) {
        D_800DEE18.voice = v;
        func_8005298C(0, vab, prog, tone);
        return 0;
    }
    return -1;
}

void func_80053DA8()
{
    func_800558A0(1);
}

void func_80053DC8()
{
    func_800558A0(0);
}

/* NON_MATCHING: D_800DEE00/04 are stored through one base in the ROM (struct of two ints); here separate lui for the second store (16/24 instructions) */
short func_80053DE8(n)
    short n;
{
    if (n >= 0 && n < 10) {
        D_800DEE00[0] = 1;
        D_800DEE00[1] = n;
        func_800558F0(D_800DEE00);
        return n;
    }
    return -1;
}

/* main volume left/right, scaled from 0..127 */
void func_80053E48(l, r)
    short l, r;
{
    D_80079634[0xC2] = l * 0x7FFF / 127;
    D_80079634[0xC3] = r * 0x7FFF / 127;
}

void func_80053E9C()
{
    func_80053190();
}
