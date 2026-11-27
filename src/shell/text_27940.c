/*
 * shell: sound effect / jingle sequencer (SPU voice setup and a small timed event script
 * player for the boot and menu sounds).
 */
#include "common.h"

typedef struct {
    u32 time;       /* tick at which the event fires; 0x270F ends the script */
    s8 a, b, c, d;  /* arguments for func_80052D98 */
} SndEvent;

extern SndEvent D_80074A80[];
extern SndEvent D_80074BC8[];
extern int D_80083EB0;
extern u32 D_80083EB4;
extern u32 D_80083EB8;
extern int D_80083EBC;
extern u32 D_80083EC0;
extern u32 D_80083EC4;
extern s16 D_80079F22;
extern s16 D_80079F24;
extern s16 D_80079F26;
extern s16 D_80079F28;
extern s16 D_80079F2A;
extern s16 D_80079F2C;
extern char D_80069000[];

extern void func_800522F0();
extern void func_80052D98();
extern s16 func_8005333C();
extern void func_80053DA8();
extern void func_80053DE8();
extern void func_80053E48();
extern void func_80053E9C();
extern void func_80053EC0();
extern void func_80053F40();
extern void func_80053F70();
extern void func_80054020();
extern void func_80054090();
extern void func_80054458();
extern void func_80054740();
extern void func_80059CB0();
extern void func_8003FEE4();
extern void func_80040094();

int func_8003F940(int flag)
{
    func_80040094(0x5E);
    if (D_80074A80[D_80083EB0].time != 0x270F) {
        while (D_80083EB4 >= D_80083EB8) {
            func_80052D98(0, D_80079F22, D_80074A80[D_80083EB0].a, D_80074A80[D_80083EB0].b, D_80074A80[D_80083EB0].c, D_80074A80[D_80083EB0].d);
            D_80083EB0++;
            D_80083EB8 = D_80074A80[D_80083EB0].time;
        }
        func_80053E9C();
        if (flag)
            D_80083EB4 = 0x4A;
        else
            D_80083EB4 = 0x59;
        return 1;
    }
    return 0;
}

int func_8003FA5C(void)
{
    if (D_80074A80[D_80083EB0].time != 0x270F) {
        while (D_80083EB4 >= D_80083EB8) {
            func_80052D98(0, D_80079F22, D_80074A80[D_80083EB0].a, D_80074A80[D_80083EB0].b, D_80074A80[D_80083EB0].c, D_80074A80[D_80083EB0].d);
            D_80083EB0++;
            D_80083EB8 = D_80074A80[D_80083EB0].time;
        }
        func_80053E9C();
        D_80083EB4++;
        return 1;
    }
    return 0;
}

void func_8003FB54(void)
{
    func_80059CB0(0);
    func_80052D98(0, D_80079F22, 3, 0x3E, 0, 0x40);
    func_80052D98(0, D_80079F22, 3, 0x40, 0, 0x40);
    func_80052D98(0, D_80079F22, 1, 0x1D, 0, 0x40);
    func_80052D98(0, D_80079F22, 1, 0x29, 0, 0x40);
    func_80053E9C();
}

int func_8003FC0C(void)
{
    if (D_80074BC8[D_80083EBC].time != 0x270F) {
        while (D_80083EC4 == D_80083EC0) {
            func_80052D98(0, D_80079F22, D_80074BC8[D_80083EBC].a, D_80074BC8[D_80083EBC].b, D_80074BC8[D_80083EBC].c, D_80074BC8[D_80083EBC].d);
            D_80083EBC++;
            D_80083EC4 = D_80074BC8[D_80083EBC].time;
        }
        func_80053E9C();
        D_80083EC0++;
        return 1;
    }
    return 0;
}

void func_8003FCF8(void)
{
    func_80054090();
    func_800522F0(0x18);
    D_80083EB0 = 0;
    D_80083EB4 = 0;
    D_80083EB8 = D_80074A80[0].time;
    D_80083EBC = 0;
    D_80083EC0 = 0;
    D_80083EC4 = D_80074BC8[0].time;
}

typedef struct {
    s16 volL, volR, pitch, addr, adsr1, adsr2, cvol, raddr;
} SpuVoice;

typedef struct {
    SpuVoice voice[24];
    s16 pad[6];
    u16 koffLo, koffHi;
} SpuRegs;

#define SPU ((SpuRegs *)0x1F801C00)

/* clear the 24 SPU voice volumes, set master volume and key off every voice */
void func_8003FD5C(void)
{
    SpuRegs *spu = SPU;
    int i;

    for (i = 0; i < 24; i++) {
        spu->voice[i].volL = 0;
        spu->voice[i].volR = 0;
    }
    func_80053EC0(0x7F, 0x7F);
    func_80054020(0, 0x7FFF, 0x7FFF);
    spu->koffLo = 0xFFFF;
    spu->koffHi = 0xFFFF;
}

void func_8003FDE0(int init)
{
    if (init)
        func_8003FCF8();
    func_8003FEE4(6);
    func_80053EC0(0x7F, 0x6F);
    func_80054020(0, 0, 0);
    func_80054020(1, 0, 0);
    func_80053F70(0, 0, 1);
    func_80053F70(0, 1, 1);
    func_80053F70(1, 0, 0);
    D_80079F24 = 0;
    D_80079F26 = 0;
    D_80079F28 = 0;
    D_80079F2A = 0;
    D_80079F2C = 0;
    func_80053F40(0);
}

void func_8003FE98(void)
{
    func_8003FD5C();
}

void func_8003FEB8(void)
{
    D_80079F22 = func_8005333C(D_80069000, 0);
}

/* NON_MATCHING: 4/108 instructions: the saved $s0/$s1 slots sit 4 bytes lower than in the ROM (a 4-byte gap between $ra and the saves) */
/* select the reverb mode (0..5) or, for 6, clear the reverb work area in SPU RAM */
void func_8003FEE4(mode)
    int mode;
{
    int j;
    int addr = 0xE000;
    int buf[0x400];
    int mask = 0;
    int i;

    switch (mode) {
    case 0:
        func_80040094(0);
        func_80054020(0, 0x7FFF, 0x7FFF);
        break;
    case 1:
        func_80053DE8(1);
        func_80054020(0, 0x3FFF, 0x3FFF);
        break;
    case 2:
        func_80053DE8(2);
        func_80054020(0, 0x3FFF, 0x3FFF);
        break;
    case 3:
        func_80053DE8(3);
        func_80054020(0, 0x3FFF, 0x3FFF);
        break;
    case 4:
        func_80053DE8(4);
        func_80054020(0, 0x3FFF, 0x3FFF);
        break;
    case 5:
        func_80053DE8(5);
        func_80054020(0, 0x3FFF, 0x3FFF);
        break;
    case 6:
        for (i = 0; i < 0x400; i++)
            buf[i] = 0;
        func_80054740(0, 0x21, &mask);
        for (i = 0; i < 16; i++) {
            addr = 0xE000 + i * 0x200;
            func_80054740(0, 0x20, &addr);
            func_80054458(buf, 0x1000);
        }
        func_80053DE8(6);
        func_80054020(0, 0x3FFF, 0x3FFF);
        break;
    }
    func_80053DA8();
}

void func_80040094(s16 v)
{
    func_80053E48(v, v);
}

void func_800400BC(void)
{
    if (D_80079F24 == 0) {
        func_80052D98(0, D_80079F22, 1, 0x1D, 0xA, 0x40);
        func_80052D98(0, D_80079F22, 1, 0x24, 0x7F, 0x40);
        func_80052D98(0, D_80079F22, 1, 0x29, 0x1E, 0x40);
        func_80053E9C();
        D_80079F24 = 1;
    }
}

void func_8004016C(void)
{
    if (D_80079F24 == 1) {
        func_80052D98(0, D_80079F22, 1, 0x1D, 0, 0x40);
        func_80052D98(0, D_80079F22, 1, 0x24, 0, 0x40);
        func_80052D98(0, D_80079F22, 1, 0x29, 0, 0x40);
        func_80053E9C();
        D_80079F24 = 0;
    }
}

void func_80040210(void)
{
    if (D_80079F26 == 0) {
        func_80052D98(0, D_80079F22, 0, 0x48, 0x1E, 0x40);
        func_80052D98(0, D_80079F22, 0, 0x3C, 0x7F, 0x40);
        func_80053E9C();
        D_80079F26 = 1;
    }
}

void func_80040298(void)
{
    if (D_80079F26 == 1) {
        func_80052D98(0, D_80079F22, 0, 0x48, 0, 0x40);
        func_80052D98(0, D_80079F22, 0, 0x3C, 0, 0x40);
        func_80053E9C();
        D_80079F26 = 0;
    }
}

void func_80040318(void)
{
    if (D_80079F28 == 0) {
        func_80052D98(0, D_80079F22, 2, 0x1F, 0x7F, 0x40);
        func_80052D98(0, D_80079F22, 0, 0x24, 0x3C, 0x40);
        func_80053E9C();
        D_80079F28 = 1;
    }
}

void func_800403A0(void)
{
    if (D_80079F28 == 1) {
        func_80052D98(0, D_80079F22, 2, 0x1F, 0, 0x40);
        func_80052D98(0, D_80079F22, 0, 0x24, 0, 0x40);
        func_80053E9C();
        D_80079F28 = 0;
    }
}

/* NON_MATCHING: the ROM tests the loop condition at the top without loop inversion and keeps a dead zero-initialised temp in $v0 (38/40 instructions differ); tried index/pointer/for(;;)/volatile/temp forms */
void func_80040420(int scale)
{
    SndEvent *e;

    if (scale) {
        for (e = D_80074A80; e->time != 0x270F; e++)
            e->time = e->time * 5 / 6;
        for (e = D_80074BC8; e->time != 0x270F; e++)
            e->time = e->time * 5 / 6;
    }
}
