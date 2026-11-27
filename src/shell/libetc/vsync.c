/*
 * shell/libetc: VSync (Sony libetc vsync.c, "vsync.c,v 1.1 1995/02/15"): frame/hblank counting
 * and waiting for the vblank counter that the interrupt handler advances.
 */
#include "common.h"

extern void func_8005A950();         /* printf */
extern volatile int vsync_count;      /* VSync counter, incremented by the vblank interrupt */

void v_wait();

/* this file's .data (ROM 0x61C90) */
static char rcsid[] = "vsync.c,v 1.1 1995/02/15 04:57:50 shima Exp";
static volatile int *vsync_gpustat_reg = (volatile int *)0x1F801814;   /* GPU status */
static volatile int *vsync_rcnt1_reg = (volatile int *)0x1F801110;   /* root counter 1 (hblank) */
static int vsync_last_hblank = 0;           /* hblank count at the last call */
static int vsync_last_frame = 0;           /* frame count at the last call */
static char vsync_timeout_fmt[] = "VSync: timeout (%d:%d)\n";

/* VSync(mode): <0 = frame count, 1 = hblank count since last call, else wait n frames */
int VSync(mode)
    int mode;
{
    int stat;
    int hblank;

    *vsync_gpustat_reg;
    hblank = (*vsync_rcnt1_reg - vsync_last_hblank) & 0xFFFF;
    if (mode < 0) {
        return vsync_count;
    }
    if (mode == 1) {
        return hblank;
    }
    v_wait(vsync_last_frame + mode - 1, vsync_gpustat_reg, hblank);
    stat = *vsync_gpustat_reg;
    v_wait(vsync_count + 1, vsync_gpustat_reg, hblank);
    if ((stat & 0x80000) && !((stat ^ *vsync_gpustat_reg) & 0x80000000)) {
        do {
        } while (!((stat ^ *vsync_gpustat_reg) & 0x80000000));
    }
    vsync_last_frame = vsync_count;
    vsync_last_hblank = *vsync_rcnt1_reg;
    return hblank;
}

/* wait until the frame counter reaches `target` ("VSync: timeout") */
void v_wait(target)
    int target;
{
    volatile int timeout;

    timeout = 0x8000;
    if (vsync_count < target) {
        while (1) {
            if (timeout-- == 0) {
                func_8005A950(vsync_timeout_fmt, target, vsync_count);
                return;
            }
            if (vsync_count >= target) {
                break;
            }
        }
    }
}
