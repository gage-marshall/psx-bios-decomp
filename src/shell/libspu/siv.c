/*
 * shell: Sony SPU library (libspu): set the CD or external input volume through the command
 * dispatcher (spu_ioctl 0x100: a SpuCommonAttr with the cd or ext volume fields). The v1.x
 * shells link it as its own object before libsnd; later builds have it at the top of spu.c,
 * which includes this file.
 */
#include "common.h"

extern int spu_ioctl();

void spu_set_input_volume(which, left, right)
    char which;
    short left, right;
{
    int unused;
    struct {
        long mask;
        char pad0[8];
        short l0, r0;
        char pad1[8];
        short l1, r1;
        char pad2[0x14];
    } a;

    if (which == 0) {
        a.l0 = left;
        a.mask = 0x30;
        a.r0 = right;
    }
    if (which == 1) {
        a.l1 = left;
        a.mask = 0xC0;
        a.r1 = right;
    }
    spu_ioctl(0, 0x100, &a.mask);
}
