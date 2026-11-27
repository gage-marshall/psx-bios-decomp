/* shell: clamps a size to 0x7F000, passes it on and clears a flag. */
#include "common.h"

extern void spu_write_block();
extern int D_80079F68;

int SpuWrite(a, size)
    int a;
    unsigned size;
{
    if (size > 0x7F000)
        size = 0x7F000;
    spu_write_block(a, size);
    D_80079F68 = 0;
    return size;
}
