/*
 * shell: sound effect / jingle sequencer (SPU voice setup and a small timed event script
 * player for the boot and menu sounds).
 */
#include "common.h"

typedef struct {
    u32 time;       /* tick at which the event fires; 0x270F ends the script */
    s8 a, b, c, d;  /* arguments for SpuVmSeKeyOn */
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

extern void SpuVmInit();
extern void SpuVmSeKeyOn();
extern s16 SsVabOpen();
extern void SsUtReverbOn();
extern void SsUtSetReverbType();
extern void SsUtSetReverbDepth();
extern void SsUtFlush();
extern void SsSetMVol();
extern void SpuSetMute();
extern void spu_set_input_flag();
extern void spu_set_input_volume();
extern void SpuInit();
extern void spu_write_block();
extern void spu_ioctl();
extern void VSync();
extern void audio_set_reverb_mode();
extern void audio_set_master_volume();

int jingle_catch_up_script1(int flag)
{
    audio_set_master_volume(0x5E);
    if (D_80074A80[D_80083EB0].time != 0x270F) {
        while (D_80083EB4 >= D_80083EB8) {
            SpuVmSeKeyOn(0, D_80079F22, D_80074A80[D_80083EB0].a, D_80074A80[D_80083EB0].b, D_80074A80[D_80083EB0].c, D_80074A80[D_80083EB0].d);
            D_80083EB0++;
            D_80083EB8 = D_80074A80[D_80083EB0].time;
        }
        SsUtFlush();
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
            SpuVmSeKeyOn(0, D_80079F22, D_80074A80[D_80083EB0].a, D_80074A80[D_80083EB0].b, D_80074A80[D_80083EB0].c, D_80074A80[D_80083EB0].d);
            D_80083EB0++;
            D_80083EB8 = D_80074A80[D_80083EB0].time;
        }
        SsUtFlush();
        D_80083EB4++;
        return 1;
    }
    return 0;
}

void audio_send_startup_notes(void)
{
    VSync(0);
    SpuVmSeKeyOn(0, D_80079F22, 3, 0x3E, 0, 0x40);
    SpuVmSeKeyOn(0, D_80079F22, 3, 0x40, 0, 0x40);
    SpuVmSeKeyOn(0, D_80079F22, 1, 0x1D, 0, 0x40);
    SpuVmSeKeyOn(0, D_80079F22, 1, 0x29, 0, 0x40);
    SsUtFlush();
}

int jingle_step_script2(void)
{
    if (D_80074BC8[D_80083EBC].time != 0x270F) {
        while (D_80083EC4 == D_80083EC0) {
            SpuVmSeKeyOn(0, D_80079F22, D_80074BC8[D_80083EBC].a, D_80074BC8[D_80083EBC].b, D_80074BC8[D_80083EBC].c, D_80074BC8[D_80083EBC].d);
            D_80083EBC++;
            D_80083EC4 = D_80074BC8[D_80083EBC].time;
        }
        SsUtFlush();
        D_80083EC0++;
        return 1;
    }
    return 0;
}

void jingle_reset_scripts(void)
{
    SpuInit();
    SpuVmInit(0x18);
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
    SsSetMVol(0x7F, 0x7F);
    spu_set_input_volume(0, 0x7FFF, 0x7FFF);
    spu->koffLo = 0xFFFF;
    spu->koffHi = 0xFFFF;
}

void audio_init_mixer(int init)
{
    if (init)
        jingle_reset_scripts();
    audio_set_reverb_mode(6);
    SsSetMVol(0x7F, 0x6F);
    spu_set_input_volume(0, 0, 0);
    spu_set_input_volume(1, 0, 0);
    spu_set_input_flag(0, 0, 1);
    spu_set_input_flag(0, 1, 1);
    spu_set_input_flag(1, 0, 0);
    D_80079F24 = 0;
    D_80079F26 = 0;
    D_80079F28 = 0;
    D_80079F2A = 0;
    D_80079F2C = 0;
    SpuSetMute(0);
}

void audio_mute_all(void)
{
    audio_silence_voices();
}

void audio_open_sound_bank(void)
{
    D_80079F22 = SsVabOpen(D_80069000, 0);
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
        spu_set_input_volume(0, 0x7FFF, 0x7FFF);
        break;
    case 1:
        SsUtSetReverbType(1);
        spu_set_input_volume(0, 0x3FFF, 0x3FFF);
        break;
    case 2:
        SsUtSetReverbType(2);
        spu_set_input_volume(0, 0x3FFF, 0x3FFF);
        break;
    case 3:
        SsUtSetReverbType(3);
        spu_set_input_volume(0, 0x3FFF, 0x3FFF);
        break;
    case 4:
        SsUtSetReverbType(4);
        spu_set_input_volume(0, 0x3FFF, 0x3FFF);
        break;
    case 5:
        SsUtSetReverbType(5);
        spu_set_input_volume(0, 0x3FFF, 0x3FFF);
        break;
    case 6:
        for (i = 0; i < 0x400; i++)
            buf[i] = 0;
        spu_ioctl(0, 0x21, &mask);
        for (i = 0; i < 16; i++) {
            addr = 0xE000 + i * 0x200;
            spu_ioctl(0, 0x20, &addr);
            spu_write_block(buf, 0x1000);
        }
        SsUtSetReverbType(6);
        spu_set_input_volume(0, 0x3FFF, 0x3FFF);
        break;
    }
    SsUtReverbOn();
}

void audio_set_master_volume(s16 v)
{
    SsUtSetReverbDepth(v, v);
}

void audio_tone_set_a_on(void)
{
    if (D_80079F24 == 0) {
        SpuVmSeKeyOn(0, D_80079F22, 1, 0x1D, 0xA, 0x40);
        SpuVmSeKeyOn(0, D_80079F22, 1, 0x24, 0x7F, 0x40);
        SpuVmSeKeyOn(0, D_80079F22, 1, 0x29, 0x1E, 0x40);
        SsUtFlush();
        D_80079F24 = 1;
    }
}

void audio_tone_set_a_off(void)
{
    if (D_80079F24 == 1) {
        SpuVmSeKeyOn(0, D_80079F22, 1, 0x1D, 0, 0x40);
        SpuVmSeKeyOn(0, D_80079F22, 1, 0x24, 0, 0x40);
        SpuVmSeKeyOn(0, D_80079F22, 1, 0x29, 0, 0x40);
        SsUtFlush();
        D_80079F24 = 0;
    }
}

void audio_tone_set_b_on(void)
{
    if (D_80079F26 == 0) {
        SpuVmSeKeyOn(0, D_80079F22, 0, 0x48, 0x1E, 0x40);
        SpuVmSeKeyOn(0, D_80079F22, 0, 0x3C, 0x7F, 0x40);
        SsUtFlush();
        D_80079F26 = 1;
    }
}

void audio_tone_set_b_off(void)
{
    if (D_80079F26 == 1) {
        SpuVmSeKeyOn(0, D_80079F22, 0, 0x48, 0, 0x40);
        SpuVmSeKeyOn(0, D_80079F22, 0, 0x3C, 0, 0x40);
        SsUtFlush();
        D_80079F26 = 0;
    }
}

void audio_tone_set_c_on(void)
{
    if (D_80079F28 == 0) {
        SpuVmSeKeyOn(0, D_80079F22, 2, 0x1F, 0x7F, 0x40);
        SpuVmSeKeyOn(0, D_80079F22, 0, 0x24, 0x3C, 0x40);
        SsUtFlush();
        D_80079F28 = 1;
    }
}

void audio_tone_set_c_off(void)
{
    if (D_80079F28 == 1) {
        SpuVmSeKeyOn(0, D_80079F22, 2, 0x1F, 0, 0x40);
        SpuVmSeKeyOn(0, D_80079F22, 0, 0x24, 0, 0x40);
        SsUtFlush();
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
