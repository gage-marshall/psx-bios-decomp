/*
 * shell: SPU reverb setup. SpuSetReverbModeParam applies a parameter block (a change mask in word 0
 * followed by reverb preset index, depths and volumes) to the SPU through spu_ioctl
 * commands 0x60/0x61/0x63/0x6A. The 0x44-byte working copy is a reverb preset
 * (mask + 32 SPU reverb registers) taken from the preset table at spu_reverb_presets.
 */
#include "common.h"

struct SpuAttr {
    int mask;
    int preset;
    short vol_l;
    short vol_r;
    int depth_l;
    int depth_r;
};

struct SpuRegs {
    unsigned mask;
    unsigned short reg[32];
};

struct SoundState {
    char pad0[0x184];
    short vol_l;
    short vol_r;
    char pad1[0x1AC - 0x188];
    unsigned short flags;
};

extern int spu_ioctl();
extern int spu_mem_range_used();
extern void func_8005A990();    /* memcpy */

extern int spu_reverb_preset_sizes[];            /* preset sizes */
extern struct SpuRegs spu_reverb_presets[]; /* reverb presets */
extern struct SoundState *spu_regs_state;
extern int spu_dev;
extern int spu_reverb_type;
extern short spu_reverb_vol_l;
extern short spu_reverb_vol_r;
extern int spu_reverb_depth_l;
extern int spu_reverb_depth_r;

/* NON_MATCHING: logic matches (cases 7/8 are a switch, as in the ROM); the ROM keeps `shift` in $v1 (saved around calls)
 * and `mask` in memory, ours does the opposite; size 0x570 vs 0x578, ~322/350 words differ */
int SpuSetReverbModeParam(attr)
    struct SpuAttr *attr;
{
    struct SpuRegs regs;
    int mask;
    int all;
    int all2;
    int ret;
    int cmd6a;
    int cmd60;
    int mode_set;
    int dep_set;
    int vol_set;
    int shift;

    mask = attr->mask;
    if (mask == 0) {
        all2 = 1;
    } else {
        all2 = 0;
    }
    all = all2;
    mode_set = 0;
    dep_set = 0;
    vol_set = 0;
    regs.mask = 0;
    shift = ((spu_regs_state->flags & 0xE) >> 1) + 1;
    spu_ioctl(spu_dev, 0x6A, &cmd6a, attr);
    if (cmd6a != 0) {
        cmd60 = 0;
        spu_ioctl(spu_dev, 0x60, &cmd60, attr);
    }
    if (all2 || (mask & 1)) {
        mode_set = 1;
        if (attr->preset >= 10 || attr->preset < 0 ||
            spu_mem_range_used(spu_reverb_preset_sizes[attr->preset] << shift) != 0) {
            cmd6a = 0;
            spu_reverb_type = 0;
            ret = -1;
            all = 1;
        } else {
            ret = 0;
            spu_reverb_type = attr->preset;
        }
        spu_reverb_depth_l = 0;
        spu_reverb_depth_r = 0;
        spu_ioctl(spu_dev, 0x61, &spu_reverb_preset_sizes[spu_reverb_type], attr);
        func_8005A990(&regs, &spu_reverb_presets[spu_reverb_type], 0x44, attr);
        switch (spu_reverb_type) {
        case 0:
            cmd6a = 0;
            break;
        case 7:
            spu_reverb_depth_l = 0xFF;
            spu_reverb_depth_r = 0xFF;
            break;
        case 8:
            spu_reverb_depth_l = 0xFF;
            spu_reverb_depth_r = 0;
            break;
        }
        spu_regs_state->vol_l = 0;
        spu_regs_state->vol_r = 0;
    }
    if (all || (mask & 8)) {
        switch (spu_reverb_type) {
        case 7:
        case 8:
            dep_set = 1;
            if (mode_set == 0) {
                func_8005A990(&regs, &spu_reverb_presets[spu_reverb_type], 0x44, attr);
                regs.mask = 0x0C011C00;
            }
            spu_reverb_depth_l = attr->depth_l;
            regs.reg[10] = (spu_reverb_depth_l << 13) / 127 - regs.reg[0];
            regs.reg[11] = (spu_reverb_depth_l << 12) / 127 - regs.reg[1];
            regs.reg[12] = (spu_reverb_depth_l << 12) / 127 + regs.reg[13];
            regs.reg[16] = (spu_reverb_depth_l << 12) / 127 + regs.reg[17];
            regs.reg[26] = (spu_reverb_depth_l << 12) / 127 + regs.reg[28];
            regs.reg[27] = (spu_reverb_depth_l << 12) / 127 + regs.reg[29];
            break;
        default:
            spu_reverb_depth_l = 0;
            break;
        }
    }
    if (all || (mask & 0x10)) {
        switch (spu_reverb_type) {
        case 7:
        case 8:
            vol_set = 1;
            if (mode_set == 0) {
                if (dep_set == 0) {
                    func_8005A990(&regs, &spu_reverb_presets[spu_reverb_type], 0x44, attr);
                    regs.mask = 0x80;
                } else {
                    regs.mask |= 0x80;
                }
            }
            spu_reverb_depth_r = attr->depth_r;
            regs.reg[7] = (spu_reverb_depth_r * 0x8100) / 127;
            break;
        default:
            spu_reverb_depth_r = 0;
            break;
        }
    }
    if (mode_set != 0 || dep_set != 0 || vol_set != 0) {
        spu_ioctl(spu_dev, 0x63, &regs, attr);
    }
    if (mode_set == 0) {
        if (all || (mask & 2)) {
            spu_regs_state->vol_l = attr->vol_l;
            spu_reverb_vol_l = attr->vol_l;
        }
        if (all || (mask & 4)) {
            spu_regs_state->vol_r = attr->vol_r;
            spu_reverb_vol_r = attr->vol_r;
        }
    }
    if (cmd6a != 0) {
        spu_ioctl(spu_dev, 0x60, &cmd6a, attr);
    }
    return ret;
}

void spu_set_reverb_depth_attr(attr)
    struct SpuAttr *attr;
{
    int mask = attr->mask;
    int all = mask == 0 ? 1 : 0;

    if (all || (mask & 2)) {
        spu_regs_state->vol_l = attr->vol_l;
        spu_reverb_vol_l = attr->vol_l;
    }
    if (all || (mask & 4)) {
        spu_regs_state->vol_r = attr->vol_r;
        spu_reverb_vol_r = attr->vol_r;
    }
}
