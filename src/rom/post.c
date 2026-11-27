/* Boot progress code on the expansion-region POST display (0x1F802041), then a short delay. */
#include "common.h"

extern void func_BFC03990(void);

void post_code(unsigned char code)
{
    *(volatile unsigned char *)0x1F802041 = code;
    func_BFC03990();
}
