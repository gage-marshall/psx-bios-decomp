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

extern int io_nop();     /* io.c: does nothing, returns 0 */

#define NOP io_nop
#define NODEV { 0, 0, 0, 0, NOP, NOP, NOP, NOP, NOP, NOP, NOP, NOP, NOP, \
                (struct DIRENTRY *(*)())NOP, (struct DIRENTRY *(*)())NOP, NOP, NOP, NOP, NOP, NOP }

struct DCB device_table[10] = { NODEV, NODEV, NODEV, NODEV, NODEV, NODEV, NODEV, NODEV, NODEV, NODEV };
int device_slots = 10;
