#include "common.h"

extern unsigned long D_A0009010; /* seed */

int rand(void)
{
    D_A0009010 = D_A0009010 * 1103515245 + 12345;
    return (D_A0009010 >> 16) & 0x7FFF;
}

void srand(unsigned long seed)
{
    D_A0009010 = seed;
}
