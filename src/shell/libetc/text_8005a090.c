/*
 * shell/libetc intr.c: the interrupt layer (ResetCallback-style setup, the 11 IRQ callbacks,
 * I_STAT/I_MASK). Owns its .data (ROM 0x61D40) and .bss (0x800DEF20).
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



void (*intr_set_callback())();
void intr_reset_callback();
void intr_stop_callback();

/* module descriptor (its first word points at the RCS id) */
struct IntrVec intr_module = {
    "intr.c,v 1.1 1995/02/15 04:57:35 shima Exp", 0, (void *(*)())intr_set_callback, intr_reset_callback,
    intr_stop_callback, 0
};
struct IntrVec *intr_module_ptr = &intr_module;
int intr_initialized = 0;                 /* initialised once */
int intr_in_handler = 0;                 /* inside the dispatcher */
static volatile unsigned short *intr_stat_reg = (volatile unsigned short *)0x1F801070;  /* I_STAT */
static volatile unsigned short *intr_mask_reg = (volatile unsigned short *)0x1F801074;  /* I_MASK */

static int intr_stack[1024];        /* the handler's private stack */
static void (*intr_callbacks[11])();    /* IRQ callbacks */
static volatile int intr_enabled_mask;     /* enabled-interrupt mask, changed from interrupt context */
static int intr_jmpbuf[12];          /* jmp_buf for the handler */
#define D_800DFED0 (&intr_stack[1004])
#define D_800DFF54 intr_jmpbuf[1]    /* the jmp_buf's stack pointer */

void ResetCallback()
{
    intr_module_ptr->fC();
}

void *InterruptCallback()
{
    return intr_module_ptr->f8();
}

void DMACallback()
{
    intr_module_ptr->f4();
}

void VSyncCallback()
{
    intr_module_ptr->f14();
}

void StopCallback()
{
    intr_module_ptr->f10();
}

int CheckCallback()
{
    return intr_in_handler;
}

/* install the interrupt handler and callback tables (once) */
void intr_reset_callback()
{
    int i;
    int n;
    int bit;
    void (*cb)();

    if (intr_initialized == 0) {
        SYS_EnterCriticalSection();
        intr_gpu_reset_check();
        intr_enabled_mask = 0;
        for (i = 0; i < 11; i++) {
            intr_callbacks[i] = 0;
        }
        if (func_8005AC10(intr_jmpbuf) != 0) {
            intr_in_handler = 1;
            n = 0x100;
            while (intr_enabled_mask & *intr_stat_reg & *intr_mask_reg) {
                if (n-- == 0) {
                    func_8005A950("Too many interrupts\n");
                    break;
                }
                for (i = 0, bit = 1; i != 11; i++, bit *= 2) {
                    if (bit & intr_enabled_mask & *intr_stat_reg & *intr_mask_reg) {
                        *intr_stat_reg = ~bit;
                        cb = intr_callbacks[i];
                        *intr_stat_reg;
                        if (cb != 0) {
                            cb(intr_mask_reg);
                        }
                    }
                }
            }
            intr_in_handler = 0;
            func_8005ABE0();
        }
        D_800DFF54 = (int)D_800DFED0;
        func_8005AC20(intr_jmpbuf);
        intr_initialized = 1;
        intr_module_ptr->f14 = vsync_cb_init();
        intr_module_ptr->f4 = dma_cb_init();
        SYS_ExitCriticalSection();
    }
}

/* set IRQ callback `irq`; returns the previous one */
void (*intr_set_callback(irq, cb))()
    int irq;
    void (*cb)();
{
    void (*old)();

    old = intr_callbacks[irq];
    if (cb != old) {
        intr_callbacks[irq] = 0;
        if (cb != 0) {
            intr_callbacks[irq] = cb;
            *intr_mask_reg |= 1 << irq;
            intr_enabled_mask |= 1 << irq;
        } else {
            *intr_mask_reg &= ~(1 << irq);
            intr_enabled_mask &= ~(1 << irq);
        }
    }
    return old;
}

void intr_stop_callback()
{
    int i;

    SYS_EnterCriticalSection();
    *intr_stat_reg = 0;
    *intr_mask_reg = 0;
    for (i = 0; i < 11; i++) {
        intr_callbacks[i] = 0;
    }
    intr_initialized = 0;
    SYS_ExitCriticalSection();
}

/* GPU status/command sync (0x1F801810 = GP0, 0x1F801814 = GP1) */
void intr_gpu_reset_check()
{
    *(volatile int *)0x1F801810 = (*(volatile int *)0x1F801814 & 0x3FFF) | 0xE1001000;
    *(volatile int *)0x1F801810 = (*(volatile int *)0x1F801814 & 0x3FFF) | 0xE1001000;
    *(volatile int *)0x1F801810 = (*(volatile int *)0x1F801814 & 0x3FFF) | 0xE1001000;
    if (!(*(volatile int *)0x1F801814 & 0x1000)) {
        func_8005A950("ResetCallback: _96_remove ..\n");
        func_8005A900(intr_module_ptr);
    }
}

