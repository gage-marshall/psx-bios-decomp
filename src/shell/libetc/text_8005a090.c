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
struct IntrVec D_80079D40 = {
    "intr.c,v 1.1 1995/02/15 04:57:35 shima Exp", 0, (void *(*)())intr_set_callback, intr_reset_callback,
    intr_stop_callback, 0
};
struct IntrVec *D_80079D84 = &D_80079D40;
int D_80079D88 = 0;                 /* initialised once */
int D_80079D8C = 0;                 /* inside the dispatcher */
static volatile unsigned short *D_80079D90 = (volatile unsigned short *)0x1F801070;  /* I_STAT */
static volatile unsigned short *D_80079D94 = (volatile unsigned short *)0x1F801074;  /* I_MASK */

static int D_800DEF20[1024];        /* the handler's private stack */
static void (*D_800DFF20[11])();    /* IRQ callbacks */
static volatile int D_800DFF4C;     /* enabled-interrupt mask, changed from interrupt context */
static int D_800DFF50[12];          /* jmp_buf for the handler */
#define D_800DFED0 (&D_800DEF20[1004])
#define D_800DFF54 D_800DFF50[1]    /* the jmp_buf's stack pointer */

void ResetCallback()
{
    D_80079D84->fC();
}

void *InterruptCallback()
{
    return D_80079D84->f8();
}

void DMACallback()
{
    D_80079D84->f4();
}

void VSyncCallback()
{
    D_80079D84->f14();
}

void StopCallback()
{
    D_80079D84->f10();
}

int CheckCallback()
{
    return D_80079D8C;
}

/* install the interrupt handler and callback tables (once) */
void intr_reset_callback()
{
    int i;
    int n;
    int bit;
    void (*cb)();

    if (D_80079D88 == 0) {
        SYS_EnterCriticalSection();
        intr_gpu_reset_check();
        D_800DFF4C = 0;
        for (i = 0; i < 11; i++) {
            D_800DFF20[i] = 0;
        }
        if (func_8005AC10(D_800DFF50) != 0) {
            D_80079D8C = 1;
            n = 0x100;
            while (D_800DFF4C & *D_80079D90 & *D_80079D94) {
                if (n-- == 0) {
                    func_8005A950("Too many interrupts\n");
                    break;
                }
                for (i = 0, bit = 1; i != 11; i++, bit *= 2) {
                    if (bit & D_800DFF4C & *D_80079D90 & *D_80079D94) {
                        *D_80079D90 = ~bit;
                        cb = D_800DFF20[i];
                        *D_80079D90;
                        if (cb != 0) {
                            cb(D_80079D94);
                        }
                    }
                }
            }
            D_80079D8C = 0;
            func_8005ABE0();
        }
        D_800DFF54 = (int)D_800DFED0;
        func_8005AC20(D_800DFF50);
        D_80079D88 = 1;
        D_80079D84->f14 = vsync_cb_init();
        D_80079D84->f4 = dma_cb_init();
        SYS_ExitCriticalSection();
    }
}

/* set IRQ callback `irq`; returns the previous one */
void (*intr_set_callback(irq, cb))()
    int irq;
    void (*cb)();
{
    void (*old)();

    old = D_800DFF20[irq];
    if (cb != old) {
        D_800DFF20[irq] = 0;
        if (cb != 0) {
            D_800DFF20[irq] = cb;
            *D_80079D94 |= 1 << irq;
            D_800DFF4C |= 1 << irq;
        } else {
            *D_80079D94 &= ~(1 << irq);
            D_800DFF4C &= ~(1 << irq);
        }
    }
    return old;
}

void intr_stop_callback()
{
    int i;

    SYS_EnterCriticalSection();
    *D_80079D90 = 0;
    *D_80079D94 = 0;
    for (i = 0; i < 11; i++) {
        D_800DFF20[i] = 0;
    }
    D_80079D88 = 0;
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
        func_8005A900(D_80079D84);
    }
}

