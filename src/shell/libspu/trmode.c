/* SPU library: normalise a 0/1/other mode flag to 0/1 and send it to the dispatcher (cmd 0x21). */
#include "common.h"

extern int spu_dev;
extern int spu_transfer_mode;
extern int spu_ioctl();

void SpuSetTransferMode(int mode)
{
    int arg;

    switch (mode) {
    case 0:
        arg = 1;
        break;
    case 1:
        arg = 0;
        break;
    default:
        arg = 1;
    }
    spu_transfer_mode = mode;
    spu_ioctl(spu_dev, 0x21, &arg);
}
