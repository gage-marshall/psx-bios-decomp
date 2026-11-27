/*
 * shell: sound effect / jingle sequencer (SPU voice setup and a small timed event script
 * player for the boot and menu sounds).
 */
#include "common.h"

typedef struct {
    u32 time;       /* tick at which the event fires; 0x270F ends the script */
    s8 a, b, c, d;  /* arguments for SpuVmSeKeyOn */
} SndEvent;

extern SndEvent jingle_script1[];
extern SndEvent jingle_script2[];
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
extern char audio_vab_header[];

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
    if (jingle_script1[jingle_script1_index].time != 0x270F) {
        while (jingle_script1_tick >= jingle_script1_next_time) {
            SpuVmSeKeyOn(0, audio_vab_id, jingle_script1[jingle_script1_index].a, jingle_script1[jingle_script1_index].b, jingle_script1[jingle_script1_index].c, jingle_script1[jingle_script1_index].d);
            jingle_script1_index++;
            jingle_script1_next_time = jingle_script1[jingle_script1_index].time;
        }
        SsUtFlush();
        if (flag)
            jingle_script1_tick = 0x4A;
        else
            jingle_script1_tick = 0x59;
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
