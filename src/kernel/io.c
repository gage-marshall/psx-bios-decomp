/*
 * kernel file I/O; -signed and owns kernel .data
 * 0x6DC0..0x7204 (strings, then the 10-slot DCB table + count). ff_fcb is a file static
 * in the kernel BSS (0x7460..), which still has to be laid out like the ROM BSS.
 * 26/36. Open: open (scheduling), read/write, split_path (path parser), _is_samedev,
 * _circgetc/_circputc (ROM keeps p+1 instead of folding the compare), format, firstfile2,
 * rename.
 */
#include "common.h"

/* Kernel file I/O: FCB table, device (DCB) table, open/read/write/... */

#ifdef BIOS_DTLH2000
/* the DTL-H2000 kernel's FCB: tlen signed, no fileid (0x28 bytes), 16 of them. (Its cdev.c
 * declares a different, 0x38-byte FCB: the copies of the struct were out of step.) */
struct FCB {
    unsigned long status, unit;
    char *taddr;
    long tlen;
    unsigned long pos, flags, errno;
    struct DCB *dcb;
    unsigned long size, lba;
};
#define NFCB 16
#else
struct FCB {
    unsigned long status, unit;
    char *taddr;
    unsigned long tlen, pos, flags, errno;
    struct DCB *dcb;
    unsigned long size, lba, fileid;
};
#define NFCB 16
#endif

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

extern int A_printf();
extern int A_strcmp(char *a, char *b);
extern int A_toupper(int c);
extern void *A_memcpy(void *dst, void *src, int n);
extern void A_FlushCache(void);
extern void A_ioabort_raw(int code);
extern void A__exit(int code);
extern void A_AddCDROMDevice(void);
extern void A_AddMemCardDevice(void);
extern void A_AddDuartTtyDevice(void);
extern void A_add_nullcon_driver(void);
extern void _cdevscan(void);
extern char *kbzero(void *p, int n);     /* kernel bzero */
extern void post_tty_putc(int code);            /* POST code */

extern struct FCB *fcb_table;
extern long fcb_size;
extern struct DCB *dcb_table;
extern long dcb_size;

extern int kerrno;              /* errno */
extern int card_find_mode;              /* card find mode */
extern struct FCB fcbs[NFCB];
extern int ktty_flag;              /* tty flag */
extern int tty_ignore_xoff;
extern int tty_column;
extern char kctype[];       /* ctype */

extern struct DCB device_table[];     /* device table (defined at the end: its .data follows the strings) */
extern int device_slots;              /* number of slots */
static struct FCB *ff_fcb;      /* firstfile/nextfile FCB */

int io_nop();
int DelDrv(char *name);
void FlushStdInOutPut(void);
#ifdef BIOS_DTLH2000
void KernelRedirect();          /* no prototype: exit() calls it without an argument there */
#else
void KernelRedirect(int ttyflag);
#endif
#if defined(BIOS_DTLH2000) || defined(ROM_V1)
extern long tty_abort_jmpbuf[];       /* the kernel's own ^C/abort jump buffer */
extern void A_longjmp(long *jb, int v);
#endif
void PrintInstalledDevices(void);
int open(char *name, int mode);
int close(int fd);
struct FCB *alloc_fcb(void);
struct FCB *get_fcb(int fd);
char *split_path(char *path, struct DCB **dcb, int *unit);

#define NOP io_nop
#define NODEV { 0, 0, 0, 0, NOP, NOP, NOP, NOP, NOP, NOP, NOP, NOP, NOP, \
                (struct DIRENTRY *(*)())NOP, (struct DIRENTRY *(*)())NOP, NOP, NOP, NOP, NOP, NOP }

#ifdef BIOS_DTLH2000
extern void A_AddPCDevice(void);       /* A(9Bh): the host PC file device */
extern void A_add_mwin_driver(void);   /* A(9Ah): the host message window */

void InstallDevices(int ttyflag)
{
    post_tty_putc(0x90);
    fcb_table = fcbs;
    fcb_size = sizeof(fcbs);
    dcb_table = device_table;
    dcb_size = device_slots * sizeof(struct DCB);
    kbzero(fcbs, sizeof(fcbs));
    KernelRedirect(ttyflag);
    ff_fcb = NULL;
    card_find_mode = 0;
    A_AddCDROMDevice();
    A_AddPCDevice();
    A_add_mwin_driver();
}

void KernelRedirect(ttyflag)    /* old-style, so no prototype is in scope at exit() */
    int ttyflag;
{
    tty_column = 0;
    tty_ignore_xoff = 0;
    DelDrv("tty");
    switch (ttyflag) {
    case 0:
        A_add_nullcon_driver();
        break;
    case 1:
        A_AddDuartTtyDevice();          /* A(98h): the host-link console (atcons) here */
        break;
    default:
        return;
    }
    FlushStdInOutPut();
}

void FlushStdInOutPut(void)
{
    post_tty_putc(0xA0);
    close(0);
    post_tty_putc(0xA1);
    close(1);
    post_tty_putc(0xA2);
    if (open("tty00:", 1) == 0) {
        post_tty_putc(0xA3);
        if (open("tty00:", 2) == 1)
            post_tty_putc(0xA4);
    }
}
#else
#ifdef ROM_V1
#define KPOST(n)                /* the v1.0 kernel has no boot progress codes here */
#else
#define KPOST(n) post_tty_putc(n)
#endif

void InstallDevices(int ttyflag)
{
    ktty_flag = ttyflag;
    fcb_table = fcbs;
    fcb_size = sizeof(fcbs);
    dcb_table = device_table;
    dcb_size = device_slots * sizeof(struct DCB);
    kbzero(fcbs, sizeof(fcbs));
    KPOST(1);
    KernelRedirect(ttyflag);
    KPOST(2);
    ff_fcb = NULL;
    card_find_mode = 0;
    A_AddCDROMDevice();
    A_AddMemCardDevice();
}

void KernelRedirect(int ttyflag)
{
    KPOST(3);
    tty_column = 0;
    tty_ignore_xoff = 0;
    DelDrv("tty");
    KPOST(4);
    switch (ttyflag) {
    case 0:
        A_add_nullcon_driver();
        break;
    case 1:
        A_AddDuartTtyDevice();
        break;
    default:
        return;
    }
    KPOST(5);
    FlushStdInOutPut();
    KPOST(6);
}

void FlushStdInOutPut(void)
{
    close(0);
    close(1);
    if (open("tty00:", 1) == 0)
        open("tty00:", 2);
}
#endif

int open(char *name, int mode)
{
    struct FCB *f;
    char *rest;
    int fd;
    struct DCB *dcb;
    int unit;
#ifdef BIOS_DTLH2000
    /* POST codes 0xB0..0xB5 trace the steps on the DTL-H2000 */
    post_tty_putc(0xB0);
    if ((f = alloc_fcb()) == NULL)
        return -1;
    post_tty_putc(0xB1);
    rest = split_path(name, &dcb, &unit);
    post_tty_putc(0xB2);
    if (rest == (char *)-1)
        return -1;
    post_tty_putc(0xB3);
    f->unit = unit;
    f->status = mode;
    f->dcb = dcb;
    f->flags = dcb->flags;
    fd = (*dcb->open)(f, rest, mode);
    post_tty_putc(0xB4);
    if (fd != 0) {
        kerrno = f->errno;
        f->status = 0;
        return -1;
    }
    post_tty_putc(0xB5);
    fd = f - fcbs;
    f->pos = 0;
    return fd;
#else
    if ((f = alloc_fcb()) == NULL) {
        kerrno = 24;
        return -1;
    }
    if ((rest = split_path(name, &dcb, &unit)) == (char *)-1) {
        kerrno = 19;
        f->status = 0;
        return -1;
    }
    f->unit = unit;
    f->status = mode;
    f->dcb = dcb;
    f->flags = dcb->flags;
    if ((*dcb->open)(f, rest, mode) != 0) {
        kerrno = f->errno;
        f->status = 0;
        return -1;
    }
    fd = f - fcbs;
    f->pos = 0;
    f->fileid = fd;
    return fd;
#endif
}

int lseek(int fd, long offset, int whence)
{
    struct FCB *f;

    if ((f = get_fcb(fd)) == NULL || f->status == 0) {
        kerrno = 9;
        return -1;
    }
    switch (whence) {
    case 0:
        f->pos = offset;
        break;
    case 1:
        f->pos += offset;
        break;
    case 2:
        break;
    default:
        A_printf("invalid lseek arg");
        kerrno = 22;
#ifndef BIOS_DTLH2000
        f->errno = 22;
#endif
        return -1;
    }
    return f->pos;
}

int read(int fd, char *buf, int n)
{
    struct FCB *f;
    struct DCB *dcb;
    int r;

    if ((f = get_fcb(fd)) == NULL || f->status == 0) {
        kerrno = 9;
        return -1;
    }
    _cdevscan();
    if (f->flags & 0x10) {
        r = (*f->dcb->read)(f, buf, n);
    } else {
        dcb = f->dcb;
        f->taddr = buf;
        f->tlen = n;
        if (dcb->flags & 4) {
            if (f->pos % dcb->ssize != 0) {
                A_printf("offset not on block boundry\n");
                return -1;
            }
            f->tlen /= dcb->ssize;
        }
        if ((r = (*dcb->inout)(f, 1)) > 0)
            f->pos += r;
    }
    if (r < 0)
        kerrno = f->errno;
    return r;
}

int write(int fd, char *buf, int n)
{
    struct FCB *f;
    struct DCB *dcb;
    int r;

    if ((f = get_fcb(fd)) == NULL || f->status == 0) {
        kerrno = 9;
        return -1;
    }
    _cdevscan();
    if (f->flags & 0x10) {
        r = (*f->dcb->write)(f, buf, n);
    } else {
        dcb = f->dcb;
        f->taddr = buf;
        f->tlen = n;
        if (dcb->flags & 4) {
            if (f->pos % dcb->ssize != 0) {
                A_printf("offset not on block boundry\n");
                return -1;
            }
            f->tlen /= dcb->ssize;
        }
        if ((r = (*dcb->inout)(f, 2)) > 0)
            f->pos += r;
    }
    if (r < 0)
        kerrno = f->errno;
    return r;
}

int close(int fd)
{
    struct FCB *f;
    int r;

#ifdef BIOS_DTLH2000
    f = get_fcb(fd);
    post_tty_putc(0xC0);
    if (f == NULL || f->status == 0) {
        kerrno = 9;
        return -1;
    }
    post_tty_putc(0xC1);
    r = (*f->dcb->close)(f);
    post_tty_putc(0xC2);
    if (r != 0)
        kerrno = f->errno;
    post_tty_putc(0xC3);
    f->status = 0;
    return r;
#else
    if ((f = get_fcb(fd)) == NULL || f->status == 0) {
        kerrno = 9;
        return -1;
    }
    r = (*f->dcb->close)(f);
    f->status = 0;
    if (r != 0) {
        kerrno = f->errno;
        return -1;
    }
    return fd;
#endif
}

#ifndef BIOS_DTLH2000   /* _get_error/_get_errno came after the DTL-H2000 */
int _get_error(int fd)
{
    struct FCB *f;

    if ((f = get_fcb(fd)) == NULL || f->status == 0) {
        kerrno = 9;
        return -1;
    }
    return f->errno;
}

int _get_errno(void)
{
    return kerrno;
}
#endif

int ioctl(int fd, int cmd, int arg)
{
    struct FCB *f;
#ifdef BIOS_DTLH2000
    int r;

    f = get_fcb(fd);            /* (not checked on the DTL-H2000) */
    switch (cmd) {
    case 0x6601:                /* FIONBIO */
        if (arg)
            f->status |= 4;
        else
            f->status &= ~4;
        return 0;
    }
    if ((r = (*f->dcb->ioctl)(f, cmd, arg)) < 0)
        kerrno = f->errno;
    return r;
#else

    if ((f = get_fcb(fd)) == NULL || f->status == 0) {
        kerrno = 9;
        return -1;
    }
    switch (cmd) {
    case 0x6601:                /* FIONBIO */
        if (arg)
            f->status |= 4;
        else
            f->status &= ~4;
        return 1;
    }
    if ((*f->dcb->ioctl)(f, cmd, arg) < 0) {
        kerrno = f->errno;
        return 0;
    }
    return 1;
#endif
}

/* old-style: _circgetc calls it with one argument */
void _ioabort(a, b)
    char *a, *b;
{
#if defined(BIOS_DTLH2000) || defined(ROM_V1)
    A_printf("EXIT:%s %s\n", a, b);
    A_longjmp(tty_abort_jmpbuf, 1);
#else
    A_printf("ioabort exit:%s %s\n", a, b);
    A_ioabort_raw(1);
#endif
}

void exit(int code)
{
    int fd;

    for (fd = 0; fd != NFCB; fd++)
        close(fd);
#ifdef BIOS_DTLH2000
    KernelRedirect();           /* (sic) no argument */
#else
    KernelRedirect(ktty_flag);
#endif
    A__exit(code);
}

/* first free FCB */
struct FCB *alloc_fcb(void)
{
    struct FCB *f;

    for (f = fcbs; f < &fcbs[NFCB]; f++)
        if (f->status == 0)
            return f;
    _ioabort("out of file descriptors", "");
    return NULL;
}

struct FCB *get_fcb(int fd)
{
    if (fd < 0 || fd >= NFCB)
        return NULL;
    return &fcbs[fd];
}

/* DCB by device name */
struct DCB *find_dcb(char *name)
{
    struct DCB *d;

#ifdef BIOS_DTLH2000
    post_tty_putc(0x10);
#endif
    for (d = device_table; d < &device_table[device_slots]; d++)
        if (d->name != NULL && A_strcmp(d->name, name) == 0)
            return d;
#ifdef BIOS_DTLH2000
    post_tty_putc(0x11);
#endif
    tty_ignore_xoff = 0;
    A_printf("%s is not known device\n", name);
    A_printf("Known devices are:\n");
    PrintInstalledDevices();
    return NULL;
}

#define isxdigit(c) ((kctype + 1)[(unsigned char)(c)] & 0x44)
#define isdigit(c) ((kctype + 1)[(unsigned char)(c)] & 4)

/* split "dev<unit>:rest"; returns rest, or -1 if the device is unknown */
char *split_path(char *path, struct DCB **dcb, int *unit)
{
    int i;
    char *q;
    char *p;
    char name[32];

#ifdef BIOS_DTLH2000
    post_tty_putc(0x20);
#endif
    while (*path == ' ')
        path++;
    *unit = 0;
    name[0] = '\0';
    p = path;
    i = 0;
    while (*p != ':' && *p != '\0')
        name[i++] = *p++;
    name[i] = '\0';
#ifdef BIOS_DTLH2000
    post_tty_putc(0x21);
#endif
    if (*p != '\0') {
        *unit = 0;
        p++;
        i--;
        while (isxdigit(name[i]))
            i--;
        i++;
        q = &name[i];
        for (; name[i] != '\0'; i++)
            *unit = *unit * 16 + A_toupper(name[i]) - (isdigit(name[i]) ? '0' : 'A' - 10);
        *q = '\0';
    }
#ifdef BIOS_DTLH2000
    post_tty_putc(0x22);
    *dcb = find_dcb(name);      /* (an unknown device isn't an error here) */
    post_tty_putc(0x23);
#else
    if ((*dcb = find_dcb(name)) == NULL)
        return (char *)-1;
#endif
    return p;
}


int _is_samedev(unsigned int a, unsigned int b)
{
    struct FCB *fa, *fb;

    if (a >= NFCB || b >= NFCB)
        _ioabort("_is_samedev", "");
    fa = &fcbs[a];
    fb = &fcbs[b];
    if (fa->dcb == fb->dcb && fa->unit == fb->unit)
        return 1;
    return 0;
}

int isatty(int fd)
{
    struct FCB *f;

    f = get_fcb(fd);
    return f != NULL && (f->dcb->flags & 2) != 0;
}

struct ttybuf {
    long flags;
    char *head, *tail;
    char buf[256];
};

int _circgetc(struct ttybuf *q)
{
    int c;

    if (q->head == q->tail)
        _ioabort("_circgetc");
    c = *q->tail++ & 0xFF;
    if (q->tail >= q->buf + 256)
        q->tail = q->buf;
    return c;
}

void _circputc(int c, struct ttybuf *q)
{
    char *p, *next;

    p = q->head;
    next = (p + 1 >= q->buf + 256) ? q->buf : p + 1;
    if (next != q->tail) {
        *p = c;
        q->head = next;
    }
}

int io_unsupported(struct FCB *f)
{
    A_printf("io request for unsupported operation\n");
    f->errno = 6;
    return -1;
}

int io_nop()
{
    return 0;
}

#ifdef BIOS_DTLH2000
/* the DTL-H2000's versions return -1/0 and don't check split_path */
#define PATHOP(fn, op, nofree)                                  \
int fn(char *path)                                              \
{                                                               \
    struct FCB *f;                                              \
    char *rest;                                                 \
    int r;                                                      \
    struct DCB *dcb;                                            \
    int unit;                                                   \
                                                                \
    if ((f = alloc_fcb()) == NULL)                              \
        return -1;                                              \
    rest = split_path(path, &dcb, &unit);                       \
    f->unit = unit;                                             \
    f->dcb = dcb;                                               \
    if ((*dcb->op)(f, rest) != 0) {                             \
        kerrno = f->errno;                                      \
        f->status = 0;                                          \
        return -1;                                              \
    }                                                           \
    f->status = 0;                                              \
    return 0;                                                   \
}
/* erase and undelete check split_path, then always return 0 */
#define PATHOP_CHECKED(fn, op)                                  \
int fn(char *path)                                              \
{                                                               \
    struct FCB *f;                                              \
    char *rest;                                                 \
    int r;                                                      \
    struct DCB *dcb;                                            \
    int unit;                                                   \
                                                                \
    if ((f = alloc_fcb()) == NULL)                              \
        return -1;                                              \
    if ((rest = split_path(path, &dcb, &unit)) == (char *)-1)   \
        return -1;                                              \
    f->unit = unit;                                             \
    f->dcb = dcb;                                               \
    if ((*dcb->op)(f, rest) != 0)                               \
        kerrno = f->errno;                                      \
    f->status = 0;                                              \
    return 0;                                                   \
}
#else
#define PATHOP(fn, op, nofree)                                  \
int fn(char *path)                                              \
{                                                               \
    struct FCB *f;                                              \
    char *rest;                                                 \
    int r;                                                      \
    struct DCB *dcb;                                            \
    int unit;                                                   \
                                                                \
    if ((f = alloc_fcb()) == NULL) {                        \
        kerrno = 24;                                            \
        return 0;                                               \
    }                                                           \
    if ((rest = split_path(path, &dcb, &unit)) == (char *)-1) { \
        nofree                                                  \
        kerrno = 19;                                            \
        return 0;                                               \
    }                                                           \
    f->unit = unit;                                             \
    f->dcb = dcb;                                               \
    r = (*dcb->op)(f, rest);                                    \
    f->status = 0;                                              \
    if (r != 0) {                                               \
        kerrno = f->errno;                                      \
        return 0;                                               \
    }                                                           \
    return 1;                                                   \
}
#endif

PATHOP(cd, chdir, f->status = 0;)
#ifndef BIOS_DTLH2000   /* no testdevice on the DTL-H2000 */
PATHOP(testdevice, testdevice, f->status = 0;)
#endif
#ifdef BIOS_DTLH2000
PATHOP_CHECKED(erase, erase)
PATHOP_CHECKED(undelete, undelete)
#else
PATHOP(erase, erase, f->status = 0;)
PATHOP(undelete, undelete, )
#endif

/* written like PATHOP: it parses the path the same way and ignores the rest */
int format(char *path)
{
    struct FCB *f;
    char *rest;
    int r;
    struct DCB *dcb;
    int unit;

#ifdef BIOS_DTLH2000
    if ((f = alloc_fcb()) == NULL)
        return -1;
    rest = split_path(path, &dcb, &unit);
    f->unit = unit;
    f->dcb = dcb;
    if ((*dcb->format)(f) != 0)
        kerrno = f->errno;
    f->status = 0;
    return 0;
#else
    if ((f = alloc_fcb()) == NULL) {
        kerrno = 24;
        return 0;
    }
    if ((rest = split_path(path, &dcb, &unit)) == (char *)-1) {
        kerrno = 19;
        f->status = 0;
        return 0;
    }
    f->unit = unit;
    f->dcb = dcb;
    r = (*dcb->format)(f);
    f->status = 0;
    if (r != 0) {
        kerrno = f->errno;
        return 0;
    }
    return 1;
#endif
}

struct DIRENTRY *firstfile2(char *path, struct DIRENTRY *dir)
{
    char *rest;
    struct DCB *dcb;
    int unit;

#ifdef BIOS_DTLH2000
    if (ff_fcb == NULL && (ff_fcb = alloc_fcb()) == NULL)
        return 0;
    rest = split_path(path, &dcb, &unit);
#else
    if (ff_fcb == NULL && (ff_fcb = alloc_fcb()) == NULL) {
        kerrno = 24;
        return 0;
    }
    if ((rest = split_path(path, &dcb, &unit)) == (char *)-1) {
        kerrno = 19;
        ff_fcb->status = 0;
        return 0;
    }
#endif
    ff_fcb->unit = unit;
    ff_fcb->dcb = dcb;
    return (*dcb->firstfile)(ff_fcb, rest, dir);
}

struct DIRENTRY *nextfile(struct DIRENTRY *dir)
{
    struct FCB *f;

    f = ff_fcb;
    return (*f->dcb->nextfile)(f, dir);
}

int rename(char *old, char *new)
{
    struct FCB *f1, *f2;
    char *r1, *r2;
    struct DCB *d1, *d2;
    int u1, u2;
#ifndef BIOS_DTLH2000
    int r;
#endif

#ifdef BIOS_DTLH2000
    if ((f1 = alloc_fcb()) == NULL)
        return -1;
    if ((f2 = alloc_fcb()) == NULL)
        return -1;
    if ((r1 = split_path(old, &d1, &u1)) == (char *)-1)
        return -1;
    if ((r2 = split_path(old, &d2, &u2)) == (char *)-1)     /* (sic) old, not new */
        return -1;
    f1->unit = u1;
    f1->dcb = d1;
    f2->unit = u2;
    f2->dcb = d2;
    return (*(int (*)())d1->firstfile)(f1, r1, f2, r2);   /* (sic) firstfile, not rename */
#else
    if ((f1 = alloc_fcb()) == NULL) {
        kerrno = 24;
        return 0;
    }
    if ((f2 = alloc_fcb()) == NULL) {
        kerrno = 24;
        f1->status = 0;
        return 0;
    }
    if ((r1 = split_path(old, &d1, &u1)) == (char *)-1) {
        kerrno = 19;
        goto fail;
    }
    r2 = split_path(new, &d2, &u2);
    if (d1 != d2) {
        kerrno = 18;
        goto fail;
    }
    if (r2 == (char *)-1) {
        kerrno = 19;
        goto fail;
    }
    f1->unit = u1;
    f1->dcb = d1;
    f2->unit = u2;
    f2->dcb = d2;
    r = (*d1->rename)(f1, r1, f2, r2);
    f2->status = 0;
    f1->status = 0;
    if (r != 0) {
        kerrno = f1->errno;
        return 0;
    }
    return 1;
fail:
    f2->status = 0;
    f1->status = 0;
    return 0;
#endif
}

int AddDrv(struct DCB *dcb)
{
    struct DCB *d, *end;

    end = &device_table[device_slots];
    for (d = device_table; d < end; d++) {
        if (d->name == NULL) {
            A_memcpy(d, dcb, sizeof(struct DCB));
            A_FlushCache();
            (*d->init)();
            return 1;
        }
    }
    return 0;
}

int DelDrv(char *name)
{
    struct DCB *d;

    for (d = device_table; d < &device_table[device_slots]; d++) {
        if (d->name != NULL && A_strcmp(name, d->name) == 0) {
            (*d->remove)();
            d->name = NULL;
            return 1;
        }
    }
    return 0;
}

void PrintInstalledDevices(void)
{
    struct DCB *d;

    for (d = device_table; d < &device_table[device_slots]; d++)
        if (d->name != NULL)
            A_printf("\t%s:\t%s\n", d->name, d->desc);
}

void set_card_find_mode(int mode)
{
    card_find_mode = mode;
}

int get_card_find_mode(void)
{
    return card_find_mode;
}

