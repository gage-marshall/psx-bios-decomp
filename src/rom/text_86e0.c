#include "common.h"
#include "devboard.h"

extern int printf();

/* Unreferenced in retail: leftovers of the DTL-H2000 boot-mode switch support. */
int get_dip_switch(void)
{
    return DIP_SWITCH;
}

void print_dip_switch(int arg)
{
    printf("DIP SWITCH : %02X\n", DIP_SWITCH);
}
