/*
 * shell: memory-card/kernel helper. Validates a size/address argument (0x1000..0x7F000),
 * rounds it up to a multiple of 8 (8-byte aligned, minus 4 mask quirk) and passes it
 * to spu_ioctl (a kernel call on handle D_80079F58, command 0x2B), returning the result.
 */
#include "common.h"

extern int D_80079F58;
extern void spu_ioctl();

unsigned int SpuSetTransferStartAddr(addr)
    unsigned int addr;
{
    if (addr >= 0x7F001) {
        return 0;
    }
    if (addr < 0x1000) {
        return 0;
    }
    if ((addr & 7) != 0) {
        addr = (addr + 8) & ~4;
    }
    spu_ioctl(D_80079F58, 0x2B, &addr);
    return addr;
}
