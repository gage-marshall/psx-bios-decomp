/*
 * Kernel device table: ten DCB slots, all "no device" until the AddDrv calls fill them, and
 * the slot count. A data-only object linked right after io.c (its .data follows io's strings).
 */
#include "common.h"

struct DIRENTRY;

struct DCB {
    char *name;
    long flags, ssize;
    char *desc;
    int (*init)(), (*open)(), (*inout)(), (*close)(), (*ioctl)(), (*read)(), (*write)();
    int (*erase)(), (*undelete)();
    struct DIRENTRY *(*firstfile)(), *(*nextfile)();
    int (*format)(), (*chdir)(), (*rename)(), (*remove)(), (*testdevice)();
};

extern int func_000035A4();     /* io.c: does nothing, returns 0 */

#define NOP func_000035A4
#define NODEV { 0, 0, 0, 0, NOP, NOP, NOP, NOP, NOP, NOP, NOP, NOP, NOP, \
                (struct DIRENTRY *(*)())NOP, (struct DIRENTRY *(*)())NOP, NOP, NOP, NOP, NOP, NOP }

struct DCB D_00006EE0[10] = { NODEV, NODEV, NODEV, NODEV, NODEV, NODEV, NODEV, NODEV, NODEV, NODEV };
int D_00007200 = 10;
