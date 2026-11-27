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
extern void SYS_ExitCriticalSection();
extern void SYS_EnterCriticalSection();
extern void func_8005ABE0();
extern int func_8005AC10();
extern void *InterruptCallback();
extern void func_8005AC20();
extern void func_8005AC30();
extern void intr_gpu_reset_check();
extern void *vsync_cb_init();
extern void vsync_irq_handler();
extern void *vsync_set_callback();
extern void *dma_cb_init();
extern void dma_bus_error_cb();
extern void dma_irq_handler();
extern int dma_set_callback();



int *D_80079DD0 = (int *)0x1F801110;    /* root counter 1 count (unused here) */
int *D_80079DD4 = (int *)0x1F801114;    /* root counter 1 mode */
int *D_80079DD8 = (int *)0x1F801118;    /* root counter 1 target */
volatile int D_80079DDC = 0;            /* VSync counter (read by libcd and libgpu) */

static void (*D_800DFF80)();            /* VSync callback */

void *vsync_cb_init()
{
    if (InterruptCallback(0, vsync_irq_handler) != (void *)vsync_irq_handler) {
        *D_80079DD8 = -1;
        *D_80079DD4 = 0x148;
        func_8005A9C0(0, vsync_irq_handler);
        func_8005AC30(3, 0);
        D_800DFF80 = 0;
    }
    return vsync_set_callback;
}

/* root counter 0 interrupt: vsync tick */
void vsync_irq_handler()
{
    D_80079DDC++;
    if (D_800DFF80 != 0) {
        D_800DFF80();
    }
}

/* set the vsync callback; returns the previous one */
void *vsync_set_callback(cb)
    void (*cb)();
{
    void (*old)();

    vsync_cb_init();
    old = D_800DFF80;
    if (cb != old) {
        D_800DFF80 = cb;
    }
    return (void *)old;
}

