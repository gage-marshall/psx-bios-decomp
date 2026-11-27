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



static volatile unsigned *dma_dicr_reg = (volatile unsigned *)0x1F8010F4;    /* DICR */

static void (*dma_callbacks[7])();         /* DMA channel callbacks */
static void (*dma_error_callback)();

void *dma_cb_init()
{
    int i;

    if (InterruptCallback(3, dma_irq_handler) != (void *)dma_irq_handler) {
        *dma_dicr_reg = 0;
        for (i = 0; i < 7; i++) {
            dma_callbacks[i] = 0;
        }
        dma_error_callback = dma_bus_error_cb;
    }
    return dma_set_callback;
}

void dma_bus_error_cb()
{
    func_8005A950("DMA Bus Error: code=%08x\n", *dma_dicr_reg);
}

/* DMA interrupt: dispatch pending channel flags to their callbacks */
void dma_irq_handler()
{
    int unused;
    int i;
    unsigned bit;
    void (*cb)();

    if (*dma_dicr_reg & 0x7F000000) {
        do {
            for (i = 0, bit = 0x01000000; i != 7; i++, bit *= 2) {
                if (*dma_dicr_reg & bit) {
                    *dma_dicr_reg &= bit | 0xFFFFFF;
                    cb = dma_callbacks[i];
                    *dma_dicr_reg;
                    if (cb != 0) {
                        cb();
                    }
                }
            }
        } while (*dma_dicr_reg & 0x7F000000);
    }
    if ((*dma_dicr_reg & 0xFF000000) == 0x80000000 || (*dma_dicr_reg & 0x8000)) {
        func_8005A950("DMA bus error: code=%08x\n", *dma_dicr_reg);
    }
}

/* set DMA channel callback; returns the previous one */
int dma_set_callback(ch, cb)
    int ch;
    int cb;
{
    int old;

    old = (int)dma_callbacks[ch];
    if (cb != old) {
        dma_callbacks[ch] = 0;
        if (cb != 0) {
            dma_callbacks[ch] = (void (*)())cb;
            *dma_dicr_reg |= (0x01010000 << ch) | 0x800000;
        } else {
            *dma_dicr_reg &= ~((0x10000 << ch) | 0xFF000000);
        }
    }
    return old;
}
