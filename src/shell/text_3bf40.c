/* shell: small wrappers around func_80054740 (a command dispatcher taking a parameter block). */
#include "common.h"

extern void func_80054740();

void func_80053F40(arg)
    char arg;
{
    int scale = 1;              /* fixed at 1 in this build */

    func_80054740(0, 1, arg * scale);
}

void func_80053F70(a, b, v)
    char a;
    char b;
    char v;
{
    int cmd[13];

    if (a == 0) {
        if (b == 0) {
            cmd[0] = 0x400;
            cmd[5] = v;
        }
        if (b == 1) {
            cmd[0] = 0x100;
            cmd[4] = v;
        }
    }
    if (a == 1) {
        if (b == 0) {
            cmd[0] = 0x800;
            cmd[8] = v;
        }
        if (b == 1) {
            cmd[0] = 0x200;
            cmd[7] = v;
        }
    }
    func_80054740(0, 0x100, cmd);
}
