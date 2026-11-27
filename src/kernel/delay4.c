/*
 * The kernel's delay4: retail kernels compile it as the end of event.c (which includes this
 * file); the DTL-H2000 links it as an object of its own, before the serial console driver.
 */
#ifdef BIOS_DTLH2000          /* compiled on its own */
#include "common.h"

extern long kdelay_scratch;
#endif

/* short delay: four writes */
void delay4(void)
{
    volatile long *p;

    p = &kdelay_scratch;
    *p = 0;
    *p = 0;
    *p = 0;
    *p = 0;
}
