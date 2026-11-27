/* shell: sets up a two-channel (left/right) parameter block scaled by 0x3FFF/127 and passes it on. */
#include "common.h"

extern void func_80054740();

void func_80053EC0(a, b)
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
    func_80054740(0, 0x100, &p);
}
