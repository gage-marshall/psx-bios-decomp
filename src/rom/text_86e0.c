#include "common.h"

extern int func_BFC018E0();

int func_BFC086E0(void)
{
    return *(unsigned char *)0;
}

void func_BFC086EC(int arg)
{
    func_BFC018E0("DIP SWITCH : %02X\n", *(unsigned char *)0);
}
