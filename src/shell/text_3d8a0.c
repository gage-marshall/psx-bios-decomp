/* SPU library: set a value into a global and send it to the SPU command dispatcher (cmd 0x60). */
#include "common.h"

extern int D_80079F58;
extern int D_80079F5C;
extern int D_80079F6C;
extern int spu_ioctl();

int SpuSetReverb(int val)
{
    D_80079F5C = val;
    D_80079F6C = val;
    spu_ioctl(D_80079F58, 0x60, &val);
    return D_80079F5C;
}
