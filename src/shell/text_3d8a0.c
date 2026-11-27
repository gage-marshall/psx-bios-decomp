/* SPU library: set a value into a global and send it to the SPU command dispatcher (cmd 0x60). */
#include "common.h"

extern int spu_dev;
extern int spu_reverb_switch;
extern int spu_reverb_reserve;
extern int spu_ioctl();

int SpuSetReverb(int val)
{
    spu_reverb_switch = val;
    spu_reverb_reserve = val;
    spu_ioctl(spu_dev, 0x60, &val);
    return spu_reverb_switch;
}
