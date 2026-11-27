/* Boot progress code on the expansion-region POST display (0x1F802041), then a short delay. */
#include "common.h"

extern void delay4_rom(void);

void post_code(unsigned char code)
{
    *(volatile unsigned char *)0x1F802041 = code;
    delay4_rom();
}
