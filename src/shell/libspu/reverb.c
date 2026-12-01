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
extern void A_memcpy();    /* memcpy */

int spu_reverb_preset_sizes[10] = {     /* work area size of each reverb mode (negative offsets) */
    0xFFF0, 0xFB28, 0xFC18, 0xF6F8, 0xF204, 0xEA44, 0xE128, 0xCFF8, 0xCFF8, 0xFC8C,
};
struct SpuRegs spu_reverb_presets[10] = {   /* reverb register sets: off, room, studio small/medium/large, hall, space, echo, delay, pipe */
    { 0 },
    { 0x0, { 0x007D, 0x005B, 0x6D80, 0x54B8, 0xBED0, 0x0000, 0x0000, 0xBA80, 0x5800, 0x5300, 0x04D6, 0x0333, 0x03F0, 0x0227, 0x0374, 0x01EF, 0x0334, 0x01B5, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x01B4, 0x0136, 0x00B8, 0x005C, 0x8000, 0x8000 } },
    { 0x0, { 0x0033, 0x0025, 0x70F0, 0x4FA8, 0xBCE0, 0x4410, 0xC0F0, 0x9C00, 0x5280, 0x4EC0, 0x03E4, 0x031B, 0x03A4, 0x02AF, 0x0372, 0x0266, 0x031C, 0x025D, 0x025C, 0x018E, 0x022F, 0x0135, 0x01D2, 0x00B7, 0x018F, 0x00B5, 0x00B4, 0x0080, 0x004C, 0x0026, 0x8000, 0x8000 } },
    { 0x0, { 0x00B1, 0x007F, 0x70F0, 0x4FA8, 0xBCE0, 0x4510, 0xBEF0, 0xB4C0, 0x5280, 0x4EC0, 0x0904, 0x076B, 0x0824, 0x065F, 0x07A2, 0x0616, 0x076C, 0x05ED, 0x05EC, 0x042E, 0x050F, 0x0305, 0x0462, 0x02B7, 0x042F, 0x0265, 0x0264, 0x01B2, 0x0100, 0x0080, 0x8000, 0x8000 } },
    { 0x0, { 0x00E3, 0x00A9, 0x6F60, 0x4FA8, 0xBCE0, 0x4510, 0xBEF0, 0xA680, 0x5680, 0x52C0, 0x0DFB, 0x0B58, 0x0D09, 0x0A3C, 0x0BD9, 0x0973, 0x0B59, 0x08DA, 0x08D9, 0x05E9, 0x07EC, 0x04B0, 0x06EF, 0x03D2, 0x05EA, 0x031D, 0x031C, 0x0238, 0x0154, 0x00AA, 0x8000, 0x8000 } },
    { 0x0, { 0x01A5, 0x0139, 0x6000, 0x5000, 0x4C00, 0xB800, 0xBC00, 0xC000, 0x6000, 0x5C00, 0x15BA, 0x11BB, 0x14C2, 0x10BD, 0x11BC, 0x0DC1, 0x11C0, 0x0DC3, 0x0DC0, 0x09C1, 0x0BC4, 0x07C1, 0x0A00, 0x06CD, 0x09C2, 0x05C1, 0x05C0, 0x041A, 0x0274, 0x013A, 0x8000, 0x8000 } },
    { 0x0, { 0x033D, 0x0231, 0x7E00, 0x5000, 0xB400, 0xB000, 0x4C00, 0xB000, 0x6000, 0x5400, 0x1ED6, 0x1A31, 0x1D14, 0x183B, 0x1BC2, 0x16B2, 0x1A32, 0x15EF, 0x15EE, 0x1055, 0x1334, 0x0F2D, 0x11F6, 0x0C5D, 0x1056, 0x0AE1, 0x0AE0, 0x07A2, 0x0464, 0x0232, 0x8000, 0x8000 } },
    { 0x0, { 0x0001, 0x0001, 0x7FFF, 0x7FFF, 0x0000, 0x0000, 0x0000, 0x8100, 0x0000, 0x0000, 0x1FFF, 0x0FFF, 0x1005, 0x0005, 0x0000, 0x0000, 0x1005, 0x0005, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x1004, 0x1002, 0x0004, 0x0002, 0x8000, 0x8000 } },
    { 0x0, { 0x0001, 0x0001, 0x7FFF, 0x7FFF, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x1FFF, 0x0FFF, 0x1005, 0x0005, 0x0000, 0x0000, 0x1005, 0x0005, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x1004, 0x1002, 0x0004, 0x0002, 0x8000, 0x8000 } },
    { 0x0, { 0x0017, 0x0013, 0x70F0, 0x4FA8, 0xBCE0, 0x4510, 0xBEF0, 0x8500, 0x5F80, 0x54C0, 0x0371, 0x02AF, 0x02E5, 0x01DF, 0x02B0, 0x01D7, 0x0358, 0x026A, 0x01D6, 0x011E, 0x012D, 0x00B1, 0x011F, 0x0059, 0x01A0, 0x00E3, 0x0058, 0x0040, 0x0028, 0x0014, 0x8000, 0x8000 } },
};
struct SoundState *spu_regs_state = (struct SoundState *)0x1F801C00;   /* the SPU registers */
extern int spu_dev;
extern int spu_reverb_type;
extern short spu_reverb_vol_l;
extern short spu_reverb_vol_r;
extern int spu_reverb_depth_l;
extern int spu_reverb_depth_r;

/* NON_MATCHING: 3 edits, 24 register/frame differences (was 24/193).
 * Build shift in its unsigned local one operation at a time to keep it in $v1
 * around the ioctl calls. The unused words before ret line up the command locals.
 * The flag and shift slots are still 8 bytes high, and the ROM clears both depths
 * before reloading the preset for ioctl 0x61. Chaining and reordering the clears
 * did not fix that scheduling. */
int SpuSetReverbModeParam(attr)
    struct SpuAttr *attr;
{
    struct SpuRegs regs;
    int mask;
    int all;
    int all2;
    int unused[2];
    int ret;
    int cmd6a;
    int cmd60;
    int mode_set;
    int dep_set;
    int vol_set;
    unsigned int shift;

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
    shift = spu_regs_state->flags;
    shift &= 0xE;
    shift >>= 1;
    shift++;
    regs.mask = 0;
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
            spu_reverb_type = attr->preset;
            ret = 0;
        }
        spu_reverb_depth_l = 0;
        spu_reverb_depth_r = 0;
        spu_ioctl(spu_dev, 0x61, &spu_reverb_preset_sizes[spu_reverb_type], attr);
        A_memcpy(&regs, &spu_reverb_presets[spu_reverb_type], 0x44, attr);
        switch (spu_reverb_type) {
        case 0:
            cmd6a = 0;
            break;
        case 7:
            spu_reverb_depth_l = 0xFF;
            spu_reverb_depth_r = 0xFF;
            break;
        case 8:
            spu_reverb_depth_r = 0;
            spu_reverb_depth_l = 0xFF;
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
                A_memcpy(&regs, &spu_reverb_presets[spu_reverb_type], 0x44, attr);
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
                    A_memcpy(&regs, &spu_reverb_presets[spu_reverb_type], 0x44, attr);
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
