/* shell: small wrappers around func_80054740 (a command dispatcher taking a parameter block). */
#include "common.h"

extern void func_80054740();

/* NON_MATCHING: ROM sign-extends arg into a temp ($v1) then copies it to $a2; we extend straight into $a2 (2 instr) */
void func_80053F40(arg)
    char arg;
{
    func_80054740(0, 1, arg);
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
