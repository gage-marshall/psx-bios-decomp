/* CD-ROM drive reset before Exec, with its register pointers. */
#include "common.h"

/* CD-ROM controller registers */
static volatile unsigned char *CD_INDEX = (unsigned char *)0x1F801800;
static volatile unsigned char *CD_REG1 = (unsigned char *)0x1F801801;
static volatile unsigned char *CD_REG2 = (unsigned char *)0x1F801802;
static volatile unsigned char *CD_REG3 = (unsigned char *)0x1F801803;

/* Set by the shell before it hands over to the ROM: the CD controller must be reset before
   Exec. A fixed address, since the shell and the ROM are linked separately. */
#define CD_RESET_FLAG (*(int *)0xA000DFFC)

extern void EnterCriticalSection(void);
extern void ExitCriticalSection(void);
extern void SystemError(int type, int code);
extern int Exec();

int cdx_read_toc(void);
int cdx_get_id(void);

void cd_reset_exec(int a0, int a1, int a2)
{
    ExitCriticalSection();
    if (CD_RESET_FLAG != 0) {
        if (cdx_read_toc() < 0)
            SystemError('D', 0x38B);
        if (cdx_get_id() < 0)
            SystemError('D', 0x38B);
    }
    EnterCriticalSection();
    Exec(a0, a1, a2);
}

/* acknowledge all CD interrupts */
void cdx_ack_all(void)
{
    int i;

    *CD_INDEX = 1;
    *CD_REG3 = 0x1F;
    for (i = 0; i < 4; i++)
        *(int *)0 = i;
}

void cdx_irq_enable(void)
{
    *CD_INDEX = 1;
    *CD_REG2 = 0x1F;
}

void cdx_irq_mask(void)
{
    *CD_INDEX = 1;
    *CD_REG2 = 0x18;
}

/* wait until the interrupt numbers seen add up to 5; -1 on INT5 (error) */
int cdx_wait_ints(void)
{
    unsigned char c;
    volatile unsigned char *resp = CD_REG1;
    unsigned char stat;
    int sum, irq;

    sum = 0;
    do {
        *CD_INDEX = 1;
        c = *CD_REG3;
        if ((irq = c & 7) != 0) {
            sum += irq;
            cdx_ack_all();
            stat = *resp;
        }
    } while (sum < 5);
    if (irq == 5)
        return -1;
    return stat;
}

int cdx_read_toc(void)
{
    int r;

    cdx_ack_all();
    cdx_irq_mask();
    *CD_INDEX = 0;
    *CD_REG1 = 0x1E;
    if ((r = cdx_wait_ints()) < 0) {
        cdx_irq_enable();
        return -1;
    }
    if (r & 0x1D) {
        cdx_irq_enable();
        return -1;
    }
    cdx_ack_all();
    cdx_irq_enable();
    return 0;
}

int cdx_get_id(void)
{
    int r;

    cdx_ack_all();
    cdx_irq_mask();
    *CD_INDEX = 0;
    *CD_REG1 = 0x1A;
    if ((r = cdx_wait_ints()) < 0) {
        cdx_irq_enable();
        return -1;
    }
    if (r & 0x1D) {
        cdx_irq_enable();
        return -1;
    }
    cdx_ack_all();
    cdx_irq_enable();
    return 0;
}
