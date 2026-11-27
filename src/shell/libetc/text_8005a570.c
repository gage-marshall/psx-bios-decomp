/*
 * shell/libetc: VSync (root counter 0) hook and callback. Owns its .data (ROM 0x61DD0) and
 * .bss (0x800DFF80).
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



int *D_80079DD0 = (int *)0x1F801110;    /* root counter 1 count (unused here) */
int *D_80079DD4 = (int *)0x1F801114;    /* root counter 1 mode */
int *D_80079DD8 = (int *)0x1F801118;    /* root counter 1 target */
volatile int D_80079DDC = 0;            /* VSync counter (read by libcd and libgpu) */

static void (*D_800DFF80)();            /* VSync callback */

void *func_8005A570()
{
    if (func_8005A0C0(0, func_8005A5EC) != (void *)func_8005A5EC) {
        *D_80079DD8 = -1;
        *D_80079DD4 = 0x148;
        func_8005A9C0(0, func_8005A5EC);
        func_8005AC30(3, 0);
        D_800DFF80 = 0;
    }
    return func_8005A62C;
}

/* root counter 0 interrupt: vsync tick */
void func_8005A5EC()
{
    D_80079DDC++;
    if (D_800DFF80 != 0) {
        D_800DFF80();
    }
}

/* set the vsync callback; returns the previous one */
void *func_8005A62C(cb)
    void (*cb)();
{
    void (*old)();

    func_8005A570();
    old = D_800DFF80;
    if (cb != old) {
        D_800DFF80 = cb;
    }
    return (void *)old;
}

