/* shell: clamps a size to 0x7F000, passes it on and clears a flag. */
#include "common.h"

extern void func_80054458();
extern int D_80079F68;

int func_80055F00(a, size)
    int a;
    unsigned size;
{
    if (size > 0x7F000)
        size = 0x7F000;
    func_80054458(a, size);
    D_80079F68 = 0;
    return size;
}
