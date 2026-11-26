#include "common.h"

static unsigned long next; /* seed */

int rand(void)
{
    next = next * 1103515245 + 12345;
    return (next >> 16) & 0x7FFF;
}

void srand(unsigned long seed)
{
    next = seed;
}
