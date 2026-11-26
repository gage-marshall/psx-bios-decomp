/*
 * WIP: replaces asm/rom/text_d570.s (CD-ROM reset before Exec) and owns its .data
 * (CD register pointers at 0xE620). 4/7 match.
 * func_BFC0D600: ROM keeps a delay loop unrolled x4 around a single store to address 0;
 *   this compile folds it away (literal bound) or keeps it un-unrolled (variable bound).
 * func_BFC0D688: frame 8 bytes larger in ROM; status byte loaded via $v0.
 * func_BFC0D570: temp register choice only.
 */
#include "common.h"

/* CD-ROM controller registers */
static volatile unsigned char *CD_INDEX = (unsigned char *)0x1F801800;
static volatile unsigned char *CD_REG1 = (unsigned char *)0x1F801801;
static volatile unsigned char *CD_REG2 = (unsigned char *)0x1F801802;
static volatile unsigned char *CD_REG3 = (unsigned char *)0x1F801803;

extern int D_A000DFFC;              /* CD needs resetting before Exec */

extern void EnterCriticalSection(void);
extern void ExitCriticalSection(void);
extern void SystemError(int type, int code);
extern int Exec();

int func_BFC0D72C(void);
int func_BFC0D7BC(void);

void func_BFC0D570(int a0, int a1, int a2)
{
    ExitCriticalSection();
    if (D_A000DFFC != 0) {
        if (func_BFC0D72C() < 0)
            SystemError('D', 0x38B);
        if (func_BFC0D7BC() < 0)
            SystemError('D', 0x38B);
    }
    EnterCriticalSection();
    Exec(a0, a1, a2);
}

/* acknowledge all CD interrupts */
void func_BFC0D600(void)
{
    int i, n;

    *CD_INDEX = 1;
    *CD_REG3 = 0x1F;
    n = 4;
    for (i = 0; i < n; i++)
        *(int *)0 = i;
}

void func_BFC0D640(void)
{
    *CD_INDEX = 1;
    *CD_REG2 = 0x1F;
}

void func_BFC0D664(void)
{
    *CD_INDEX = 1;
    *CD_REG2 = 0x18;
}

/* wait until the interrupt numbers seen add up to 5; -1 on INT5 (error) */
int func_BFC0D688(void)
{
    volatile unsigned char *resp = CD_REG1;
    unsigned char stat;
    int sum, irq;

    sum = 0;
    do {
        *CD_INDEX = 1;
        if ((irq = *CD_REG3 & 7) != 0) {
            sum += irq;
            func_BFC0D600();
            stat = *resp;
        }
    } while (sum < 5);
    if (irq == 5)
        return -1;
    return stat;
}

int func_BFC0D72C(void)
{
    int r;

    func_BFC0D600();
    func_BFC0D664();
    *CD_INDEX = 0;
    *CD_REG1 = 0x1E;
    if ((r = func_BFC0D688()) < 0) {
        func_BFC0D640();
        return -1;
    }
    if (r & 0x1D) {
        func_BFC0D640();
        return -1;
    }
    func_BFC0D600();
    func_BFC0D640();
    return 0;
}

int func_BFC0D7BC(void)
{
    int r;

    func_BFC0D600();
    func_BFC0D664();
    *CD_INDEX = 0;
    *CD_REG1 = 0x1A;
    if ((r = func_BFC0D688()) < 0) {
        func_BFC0D640();
        return -1;
    }
    if (r & 0x1D) {
        func_BFC0D640();
        return -1;
    }
    func_BFC0D600();
    func_BFC0D640();
    return 0;
}
