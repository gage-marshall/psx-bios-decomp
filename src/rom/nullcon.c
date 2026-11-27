/*
 * The null console driver ("tty", "CONSOLE"): a device whose every call returns 0, installed
 * by A(99h) add_nullcon_driver. Its own object in the ROM (after cdfs.c, code and data
 * 16-byte aligned).
 */
#include "common.h"

struct DIRENTRY;

struct DCB {                    /* device control block */
    char *name;
    long flags, ssize;
    char *desc;
    int (*init)(), (*open)(), (*inout)(), (*close)(), (*ioctl)(), (*read)(), (*write)();
    int (*erase)(), (*undelete)();
    struct DIRENTRY *(*firstfile)(), *(*nextfile)();
    int (*format)(), (*chdir)(), (*rename)(), (*remove)(), (*testdevice)();
};

extern int dev_ok();             /* return 0 */
extern int B_AddDrv(struct DCB *dcb);

struct DCB nullcon_dcb = {
    "tty", 1, 1, "CONSOLE",
    dev_ok, dev_ok, dev_ok, dev_ok, dev_ok, dev_ok,
    dev_ok, dev_ok, dev_ok,
    (struct DIRENTRY *(*)())dev_ok, (struct DIRENTRY *(*)())dev_ok, dev_ok,
    dev_ok, dev_ok, dev_ok, dev_ok,
};

void add_nullcon_driver(void)
{
    B_AddDrv(&nullcon_dcb);
}
