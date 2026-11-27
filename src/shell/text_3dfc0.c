/*
 * shell: memory-card/kernel helper. Validates a size/address argument (0x1000..0x7F000),
 * rounds it up to a multiple of 8 (8-byte aligned, minus 4 mask quirk) and passes it
 * to func_80054740 (a kernel call on handle D_80079F58, command 0x2B), returning the result.
 */
#include "common.h"

extern int D_80079F58;
extern void func_80054740();

unsigned int func_80055FC0(addr)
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
    func_80054740(D_80079F58, 0x2B, &addr);
    return addr;
}
