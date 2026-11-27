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
extern void VSync();
extern void audio_set_reverb_mode();
extern void audio_set_master_volume();

int jingle_catch_up_script1(int flag)
{
    audio_set_master_volume(0x5E);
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

int jingle_step_script1(void)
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

void audio_send_startup_notes(void)
{
    VSync(0);
    func_80052D98(0, D_80079F22, 3, 0x3E, 0, 0x40);
    func_80052D98(0, D_80079F22, 3, 0x40, 0, 0x40);
    func_80052D98(0, D_80079F22, 1, 0x1D, 0, 0x40);
    func_80052D98(0, D_80079F22, 1, 0x29, 0, 0x40);
    func_80053E9C();
}

int jingle_step_script2(void)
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

void jingle_reset_scripts(void)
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
void audio_silence_voices(void)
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

void audio_init_mixer(int init)
{
    if (init)
        jingle_reset_scripts();
    audio_set_reverb_mode(6);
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

void audio_mute_all(void)
{
    audio_silence_voices();
}

void audio_open_sound_bank(void)
{
    D_80079F22 = func_8005333C(D_80069000, 0);
}

/* select the reverb mode (0..5) or, for 6, clear the reverb work area in SPU RAM */
void audio_set_reverb_mode(mode)
    int mode;
{
    int i;
    int addr = 0xE000;
    int buf[0x400];
    int mask = 0;

    switch (mode) {
    case 0:
        audio_set_master_volume(0);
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

void audio_set_master_volume(s16 v)
{
    func_80053E48(v, v);
}

void audio_tone_set_a_on(void)
{
    if (D_80079F24 == 0) {
        func_80052D98(0, D_80079F22, 1, 0x1D, 0xA, 0x40);
        func_80052D98(0, D_80079F22, 1, 0x24, 0x7F, 0x40);
        func_80052D98(0, D_80079F22, 1, 0x29, 0x1E, 0x40);
        func_80053E9C();
        D_80079F24 = 1;
    }
}

void audio_tone_set_a_off(void)
{
    if (D_80079F24 == 1) {
        func_80052D98(0, D_80079F22, 1, 0x1D, 0, 0x40);
        func_80052D98(0, D_80079F22, 1, 0x24, 0, 0x40);
        func_80052D98(0, D_80079F22, 1, 0x29, 0, 0x40);
        func_80053E9C();
        D_80079F24 = 0;
    }
}

void audio_tone_set_b_on(void)
{
    if (D_80079F26 == 0) {
        func_80052D98(0, D_80079F22, 0, 0x48, 0x1E, 0x40);
        func_80052D98(0, D_80079F22, 0, 0x3C, 0x7F, 0x40);
        func_80053E9C();
        D_80079F26 = 1;
    }
}

void audio_tone_set_b_off(void)
{
    if (D_80079F26 == 1) {
        func_80052D98(0, D_80079F22, 0, 0x48, 0, 0x40);
        func_80052D98(0, D_80079F22, 0, 0x3C, 0, 0x40);
        func_80053E9C();
        D_80079F26 = 0;
    }
}

void audio_tone_set_c_on(void)
{
    if (D_80079F28 == 0) {
        func_80052D98(0, D_80079F22, 2, 0x1F, 0x7F, 0x40);
        func_80052D98(0, D_80079F22, 0, 0x24, 0x3C, 0x40);
        func_80053E9C();
        D_80079F28 = 1;
    }
}

void audio_tone_set_c_off(void)
{
    if (D_80079F28 == 1) {
        func_80052D98(0, D_80079F22, 2, 0x1F, 0, 0x40);
        func_80052D98(0, D_80079F22, 0, 0x24, 0, 0x40);
        func_80053E9C();
        D_80079F28 = 0;
    }
}

void jingle_scale_timing_for_pal(scale)
int scale;
{
    int i;
    u32 t;

    if (scale) {
        i = 0;
        while (1) {
            if (0x270F == D_80074A80[i].time) break;
            D_80074A80[i].time = D_80074A80[i].time * 5 / 6;
            i++;
        }
        i = 0;
        while (1) {
            t = D_80074BC8[i].time;
            if (0x270F == t) break;
            D_80074BC8[i].time = t * 5 / 6;
            i++;
        }
    }
}
