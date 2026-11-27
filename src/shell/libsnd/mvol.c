/* shell: sets up a two-channel (left/right) parameter block scaled by 0x3FFF/127 and passes it on. */
#include "common.h"

extern void spu_ioctl();

void SsSetMVol(a, b)
    short a;
    short b;
{
    int unused[11];
    struct {
        int n;
        short l, r;
    } p;
    int unused2;

    p.n = 3;
    p.l = a * 0x3FFF / 127;
    p.r = b * 0x3FFF / 127;
    spu_ioctl(0, 0x100, &p);
}
