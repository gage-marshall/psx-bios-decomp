/*
 * shell/libetc: DMA interrupt dispatcher and channel callbacks. Owns its .data (ROM 0x61DE0)
 * and .bss (0x800DFF90).
 */
#include "common.h"

struct IntrVec {
    char *rcsid;
    void (*f4)();
    void *(*f8)();
    void (*fC)();
    void (*f10)();
    void *(*f14)();
};

extern void func_8005A900();
extern void func_8005A950();
extern void *func_8005A9C0();
extern void func_8005AA50();
extern void func_8005AAD0();
extern void func_8005ABE0();
extern int func_8005AC10();
extern void *func_8005A0C0();
extern void func_8005AC20();
extern void func_8005AC30();
extern void func_8005A4D8();
extern void *func_8005A570();
extern void func_8005A5EC();
extern void *func_8005A62C();
extern void *func_8005A670();
extern void func_8005A70C();
extern void func_8005A73C();
extern int func_8005A874();



static volatile unsigned *D_80079DE0 = (volatile unsigned *)0x1F8010F4;    /* DICR */

static void (*D_800DFF90[7])();         /* DMA channel callbacks */
static void (*D_800DFFAC)();

void *func_8005A670()
{
    int i;

    if (func_8005A0C0(3, func_8005A73C) != (void *)func_8005A73C) {
        *D_80079DE0 = 0;
        for (i = 0; i < 7; i++) {
            D_800DFF90[i] = 0;
        }
        D_800DFFAC = func_8005A70C;
    }
    return func_8005A874;
}

void func_8005A70C()
{
    func_8005A950("DMA Bus Error: code=%08x\n", *D_80079DE0);
}

/* DMA interrupt: dispatch pending channel flags to their callbacks */
void func_8005A73C()
{
    int unused;
    int i;
    unsigned bit;
    void (*cb)();

    if (*D_80079DE0 & 0x7F000000) {
        do {
            for (i = 0, bit = 0x01000000; i != 7; i++, bit *= 2) {
                if (*D_80079DE0 & bit) {
                    *D_80079DE0 &= bit | 0xFFFFFF;
                    cb = D_800DFF90[i];
                    *D_80079DE0;
                    if (cb != 0) {
                        cb();
                    }
                }
            }
        } while (*D_80079DE0 & 0x7F000000);
    }
    if ((*D_80079DE0 & 0xFF000000) == 0x80000000 || (*D_80079DE0 & 0x8000)) {
        func_8005A950("DMA bus error: code=%08x\n", *D_80079DE0);
    }
}

/* set DMA channel callback; returns the previous one */
int func_8005A874(ch, cb)
    int ch;
    int cb;
{
    int old;

    old = (int)D_800DFF90[ch];
    if (cb != old) {
        D_800DFF90[ch] = 0;
        if (cb != 0) {
            D_800DFF90[ch] = (void (*)())cb;
            *D_80079DE0 |= (0x01010000 << ch) | 0x800000;
        } else {
            *D_80079DE0 &= ~((0x10000 << ch) | 0xFF000000);
        }
    }
    return old;
}
