/*
 * CD file system + nullcon DCBs; needs -signed and owns
 * its .data (strings, then the two DCBs with their names after them).
 * Open: cdfs_read_pvd (constant-1 register sharing), cdfs_load_dir, dev_cd_open (5, tail
 * scheduling), CdReadSector, dev_cd_nextfile (ROM recomputes i*24 for the name),
 * dev_cd_firstfile, cdfs_lookup.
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
extern int A_85(void);
extern int dev_ok();             /* return 0 */
#ifdef BIOS_DTLH2000
/* SPU registers (control, main volume, CD volume): unreferenced, the first data of this file */
static volatile unsigned short *spu_ctrl_reg = (unsigned short *)0x1F801DAA;
static volatile unsigned short *spu_mvol_reg = (unsigned short *)0x1F801D80;
static volatile unsigned short *spu_cdvol_reg = (unsigned short *)0x1F801DB0;
/* the DTL-H2000's cdfs.c sets up the CD interrupt handlers itself and calls the driver directly */
struct INTRQ {
    struct INTRQ *next;
    int (*func2)();
    int (*func1)();
    int pad;
};
extern int printf();
extern void C_SysEnqIntRP(int prio, struct INTRQ *q);
extern void C_SysDeqIntRP(int prio, struct INTRQ *q);
extern void CdromIoIrqFunc1(), CdromIoIrqFunc2(), CdromDmaIrqFunc1(), CdromDmaIrqFunc2();
extern int CdAsyncSeekL(unsigned char *msf);
extern int CdAsyncReadSector(int count, void *buf, int mode);
extern int CdAsyncGetStatus(unsigned char *status);
extern int CdInitSubFunc(void);
void _96_remove(void);
#endif

extern struct cddir cd_dir[40];     /* current directory */
extern struct cdpath cd_path_table[45];    /* path table */
extern long cd_path_table_size;                 /* path table size */
extern long cd_path_table_lba;                 /* path table LBA */
extern long cd_root_lba;                 /* root directory LBA */
extern long cd_disk_id;                 /* disk id: volume size ^ path table checksum */
extern char cd_cwd[128];            /* current directory name */
extern int cd_path_entries;                  /* path table entries */
/* this file's .bss (0xA0009E00); cd_path_entries, cd_dir_loaded and cd_ff_active are used through
 * their extern names */
static int cd_path_entries_space;                    /* cd_path_entries */
static int cd_dir_entries;                  /* directory entries (file-static: 0xA0009E04) */
#ifdef BIOS_DTLH2000
/* the rest of this file's .bss, used through the extern names below (cd_dir_loaded ..
 * cd_ff_pattern), then the CD interrupt handlers' queue entries */
static char cdfs_bss[0x120];
static struct INTRQ cd_intrq[2];   /* CD, DMA */
#endif
extern int cd_dir_loaded;                  /* directory loaded in cd_dir */
extern int cd_ff_active;                  /* firstfile in progress */
extern int cd_last_found;                  /* last file found */
extern int cd_ff_dir;                  /* directory of firstfile */
extern char cd_full_path[128];            /* full path */
extern char cd_ff_pattern[20];             /* firstfile pattern */
extern char cd_sector_buf[0x800];          /* sector buffer */
extern int cd_errno;                  /* errno */
extern long cd_ev_ready, cd_ev_complete, cd_ev_end, cd_ev_error, cd_ev_timeout;   /* CD events */

int cdfs_read_pvd(void);
int CdReadSector(int count, int sector, void *buf);
int CdGetStatus(void);
int cdfs_lookup(int start, char *name);

void cd_open_events(void)
{
#ifdef BIOS_DTLH2000
    static struct INTRQ *q;

    _96_remove();
    q = cd_intrq;
    q->next = NULL;
    q->func2 = (int (*)())CdromIoIrqFunc2;
    q->func1 = (int (*)())CdromIoIrqFunc1;
    C_SysEnqIntRP(0, q);
    q++;
    q->next = NULL;
    q->func2 = (int (*)())CdromDmaIrqFunc2;
    q->func1 = (int (*)())CdromDmaIrqFunc1;
    C_SysEnqIntRP(0, q);
#else
    A_EnqueueCdIntr();
#endif
    cd_ev_ready = B_OpenEvent(0xF0000003, 0x10, 0x2000, 0);
    cd_ev_complete = B_OpenEvent(0xF0000003, 0x20, 0x2000, 0);
    cd_ev_end = B_OpenEvent(0xF0000003, 0x40, 0x2000, 0);
    cd_ev_error = B_OpenEvent(0xF0000003, 0x80, 0x2000, 0);
    cd_ev_timeout = B_OpenEvent(0xF0000003, 0x8000, 0x2000, 0);
    B_EnableEvent(cd_ev_ready);
    B_EnableEvent(cd_ev_complete);
    B_EnableEvent(cd_ev_end);
    B_EnableEvent(cd_ev_error);
    B_EnableEvent(cd_ev_timeout);
    ExitCriticalSection();
#ifndef BIOS_DTLH2000
    cd_cwd[0] = '\0';
#endif
}

void _96_remove(void)
{
    EnterCriticalSection();
    B_CloseEvent(cd_ev_ready);
    B_CloseEvent(cd_ev_complete);
    B_CloseEvent(cd_ev_end);
    B_CloseEvent(cd_ev_error);
    B_CloseEvent(cd_ev_timeout);
#ifdef BIOS_DTLH2000
    {
        static struct INTRQ *q;

        q = cd_intrq;
        C_SysDeqIntRP(0, q);
        q++;
        C_SysDeqIntRP(0, q);
    }
#else
    A_DequeueCdIntr();
#endif
}

void cd_init(void)
{
    cd_open_events();
#ifdef BIOS_DTLH2000
    while (CdInitSubFunc() == 0)
        ;
#else
    while (A_CdInitSubFunc() == 0)
        ;
#endif
}

void cdfs_init(void)
{
    cd_init();
    bzero(&cd_path_table_size, 16);
}

void _96_init(void)
{
    volatile int i;

    cd_init();
    for (i = 0; i < 50000; i++)
        i = i;
    cdfs_read_pvd();
}

/* read the primary volume descriptor and the path table */
/* NON_MATCHING: 22/9. The four header stores are separate globals (each sw has its own lui, and
 * bzero(&cd_path_table_size, 16) is why they sit together). The ROM interleaves the buf[0x84]/
 * [0x50]/[0x8C] loads with the root-LBA shifts and passes the LBA register as a1 in the
 * CdReadSector delay slot. One-lining that block, starting from the root byte, and parking the
 * loads between the shifts all stay at 20-25 edits. 2026-11-30: all 24 orders of the four header
 * statements x root LBA in the global or a local x path-table LBA plain/local/volatile: best 9
 * edits/42 registers (root LBA in a local gives the ROM's load order, but in temps instead of the
 * ROM's in-place $v0). Staging the disk ID and path-table LBA in locals between the shifts
 * showed that the root and disk ID can share an address base, but still changed the call
 * setup and renumbered the later temporaries. */
int cdfs_read_pvd(void)
{
    unsigned char *p;
    struct cdpath *pt;
    long *w;
    int id, len;
    long v;
    unsigned short par;
    int unused[2];

    if (CdReadSector(1, 16, cd_sector_buf) != 1)
        return 0;
    if (strncmp(cd_sector_buf + 1, "CD001", 5) != 0)
        return 0;
    cd_path_table_size = *(long *)(cd_sector_buf + 0x84);
    cd_root_lba = ((unsigned char *)cd_sector_buf)[0xA1];
    cd_root_lba <<= 8;
    cd_root_lba += ((unsigned char *)cd_sector_buf)[0xA0];
    cd_root_lba <<= 8;
    cd_root_lba += ((unsigned char *)cd_sector_buf)[0x9F];
    cd_root_lba <<= 8;
    cd_root_lba += ((unsigned char *)cd_sector_buf)[0x9E];
    cd_disk_id = *(long *)(cd_sector_buf + 0x50);
    cd_path_table_lba = *(long *)(cd_sector_buf + 0x8C);
    if (CdReadSector(1, cd_path_table_lba, cd_sector_buf) != 1)
        return 0;
    for (w = (long *)cd_sector_buf; w < (long *)(cd_sector_buf + 0x800); w++)
        cd_disk_id ^= *w;
    p = (unsigned char *)cd_sector_buf;
    pt = cd_path_table;
    id = 1;
    while (p < (unsigned char *)(cd_sector_buf + 0x800) && id != 45) {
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
    cd_path_entries = id - 1;
    cd_dir_loaded = 0;
    return 1;
}

/* path table index (1-based) of directory name under parent, or -1 */
int cdfs_find_dir(int parent, char *name)
{
    struct cdpath *pt;
    int i;

    pt = cd_path_table;
    for (i = 0; i < cd_path_entries; i++) {
        if (parent == pt->parent && strcmp(name, pt->name) == 0)
            return i + 1;
        pt++;
    }
    return -1;
}

/* load directory id into cd_dir */
int cdfs_load_dir(int id)
{
    unsigned char *p;
    struct cddir *d;
    int n, len;
    long lba;
    int unused;

    if (id == cd_dir_loaded)
        return 1;
    if (CdReadSector(1, cd_path_table[id - 1].lba, cd_sector_buf) != 1)
        return -1;
    d = cd_dir;
    p = (unsigned char *)cd_sector_buf;
    n = 0;
    while (p < (unsigned char *)(cd_sector_buf + 0x800) && d < &cd_dir[40]) {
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
    cd_dir_loaded = id;
    cd_dir_entries = n;
    return 1;
}

int dev_cd_open(struct FCB *fcb, char *name, int mode)
{
    int i;
    char path[28];
    char *p, *q;

    if (CdGetStatus() & 0x10) {
        if (cdfs_read_pvd() == 0) {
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
    if ((i = cdfs_lookup(0, path)) == -1) {
        fcb->errno = 2;
        return -1;
    }
    fcb->lba = cd_dir[i].lba;
    fcb->size = cd_dir[i].size;
    fcb->diskid = cd_disk_id;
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
    if ((CdGetStatus() & 0x10) && cdfs_read_pvd() == 0) {
        fcb->errno = 16;
        return -1;
    }
    if (cd_disk_id != fcb->diskid) {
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

    if ((CdGetStatus() & 0x10) && cdfs_read_pvd() == 0) {
        cd_errno = 16;
        return -1;
    }
    if ((i = cdfs_lookup(0, name)) == 0) {
        cd_errno = 2;
        return -1;
    }
    return cd_dir[i].lba;
}

int CdReadSector(int count, int sector, void *buf)
{
    int unused1;
    unsigned char msf[3];
    int tries, i, r;
    int unused2;
#ifdef BIOS_DTLH2000
    int n;                      /* events seen */
#endif
    volatile int t;
#ifdef BIOS_DTLH2000

    tries = 0;
    sector += 150;
retry:
    if (tries++ >= 10)
        return -1;
    t = sector / 4500;
    msf[0] = t % 10 + (t / 10) * 16;
    sector -= t * 4500;
    t = sector / 75;
    msf[1] = t % 10 + (t / 10) * 16;
    t = sector - t * 75;
    msf[2] = t % 10 + (t / 10) * 16;
    while (CdAsyncSeekL(msf) == 0)
        ;
    for (;;) {
        if (B_TestEvent(cd_ev_complete) == 1)
            break;
        if (B_TestEvent(cd_ev_timeout) == 1) {
            printf(" ERROR\n");
            goto retry;
        }
    }
    i = 99999;
    n = 0;
    while ((r = CdAsyncReadSector(count, buf, 0x80)) == 0)
        if (--i <= 0)
            break;
    while (i > 0) {
        if (B_TestEvent(cd_ev_complete) == 1 && ++n >= 2) {     /* two events: completion */
            r = count;
            break;
        }
        if (B_TestEvent(cd_ev_ready) == 1 && ++n >= 2) {        /* or data ready */
            r = count;
            break;
        }
        if (B_TestEvent(cd_ev_timeout) == 1) {
            printf(" ERROR\n");
            goto retry;
        }
        if (B_TestEvent(cd_ev_error) == 1) {
            printf(" DATA END\n");
            return -1;
        }
    }
    return r;
#else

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
        if (B_TestEvent(cd_ev_complete) == 1)
            break;
        if (B_TestEvent(cd_ev_timeout) == 1) {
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
        if (B_TestEvent(cd_ev_complete) == 1) {
            r = count;
            break;
        }
        if (B_TestEvent(cd_ev_timeout) == 1) {
            SystemError('D', 0x16);
            goto retry;
        }
        if (B_TestEvent(cd_ev_error) == 1) {
            SystemError('D', 0x17);
            return -1;
        }
    }
    return r;
#endif
}

int CdGetStatus(void)
{
    unsigned char status;
    unsigned char r;
    int i;

    status = 0;
    i = 9;
#ifdef BIOS_DTLH2000
    while ((r = CdAsyncGetStatus(&status)) == 0)
        if (--i <= 0)
            break;
    while (i > 0) {
        if ((r = B_TestEvent(cd_ev_complete)) == 1)
            break;
        if ((r = B_TestEvent(cd_ev_timeout)) == 1) {
            printf(" ERROR\n");
            return -1;
        }
    }
#else
    while ((r = A_CdAsyncGetStatus(&status)) == 0)
        if (--i <= 0)
            break;
    if (i <= 0) {
        SystemError('D', 0x1F);
        return -1;
    }
    while (i > 0) {
        if ((r = B_TestEvent(cd_ev_complete)) == 1)
            break;
        if ((r = B_TestEvent(cd_ev_timeout)) == 1) {
            SystemError('D', 0x20);
            return -1;
        }
    }
#endif
    return status;
}

/* name matches pattern, '?' matching any character */
int cdfs_match_name(char *name, char *pat)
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
        id = cd_disk_id;
        if (cdfs_read_pvd() == 0) {
            cd_errno = 16;
            return NULL;
        }
        if (id != cd_disk_id) {
            cd_errno = 16;
            cd_disk_id = id;
            return NULL;
        }
    }
    if (cd_ff_active == 0 && cd_dir_loaded != cd_ff_dir)
        return NULL;
    cd_ff_active = 0;
    if ((i = cdfs_lookup(cd_last_found + 1, cd_ff_pattern)) == -1) {
        cd_errno = 2;
        return NULL;
    }
    cd_last_found = i;
    d->attr = 0;
    d->head = cd_dir[i].lba;
    d->size = cd_dir[i].size;
    strcpy(d->name, cd_dir[i].name);
    return d;
}

struct DIRENTRY *dev_cd_firstfile(struct FCB *fcb, char *pattern, struct DIRENTRY *d)
{
    struct DIRENTRY *r;
    char *p, *q;
    int unused[2];

    if (cdfs_read_pvd() == 0) {
        cd_errno = 16;
        return NULL;
    }
    p = pattern;
    q = cd_ff_pattern;
    if (strlen(pattern) == 0) {
        while (q < cd_ff_pattern + 20)
            *q++ = '?';
    } else {
        while (*p != '\0') {
            if (*p == '*')
                break;
            *q++ = toupper(*p++);
        }
        if (*p == '*')
            while (q < cd_ff_pattern + 20)
                *q++ = '?';
    }
    *q = '\0';
    cd_last_found = 0;
    cd_ff_active = 1;
    r = dev_cd_nextfile(fcb, d);
    cd_ff_dir = cd_dir_loaded;
    return r;
}

int dev_cd_chdir(struct FCB *fcb, char *path)
{
    char *p, *q;

    p = path;
    q = cd_cwd;
    while (*p != '\0')
        *q++ = toupper(*p++);
    *q = '\0';
    cdfs_read_pvd();
}

/* look up name (relative to the current directory); index into cd_dir or -1 */
int cdfs_lookup(int start, char *name)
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
        strcpy(cd_full_path, cd_cwd);
        strcat(cd_full_path, "\\");
        strcat(cd_full_path, name);
    } else {
        strcpy(cd_full_path, name);
    }
    elem[0] = '\0';
    p = cd_full_path + 1;
    dir = 1;
    for (i = 0; i < 8; i++) {
        q = elem;
        while (*p != '\\' && *p != '\0')
            *q++ = *p++;
        if (*p == '\0')
            break;
        p++;
        *q = '\0';
        if ((dir = cdfs_find_dir(dir, elem)) == -1) {
            elem[0] = '\0';
            break;
        }
    }
    if (i >= 8)
        return -1;
    if (elem[0] == '\0')
        return -1;
    *q = '\0';
    if (cdfs_load_dir(dir) == 0)
        return -1;
    n = cd_dir_entries;
    for (i = start; i < n; i++) {
        e = &cd_dir[i];
        if (cdfs_match_name(e->name, elem)) {
            cd_last_found = i;
            return i;
        }
    }
    return -1;
}

#ifdef BIOS_DTLH2000
struct DCB cdrom_dcb = {
    "cdrom", 0x14, 0x800, "CD-ROM",
    dev_ok, dev_cd_open, dev_ok, dev_cd_close, dev_ok, dev_cd_read,
    dev_ok, dev_ok, dev_ok,
    dev_cd_firstfile, dev_cd_nextfile, dev_ok, dev_cd_chdir, dev_ok,
    (int (*)())_96_remove, dev_ok,
};
#else
extern struct DCB cdrom_dcb;
#endif

void AddCDROMDevice(void)
{
    B_AddDrv(&cdrom_dcb);
}

/* no return value on success (falls off the end) */
int cdfs_wait_ready(void)
{
    int i;

    ExitCriticalSection();
#ifdef BIOS_DTLH2000
    printf("\nCdStop() ... ");
    i = 9;
    while (A_85() == 0)
        if (--i <= 0)
            break;
    while (i > 0) {
        if (B_TestEvent(cd_ev_complete) == 1) {
            printf(" COMPLETE\n");
            break;
        }
        if (B_TestEvent(cd_ev_timeout) == 1) {
            printf(" ERROR\n");
            break;
        }
    }
#else
    i = 9;
    while (A_85() == 0)
        if (--i <= 0)
            break;
    if (i <= 0) {
        SystemError('D', 0x29);
        return -1;
    }
    while (i > 0) {
        if (B_TestEvent(cd_ev_complete) == 1)
            break;
        if (B_TestEvent(cd_ev_timeout) == 1) {
            SystemError('D', 0x2A);
            break;
        }
    }
#endif
}


#ifndef BIOS_DTLH2000   /* defined before AddCDROMDevice on the DTL-H2000 */
struct DCB cdrom_dcb = {
    "cdrom", 0x14, 0x800, "CD-ROM",
    dev_ok, dev_cd_open, dev_ok, dev_cd_close, dev_ok, dev_cd_read,
    dev_ok, dev_ok, dev_ok,
    dev_cd_firstfile, dev_cd_nextfile, dev_ok, dev_cd_chdir, dev_ok,
    (int (*)())_96_remove, dev_ok,
};
#endif
