/*
 * shell: double-buffered display list handling. func_800313D0 flips between two 0x1420-byte
 * display-list buffers, resets them and re-queues the sprites; func_8003153C passes a 0x70-byte
 * sprite structure by value to func_8003D5D0.
 */
#include "common.h"

typedef struct {
    int w[0x1C];
} SPRITE;

extern volatile int D_80079E64;
extern int D_800EA7C0;
extern int D_800E6FB4;
extern char D_800DFFB0[];
extern SPRITE D_800E6FB8[][0x40];
extern void func_8004F364(), func_80051834(), func_800493B0(), func_80044BB0();
extern void func_8003D708(), func_8003D5D0();

void func_800313D0(cur, pbuf, arg2)
    char *cur;
    char **pbuf;
{
    int i;

    if (cur == *pbuf) {
        *pbuf = cur + 0x1420;
        D_80079E64 = 0;
    } else {
        *pbuf = cur;
        D_80079E64 = 0;
    }
    func_8004F364(*pbuf + 0x70, 0x400);
    func_80051834(*pbuf + 0x106C, *pbuf + 0x1070);
    func_800493B0(*pbuf + 0x1088, *pbuf + 0x1064);
    if (D_800EA7C0 == -1) {
        for (i = 0; i < D_800E6FB4; i++) {
            if (((SPRITE (*)[0x40])D_800DFFB0)[D_80079E64][i].w[0x1C1D] != 0x3FE) {
                func_80044BB0(*pbuf, &D_800E6FB8[D_80079E64][i]);
            }
        }
    }
}

/* NON_MATCHING: 31 diffs; ROM copies the 0x70-byte by-value struct as 0x5C bytes aligned (lw/sw) + 0x14 bytes unaligned (lwl/lwr), no struct layout tried reproduces that split */
void func_8003153C(sp)
    char *sp;
{
    func_8003D708(1);
    func_8003D5D0(sp + 0x106C, *(SPRITE *)sp);
}
