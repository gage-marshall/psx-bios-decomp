/*
 * WIP: replaces asm/kernel/text_122c0.s (kernel file I/O; -signed) and owns kernel .data
 * 0x6DC0..0x7204 (strings, then the 10-slot DCB table + count). D_00007480 is a file static
 * in the kernel BSS (0x7460..), which still has to be laid out like the ROM BSS.
 * 26/36. Open: open (scheduling), read/write, func_000031E8 (path parser), func_000033A4,
 * _circgetc/_circputc (ROM keeps p+1 instead of folding the compare), format, firstfile2,
 * rename.
 */
#include "common.h"

/* Kernel file I/O: FCB table, device (DCB) table, open/read/write/... */

struct FCB {
    unsigned long status, unit;
    char *taddr;
    unsigned long tlen, pos, flags, errno;
    struct DCB *dcb;
    unsigned long size, lba, fileid;
};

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
extern char *func_00002150(void *p, int n);     /* kernel bzero */
extern void func_00004360(int code);            /* POST code */

extern struct FCB *D_A0000140;
extern long D_A0000144;
extern struct DCB *D_A0000150;
extern long D_A0000154;

extern int D_8640;              /* errno */
extern int D_8644;              /* card find mode */
extern struct FCB D_8648[16];
extern int D_8908;              /* tty flag */
extern int D_890C;
extern int D_8910;
extern char D_000073D0[];       /* ctype */

extern struct DCB D_00006EE0[];     /* device table (defined at the end: its .data follows the strings) */
extern int D_00007200;              /* number of slots */
static struct FCB *D_00007480;      /* firstfile/nextfile FCB */

int func_000035A4();
int DelDrv(char *name);
void FlushStdInOutPut(void);
void KernelRedirect(int ttyflag);
void PrintInstalledDevices(void);
int open(char *name, int mode);
int close(int fd);
struct FCB *func_00003060(void);
struct FCB *func_000030C8(int fd);
char *func_000031E8(char *path, struct DCB **dcb, int *unit);

#define NOP func_000035A4
#define NODEV { 0, 0, 0, 0, NOP, NOP, NOP, NOP, NOP, NOP, NOP, NOP, NOP, \
                (struct DIRENTRY *(*)())NOP, (struct DIRENTRY *(*)())NOP, NOP, NOP, NOP, NOP, NOP }

void InstallDevices(int ttyflag)
{
    D_8908 = ttyflag;
    D_A0000140 = D_8648;
    D_A0000144 = sizeof(D_8648);
    D_A0000150 = D_00006EE0;
    D_A0000154 = D_00007200 * sizeof(struct DCB);
    func_00002150(D_8648, sizeof(D_8648));
    func_00004360(1);
    KernelRedirect(ttyflag);
    func_00004360(2);
    D_00007480 = NULL;
    D_8644 = 0;
    A_AddCDROMDevice();
    A_AddMemCardDevice();
}

void KernelRedirect(int ttyflag)
{
    func_00004360(3);
    D_8910 = 0;
    D_890C = 0;
    DelDrv("tty");
    func_00004360(4);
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
    func_00004360(5);
    FlushStdInOutPut();
    func_00004360(6);
}

void FlushStdInOutPut(void)
{
    close(0);
    close(1);
    if (open("tty00:", 1) == 0)
        open("tty00:", 2);
}

int open(char *name, int mode)
{
    struct FCB *f;
    char *rest;
    int fd;
    struct DCB *dcb;
    int unit;

    if ((f = func_00003060()) == NULL) {
        D_8640 = 24;
        return -1;
    }
    if ((rest = func_000031E8(name, &dcb, &unit)) == (char *)-1) {
        D_8640 = 19;
        f->status = 0;
        return -1;
    }
    f->status = mode;
    f->unit = unit;
    f->dcb = dcb;
    f->flags = dcb->flags;
    if ((*dcb->open)(f, rest, mode) != 0) {
        D_8640 = f->errno;
        f->status = 0;
        return -1;
    }
    fd = f - D_8648;
    f->pos = 0;
    f->fileid = fd;
    return fd;
}

int lseek(int fd, long offset, int whence)
{
    struct FCB *f;

    if ((f = func_000030C8(fd)) == NULL || f->status == 0) {
        D_8640 = 9;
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
        D_8640 = 22;
        f->errno = 22;
        return -1;
    }
    return f->pos;
}

int read(int fd, char *buf, int n)
{
    struct FCB *f;
    struct DCB *dcb;
    int r;

    if ((f = func_000030C8(fd)) == NULL || f->status == 0) {
        D_8640 = 9;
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
        D_8640 = f->errno;
    return r;
}

int write(int fd, char *buf, int n)
{
    struct FCB *f;
    struct DCB *dcb;
    int r;

    if ((f = func_000030C8(fd)) == NULL || f->status == 0) {
        D_8640 = 9;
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
        D_8640 = f->errno;
    return r;
}

int close(int fd)
{
    struct FCB *f;
    int r;

    if ((f = func_000030C8(fd)) == NULL || f->status == 0) {
        D_8640 = 9;
        return -1;
    }
    r = (*f->dcb->close)(f);
    f->status = 0;
    if (r != 0) {
        D_8640 = f->errno;
        return -1;
    }
    return fd;
}

int _get_error(int fd)
{
    struct FCB *f;

    if ((f = func_000030C8(fd)) == NULL || f->status == 0) {
        D_8640 = 9;
        return -1;
    }
    return f->errno;
}

int _get_errno(void)
{
    return D_8640;
}

int ioctl(int fd, int cmd, int arg)
{
    struct FCB *f;

    if ((f = func_000030C8(fd)) == NULL || f->status == 0) {
        D_8640 = 9;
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
        D_8640 = f->errno;
        return 0;
    }
    return 1;
}

/* old-style: _circgetc calls it with one argument */
void _ioabort(a, b)
    char *a, *b;
{
    A_printf("ioabort exit:%s %s\n", a, b);
    A_ioabort_raw(1);
}

void exit(int code)
{
    int fd;

    for (fd = 0; fd != 16; fd++)
        close(fd);
    KernelRedirect(D_8908);
    A__exit(code);
}

/* first free FCB */
struct FCB *func_00003060(void)
{
    struct FCB *f;

    for (f = D_8648; f < &D_8648[16]; f++)
        if (f->status == 0)
            return f;
    _ioabort("out of file descriptors", "");
    return NULL;
}

struct FCB *func_000030C8(int fd)
{
    if (fd < 0 || fd >= 16)
        return NULL;
    return &D_8648[fd];
}

/* DCB by device name */
struct DCB *func_00003108(char *name)
{
    struct DCB *d;

    for (d = D_00006EE0; d < &D_00006EE0[D_00007200]; d++)
        if (d->name != NULL && A_strcmp(d->name, name) == 0)
            return d;
    D_890C = 0;
    A_printf("%s is not known device\n", name);
    A_printf("Known devices are:\n");
    PrintInstalledDevices();
    return NULL;
}

#define isxdigit(c) ((D_000073D0 + 1)[(unsigned char)(c)] & 0x44)
#define isdigit(c) ((D_000073D0 + 1)[(unsigned char)(c)] & 4)

/* split "dev<unit>:rest"; returns rest, or -1 if the device is unknown */
char *func_000031E8(char *path, struct DCB **dcb, int *unit)
{
    char name[32];
    char *p, *q, *end;
    int i;

    while (*path == ' ')
        path++;
    *unit = 0;
    name[0] = '\0';
    p = path;
    i = 0;
    while (*p != ':' && *p != '\0')
        name[i++] = *p++;
    name[i] = '\0';
    if (*p != '\0') {
        *unit = 0;
        p++;
        q = &name[i - 1];
        while (isxdigit(*q)) {
            i--;
            q--;
        }
        end = &name[i];
        for (q++; *q != '\0'; q++)
            *unit = *unit * 16 + A_toupper(*q) - (isdigit(*q) ? '0' : 'A' - 10);
        *end = '\0';
    }
    if ((*dcb = func_00003108(name)) == NULL)
        return (char *)-1;
    return p;
}

int func_000033A4(unsigned int a, unsigned int b)
{
    if (a >= 16 || b >= 16)
        _ioabort("_is_samedev", "");
    if (D_8648[b].dcb == D_8648[a].dcb) {
        if (D_8648[b].unit == D_8648[a].unit)
            return 1;
        return 0;
    }
    return 0;
}

int isatty(int fd)
{
    struct FCB *f;

    f = func_000030C8(fd);
    return f != NULL && (f->dcb->flags & 2) != 0;
}

struct ttybuf {
    long flags;
    char *head, *tail;
    char buf[256];
};

int _circgetc(struct ttybuf *q)
{
    char *p;

    p = q->tail;
    if (p == q->head) {
        _ioabort("_circgetc");
        p = q->tail;
    }
    q->tail = p + 1;
    if (q->tail >= q->buf + 256)
        q->tail = q->buf;
    return *p & 0xFF;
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

int func_00003570(struct FCB *f)
{
    A_printf("io request for unsupported operation\n");
    f->errno = 6;
    return -1;
}

int func_000035A4()
{
    return 0;
}

#define PATHOP(fn, op, nofree)                                  \
int fn(char *path)                                              \
{                                                               \
    struct FCB *f;                                              \
    char *rest;                                                 \
    int r;                                                      \
    struct DCB *dcb;                                            \
    int unit;                                                   \
                                                                \
    if ((f = func_00003060()) == NULL) {                        \
        D_8640 = 24;                                            \
        return 0;                                               \
    }                                                           \
    if ((rest = func_000031E8(path, &dcb, &unit)) == (char *)-1) { \
        nofree                                                  \
        D_8640 = 19;                                            \
        return 0;                                               \
    }                                                           \
    f->unit = unit;                                             \
    f->dcb = dcb;                                               \
    r = (*dcb->op)(f, rest);                                    \
    f->status = 0;                                              \
    if (r != 0) {                                               \
        D_8640 = f->errno;                                      \
        return 0;                                               \
    }                                                           \
    return 1;                                                   \
}

PATHOP(cd, chdir, f->status = 0;)
PATHOP(testdevice, testdevice, f->status = 0;)
PATHOP(erase, erase, f->status = 0;)
PATHOP(undelete, undelete, )

/* written like PATHOP: it parses the path the same way and ignores the rest */
int format(char *path)
{
    struct FCB *f;
    char *rest;
    int r;
    struct DCB *dcb;
    int unit;

    if ((f = func_00003060()) == NULL) {
        D_8640 = 24;
        return 0;
    }
    if ((rest = func_000031E8(path, &dcb, &unit)) == (char *)-1) {
        D_8640 = 19;
        f->status = 0;
        return 0;
    }
    f->unit = unit;
    f->dcb = dcb;
    r = (*dcb->format)(f);
    f->status = 0;
    if (r != 0) {
        D_8640 = f->errno;
        return 0;
    }
    return 1;
}

struct DIRENTRY *firstfile2(char *path, struct DIRENTRY *dir)
{
    char *rest;
    struct DCB *dcb;
    int unit;

    if (D_00007480 == NULL && (D_00007480 = func_00003060()) == NULL) {
        D_8640 = 24;
        return 0;
    }
    if ((rest = func_000031E8(path, &dcb, &unit)) == (char *)-1) {
        D_8640 = 19;
        D_00007480->status = 0;
        return 0;
    }
    D_00007480->unit = unit;
    D_00007480->dcb = dcb;
    return (*dcb->firstfile)(D_00007480, rest, dir);
}

struct DIRENTRY *nextfile(struct DIRENTRY *dir)
{
    struct FCB *f;

    f = D_00007480;
    return (*f->dcb->nextfile)(f, dir);
}

int rename(char *old, char *new)
{
    struct FCB *f1, *f2;
    char *r1, *r2;
    struct DCB *d1, *d2;
    int u1, u2;
    int r;

    if ((f1 = func_00003060()) == NULL) {
        D_8640 = 24;
        return 0;
    }
    if ((f2 = func_00003060()) == NULL) {
        D_8640 = 24;
        f1->status = 0;
        return 0;
    }
    if ((r1 = func_000031E8(old, &d1, &u1)) == (char *)-1) {
        D_8640 = 19;
        goto fail;
    }
    r2 = func_000031E8(new, &d2, &u2);
    if (d1 != d2) {
        D_8640 = 18;
        goto fail;
    }
    if (r2 == (char *)-1) {
        D_8640 = 19;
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
        D_8640 = f1->errno;
        return 0;
    }
    return 1;
fail:
    f2->status = 0;
    f1->status = 0;
    return 0;
}

int AddDrv(struct DCB *dcb)
{
    struct DCB *d, *end;

    end = &D_00006EE0[D_00007200];
    for (d = D_00006EE0; d < end; d++) {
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

    for (d = D_00006EE0; d < &D_00006EE0[D_00007200]; d++) {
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

    for (d = D_00006EE0; d < &D_00006EE0[D_00007200]; d++)
        if (d->name != NULL)
            A_printf("\t%s:\t%s\n", d->name, d->desc);
}

void set_card_find_mode(int mode)
{
    D_8644 = mode;
}

int get_card_find_mode(void)
{
    return D_8644;
}

struct DCB D_00006EE0[10] = { NODEV, NODEV, NODEV, NODEV, NODEV, NODEV, NODEV, NODEV, NODEV, NODEV };
int D_00007200 = 10;
