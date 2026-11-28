/*
 * shell/libmcrd: the step stack of libmcrd's card functions (mcrd.c): each command pushes the
 * function of its first step, which runs once per VSync (_mcrd_vsync) until it returns non-zero;
 * a step may push another (MemCardAccept's first step is MemCardExist's).
 */
#include "common.h"

extern int func_8005A950();             /* printf */

/* this object's .bss (0x800B8B30 in v4.0J) */
static long mcrd_step_state[4][4];
static long (*mcrd_step_func[4])();
static long mcrd_step = -1;             /* the top of the step stack */

void _mcrd_reset_steps()
{
    mcrd_step = -1;
}

void _mcrd_push_step(func)
    long (*func)();
{
    int i;

    if (mcrd_step >= 3) {
        func_8005A950("libmcrd: event overflow\n");
        return;
    }
    mcrd_step++;
    mcrd_step_func[mcrd_step] = func;
    for (i = 0; i < 4; i++)
        mcrd_step_state[mcrd_step][i] = 0;
}

void _mcrd_run_step()
{
    if (mcrd_step >= 0) {
        if (mcrd_step_func[mcrd_step](mcrd_step_state[mcrd_step]) != 0)
            mcrd_step--;
    }
}

long _mcrd_steps_done()
{
    long r;

    if (mcrd_step < 0)
        r = 1;
    else
        r = 0;
    return r;
}
