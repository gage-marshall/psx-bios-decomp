/*
 * shell/libetc: pad.c 1.10 (1994), the pad wrappers of the v1.x shells. Older than the
 * 1.1 (1995) in src/shell/libetc/pad.c: PadInit picks the kernel pad driver by mode (0: the
 * BIOS's own buffers, 1: a second mode that reads with PAD_dr), calls ResetCallback and returns
 * the driver's result (unset for another mode); PadRead/PadStop look at that mode.
 */
#include "common.h"

extern int func_8005A920();     /* PAD_init2 */
extern void func_8005ABF0();    /* PAD_dr */
extern void func_8005AC00();    /* StopPAD2 */
extern int ResetCallback();

/* this file's .data: its RCS id, then the string below */
static char rcsid[] = "$Id: pad.c,v 1.10 1994/07/29 10:34:09 suzu Exp $";
extern int pad_init_arg;
extern int pad_state;
extern int pad_state_aux;

char *PadIdentifier()
{
    return "MW305";
}

int PadInit(mode)
    int mode;
{
    int ret;

    pad_init_arg = mode;
    pad_state_aux = 0;
    pad_state = -1;
    switch (mode) {
    case 0:
        ret = func_8005A920(0x20000001, &pad_state);
        break;
    case 1:
        ret = func_8005A920(0x10000001, &pad_state);
        break;
    }
    ResetCallback();
    return ret;
}

int PadRead(arg)
    int arg;
{
    if (pad_init_arg != 0)
        func_8005ABF0();
    return ~pad_state;
}

void PadStop()
{
    if (pad_init_arg == 0)
        func_8005AC00();
}
