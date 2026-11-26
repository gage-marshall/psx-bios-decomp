/*
 * WIP: replaces asm/rom/text_71a0.s (CD file system + nullcon DCBs; needs -signed) and owns
 * its .data (strings, then the two DCBs with their names after them).
 * Open: func_BFC07410 (constant-1 register sharing), func_BFC07700, dev_cd_open (5, tail
 * scheduling), CdReadSector, dev_cd_nextfile (ROM recomputes i*24 for the name),
 * dev_cd_firstfile, func_BFC083CC.
 */
#include "common.h"

/* CD-ROM file system ("cdrom:" device) and the null console device. */

struct FCB {                    /* file control block */
    unsigned long status, diskid, taddr, tlen, pos, flags, errno;
    void *dcb;
    unsigned long size, lba, fileid;
};

struct DIRENTRY {
    char name[20];
    long attr, size;
    struct DIRENTRY *next;
    long head;
    char system[4];
};

struct DCB {                    /* device control block */
    char *name;
    long flags, ssize;
    char *desc;
    int (*init)(), (*open)(), (*inout)(), (*close)(), (*ioctl)(), (*read)(), (*write)();
    int (*erase)(), (*undelete)();
    struct DIRENTRY *(*firstfile)(), *(*nextfile)();
    int (*format)(), (*chdir)(), (*rename)(), (*remove)(), (*testdevice)();
};

struct cdpath {                 /* path table entry */
    long id, parent, lba;
    char name[32];
};

struct cddir {                  /* directory entry */
    long unused, lba, size;
    char name[12];
};

extern void EnterCriticalSection(void);
extern void ExitCriticalSection(void);
extern int SystemError(int type, int code);
extern void bzero(void *p, int n);
extern void *memcpy(void *dst, void *src, int n);
extern char *strcpy(char *dst, char *src);
extern char *strcat(char *dst, char *src);
extern int strcmp(char *a, char *b);
extern int strncmp(char *a, char *b, int n);
extern int strlen(char *s);
extern int toupper(int c);
extern long B_OpenEvent(unsigned long class, long spec, long mode, int (*func)());
extern int B_EnableEvent(long ev);
extern int B_CloseEvent(long ev);
extern int B_TestEvent(long ev);
extern int B_AddDrv(struct DCB *dcb);
extern void A_EnqueueCdIntr(void);
extern void A_DequeueCdIntr(void);
extern int A_CdInitSubFunc(void);
extern int A_CdAsyncSeekL(unsigned char *msf);
extern int A_CdAsyncReadSector(int count, void *buf, int mode);
extern int A_CdAsyncGetStatus(unsigned char *status);
extern int func_BFC0DC50(void);
extern int func_BFC06FDC();             /* return 0 */

extern struct cddir D_A00091F0[40];     /* current directory */
extern struct cdpath D_A00095B0[45];    /* path table */
extern long D_A0009D70;                 /* path table size */
extern long D_A0009D74;                 /* path table LBA */
extern long D_A0009D78;                 /* root directory LBA */
extern long D_A0009D7C;                 /* disk id: volume size ^ path table checksum */
extern char D_A0009D80[128];            /* current directory name */
extern int D_A0009E00;                  /* path table entries */
extern int D_A0009E04;                  /* directory entries */
extern int D_A0009E08;                  /* directory loaded in D_A00091F0 */
extern int D_A0009E0C;                  /* firstfile in progress */
extern int D_A0009E10;                  /* last file found */
extern int D_A0009E14;                  /* directory of firstfile */
extern char D_A0009E18[128];            /* full path */
extern char D_A0009E98[20];             /* firstfile pattern */
extern char D_A000B070[0x800];          /* sector buffer */
extern int D_A000B9B4;                  /* errno */
extern long D_A000B9B8, D_A000B9BC, D_A000B9C0, D_A000B9C4, D_A000B9C8;   /* CD events */

int func_BFC07410(void);
int CdReadSector(int count, int sector, void *buf);
int CdGetStatus(void);
int func_BFC083CC(int start, char *name);

void func_BFC071A0(void)
{
    A_EnqueueCdIntr();
    D_A000B9B8 = B_OpenEvent(0xF0000003, 0x10, 0x2000, 0);
    D_A000B9BC = B_OpenEvent(0xF0000003, 0x20, 0x2000, 0);
    D_A000B9C0 = B_OpenEvent(0xF0000003, 0x40, 0x2000, 0);
    D_A000B9C4 = B_OpenEvent(0xF0000003, 0x80, 0x2000, 0);
    D_A000B9C8 = B_OpenEvent(0xF0000003, 0x8000, 0x2000, 0);
    B_EnableEvent(D_A000B9B8);
    B_EnableEvent(D_A000B9BC);
    B_EnableEvent(D_A000B9C0);
    B_EnableEvent(D_A000B9C4);
    B_EnableEvent(D_A000B9C8);
    ExitCriticalSection();
    D_A0009D80[0] = '\0';
}

void _96_remove(void)
{
    EnterCriticalSection();
    B_CloseEvent(D_A000B9B8);
    B_CloseEvent(D_A000B9BC);
    B_CloseEvent(D_A000B9C0);
    B_CloseEvent(D_A000B9C4);
    B_CloseEvent(D_A000B9C8);
    A_DequeueCdIntr();
}

void func_BFC07330(void)
{
    func_BFC071A0();
    while (A_CdInitSubFunc() == 0)
        ;
}

void func_BFC07370(void)
{
    func_BFC07330();
    bzero(&D_A0009D70, 16);
}

void _96_init(void)
{
    volatile int i;

    func_BFC07330();
    for (i = 0; i < 50000; i++)
        i = i;
    func_BFC07410();
}

/* read the primary volume descriptor and the path table */
/* NON_MATCHING: prologue store/load scheduling of the D_A0009D7x globals */
int func_BFC07410(void)
{
    unsigned char *p;
    struct cdpath *pt;
    long *w;
    int id, len;
    long v;
    unsigned short par;
    int unused[2];

    if (CdReadSector(1, 16, D_A000B070) != 1)
        return 0;
    if (strncmp(D_A000B070 + 1, "CD001", 5) != 0)
        return 0;
    D_A0009D70 = *(long *)(D_A000B070 + 0x84);
    D_A0009D78 = ((unsigned char *)D_A000B070)[0xA1];
    D_A0009D78 <<= 8;
    D_A0009D78 += ((unsigned char *)D_A000B070)[0xA0];
    D_A0009D78 <<= 8;
    D_A0009D78 += ((unsigned char *)D_A000B070)[0x9F];
    D_A0009D78 <<= 8;
    D_A0009D78 += ((unsigned char *)D_A000B070)[0x9E];
    D_A0009D7C = *(long *)(D_A000B070 + 0x50);
    D_A0009D74 = *(long *)(D_A000B070 + 0x8C);
    if (CdReadSector(1, D_A0009D74, D_A000B070) != 1)
        return 0;
    for (w = (long *)D_A000B070; w < (long *)(D_A000B070 + 0x800); w++)
        D_A0009D7C ^= *w;
    p = (unsigned char *)D_A000B070;
    pt = D_A00095B0;
    id = 1;
    while (p < (unsigned char *)(D_A000B070 + 0x800) && id != 45) {
        if (p[0] == 0)
            break;
        v = p[5];
        v <<= 8;
        v += p[4];
        v <<= 8;
        v += p[3];
        v <<= 8;
        v += p[2];
        pt->lba = v;
        par = p[6];
        par += p[7];   /* sic: should be << 8 */
        pt->parent = par;
        pt->id = id;
        len = p[0];
        id++;
        memcpy(pt->name, p + 8, len);
        pt->name[len] = '\0';
        if ((p[0] & 1) == 1U)
            p += p[0] + 9;
        else
            p += p[0] + 8;
        pt++;
    }
    D_A0009E00 = id - 1;
    D_A0009E08 = 0;
    return 1;
}

/* path table index (1-based) of directory name under parent, or -1 */
int func_BFC07664(int parent, char *name)
{
    struct cdpath *pt;
    int i;

    pt = D_A00095B0;
    for (i = 0; i < D_A0009E00; i++) {
        if (parent == pt->parent && strcmp(name, pt->name) == 0)
            return i + 1;
        pt++;
    }
    return -1;
}

/* load directory id into D_A00091F0 */
int func_BFC07700(int id)
{
    unsigned char *p;
    struct cddir *d;
    int n, len;
    long lba;
    int unused;

    if (id == D_A0009E08)
        return 1;
    if (CdReadSector(1, D_A00095B0[id - 1].lba, D_A000B070) != 1)
        return -1;
    d = D_A00091F0;
    p = (unsigned char *)D_A000B070;
    n = 0;
    while (p < (unsigned char *)(D_A000B070 + 0x800) && d < &D_A00091F0[40]) {
        if (p[0] == 0)
            break;
        lba = p[5];
        lba <<= 8;
        lba += p[4];
        lba <<= 8;
        lba += p[3];
        lba <<= 8;
        lba += p[2];
        d->lba = lba;
        len = p[13];
        len <<= 8;
        len += p[12];
        len <<= 8;
        len += p[11];
        len <<= 8;
        len += p[10];
        d->size = len;
        len = p[32];
        memcpy(d->name, p + 33, len);
        d->name[len] = '\0';
        d++;
        p += p[0];
        n++;
    }
    D_A0009E08 = id;
    D_A0009E04 = n;
    return 1;
}

int dev_cd_open(struct FCB *fcb, char *name, int mode)
{
    int i;
    char path[28];
    char *p, *q;

    if (CdGetStatus() & 0x10) {
        if (func_BFC07410() == 0) {
            fcb->errno = 16;
            return -1;
        }
    }
    p = name;
    q = path;
    while ((*q = toupper(*p)) != '\0') {
        p++;
        q++;
    }
    for (p = path; *p != '\0'; p++)
        if (*p == ';')
            break;
    if (*p == '\0')
        strcat(path, ";1");
    if ((i = func_BFC083CC(0, path)) == -1) {
        fcb->errno = 2;
        return -1;
    }
    fcb->lba = D_A00091F0[i].lba;
    fcb->size = D_A00091F0[i].size;
    fcb->diskid = D_A0009D7C;
    fcb->pos = 0;
    fcb->errno = 0;
    return 0;
}

int dev_cd_close(struct FCB *fcb)
{
    return 0;
}

int dev_cd_read(struct FCB *fcb, void *buf, int n)
{
    int nsec, len;

    if (n % 2048 != 0 || (fcb->pos & 0x7FF)) {
        fcb->errno = 22;
        return -1;
    }
    if (fcb->pos >= fcb->size) {
        fcb->errno = 22;
        return -1;
    }
    if ((CdGetStatus() & 0x10) && func_BFC07410() == 0) {
        fcb->errno = 16;
        return -1;
    }
    if (D_A0009D7C != fcb->diskid) {
        fcb->errno = 16;
        return -1;
    }
    nsec = n / 2048;
    if (CdReadSector(nsec, fcb->lba + fcb->pos / 2048, buf) != nsec) {
        fcb->errno = 16;
        return -1;
    }
    if (fcb->size < fcb->pos + n)
        len = fcb->size - fcb->pos;
    else
        len = n;
    fcb->pos += len;
    return len;
}

int CdGetLbn(char *name)
{
    int i;

    if ((CdGetStatus() & 0x10) && func_BFC07410() == 0) {
        D_A000B9B4 = 16;
        return -1;
    }
    if ((i = func_BFC083CC(0, name)) == 0) {
        D_A000B9B4 = 2;
        return -1;
    }
    return D_A00091F0[i].lba;
}

int CdReadSector(int count, int sector, void *buf)
{
    int unused1;
    unsigned char msf[3];
    int tries, i, r;
    int unused2;
    volatile int t;

    tries = 0;
    sector += 150;
retry:
    if (tries++ >= 10) {
        SystemError('D', 0xC);
        return -1;
    }
    i = 99999;
    t = sector / 4500;
    msf[0] = t % 10 + (t / 10) * 16;
    sector -= t * 4500;
    t = sector / 75;
    msf[1] = t % 10 + (t / 10) * 16;
    t = sector - t * 75;
    msf[2] = t % 10 + (t / 10) * 16;
    while (A_CdAsyncSeekL(msf) == 0)
        if (--i <= 0)
            break;
    if (i <= 0) {
        SystemError('D', 0xB);
        return -1;
    }
    for (;;) {
        if (B_TestEvent(D_A000B9BC) == 1)
            break;
        if (B_TestEvent(D_A000B9C8) == 1) {
            SystemError('D', 0xC);
            goto retry;
        }
    }
    i = 99999;
    while ((r = A_CdAsyncReadSector(count, buf, 0x80)) == 0)
        if (--i <= 0)
            break;
    if (i <= 0) {
        SystemError('D', 0xC);
        return -1;
    }
    while (i > 0) {
        if (B_TestEvent(D_A000B9BC) == 1) {
            r = count;
            break;
        }
        if (B_TestEvent(D_A000B9C8) == 1) {
            SystemError('D', 0x16);
            goto retry;
        }
        if (B_TestEvent(D_A000B9C4) == 1) {
            SystemError('D', 0x17);
            return -1;
        }
    }
    return r;
}

int CdGetStatus(void)
{
    unsigned char status;
    unsigned char r;
    int i;

    status = 0;
    i = 9;
    while ((r = A_CdAsyncGetStatus(&status)) == 0)
        if (--i <= 0)
            break;
    if (i <= 0) {
        SystemError('D', 0x1F);
        return -1;
    }
    while (i > 0) {
        if ((r = B_TestEvent(D_A000B9BC)) == 1)
            break;
        if ((r = B_TestEvent(D_A000B9C8)) == 1) {
            SystemError('D', 0x20);
            return -1;
        }
    }
    return status;
}

/* name matches pattern, '?' matching any character */
int func_BFC08020(char *name, char *pat)
{
    while (*name != '\0') {
        if (*pat != '?' && *name != *pat)
            return 0;
        pat++;
        name++;
    }
    if (*name == *pat || *pat == '?')
        return 1;
    return 0;
}

struct DIRENTRY *dev_cd_nextfile(struct FCB *fcb, struct DIRENTRY *d)
{
    int i;
    long id;

    if (CdGetStatus() & 0x10) {
        id = D_A0009D7C;
        if (func_BFC07410() == 0) {
            D_A000B9B4 = 16;
            return NULL;
        }
        if (id != D_A0009D7C) {
            D_A000B9B4 = 16;
            D_A0009D7C = id;
            return NULL;
        }
    }
    if (D_A0009E0C == 0 && D_A0009E08 != D_A0009E14)
        return NULL;
    D_A0009E0C = 0;
    if ((i = func_BFC083CC(D_A0009E10 + 1, D_A0009E98)) == -1) {
        D_A000B9B4 = 2;
        return NULL;
    }
    D_A0009E10 = i;
    d->attr = 0;
    d->head = D_A00091F0[i].lba;
    d->size = D_A00091F0[i].size;
    strcpy(d->name, D_A00091F0[i].name);
    return d;
}

struct DIRENTRY *dev_cd_firstfile(struct FCB *fcb, char *pattern, struct DIRENTRY *d)
{
    struct DIRENTRY *r;
    char *p, *q;
    int unused[2];

    if (func_BFC07410() == 0) {
        D_A000B9B4 = 16;
        return NULL;
    }
    p = pattern;
    q = D_A0009E98;
    if (strlen(pattern) == 0) {
        while (q < D_A0009E98 + 20)
            *q++ = '?';
    } else {
        while (*p != '\0') {
            if (*p == '*')
                break;
            *q++ = toupper(*p++);
        }
        if (*p == '*')
            while (q < D_A0009E98 + 20)
                *q++ = '?';
    }
    *q = '\0';
    D_A0009E10 = 0;
    D_A0009E0C = 1;
    r = dev_cd_nextfile(fcb, d);
    D_A0009E14 = D_A0009E08;
    return r;
}

int dev_cd_chdir(struct FCB *fcb, char *path)
{
    char *p, *q;

    p = path;
    q = D_A0009D80;
    while (*p != '\0')
        *q++ = toupper(*p++);
    *q = '\0';
    func_BFC07410();
}

/* look up name (relative to the current directory); index into D_A00091F0 or -1 */
/* NON_MATCHING: n = D_A0009E04 loads via $v0 + move instead of straight into $s1 */
int func_BFC083CC(int start, char *name)
{
    char *p;
    char *q;
    struct cddir *e;
    int unused[3];
    char elem[20];
    int dir;
    int i;
    int n;

    if (*name != '\\') {
        strcpy(D_A0009E18, D_A0009D80);
        strcat(D_A0009E18, "\\");
        strcat(D_A0009E18, name);
    } else {
        strcpy(D_A0009E18, name);
    }
    elem[0] = '\0';
    p = D_A0009E18 + 1;
    dir = 1;
    for (i = 0; i < 8; i++) {
        q = elem;
        while (*p != '\\' && *p != '\0')
            *q++ = *p++;
        if (*p == '\0')
            break;
        p++;
        *q = '\0';
        if ((dir = func_BFC07664(dir, elem)) == -1) {
            elem[0] = '\0';
            break;
        }
    }
    if (i >= 8)
        return -1;
    if (elem[0] == '\0')
        return -1;
    *q = '\0';
    if (func_BFC07700(dir) == 0)
        return -1;
    n = D_A0009E04;
    for (i = start; i < n; i++) {
        e = &D_A00091F0[i];
        if (func_BFC08020(e->name, elem)) {
            D_A0009E10 = i;
            return i;
        }
    }
    return -1;
}

extern struct DCB D_BFC0E2F0, D_BFC0E350;

void AddCDROMDevice(void)
{
    B_AddDrv(&D_BFC0E2F0);
}

/* no return value on success (falls off the end) */
int func_BFC085D4(void)
{
    int i;

    ExitCriticalSection();
    i = 9;
    while (func_BFC0DC50() == 0)
        if (--i <= 0)
            break;
    if (i <= 0) {
        SystemError('D', 0x29);
        return -1;
    }
    while (i > 0) {
        if (B_TestEvent(D_A000B9BC) == 1)
            break;
        if (B_TestEvent(D_A000B9C8) == 1) {
            SystemError('D', 0x2A);
            break;
        }
    }
}

void add_nullcon_driver(void)
{
    B_AddDrv(&D_BFC0E350);
}

struct DCB D_BFC0E2F0 = {
    "cdrom", 0x14, 0x800, "CD-ROM",
    func_BFC06FDC, dev_cd_open, func_BFC06FDC, dev_cd_close, func_BFC06FDC, dev_cd_read,
    func_BFC06FDC, func_BFC06FDC, func_BFC06FDC,
    dev_cd_firstfile, dev_cd_nextfile, func_BFC06FDC, dev_cd_chdir, func_BFC06FDC,
    (int (*)())_96_remove, func_BFC06FDC,
};

struct DCB D_BFC0E350 = {
    "tty", 1, 1, "CONSOLE",
    func_BFC06FDC, func_BFC06FDC, func_BFC06FDC, func_BFC06FDC, func_BFC06FDC, func_BFC06FDC,
    func_BFC06FDC, func_BFC06FDC, func_BFC06FDC,
    (struct DIRENTRY *(*)())func_BFC06FDC, (struct DIRENTRY *(*)())func_BFC06FDC, func_BFC06FDC,
    func_BFC06FDC, func_BFC06FDC, func_BFC06FDC, func_BFC06FDC,
};
