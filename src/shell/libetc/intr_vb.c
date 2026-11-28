/*
 * shell/libetc: VSync (vertical blank interrupt) hook and callback. Owns its .data (ROM 0x61DD0) and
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

extern void _96_remove();
extern void printf();
extern void *ChangeClearPAD();
extern void SYS_ExitCriticalSection();
extern void SYS_EnterCriticalSection();
extern void B_ReturnFromException();
extern int setjmp();
extern void *InterruptCallback();
extern void HookEntryInt();
extern void ChangeClearRCnt();
extern void intr_gpu_reset_check();
extern void *vsync_cb_init();
extern void vsync_irq_handler();
extern void *vsync_set_callback();
extern void *dma_cb_init();
extern void dma_bus_error_cb();
extern void dma_irq_handler();
extern int dma_set_callback();



int *vsync_rcnt1_count_reg = (int *)0x1F801110;    /* root counter 1 count (unused here) */
int *vsync_rcnt1_mode_reg = (int *)0x1F801114;    /* root counter 1 mode */
int *vsync_rcnt1_target_reg = (int *)0x1F801118;    /* root counter 1 target */
volatile int vsync_count = 0;            /* VSync counter (read by libcd and libgpu) */

static void (*vsync_callback)();            /* VSync callback */

void *vsync_cb_init()
{
    if (InterruptCallback(0, vsync_irq_handler) != (void *)vsync_irq_handler) {
        *vsync_rcnt1_target_reg = -1;
        *vsync_rcnt1_mode_reg = 0x148;
        ChangeClearPAD(0, vsync_irq_handler);
        ChangeClearRCnt(3, 0);
        vsync_callback = 0;
    }
    return vsync_set_callback;
}

/* vertical blank interrupt (IRQ 0): count the frame, call the callback */
void vsync_irq_handler()
{
    vsync_count++;
    if (vsync_callback != 0) {
        vsync_callback();
    }
}

/* set the vsync callback; returns the previous one */
void *vsync_set_callback(cb)
    void (*cb)();
{
    void (*old)();

    vsync_cb_init();
    old = vsync_callback;
    if (cb != old) {
        vsync_callback = cb;
    }
    return (void *)old;
}

