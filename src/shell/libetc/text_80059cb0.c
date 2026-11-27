/*
 * shell/libetc: VSync (Sony libetc vsync.c, "vsync.c,v 1.1 1995/02/15"): frame/hblank counting
 * and waiting for the vblank counter that the interrupt handler advances.
 */
#include "common.h"

extern void func_8005A950();         /* printf */
extern volatile int D_80079DDC;      /* VSync counter, incremented by the vblank interrupt */

void func_80059DD4();

/* this file's .data (ROM 0x61C90) */
static char rcsid[] = "vsync.c,v 1.1 1995/02/15 04:57:50 shima Exp";
static volatile int *D_80079CBC = (volatile int *)0x1F801814;   /* GPU status */
static volatile int *D_80079CC0 = (volatile int *)0x1F801110;   /* root counter 1 (hblank) */
static int D_80079CC4 = 0;           /* hblank count at the last call */
static int D_80079CC8 = 0;           /* frame count at the last call */
static char D_80079CCC[] = "VSync: timeout (%d:%d)\n";

/* VSync(mode): <0 = frame count, 1 = hblank count since last call, else wait n frames */
int func_80059CB0(mode)
    int mode;
{
    int stat;
    int hblank;

    *D_80079CBC;
    hblank = (*D_80079CC0 - D_80079CC4) & 0xFFFF;
    if (mode < 0) {
        return D_80079DDC;
    }
    if (mode == 1) {
        return hblank;
    }
    func_80059DD4(D_80079CC8 + mode - 1, D_80079CBC, hblank);
    stat = *D_80079CBC;
    func_80059DD4(D_80079DDC + 1, D_80079CBC, hblank);
    if ((stat & 0x80000) && !((stat ^ *D_80079CBC) & 0x80000000)) {
        do {
        } while (!((stat ^ *D_80079CBC) & 0x80000000));
    }
    D_80079CC8 = D_80079DDC;
    D_80079CC4 = *D_80079CC0;
    return hblank;
}

/* wait until the frame counter reaches `target` ("VSync: timeout") */
void func_80059DD4(target)
    int target;
{
    volatile int timeout;

    timeout = 0x8000;
    if (D_80079DDC < target) {
        while (1) {
            if (timeout-- == 0) {
                func_8005A950(D_80079CCC, target, D_80079DDC);
                return;
            }
            if (D_80079DDC >= target) {
                break;
            }
        }
    }
}
