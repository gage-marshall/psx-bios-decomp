/*
 * DTL-H2000: the "sim" device ("CD-ROM Sim."), which reads and writes files on the host PC
 * through the SN target stub (PCopen etc., pcfile.s), so a program can be run from the PC
 * as if from CD. A(9Bh) AddPCDevice installs it.
 */
#include "common.h"

struct FCB {                    /* the DTL-H2000 kernel's FCB (see io.c) */
    unsigned long status, unit;
    char *taddr;
    long tlen;
    unsigned long pos, flags, errno;
    void *dcb;
    unsigned long size, lba;
};

struct DCB {
    char *name;
    long flags, ssize;
    char *desc;
    int (*init)(), (*open)(), (*inout)(), (*close)(), (*ioctl)(), (*read)(), (*write)();
    int (*erase)(), (*undelete)();
    void *(*firstfile)(), *(*nextfile)();
    int (*format)(), (*chdir)(), (*rename)(), (*remove)(), (*testdevice)();
};

extern int PCinit(void);
extern int PCcreat(char *name);
extern int PCopen(char *name, int mode);
extern int PCclose(int fd);
extern int PClseek(int fd, int offset, int whence);
extern int PCread(int fd, char *buf, int len);
extern int PCwrite(int fd, char *buf, int len);
extern int B_AddDrv(struct DCB *dcb);
extern int dev_ok();

void dev_pc_init(void)          /* (in the table at 0xBFC13970; the DCB uses dev_ok) */
{
    PCinit();
}

int dev_pc_open(struct FCB *f, char *name, int mode)
{
    int m;

    if ((mode & 0x200) == 0x200)        /* O_CREAT */
        f->unit = PCcreat(name);
    else {
        switch (mode & 0xFF) {
        case 1:                 /* O_RDONLY */
            m = 0;
            break;
        case 2:                 /* O_WRONLY */
            m = 1;
            break;
        default:
            m = 2;
            break;
        }
        f->unit = PCopen(name, m);
    }
    return (long)f->unit < 0 ? -1 : 0;
}

int dev_pc_close(struct FCB *f)
{
    return PCclose(f->unit);
}

int dev_pc_read(struct FCB *f, char *buf, int len)
{
    int n;

    PClseek(f->unit, f->pos, 0);
    if ((n = PCread(f->unit, buf, len)) > 0)
        f->pos += n;
    return n;
}

int dev_pc_write(struct FCB *f, char *buf, int len)
{
    int n;

    PClseek(f->unit, f->pos, 0);
    if ((n = PCwrite(f->unit, buf, len)) > 0)
        f->pos += n;
    return n;
}

struct DCB pc_dcb = {
    "sim", 0x10, 1, "CD-ROM Sim.",
    dev_ok, dev_pc_open, dev_ok, dev_pc_close, dev_ok, dev_pc_read, dev_pc_write,
    dev_ok, dev_ok, (void *(*)())dev_ok, (void *(*)())dev_ok,
    dev_ok, dev_ok, dev_ok, dev_ok, dev_ok,
};

void AddPCDevice(void)
{
    B_AddDrv(&pc_dcb);
}
