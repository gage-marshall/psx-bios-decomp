#include "common.h"

/* Wait for VBLANK (IRQ0) and acknowledge it. */

static volatile long *vsync_irq_regs = (long *)0x1F801070;     /* I_STAT */

void wait_vblank(void)
{
    while (!(*vsync_irq_regs & 1))
        ;
    *vsync_irq_regs = ~1;
}
