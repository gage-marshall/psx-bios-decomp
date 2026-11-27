/* SPU library: normalise a 0/1/other mode flag to 0/1 and send it to the dispatcher (cmd 0x21). */
#include "common.h"

extern int D_80079F58;
extern int D_80079F60;
extern int func_80054740();

void func_80055F50(int mode)
{
    int arg;

    switch (mode) {
    case 0:
        arg = 1;
        break;
    case 1:
        arg = 0;
        break;
    default:
        arg = 1;
    }
    D_80079F60 = mode;
    func_80054740(D_80079F58, 0x21, &arg);
}
