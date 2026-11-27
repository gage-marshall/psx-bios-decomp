/*
 * shell/libetc: interrupt layer of Sony's libetc (intr.c): ResetCallback-style setup of the
 * I_STAT/I_MASK handler (D_80079D90/D_80079D94), the 11-entry IRQ callback table at
 * D_800DFF20, the root-counter (vsync) hook func_8005A570, and the DMA interrupt
 * dispatcher func_8005A73C with its 7-entry callback table D_800DFF90 ("Too many interrupts"
 * and "DMA Bus Error" are reported through func_8005A950).
 */
#include "common.h"

struct IntrVec {
    int pad0;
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
extern /* NON_MATCHING: same peeled table-clear loop as func_8005A454 (25/39) */
void *func_8005A670();
extern void func_8005A70C();
extern /* NON_MATCHING: ROM scheduling/registers of the nested loop differ (70/78, size 0x154 vs 0x138) */
void func_8005A73C();
extern int func_8005A874();

extern struct IntrVec *D_80079D84;
extern int D_80079D88;
extern int D_80079D8C;
extern volatile unsigned short *D_80079D90;
extern volatile unsigned short *D_80079D94;
extern char D_80079D98[];
extern char D_80079DB0[];
extern int *D_80079DD4;
extern int *D_80079DD8;
extern int D_80079DDC;
extern volatile unsigned *D_80079DE0;
extern char D_80079DE4[];
extern char D_80079E00[];
extern char D_800DFED0[];
extern void (*D_800DFF20[11])();
extern int D_800DFF4C;
extern char D_800DFF50[];
extern char *D_800DFF54;
extern void (*D_800DFF80)();
extern void (*D_800DFF90[7])();
extern int D_800DFF94;
extern int D_800DFF98;
extern int D_800DFF9C;
extern void (*D_800DFFAC)();

void func_8005A090()
{
    D_80079D84->fC();
}

void *func_8005A0C0()
{
    return D_80079D84->f8();
}

void func_8005A0F0()
{
    D_80079D84->f4();
}

void func_8005A120()
{
    D_80079D84->f14();
}

void func_8005A150()
{
    D_80079D84->f10();
}

int func_8005A180()
{
    return D_80079D8C;
}

/* install the interrupt handler and callback tables (once) */
/* NON_MATCHING: same logic; ROM peels the table-clear loop as stores to [1],[0],[2] sharing one lui and keeps different saved registers (128/136, size 0x23c vs 0x220) */
void func_8005A190()
{
    int i;
    int n;
    int bit;
    void (*cb)();

    if (D_80079D88 == 0) {
        func_8005AAD0();
        func_8005A4D8();
        D_800DFF4C = 0;
        for (i = 0; i < 11; i++) {
            D_800DFF20[i] = 0;
        }
        if (func_8005AC10(D_800DFF50) != 0) {
            D_80079D8C = 1;
            n = 0x100;
            while (D_800DFF4C & *D_80079D90 & *D_80079D94) {
                if (n-- == 0) {
                    func_8005A950(D_80079D98);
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
        D_800DFF54 = D_800DFED0;
        func_8005AC20(D_800DFF50);
        D_80079D88 = 1;
        D_80079D84->f14 = func_8005A570();
        D_80079D84->f4 = func_8005A670();
        func_8005AA50();
    }
}

/* set IRQ callback `irq`; returns the previous one */
/* NON_MATCHING: ROM computes the bit/mask differently (33/41); logic identical */
void (*func_8005A3B0(irq, cb))()
    int irq;
    void (*cb)();
{
    void (*old)();

    old = D_800DFF20[irq];
    if (cb != old) {
        D_800DFF20[irq] = 0;
        if (cb != 0) {
            D_800DFF20[irq] = cb;
            *D_80079D94 |= (1 << irq) & 0xFFFF;
            D_800DFF4C |= 1 << irq;
        } else {
            *D_80079D94 &= ~(1 << irq) & 0xFFFF;
            D_800DFF4C &= ~(1 << irq);
        }
    }
    return old;
}

/* NON_MATCHING: table-clear loop peeled differently (stores [1],[0],[2] sharing one lui); otherwise identical (21/33) */
void func_8005A454()
{
    int i;

    func_8005AAD0();
    *D_80079D90 = 0;
    *D_80079D94 = 0;
    for (i = 0; i < 11; i++) {
        D_800DFF20[i] = 0;
    }
    D_80079D88 = 0;
    func_8005AA50();
}

/* GPU status/command sync (0x1F801810 = GP0, 0x1F801814 = GP1) */
void func_8005A4D8()
{
    *(volatile int *)0x1F801810 = (*(volatile int *)0x1F801814 & 0x3FFF) | 0xE1001000;
    *(volatile int *)0x1F801810 = (*(volatile int *)0x1F801814 & 0x3FFF) | 0xE1001000;
    *(volatile int *)0x1F801810 = (*(volatile int *)0x1F801814 & 0x3FFF) | 0xE1001000;
    if (!(*(volatile int *)0x1F801814 & 0x1000)) {
        func_8005A950(D_80079DB0);
        func_8005A900(D_80079D84);
    }
}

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

/* NON_MATCHING: ROM compares against D_800DFF80 reloaded into $3 (9/17) */
void *func_8005A62C(cb)
    void (*cb)();
{
    func_8005A570();
    if (cb != D_800DFF80) {
        D_800DFF80 = cb;
    }
    return (void *)D_800DFF80;
}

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
    func_8005A950(D_80079DE4, *D_80079DE0);
}

/* DMA interrupt: dispatch pending channel flags to their callbacks */
void func_8005A73C()
{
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
        func_8005A950(D_80079E00, *D_80079DE0);
    }
}

/* set DMA channel callback; returns the previous one */
/* NON_MATCHING: ROM loads D_80079DE0 once per branch before shifting (17/35) */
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
