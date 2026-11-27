/*
 * Kernel PAD driver, first object: waits for the vertical-blank IRQ. Owns .data 0x16D20
 * (the IRQ register pointer, padded to 16).
 */
#include "common.h"

static volatile long *pad_irq_regs = (long *)0x1F801070;

void pad_wait_vblank(void)
{
    while (!(*pad_irq_regs & 1))
        ;
    *pad_irq_regs = ~1;
}
