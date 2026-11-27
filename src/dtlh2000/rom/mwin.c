/*
 * DTL-H2000: the "mwin" device ("Message window"): output written to it goes to the host PC
 * through the SN target stub's file server (PCwrite). The ROM monitor opens "mwin00:" as its
 * stdout when it runs under the debugger. Its own object (code and data 16-byte aligned).
 */
#include "common.h"

struct FCB {
    unsigned long status, unit;
    char *taddr;
    unsigned long tlen, pos, flags, errno;
    void *dcb;
    unsigned long size, lba, fileid;
};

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

extern int dev_ok();            /* return 0 */
extern int B_AddDrv(struct DCB *dcb);
extern int PCwrite(int fd, char *buf, int len);

int mwin_open();
int mwin_close();
int mwin_write();

struct DCB mwin_dcb = {
    "mwin", 0x10, 1, "Message window",
    dev_ok, mwin_open, dev_ok, mwin_close, dev_ok, dev_ok,
    mwin_write, dev_ok, dev_ok,
    (struct DIRENTRY *(*)())dev_ok, (struct DIRENTRY *(*)())dev_ok, dev_ok,
    dev_ok, dev_ok, dev_ok, dev_ok,
};

int mwin_open(struct FCB *fcb, char *name, int mode)
{
    fcb->unit++;
    fcb->unit = -fcb->unit;
    return 0;
}

int mwin_write(struct FCB *fcb, char *buf, int len)
{
    PCwrite(fcb->unit, buf, len);
}

int mwin_close()
{
    return 0;
}

void add_mwin_driver(void)
{
    B_AddDrv(&mwin_dcb);
}
