#include "common.h"
#include "devboard.h"

extern int printf();

/* Unreferenced in retail: leftovers of the DTL-H2000 boot-mode switch support. */
int func_BFC086E0(void)
{
    return DIP_SWITCH;
}

void func_BFC086EC(int arg)
{
    printf("DIP SWITCH : %02X\n", DIP_SWITCH);
}
