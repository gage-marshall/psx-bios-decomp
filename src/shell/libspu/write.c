/* shell: clamps a size to 0x7F000, passes it on and clears a flag. */
#include "common.h"

extern void spu_write_block();
extern int spu_transfer_idle;

int SpuWrite(a, size)
    int a;
    unsigned size;
{
    if (size > 0x7F000)
        size = 0x7F000;
    spu_write_block(a, size);
    spu_transfer_idle = 0;
    return size;
}
