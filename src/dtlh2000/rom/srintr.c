/*
 * DTL-H2000: enable / disable interrupts in the status register (IEc, and the IM bits of the
 * DUART/expansion interrupt). Unreferenced.
 */
#include "common.h"

extern int get_sr(void);
extern void set_sr(int sr);

void sr_intr_on(void)
{
    set_sr(get_sr() | 1);
    set_sr(get_sr() | 0x400);
}

void sr_intr_off(void)
{
    set_sr(get_sr() & ~0x400);
    set_sr(get_sr() & ~4);
    set_sr(get_sr() & ~1);
}
