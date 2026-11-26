#include "common.h"

extern int B_close(int fd);
extern void C_KernelRedirect(int ttyflag);
extern void _exit(int code);

/* ROM-side exit(): close every file, reset the tty redirection, then _exit(). */
void func_BFC0C830(int code)
{
    int fd;

    for (fd = 0; fd < 16; fd++)
        B_close(fd);
    C_KernelRedirect(0);
    _exit(code);
}
