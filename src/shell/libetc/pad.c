/*
 * shell/libetc: pad.c, the small wrappers that start/read the pad. (The SIO register helpers
 * next to it are their own object: sio.c.)
 */
#include "common.h"

extern void ResetCallback();
extern void func_8005A920();
extern void func_8005A9C0();
extern void func_8005ABF0();
extern void func_8005AC00();

/* this file's .data (ROM 0x61D10): its RCS id */
static char rcsid[] = "pad.c,v 1.1 1995/02/15 04:57:45 shima Exp";
extern int pad_init_arg;
extern int pad_state;
extern int pad_state_aux;

void PadInit(arg)
    int arg;
{
    pad_init_arg = arg;
    pad_state_aux = 0;
    pad_state = -1;
    ResetCallback();
    func_8005A920(0x20000001, &pad_state);
    func_8005A9C0(0);
}

int PadRead(arg)
    int arg;
{
    func_8005ABF0();
    return ~pad_state;
}

void PadStop()
{
    func_8005AC00();
}
