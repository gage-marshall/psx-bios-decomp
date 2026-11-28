/*
 * shell: sound effect / jingle sequencer (SPU voice setup and a small timed event script
 * player for the boot and menu sounds).
 */
#include "common.h"

typedef struct {
    u32 time;       /* tick at which the event fires; 0x270F ends the script */
    s8 a, b, c, d;  /* arguments for SpuVmSeKeyOn */
} SndEvent;

extern int jingle_script1_index;
extern u32 jingle_script1_tick;
extern u32 jingle_script1_next_time;
extern int jingle_script2_index;
extern u32 jingle_script2_tick;
extern u32 jingle_script2_next_time;
extern s16 audio_vab_id;
extern s16 audio_tone_a_on;
extern s16 audio_tone_b_on;
extern s16 audio_tone_c_on;
extern s16 audio_unused_f2a;
extern s16 audio_unused_f2c;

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

/* the sound bank was compiled in as a C array; initializer in src/shell/assets/ */
long audio_vab_header[] = {
#include "assets/audio_vab_header.h"
};

/* event scripts: { tick, SpuVmSeKeyOn arguments }, tick 0x270F ends a script */
SndEvent jingle_script1[] = {                 /* the boot jingle */
    { 0, 1, 36, 127, 80 },
    { 0, 1, 48, 50, 48 },
    { 30, 1, 36, 0, 0 },
    { 30, 1, 48, 0, 0 },
    { 90, 3, 50, 35, 40 },
    { 100, 3, 55, 45, 56 },
    { 105, 3, 50, 0, 0 },
    { 110, 3, 60, 50, 72 },
    { 115, 3, 55, 0, 0 },
    { 120, 3, 62, 60, 88 },
    { 125, 3, 60, 0, 0 },
    { 130, 3, 67, 80, 72 },
    { 135, 3, 62, 0, 0 },
    { 140, 3, 60, 55, 56 },
    { 145, 3, 67, 0, 0 },
    { 150, 3, 62, 60, 40 },
    { 155, 3, 60, 0, 0 },
    { 160, 3, 67, 95, 56 },
    { 165, 3, 62, 0, 0 },
    { 169, 1, 29, 127, 48 },
    { 170, 1, 41, 127, 80 },
    { 170, 3, 62, 55, 72 },
    { 175, 3, 67, 0, 0 },
    { 180, 3, 64, 60, 88 },
    { 185, 3, 62, 0, 0 },
    { 190, 3, 67, 90, 72 },
    { 195, 3, 64, 0, 0 },
    { 199, 1, 29, 0, 0 },
    { 200, 3, 62, 45, 56 },
    { 200, 1, 41, 0, 0 },
    { 205, 3, 67, 0, 0 },
    { 210, 3, 64, 50, 40 },
    { 215, 3, 62, 0, 0 },
    { 220, 3, 67, 80, 56 },
    { 225, 3, 64, 0, 0 },
    { 230, 3, 62, 30, 72 },
    { 235, 3, 67, 0, 0 },
    { 240, 3, 64, 45, 80 },
    { 245, 3, 62, 0, 0 },
    { 265, 3, 64, 0, 0 },
    { 0x270F, 0, 0, 0, 0 },
};
#ifdef SHELL_V1X
SndEvent jingle_script1_tail[] = {            /* (v1.x: unreferenced; an earlier ending of the boot jingle?) */
    { 250, 3, 67, 70, 72 },
    { 260, 3, 62, 40, 56 },
    { 265, 3, 67, 0, 0 },
    { 270, 3, 64, 50, 40 },
    { 275, 3, 62, 0, 0 },
    { 285, 3, 64, 0, 0 },
    { 0x270F, 0, 0, 0, 0 },
};
#endif
SndEvent jingle_script2[] = {                 /* the second (intro) jingle */
    { 0, 0, 31, 80, 64 },
    { 12, 3, 48, 50, 40 },
    { 16, 3, 58, 55, 56 },
    { 20, 3, 63, 65, 72 },
    { 22, 3, 58, 0, 64 },
    { 24, 3, 65, 70, 88 },
    { 25, 3, 48, 0, 64 },
    { 26, 3, 63, 0, 64 },
    { 28, 3, 70, 80, 72 },
    { 30, 3, 60, 60, 56 },
    { 31, 3, 65, 0, 64 },
    { 34, 3, 65, 74, 40 },
    { 36, 3, 60, 0, 64 },
    { 38, 3, 70, 0, 64 },
    { 40, 3, 67, 78, 56 },
    { 41, 3, 65, 0, 64 },
    { 44, 3, 72, 70, 72 },
    { 48, 3, 67, 0, 64 },
    { 50, 3, 72, 0, 64 },
    { 0x270F, 0, 0, 0, 64 },
};
#ifdef SHELL_V1X
short jingle_flag = 1;      /* (v1.x: set by jingle_reset_scripts and the boot code, never read) */

void jingle_set_flag(flag)
    short flag;
{
    jingle_flag = flag;
}

int jingle_catch_up_script1()
#else

int jingle_catch_up_script1(int flag)
#endif
{
    audio_set_master_volume(0x5E);
    if (jingle_script1[jingle_script1_index].time != 0x270F) {
        while (jingle_script1_tick >= jingle_script1_next_time) {
            SpuVmSeKeyOn(0, audio_vab_id, jingle_script1[jingle_script1_index].a, jingle_script1[jingle_script1_index].b, jingle_script1[jingle_script1_index].c, jingle_script1[jingle_script1_index].d);
            jingle_script1_index++;
            jingle_script1_next_time = jingle_script1[jingle_script1_index].time;
        }
        SsUtFlush();
#ifdef SHELL_V1X
        jingle_script1_tick = 0x59;
#else
        if (flag)
            jingle_script1_tick = 0x4A;
        else
            jingle_script1_tick = 0x59;
#endif
        return 1;
    }
    return 0;
}

int jingle_step_script1(void)
{
    if (jingle_script1[jingle_script1_index].time != 0x270F) {
        while (jingle_script1_tick >= jingle_script1_next_time) {
            SpuVmSeKeyOn(0, audio_vab_id, jingle_script1[jingle_script1_index].a, jingle_script1[jingle_script1_index].b, jingle_script1[jingle_script1_index].c, jingle_script1[jingle_script1_index].d);
            jingle_script1_index++;
            jingle_script1_next_time = jingle_script1[jingle_script1_index].time;
        }
        SsUtFlush();
        jingle_script1_tick++;
        return 1;
    }
    return 0;
}

void audio_send_startup_notes(void)
{
    VSync(0);
    SpuVmSeKeyOn(0, audio_vab_id, 3, 0x3E, 0, 0x40);
    SpuVmSeKeyOn(0, audio_vab_id, 3, 0x40, 0, 0x40);
    SpuVmSeKeyOn(0, audio_vab_id, 1, 0x1D, 0, 0x40);
    SpuVmSeKeyOn(0, audio_vab_id, 1, 0x29, 0, 0x40);
    SsUtFlush();
}

int jingle_step_script2(void)
{
    if (jingle_script2[jingle_script2_index].time != 0x270F) {
        while (jingle_script2_next_time == jingle_script2_tick) {
            SpuVmSeKeyOn(0, audio_vab_id, jingle_script2[jingle_script2_index].a, jingle_script2[jingle_script2_index].b, jingle_script2[jingle_script2_index].c, jingle_script2[jingle_script2_index].d);
            jingle_script2_index++;
            jingle_script2_next_time = jingle_script2[jingle_script2_index].time;
        }
        SsUtFlush();
        jingle_script2_tick++;
        return 1;
    }
    return 0;
}

void jingle_reset_scripts(void)
{
    SpuInit();
    SpuVmInit(0x18);
    jingle_script1_index = 0;
    jingle_script1_tick = 0;
    jingle_script1_next_time = jingle_script1[0].time;
    jingle_script2_index = 0;
    jingle_script2_tick = 0;
    jingle_script2_next_time = jingle_script2[0].time;
#ifdef SHELL_V1X
    jingle_set_flag(1);
#endif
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
#ifdef SHELL_JP10
/* (v1.0: no voice volumes; the key-off goes to 0x801F1C00 + 0x18C, not to the SPU) */
void audio_silence_voices(void)
{
    SsSetMVol(0x7F, 0x7F);
    spu_set_input_volume(0, 0x3FFF, 0x3FFF);
    ((SpuRegs *)0x801F1C00)->koffLo = 0xFFFF;
    ((SpuRegs *)0x801F1C00)->koffHi = 0xFFFF;
}
#else
void audio_silence_voices(void)
{
    SpuRegs *spu = SPU;
    int i;

#ifdef SHELL_V1X    /* (v1.x: the voices are faded out with an exponential sweep) */
    SsSetMVol(0x7F, 0x7F);
    for (i = 0; i < 24; i++) {
        spu->voice[i].volL = 0xA039;
        spu->voice[i].volR = 0xA039;
    }
#else
    for (i = 0; i < 24; i++) {
        spu->voice[i].volL = 0;
        spu->voice[i].volR = 0;
    }
    SsSetMVol(0x7F, 0x7F);
#endif
    spu_set_input_volume(0, 0x7FFF, 0x7FFF);
    spu->koffLo = 0xFFFF;
    spu->koffHi = 0xFFFF;
}
#endif

#ifdef SHELL_V1X
void audio_init_mixer()
{
    jingle_reset_scripts();
    audio_set_reverb_mode();
    SsSetMVol(0x7F, 0x6F);
    spu_set_input_volume(0, 0, 0);
    spu_set_input_volume(1, 0, 0);
    spu_set_input_flag(0, 0, 1);
    spu_set_input_flag(1, 0, 0);
#else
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
#endif
    audio_tone_a_on = 0;
    audio_tone_b_on = 0;
    audio_tone_c_on = 0;
    audio_unused_f2a = 0;
    audio_unused_f2c = 0;
    SpuSetMute(0);
}

void audio_mute_all(void)
{
    audio_silence_voices();
}

void audio_open_sound_bank(void)
{
    audio_vab_id = SsVabOpen(audio_vab_header, 0);
}

#ifdef SHELL_V1X
/* (v1.x: no modes) clear the reverb work area in SPU RAM and switch reverb 6 on */
void audio_set_reverb_mode()
{
    int i;
    int addr = 0xE000;
    int buf[0x400];
    int mask = 0;

    for (i = 0; i < 0x400; i++)
        buf[i] = 0;
    spu_ioctl(0, 0x21, &mask);
    for (i = 0; i < 16; i++) {
        addr = 0xE000 + i * 0x200;
        spu_ioctl(0, 0x20, &addr);
        spu_write_block(buf, 0x1000);
    }
    SsUtSetReverbType(6);
    SsUtReverbOn();
}
#else
/* select the reverb mode (0..5) or, for 6, clear the reverb work area in SPU RAM */
void audio_set_reverb_mode(mode)
    int mode;
{
    int i;
    int addr = 0xE000;
    int buf[0x400];
    int mask = 0;

#ifdef SHELL_US20
    spu_set_input_volume(0, 0x3FFF, 0x3FFF);
    switch (mode) {
    case 0:
        SsUtSetReverbType(0);
        spu_set_input_volume(0, 0x7FFF, 0x7FFF);
        break;
    case 1:
        SsUtSetReverbType(1);
        break;
    case 2:
        SsUtSetReverbType(2);
        break;
    case 3:
        SsUtSetReverbType(3);
        break;
    case 4:
        SsUtSetReverbType(4);
        break;
    case 5:
        SsUtSetReverbType(5);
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
        break;
    }
#else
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
#endif
    SsUtReverbOn();
}
#endif

void audio_set_master_volume(s16 v)
{
    SsUtSetReverbDepth(v, v);
}

void audio_tone_set_a_on(void)
{
    if (audio_tone_a_on == 0) {
        SpuVmSeKeyOn(0, audio_vab_id, 1, 0x1D, 0xA, 0x40);
        SpuVmSeKeyOn(0, audio_vab_id, 1, 0x24, 0x7F, 0x40);
        SpuVmSeKeyOn(0, audio_vab_id, 1, 0x29, 0x1E, 0x40);
        SsUtFlush();
        audio_tone_a_on = 1;
    }
}

void audio_tone_set_a_off(void)
{
    if (audio_tone_a_on == 1) {
        SpuVmSeKeyOn(0, audio_vab_id, 1, 0x1D, 0, 0x40);
        SpuVmSeKeyOn(0, audio_vab_id, 1, 0x24, 0, 0x40);
        SpuVmSeKeyOn(0, audio_vab_id, 1, 0x29, 0, 0x40);
        SsUtFlush();
        audio_tone_a_on = 0;
    }
}

void audio_tone_set_b_on(void)
{
    if (audio_tone_b_on == 0) {
        SpuVmSeKeyOn(0, audio_vab_id, 0, 0x48, 0x1E, 0x40);
        SpuVmSeKeyOn(0, audio_vab_id, 0, 0x3C, 0x7F, 0x40);
        SsUtFlush();
        audio_tone_b_on = 1;
    }
}

void audio_tone_set_b_off(void)
{
    if (audio_tone_b_on == 1) {
        SpuVmSeKeyOn(0, audio_vab_id, 0, 0x48, 0, 0x40);
        SpuVmSeKeyOn(0, audio_vab_id, 0, 0x3C, 0, 0x40);
        SsUtFlush();
        audio_tone_b_on = 0;
    }
}

void audio_tone_set_c_on(void)
{
    if (audio_tone_c_on == 0) {
        SpuVmSeKeyOn(0, audio_vab_id, 2, 0x1F, 0x7F, 0x40);
        SpuVmSeKeyOn(0, audio_vab_id, 0, 0x24, 0x3C, 0x40);
        SsUtFlush();
        audio_tone_c_on = 1;
    }
}

void audio_tone_set_c_off(void)
{
    if (audio_tone_c_on == 1) {
        SpuVmSeKeyOn(0, audio_vab_id, 2, 0x1F, 0, 0x40);
        SpuVmSeKeyOn(0, audio_vab_id, 0, 0x24, 0, 0x40);
        SsUtFlush();
        audio_tone_c_on = 0;
    }
}

#ifndef SHELL_V1X
void jingle_scale_timing_for_pal(scale)
int scale;
{
    int i;
    u32 t;

    if (scale) {
        i = 0;
        while (1) {
            if (0x270F == jingle_script1[i].time) break;
            jingle_script1[i].time = jingle_script1[i].time * 5 / 6;
            i++;
        }
        i = 0;
        while (1) {
            t = jingle_script2[i].time;
            if (0x270F == t) break;
            jingle_script2[i].time = t * 5 / 6;
            i++;
        }
    }
}
#endif
