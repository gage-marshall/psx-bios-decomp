/*
 * shell/libetc: intr.c 1.21 (1994), the interrupt layer of the v1.x shells. Older than the
 * 1.1 (1995) in src/shell/libetc/intr.c, which splits the VSync and DMA parts into their own
 * objects and goes through a module table: here one handler, installed by ResetCallback,
 * serves the DMA channels (seven callbacks, through DICR) and the eleven IRQs.
 */
#include "common.h"

extern void SYS_EnterCriticalSection();
extern void SYS_ExitCriticalSection();
extern void func_8005A950();    /* printf */
extern void func_8005ABE0();    /* ReturnFromException */
extern int func_8005AC10();     /* setjmp */
extern void func_8005AC20();    /* HookEntryInt */

void DMACallback();
int InterruptCallback();
void intr_start();
void intr_stop();
int intr_set_critical();

/* this file's .data: the RCS id, the state and the registers */
static char rcsid[] = "$Id: intr.c,v 1.21 1994/07/29 10:34:06 suzu Exp $ : \tCopyright (C) by 1994 Sony Computer Entertainment Inc.";
static int intr_initialized = 0;
static volatile unsigned short *intr_stat_reg = (volatile unsigned short *)0x1F801070;    /* I_STAT */
static volatile unsigned short *intr_mask_reg = (volatile unsigned short *)0x1F801074;    /* I_MASK */
static volatile unsigned long *intr_dpcr_reg = (volatile unsigned long *)0x1F8010F0;      /* DPCR */
static volatile unsigned long *intr_dicr_reg = (volatile unsigned long *)0x1F8010F4;      /* DICR */
static volatile unsigned char *intr_post_reg = (volatile unsigned char *)0x1F802041;
static volatile unsigned char *intr_cd_reg0 = (volatile unsigned char *)0x1F801800;
static volatile unsigned char *intr_cd_reg1 = (volatile unsigned char *)0x1F801801;
static volatile unsigned char *intr_cd_reg2 = (volatile unsigned char *)0x1F801802;
static volatile unsigned char *intr_cd_reg3 = (volatile unsigned char *)0x1F801803;

static int intr_stack[1024];            /* the handler's private stack */
static void (*intr_dma_callbacks[7])();
static void (*intr_irq_callbacks[11])();
static int intr_jmpbuf[12];             /* jmp_buf for the handler: [1] is its stack pointer */

void ResetCallback()
{
    if (intr_initialized == 0) {
        intr_initialized = 1;
        intr_start();
    }
}

void StopCallback()
{
    intr_initialized = 0;
    intr_stop();
}

void intr_dma0_callback(f)
    void (*f)();
{
    DMACallback(0, f);
}

void intr_dma1_callback(f)
    void (*f)();
{
    DMACallback(1, f);
}

void intr_dma2_callback(f)
    void (*f)();
{
    DMACallback(2, f);
}

void intr_dma3_callback(f)
    void (*f)();
{
    DMACallback(3, f);
}

void intr_dma4_callback(f)
    void (*f)();
{
    DMACallback(4, f);
}

void intr_dma5_callback(f)
    void (*f)();
{
    DMACallback(5, f);
}

void intr_irq2_callback(f)
    void (*f)();
{
    InterruptCallback(2, f);
}

void intr_irq9_callback(f)
    void (*f)();
{
    InterruptCallback(9, f);
}

void intr_irq10_callback(f)
    void (*f)();
{
    InterruptCallback(10, f);
}

/* DMA channel callback: enables the channel's interrupt in DICR (or disables it) */
void DMACallback(ch, f)
    int ch;
    void (*f)();
{
    void (**p)();

    p = &intr_dma_callbacks[ch];
    *p = 0;
    if (f != 0) {
        *intr_dicr_reg |= (0x101 << (ch + 16)) | 0x800000;
        *p = f;
    } else {
        *intr_dicr_reg &= ~((1 << (ch + 16)) | 0xFF000000);
    }
}

/* IRQ callback (not for the DMA interrupt, which the handler serves itself) */
int InterruptCallback(irq, f)
    int irq;
    void (*f)();
{
    void (**p)();

    if (irq == 3)
        return -1;
    p = &intr_irq_callbacks[irq];
    *p = 0;
    if (f != 0) {
        *p = f;
        *intr_mask_reg |= 1 << irq;
    } else {
        *intr_mask_reg &= ~(1 << irq);
        *p = 0;
    }
    return irq;
}

void intr_start()
{
    int unused[5];
    int i;
    int bit;
    unsigned long icr;

    intr_set_critical(1);
    *intr_dicr_reg = 0;
    *intr_mask_reg |= 8;
    for (i = 0; i < 7; i++)
        intr_dma_callbacks[i] = 0;
    for (i = 0; i < 11; i++)
        intr_irq_callbacks[i] = 0;
    if (func_8005AC10(intr_jmpbuf) != 0) {
        if (*intr_stat_reg & *intr_mask_reg & 8) {
            while (*intr_dicr_reg & 0x7F000000) {
                for (i = 0; i < 7; i++) {
                    bit = 1 << (i + 24);
                    if (*intr_dicr_reg & bit) {
                        if (intr_dma_callbacks[i] != 0)
                            intr_dma_callbacks[i]();
                        icr = *intr_dicr_reg;
                        icr &= 0xFFFFFF;
                        icr |= bit;
                        *intr_dicr_reg = icr;
                        *intr_dicr_reg;
                    }
                }
                *intr_stat_reg = ~8;
                *intr_stat_reg;
            }
            if ((*intr_dicr_reg & 0xFF000000) == 0x80000000)
                func_8005A950("icr error = %08x\n", *intr_dicr_reg);
        }
        for (i = 0; i < 11; i++) {
            bit = 1 << i;
            if (*intr_stat_reg & *intr_mask_reg & bit) {
                if (intr_irq_callbacks[i] != 0) {
                    intr_irq_callbacks[i]();
                    *intr_stat_reg = ~bit;
                    *intr_stat_reg;
                }
            }
        }
        func_8005ABE0();
    }
    intr_jmpbuf[1] = (int)&intr_stack[1004];
    func_8005AC20(intr_jmpbuf);
    intr_set_critical(0);
}

void intr_stop()
{
    int i;

    *intr_mask_reg = 0;
    *intr_dicr_reg = 0;
    for (i = 0; i < 7; i++)
        intr_dma_callbacks[i] = 0;
    for (i = 0; i < 11; i++)
        intr_irq_callbacks[i] = 0;
}

static int intr_critical = 0;   /* (after intr_start's string in the data) */

/* enter (1) or leave (0) a critical section; returns the previous state */
int intr_set_critical(on)
    int on;
{
    int old;

    old = intr_critical;
    if (on)
        SYS_EnterCriticalSection();
    else
        SYS_ExitCriticalSection();
    intr_critical = on;
    return old;
}
