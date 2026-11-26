#include "common.h"

/* Wait for VBLANK (IRQ0) and acknowledge it. */

static volatile long *D_BFC0DE40 = (long *)0x1F801070;     /* I_STAT */

void wait_vblank(void)
{
    while (!(*D_BFC0DE40 & 1))
        ;
    *D_BFC0DE40 = ~1;
}
