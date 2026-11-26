#include "common.h"

extern int func_BFC0D8A0(int fd);   /* B(0x36) close */
extern void func_BFC0DBA0();        /* C(0x1B) */
extern void func_BFC0D8D0(int);

void func_BFC0C830(int arg)
{
    int fd;

    for (fd = 0; fd < 16; fd++)
        func_BFC0D8A0(fd);
    func_BFC0DBA0(0);
    func_BFC0D8D0(arg);
}
