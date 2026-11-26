/*
 * WIP: replaces asm/rom/text_8720.s (memory card file system; needs -signed) and owns its .data
 * (unreferenced 5-word table, the "bu" DCB, test strings).
 * 46/56 match (genuine BIOS compiler, -O2 -G 0 -signed). Remaining: func_BFC08B3C, func_BFC08FFC,
 * func_BFC09598, func_BFC09720 (4 off), dev_card_open, func_BFC0A754 (6 off), dev_card_erase,
 * dev_card_undelete, func_BFC0B170, func_BFC0B648 (completion state machine, jump table at 0xDC90).
 */
#include "common.h"

/* Memory card file system ("bu" device). */

struct DIRENTRY {
    char name[20];
    long attr, size;
    struct DIRENTRY *next;
    long head;
    char system[4];
};

struct FCB;

struct cardent {                /* directory frame, 0x20 bytes kept per entry */
    unsigned long attr;         /* 0xA0 free, 0x51 first block, ... */
    long size;
    unsigned short next;
    char name[22];
};

extern int printf();
extern void bzero(void *p, int n);
extern void *memcpy(void *dst, void *src, int n);
extern int B__card_read(int chan, int sector, void *buf);
extern int B__card_write(int chan, int sector, void *buf);
extern void B__new_card(void);
extern int B__card_info_subfunc(int chan);
extern int B__card_chan(void);

struct DCB {
    char *name;
    long flags, ssize;
    char *desc;
    int (*init)(), (*open)(), (*inout)(), (*close)(), (*ioctl)(), (*read)(), (*write)();
    int (*erase)(), (*undelete)();
    struct DIRENTRY *(*firstfile)(), *(*nextfile)();
    int (*format)(), (*chdir)(), (*rename)(), (*remove)(), (*testdevice)();
};

extern int B_AddDrv(struct DCB *dcb);
extern void B_InitCARD2(int pad_enable);
extern void B_StartCARD2(void);
extern void B_UnDeliverEvent(unsigned long class, long spec);
extern int B_open(char *name, int mode);
extern int B_close(int fd);
extern int B_read(int fd, void *buf, int n);
extern int B_write(int fd, void *buf, int n);
extern int B_cd(char *path);
extern int B_getchar(void);
extern int rand(void);
extern int setjmp(void *buf);
extern int func_BFC06FDC();

extern volatile long D_A000B9D0[5];          /* card event flags */
extern long D_A0009F28[2];
extern long D_A0009F30[2];
extern void B_DeliverEvent(unsigned long class, long spec);
extern long D_A0009F50[2];         /* async: next sector */
extern long D_A0009F58[2];         /* async: sectors left */
extern struct FCB *D_A0009F70[2];  /* async: file */
extern unsigned char *D_A0009F78[2];   /* async: buffer */
extern short D_A0009F88[2];        /* async: sector being written */
extern long D_A0009F60[2];         /* async: replacement slot */
extern long D_A0009F68[2];         /* async: sector being replaced */
extern long D_A0009F80[2];
extern struct cardent D_A000BA88[2][15];
extern struct cardent D_A000BC68[2][15];
extern unsigned char D_A000BE48[2][128];   /* sector buffers */
extern long D_A000B9E8[2][20];      /* broken-sector list */
/* file-local in the original: as1 only shares the `lui $at` of adjacent stores for a symbol defined in
   its own unit (_bu_init, func_BFC088A0). Needs bss.yaml ownership when this file is linked. */
static long D_A0009F20[2];         /* async operation state, per port */
extern long D_A0009F90;

void func_BFC0C354(void);
int func_BFC0A3D4(int port, int first, int n);
void func_BFC0BFF0(int port, long spec);
int func_BFC091CC(int chan, int sector, int n, unsigned char *buf);
int func_BFC092EC(int chan, int sector, int n, unsigned char *buf);
int func_BFC09598(int chan, int sector, unsigned char *buf);
int func_BFC0A754(int chan, int start, char *name);
int func_BFC098A8(int chan, long *attr);
extern void C_set_card_find_mode(int mode);
extern char *strncpy(char *dst, char *src, int n);
extern char *strcpy(char *dst, char *src);
extern int strlen(char *s);
extern int C_get_card_find_mode(void);
extern long D_A0009F8C;             /* last directory index found */
extern char D_A0009F98[20];         /* firstfile pattern */
int func_BFC0A43C(char *name, char *pat);

struct FCB {
    unsigned long status;
    long unit;
    char *taddr;
    unsigned long tlen, pos, flags, errno;
    void *dcb;
    unsigned long size, lba, fileid;
};
int _card_info(int chan);
extern void longjmp(void *jb, int v);
/* write n sectors, replacing sectors the card reports as broken */
int func_BFC092EC(int chan, int sector, int n, unsigned char *buf)
{
    int port, i, total, s, r;

    i = 0;
    total = 0;
    if (n > 0) {
        port = chan / 16;
        for (;;) {
            if ((s = func_BFC09540(port, sector)) == -1)
                s = sector;
            if (B__card_write(chan, s, buf) != 1)
                return 0;
            if ((r = func_BFC0895C()) == 4) {
                if ((s = func_BFC09540(port, sector - 1)) == -1)
                    s = sector - 1;
                if (func_BFC09598(chan, s, buf - 128) == 0) {
                    D_A0009F80[port] = 1;
                    return -1;
                }
            } else {
                if (r > 0) {
                    D_A0009F80[port] = r;
                    return -1;
                }
            }
            i++;
            buf += 128;
            total += 128;
            sector++;
            if (i == n)
                break;
        }
    }
    if (_card_info(chan) != 1)
        return 0;
    if ((r = func_BFC0895C()) == 4) {
        port = chan / 16;
        if ((s = func_BFC09540(port, sector - 1)) == -1)
            s = sector;                     /* sic: not sector - 1 */
        if (func_BFC09598(chan, s, buf - 128) == 0) {
            D_A0009F80[port] = 1;
            return -1;
        }
    }
    if (r > 0) {
        D_A0009F80[chan / 16] = r;
        return -1;
    }
    return total;
}

int func_BFC09540(int port, int sector);
int func_BFC09144(void);
int func_BFC09720(int chan, void *jb, int (*skip)(), long *arg);
void func_BFC0B394(void);
void func_BFC0B54C(void);
void func_BFC0B5A0(void);
void func_BFC0B5F4(void);
void func_BFC0B648(void);
int _bu_init(void);
int dev_card_open(), dev_card_close(), dev_card_read(), dev_card_write(), dev_card_erase();
int dev_card_undelete(), dev_card_format(), dev_card_rename();
struct DIRENTRY *dev_card_firstfile(), *dev_card_nextfile();
void func_BFC0994C(void);
void func_BFC0C1F4(void);
int func_BFC08B3C(int chan);
int func_BFC08FFC(int port, int n);
int func_BFC0B170(int chan);

/* frame checksum: XOR of the first 127 bytes == byte 127 */
int func_BFC08720(unsigned char *p)
{
    int sum;
    int i;

    sum = 0;
    for (i = 0; i < 127; i++)
        sum = (sum ^ *p++) & 0xFF;
    if (sum == *p)
        return 1;
    return 0;
}

void func_BFC087C4(unsigned char *p)
{
    int sum;
    int i;

    sum = 0;
    for (i = 0; i < 127; i++)
        sum = (sum ^ *p++) & 0xFF;
    *p = sum;
}

void func_BFC0884C(void)
{
    int i;

    for (i = 0; i < 5; i++)
        D_A000B9D0[i] = 0;
    func_BFC0C354();
}

void func_BFC088A0(void)
{
    int i;

    D_A0009F20[1] = 0;
    D_A0009F20[0] = 0;
    D_A0009F90 = 0;
    func_BFC0884C();
    for (i = 0; i < 15; i++) {
        bzero(&D_A000BA88[0][i], 0x20);
        bzero(&D_A000BC68[0][i], 0x20);
        D_A000BA88[0][i].attr = 0xA0;
        D_A000BA88[1][i].attr = 0xA0;
        D_A000BA88[0][i].next = 0xFFFF;
        D_A000BA88[1][i].next = 0xFFFF;
        D_A000BA88[0][i].size = 0;
        D_A000BA88[1][i].size = 0;
    }
}

void func_BFC08954(void)
{
}

/* wait for one of the five card events; returns which */
int func_BFC0895C(void)
{
    int i;

    for (;;) {
        for (i = 0; i < 5; i++) {
            if (D_A000B9D0[i] == 1) {
                func_BFC0884C();
                return i;
            }
        }
    }
}

int func_BFC089C0(int chan)
{
    unsigned char *buf;
    int i, r;

    buf = D_A000BE48[chan / 16];
    if (B__card_read(chan, 0, buf) == 1) {
        if ((r = func_BFC0895C()) == 0) {
            if (buf[0] != 'M' || buf[1] != 'C') {
                if (D_A0009F90 == 1)
                    return func_BFC0B170(chan);
            } else
                return 1;
        } else {
            if (r != 3)
                return 0;
            return func_BFC08B3C(chan);
        }
    }
    for (i = 0; i < 15; i++)
        bzero(&D_A000BA88[chan / 16][i], 0x20);
    for (i = 0; i < 20; i++)
        D_A000B9E8[chan / 16][i] = -1;
    return 0;
}

/* mount: read and check the header, directory and broken-sector list of a card */
/* NON_MATCHING: the ROM keeps chan in its stack home (6 saved registers); one word longer here */
int func_BFC08B3C(int chan)
{
    struct cardent *dir;
    int port, i, k;
    int next;
    long refs[15];

    B__new_card();
    port = chan / 16;
    dir = D_A000BA88[port];
    if (B__card_read(chan, 0, D_A000BE48[port]) != 1 || func_BFC09144() == 0)
        goto clear;
    if (D_A000BE48[port][0] != 'M' || D_A000BE48[port][1] != 'C') {
        if (D_A0009F90 == 1)
            return func_BFC0B170(chan);
        goto clear;
    }
    B__new_card();
    B__card_write(chan, 0x3F, D_A000BE48[port]);
    func_BFC09144();
    for (i = 0; i != 15; i++) {
        bzero(&dir[i], 0x20);
        dir[i].attr = 0xA0;
        dir[i].size = 0;
    }
    for (i = 0; i != 15; i++) {
        if (B__card_read(chan, i + 1, D_A000BE48[port]) != 1 || func_BFC09144() == 0)
            goto clear;
        if (func_BFC08720(D_A000BE48[port]) == 0)
            goto clear;
        memcpy(&dir[i], D_A000BE48[port], 0x20);
    }
    for (i = 0; i != 15; i++) {
        refs[i] = 0;
        if (func_BFC08FFC(port, i) == 1)
            refs[i] = 0x52;
    }
    for (i = 0; i < 15; i++)
        refs[i] = 0;
    for (i = 0; i < 15; i++) {
        if (dir[i].attr == 0x51 || dir[i].attr == 0xA1) {
            refs[i] = 1;
            next = dir[i].next;
            for (k = dir[i].size / 0x2000 - 1; k > 0 && next != 0xFFFF; k--) {
                refs[next]++;
                next = dir[next].next;
            }
        }
    }
    for (i = 0; i != 15; i++) {
        if (refs[i] == 0) {
            dir[i].size = 0;
            dir[i].attr = 0xA0;
            dir[i].next = 0xFFFF;
        }
    }
    for (i = 0; ; ) {
        if (B__card_read(chan, i + 0x10, D_A000BE48[port]) != 1 || func_BFC09144() == 0)
            goto clear;
        if (func_BFC08720(D_A000BE48[port]) == 0)
            goto clear;
        memcpy(&D_A000B9E8[port][i], D_A000BE48[port], 4);
        if (++i == 20)
            return 1;
    }
clear:
    for (i = 0; i != 15; i++)
        bzero(&dir[i], 0x20);
    for (i = 0; i < 20; i++)
        D_A000B9E8[port][i] = -1;
    return 0;
}

/* check the block chain of directory entry n; if it runs into another file's first block,
   free the whole chain and return 1 */
/* NON_MATCHING: register allocation / frame layout */
int func_BFC08FFC(int port, int n)
{
    struct cardent *dir, *e, *b;
    int want, ok, blocks, k;
    int first, next;

    dir = D_A000BA88[port];
    e = &dir[n];
    if ((unsigned char)e->attr == 0x51)
        want = 0xA0;
    else if ((unsigned char)e->attr == 0xA1)
        want = 0x50;
    else
        return 0;
    blocks = e->size / 0x2000 - 1;
    first = e->next;
    ok = 1;
    next = first;
    for (k = blocks; k > 0 && next != 0xFFFF; k--) {
        b = &dir[next];
        if (want == (b->attr & 0xF0)) {
            ok = 0;
            break;
        }
        next = b->next;
    }
    if (ok == 0) {
        e->name[0] = 0;
        e->attr = 0xA0;
        e->size = 0;
        e->next = 0xFFFF;
        next = first;
        for (k = blocks; k > 0 && next != 0xFFFF; k--) {
            b = &dir[next];
            next = b->next;
            b->attr = 0xA0;
            b->size = 0;
            b->next = 0xFFFF;
        }
        return 1;
    }
    return 0;
}

/* wait for card event 0 (done: 1) or 1..4 (error: 0) */
int func_BFC09144(void)
{
    int i;

    for (;;) {
        if (D_A000B9D0[0] == 1) {
            func_BFC0884C();
            return 1;
        }
        for (i = 1; i < 5; i++) {
            if (D_A000B9D0[i] == 1) {
                func_BFC0884C();
                return 0;
            }
        }
    }
}

/* read n sectors starting at sector into buf (remapping broken sectors) */
int func_BFC091CC(int chan, int sector, int n, unsigned char *buf)
{
    int port, i, total, s;

    i = 0;
    total = 0;
    port = chan / 16;
    while (i < n) {
        if ((s = func_BFC09540(port, sector)) == -1)
            s = sector;
        if (B__card_read(chan, s, buf) != 1)
            return 0;
        if ((s = func_BFC0895C()) != 0) {
            D_A0009F80[port] = s;
            return total;
        }
        i++;
        buf += 128;
        total += 128;
        sector++;
    }
    return total;
}

/* replacement sector for a broken one, or -1 */
int func_BFC09540(int port, int sector)
{
    long *p;
    int i;

    sector = (short)sector;
    p = D_A000B9E8[port];
    for (i = 0; i < 20; i++, p++)
        if (sector == *p)
            return i + 0x24;
    return -1;
}

/* allocate a replacement for broken sector `sector`, write buf there, record it */
/* NON_MATCHING: register allocation / frame layout */
int func_BFC09598(int chan, int sector, unsigned char *buf)
{
    unsigned char *tmp;
    int i;

    i = 0;
    for (;;) {
        do {
            if (D_A000B9E8[chan / 16][i] == -1)
                break;
        } while (++i != 20);
        if (i >= 20)
            return 0;
        D_A000B9E8[chan / 16][i] = -2;
        if (B__card_write(chan, i + 0x24, buf) == 1 && func_BFC09144() != 0)
            break;
        i = 0;
    }
    D_A000B9E8[chan / 16][i] = sector;
    tmp = D_A000BE48[chan / 16];
    bzero(tmp, 128);
    memcpy(tmp, &D_A000B9E8[chan / 16][i], 4);
    func_BFC087C4(tmp);
    if (B__card_write(chan, i + 0x10, tmp) != 1)
        return 0;
    return func_BFC09144();
}

/* write back the directory frames for which skip(attr[i]) is false */
/* NON_MATCHING: register allocation / frame layout */
int func_BFC09720(int chan, void *jb, int (*skip)(), long *attr)
{
    unsigned char *buf;
    int port, i, next;

    for (i = 0; i != 15; ) {
        if (skip != NULL && (*skip)(attr[i]) != 0) {
            next = i + 1;
            i = next;
            continue;
        }
        port = chan / 16;
        buf = D_A000BE48[port];
        memcpy(buf, &D_A000BA88[port][i], 0x20);
        func_BFC087C4(buf);
        next = i + 1;
        if (B__card_write(chan, next, buf) != 1 || func_BFC09144() == 0)
            longjmp(jb, 1);
        i = next;
    }
    if (_card_info(chan) != 1 || func_BFC09144() == 0)
        longjmp(jb, 1);
    return 1;
}

int func_BFC09890(int attr)
{
    return attr != 0x52;
}

int func_BFC0989C(int attr)
{
    return attr != 0x51;
}

int func_BFC098A8(int chan, long *arg)
{
    long jb[12];

    if (setjmp(jb) == 0) {
        func_BFC09720(chan, jb, func_BFC09890, arg);
        func_BFC09720(chan, jb, func_BFC0989C, arg);
        return 0;
    }
    return 1;
}

int _bu_init(void)
{
    D_A0009F20[1] = 0;
    D_A0009F20[0] = 0;
    func_BFC088A0();
    func_BFC08B3C(0);
    func_BFC08B3C(0x10);
    return 0;
}

void func_BFC0994C(void)
{
    func_BFC0884C();
}

/* NON_MATCHING: register numbering; three words longer here */
int dev_card_open(struct FCB *f, char *name, int mode)
{
    int blocks, used, prev, n, first;
    long attr[15];
    struct cardent *e, *p;
    int port, nfree, i;

    port = f->unit / 16;
    f->errno = 16;
    if (D_A0009F20[port] != 0)
        return 1;
    func_BFC0884C();
    if ((mode & 0x8000) != 0x8000 && func_BFC089C0(f->unit) == 0)
        return 1;
    if ((mode & 0x200) == 0x200) {          /* create */
        C_set_card_find_mode(0);
        if ((n = func_BFC0A754(f->unit, 0, name)) != -1) {
            f->errno = 17;
            return 1;
        }
        for (i = 0, e = D_A000BA88[port], nfree = 0; i < 15; i++, e++) {
            attr[i] = 0;
            if ((e->attr & 0xF0) == 0xA0)
                nfree++;
        }
        f->size = ((mode >> 16) & 0xFFFF) << 13;
        if ((nfree << 13) >= f->size) {
            blocks = f->size >> 13;
            if (f->size & 0x1FFF)
                blocks++;
            used = 0;
            for (i = 0, e = D_A000BA88[port]; i != 15; e++) {
                if ((e->attr & 0xF0) == 0xA0) {
                    if (used == 0) {
                        e->attr = 0x51;
                        prev = i;
                        e->size = f->size;
                        first = i;
                        strncpy(e->name, name, 20);
                        n = i;
                        attr[i] = 0x51;
                    } else {
                        D_A000BA88[port][prev].next = i;
                        prev = i;
                        e->attr = 0x52;
                        if (attr[i] != 0x51)
                            attr[i] = 0x52;
                    }
                    used++;
                    i++;
                    if (used >= blocks) {
                        e->next = 0xFFFF;
                        if (used >= 2)
                            e->attr = 0x53;
                        if (func_BFC098A8(f->unit, attr) != 0) {
                            do {                /* sic: reads back the 0xFFFF it just wrote */
                                p = &D_A000BA88[port][first];
                                p->next = 0xFFFF;
                                first = p->next;
                                p->attr = 0xA0;
                                p->size = 0;
                            } while (first != 0);
                            f->errno = 16;
                            return 1;
                        }
                        break;
                    }
                } else {
                    i++;
                }
            }
        } else {
            f->errno = 28;
            return 1;
        }
    } else {
        C_set_card_find_mode(0);
        if ((n = func_BFC0A754(f->unit, 0, name)) == -1) {
            f->errno = 2;
            return 1;
        }
    }
    f->lba = n;
    f->pos = 0;
    f->errno = 0;
    f->size = D_A000BA88[port][n].size;
    return 0;
}

int dev_card_close(struct FCB *f)
{
    if (D_A0009F20[f->unit / 16] != 0)
        return 1;
    func_BFC0884C();
    return 0;
}

int dev_card_read(struct FCB *f, unsigned char *buf, int n)
{
    int port;
    int sector;
    int done;
    int k;
    int s;
    int total;
    int r;

    f->errno = 16;
    port = f->unit / 16;
        if (D_A0009F20[port] != 0)
        return -1;
    func_BFC0884C();
    if (f->pos & 0x7F) {
        f->errno = 22;
        return -1;
    }
    if (f->pos >= f->size) {
        f->errno = 22;
        return -1;
    }
    total = n;
    done = 0;
    sector = f->pos >> 7;
    n = n / 128;
    if ((f->status & 0x8000) == 0x8000) {   /* asynchronous */
        if (D_A0009F20[port] != 0)
            return -1;
        D_A0009F20[port] = 2;
        D_A0009F50[port] = sector;
        D_A0009F58[port] = n;
        D_A0009F78[port] = buf;
        D_A0009F70[port] = f;
        func_BFC0884C();
        if (n == 0) {
            f->errno = 0;
            D_A000B9D0[0] = 1;
            func_BFC0BFF0(port, 4);
            return 0;
        }
        s = func_BFC0A3D4(port, D_A0009F70[port]->lba, D_A0009F50[port]);
        if ((r = func_BFC09540(port, s)) == -1)
            r = s;
        f->errno = 16;
        if (B__card_read(f->unit, r, buf) != 1)
            return -1;
        f->errno = 0;
        return 0;
    }
    while (n > 0) {
        if (64 - sector % 64 < n)
            k = 64 - sector % 64;
        else
            k = n;
        if (func_BFC091CC(f->unit, func_BFC0A3D4(port, f->lba, sector), k, buf) != k << 7) {
            n -= k;
            break;
        }
        n -= k;
        sector += k;
        buf += k << 7;
        done += k;
    }
    f->pos += done << 7;
    f->errno = 0;
    D_A0009F20[port] = 0;
    if (total == done << 7)
        return total;
    return -D_A0009F80[port];
}

int dev_card_write(struct FCB *f, unsigned char *buf, int n)
{
    int port;
    int sector;
    int done;
    int k;
    int s;
    int total;
    int r;

    f->errno = 16;
    port = f->unit / 16;
    if (D_A0009F20[port] != 0)
        return -1;
    func_BFC0884C();
    if (f->pos & 0x7F) {
        f->errno = 22;
        return -1;
    }
    if (f->pos >= f->size) {
        f->errno = 22;
        return -1;
    }
    total = n;
    done = 0;
    sector = f->pos >> 7;
    n = n / 128;
    if ((f->status & 0x8000) == 0x8000) {   /* asynchronous */
        if (D_A0009F20[port] != 0)
            return -1;
        D_A0009F20[port] = 3;
        D_A0009F50[port] = sector;
        D_A0009F58[port] = n;
        D_A0009F78[port] = buf;
        D_A0009F70[port] = f;
        func_BFC0884C();
        if (n == 0) {
            f->errno = 0;
            D_A000B9D0[0] = 1;
            func_BFC0BFF0(port, 4);
            return 0;
        }
        s = func_BFC0A3D4(port, D_A0009F70[port]->lba, D_A0009F50[port]);
        if ((r = func_BFC09540(port, s)) == -1)
            r = s;
        D_A0009F88[port] = r;
        f->errno = 16;
        if (B__card_write(f->unit, r, buf) != 1)
            return -1;
        f->errno = 0;
        return 0;
    }
    while (n > 0) {
        if (64 - sector % 64 < n)
            k = 64 - sector % 64;
        else
            k = n;
        if (func_BFC092EC(f->unit, func_BFC0A3D4(port, f->lba, sector), k, buf) != k << 7) {
            n -= k;
            break;
        }
        n -= k;
        sector += k;
        buf += k << 7;
        done += k;
    }
    f->pos += done << 7;
    f->errno = 0;
    D_A0009F20[port] = 0;
    if (total == done << 7)
        return total;
    return -D_A0009F80[port];
}

/* card sector of the file sector `sector` in the file starting at directory block `block` */
int func_BFC0A3D4(int port, int block, int sector)
{
    while (sector >= 64) {
        block = D_A000BA88[port][block].next;
        sector -= 64;
        if (block == 0xFFFF)
            return -1;
    }
    return (block << 6) + sector + 64;
}

/* name matches pattern, '?' matching any character */
int func_BFC0A43C(char *name, char *pat)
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

/* directory index of the first file from `start` matching name (deleted files if find mode) */
/* NON_MATCHING: register allocation / frame layout */
int func_BFC0A754(int chan, int start, char *name)
{
    struct cardent *dir, *e;

    dir = D_A000BA88[chan / 16];
    for (; start < 15; start++) {
        e = &dir[start];
        if (C_get_card_find_mode() == 0) {
            if (e->attr == 0x51) {
                if (strlen(e->name) != 0 && func_BFC0A43C(e->name, name) != 0) {
                    D_A0009F8C = start;
                    return start;
                }
            }
        } else if (e->attr == 0xA1) {
            if (strlen(e->name) != 0 && func_BFC0A43C(e->name, name) != 0) {
                D_A0009F8C = start;
                return start;
            }
        }
    }
    return -1;
}

struct DIRENTRY *dev_card_nextfile(struct FCB *f, struct DIRENTRY *d)
{
    int chan;
    int i;

    chan = f->unit;
    if (D_A0009F20[chan / 16] != 0) {
        f->errno = 16;
        return NULL;
    }
    func_BFC0884C();
    if ((i = func_BFC0A754(chan, D_A0009F8C + 1, D_A0009F98)) == -1) {
        f->errno = 2;
        return NULL;
    }
    d->attr = D_A000BA88[chan / 16][i].attr & 0xF0;
    d->size = D_A000BA88[chan / 16][i].size;
    d->head = (i << 6) + 64;
    strcpy(d->name, D_A000BA88[chan / 16][i].name);
    f->errno = 0;
    return d;
}

struct DIRENTRY *dev_card_firstfile(struct FCB *f, char *pattern, struct DIRENTRY *d)
{
    int chan;
    char *p, *q;

    chan = f->unit;
    f->errno = 16;
    if (D_A0009F20[chan / 16] != 0)
        return NULL;
    func_BFC0884C();
    if (func_BFC089C0(chan) == 0)
        return NULL;
    p = pattern;
    q = D_A0009F98;
    if (strlen(pattern) == 0) {
        while (q < D_A0009F98 + 20)
            *q++ = '?';
    } else {
        while (*p != '\0') {
            if (*p == '*')
                break;
            *q++ = *p++;
        }
        if (*p == '*')
            while (q < D_A0009F98 + 20)
                *q++ = '?';
    }
    *q = '\0';
    D_A0009F8C = -1;
    return dev_card_nextfile(f, d);
}

/* NON_MATCHING: register allocation / frame layout */
int dev_card_erase(struct FCB *f, char *name)
{
    int n;
    int i;
    int k;
    int b;
    long attr[15];
    int port;
    int chan;

    chan = f->unit;
    f->errno = 16;
    port = chan / 16;
    if (D_A0009F20[port] != 0)
        return 1;
    func_BFC0884C();
    if (func_BFC089C0(chan) == 0)
        return 1;
    C_set_card_find_mode(0);
    if ((n = func_BFC0A754(chan, 0, name)) == -1) {
        f->errno = 2;
        return 1;
    }
    for (i = 0; i < 15; i++)
        attr[i] = 0;
    D_A000BA88[port][n].attr = 0xA1;
    attr[n] = 0x51;
    k = D_A000BA88[port][n].size / 0x2000 - 1;
    b = D_A000BA88[port][n].next;
    while (k > 0 && (n = D_A000BA88[port][b].next) != 0xFFFF && D_A000BA88[port][b].attr == 0x52) {
        D_A000BA88[port][b].attr = 0xA2;
        attr[b] = 0x52;
        k--;
        b = n;
    }
    if (k > 0 && D_A000BA88[port][b].next == 0xFFFF && D_A000BA88[port][b].attr == 0x53) {
        D_A000BA88[port][b].attr = 0xA3;
        attr[b] = 0x52;
    }
    if (func_BFC098A8(chan, attr) != 0) {
        for (i = 0; i != 15; i++) {
            if (attr[i] != 0) {
                D_A000BA88[port][i].size = 0;
                D_A000BA88[port][i].next = 0xFFFF;
                D_A000BA88[port][i].attr = 0xA0;
            }
        }
        f->errno = 16;
        return 1;
    }
    f->errno = 0;
    return 0;
}

int dev_card_rename(struct FCB *f, char *old, struct FCB *f2, char *new)
{
    int port;
    int n;
    long attr[15];
    int chan;
    int i;

    chan = f->unit;
    f->errno = 16;
    port = chan / 16;
    if (D_A0009F20[port] != 0)
        return 1;
    func_BFC0884C();
    if (func_BFC089C0(chan) == 0)
        return 1;
    C_set_card_find_mode(0);
    if (func_BFC0A754(chan, 0, new) != -1) {
        f->errno = 17;
        return 1;
    }
    if ((n = func_BFC0A754(chan, 0, old)) == -1) {
        f->errno = 2;
        return 1;
    }
    for (i = 0; i < 15; i++)
        attr[i] = 0;
    strcpy(D_A000BA88[port][n].name, new);
    attr[n] = 0x51;
    if (func_BFC098A8(chan, attr) != 0) {
        strcpy(D_A000BA88[port][n].name, old);
        f->errno = 16;
        return 1;
    }
    f->errno = 0;
    return 0;
}

/* NON_MATCHING: register allocation / frame layout */
int dev_card_undelete(struct FCB *f, char *name)
{
    int i;
    int blk;
    int n;
    int next;
    long attr[15];
    int port;
    int chan;
    int k;

    chan = f->unit;
    f->errno = 16;
    port = chan / 16;
    if (D_A0009F20[port] != 0)
        return 1;
    func_BFC0884C();
    if (func_BFC089C0(chan) == 0)
        return 1;
    C_set_card_find_mode(0);
    if (func_BFC0A754(chan, 0, name) != -1) {
        f->errno = 17;
        return 1;
    }
    C_set_card_find_mode(1);
    n = func_BFC0A754(chan, 0, name);
    C_set_card_find_mode(0);
    if (n != -1) {
        if (D_A000BA88[port][n].attr == 0xA1) {
            /* walk to the end of the deleted chain */
            blk = n;
            if (D_A000BA88[port][n].next != 0xFFFF) {
                blk = D_A000BA88[port][n].next;
                k = D_A000BA88[port][n].size / 0x2000 - 1;
                while (k > 0 && (next = D_A000BA88[port][blk].next) != 0xFFFF && D_A000BA88[port][blk].attr == 0xA2) {
                    k--;
                    blk = next;
                }
            }
            if (D_A000BA88[port][blk].attr == 0xA1 || D_A000BA88[port][blk].attr == 0xA3) {
                k = D_A000BA88[port][n].size / 0x2000 - 1;
                for (i = 0; i < 15; i++)
                    attr[i] = 0;
                D_A000BA88[port][n].attr = 0x51;
                attr[n] = 0x51;
                blk = D_A000BA88[port][n].next;
                while (k > 0 && blk != 0xFFFF && D_A000BA88[port][blk].attr == 0xA2) {
                    D_A000BA88[port][blk].attr = 0x52;
                    attr[blk] = 0x52;
                    blk = D_A000BA88[port][blk].next;
                    k--;
                }
                if (k > 0 && blk != 0xFFFF) {
                    if (D_A000BA88[port][blk].attr == 0xA3) {
                        D_A000BA88[port][blk].attr = 0x53;
                        attr[blk] = 0x52;
                    }
                }
                if (func_BFC098A8(chan, attr) != 0) {
                    for (i = 0; i != 15; i++) {
                        if (attr[i] != 0) {
                            D_A000BA88[port][i].size = 0;
                            D_A000BA88[port][i].next = 0xFFFF;
                            D_A000BA88[port][i].attr = 0xA0;
                        }
                    }
                    f->errno = 16;
                    return 1;
                }
                f->errno = 0;
                return 0;
            }
        }
    }
    f->errno = 2;
    return 1;
}

int func_BFC0B0C4(struct FCB *f)
{
    f->errno = 0;
    return 0;
}

int dev_card_format(struct FCB *f)
{
    if (D_A0009F20[f->unit / 16] != 0) {
        f->errno = 16;
        return 1;
    }
    func_BFC0884C();
    if (func_BFC0B170(f->unit) == 0) {
        f->errno = 16;
        return 1;
    }
    f->errno = 0;
    return 0;
}

/* format: header frame "MC", 15 free directory frames, empty broken-sector list */
/* NON_MATCHING: register allocation / frame layout */
int func_BFC0B170(int chan)
{
    unsigned char *buf;
    struct cardent *e;
    int i;

    buf = D_A000BE48[chan / 16];
    bzero(buf, 128);
    buf[0] = 'M';
    buf[1] = 'C';
    func_BFC087C4(buf);
    B__new_card();
    if (B__card_write(chan, 0, buf) != 1)
        return 0;
    func_BFC09144();
    for (i = 0; i != 15; i++) {
        e = &D_A000BA88[chan / 16][i];
        bzero(e, 0x20);
        e->attr = 0xA0;
        e->size = 0;
        e->next = 0xFFFF;
        memcpy(buf, e, 0x20);
        func_BFC087C4(buf);
        if (B__card_write(chan, i + 1, buf) != 1)
            return 0;
        func_BFC0895C();
    }
    for (i = 0; i != 20; i++) {
        D_A000B9E8[chan / 16][i] = -1;
        memcpy(buf, &D_A000B9E8[chan / 16][i], 4);
        func_BFC087C4(buf);
        if (B__card_write(chan, i + 0x10, buf) != 1)
            return 0;
        func_BFC0895C();
    }
    return 1;
}

/* card event: write error (broken sector) during an async write */
void func_BFC0B394(void)
{
    int chan;
    int port;
    int r;
    int i;
    int state;
    long *list;

    chan = B__card_chan();
    port = chan / 16;
    if ((state = D_A0009F20[port]) == 0)
        return;
    if (state == 3 || state == 5 || state == 6) {
        D_A0009F20[port] = 5;
        i = func_BFC0A3D4(port, D_A0009F70[port]->lba, D_A0009F50[port] - 1);
        if ((r = func_BFC09540(port, i)) == -1)
            r = i;
        list = D_A000B9E8[port];
        i = 0;
        for (;;) {
            if (*list == -1)
                break;
            list++;
            if (++i == 20)
                break;
        }
        if (i < 20 && B__card_write(chan, i + 0x24, D_A0009F78[port] - 128) == 1) {
            *list = -2;
            D_A0009F60[port] = i;
            D_A0009F68[port] = r;
            D_A000B9D0[4] = 0;
            return;
        }
    }
    func_BFC0BFF0(port, 0x8000);
}

void func_BFC0B54C(void)
{
    int port;

    port = B__card_chan() / 16;
    if (D_A0009F20[port] != 0)
        func_BFC0BFF0(port, 0x100);
}

void func_BFC0B5A0(void)
{
    int port;

    port = B__card_chan() / 16;
    if (D_A0009F20[port] != 0)
        func_BFC0BFF0(port, 0x8000);
}

void func_BFC0B5F4(void)
{
    int port;

    port = B__card_chan() / 16;
    if (D_A0009F20[port] != 0)
        func_BFC0BFF0(port, 0x2000);
}

#define CARD_ERROR(port)                        \
    {                                           \
        D_A000B9D0[0] = 0;                      \
        D_A000B9D0[1] = 1;                      \
        func_BFC0BFF0(port, 0x8000);            \
    }

/* card event: sector transfer finished; advances the async operation of the port */
/* NON_MATCHING: structure mostly right; register allocation and a frame 8 bytes larger; three words shorter */
void func_BFC0B648(void)
{
    int next;
    unsigned char *buf;
    int chan, port, r, i, k;
    struct cardent *e;
    long refs[15];
    long *state;

    chan = B__card_chan();
    port = chan / 16;
    state = &D_A0009F20[port];
    if (*state == 0)
        return;
    switch (*state) {
    case 2:                     /* async read: next sector */
        if (--D_A0009F58[port] == 0) {
            func_BFC0BFF0(port, 4);
            B_DeliverEvent(D_A0009F70[port]->fileid, 4);
            return;
        }
        D_A0009F70[port]->pos += 128;
        D_A0009F78[port] += 128;
        D_A0009F50[port]++;
        i = func_BFC0A3D4(port, D_A0009F70[port]->lba, D_A0009F50[port]);
        if ((r = func_BFC09540(port, i)) == -1)
            r = i;
        if (B__card_read(chan, r, D_A0009F78[port]) != 1)
            CARD_ERROR(port);
        return;
    case 3:                     /* async write: next sector */
write_next:
        if (--D_A0009F58[port] == 0) {
            D_A000B9D0[0] = 0;
            if (_card_info(chan) != 1) {
                D_A000B9D0[1] = 1;
                func_BFC0BFF0(port, 0x8000);
            }
            D_A0009F20[port] = 7;
            return;
        }
        D_A0009F70[port]->pos += 128;
        D_A0009F78[port] += 128;
        D_A0009F50[port]++;
        i = func_BFC0A3D4(port, D_A0009F70[port]->lba, D_A0009F50[port]);
        if ((r = func_BFC09540(port, i)) == -1)
            r = i;
        D_A0009F88[port] = r;
        if (B__card_write(chan, r, D_A0009F78[port]) != 1)
            CARD_ERROR(port);
        return;
    case 5:                     /* replacement sector written: record it */
        D_A0009F20[port] = 6;
        D_A000B9E8[port][D_A0009F60[port]] = D_A0009F68[port];
        buf = D_A000BE48[port];
        bzero(buf, 128);
        memcpy(buf, &D_A0009F68[port], 4);
        func_BFC087C4(buf);
        if (B__card_write(chan, D_A0009F60[port] + 0x10, buf) != 1)
            CARD_ERROR(port);
        return;
    case 6:                     /* broken sector replaced: carry on writing */
        *state = 3;
        goto write_next;
    case 7:                     /* write finished */
        B_DeliverEvent(D_A0009F70[port]->fileid, 4);
        D_A0009F70[port]->pos += 128;
    case 1:
    case 8:
        func_BFC0BFF0(port, 4);
        return;
    case 4:                     /* async mount */
        switch (D_A0009F28[port]) {
        case 1:
            goto mount_header;
        case 2:
            goto mount_dir;
        case 3:
            goto mount_bad;
        default:
            goto error;
        }
mount_header:                   /* header */
        {
            buf = D_A000BE48[port];
            if (buf[0] != 'M' || buf[1] != 'C') {
                D_A000B9D0[0] = 0;
                D_A000B9D0[3] = 1;
                func_BFC0BFF0(port, 0x2000);
                return;
            }
            for (i = 0, e = D_A000BA88[port]; i != 15; i++, e++) {
                bzero(e, 0x20);
                e->size = 0;
                e->next = 0xFFFF;
                e->attr = 0xA0;
            }
            if (B__card_read(chan, 1, D_A000BE48[port]) != 1) {
                CARD_ERROR(port);
                return;
            }
            D_A0009F30[port] = 0;
            D_A0009F28[port] = 2;
            return;
        }
mount_dir:                      /* directory frames */
        {
            buf = D_A000BE48[port];
            if (func_BFC08720(buf))
                memcpy(&D_A000BA88[port][D_A0009F30[port]], buf, 0x20);
            if (++D_A0009F30[port] < 15) {
                if (B__card_read(chan, D_A0009F30[port] + 1, buf) != 1)
                    CARD_ERROR(port);
                return;
            }
            for (i = 0; i != 15; i++) {
                refs[i] = 0;
                if (func_BFC08FFC(port, i) == 1)
                    refs[i] = 0x52;
            }
            for (i = 0; i < 15; i++)
                refs[i] = 0;
            for (i = 0, e = D_A000BA88[port]; i < 15; i++, e++) {
                if (e->attr == 0x51) {
                    refs[i] = 1;
                    next = e->next;
                    for (k = e->size / 0x2000 - 1; k > 0 && next != 0xFFFF; k--) {
                        refs[next]++;
                        next = D_A000BA88[port][next].next;
                    }
                }
            }
            for (i = 0; i != 15; i++)
                if (refs[i] == 0)
                    D_A000BA88[port][i].attr = 0xA0;
            for (i = 0; i < 20; i++)
                D_A000B9E8[port][i] = -1;
            if (B__card_read(chan, 0x10, buf) != 1)
                func_BFC0BFF0(port, 0x8000);
            D_A0009F30[port] = 0;
            D_A0009F28[port] = 3;
            return;
        }
mount_bad:                      /* broken-sector list */
        {
            buf = D_A000BE48[port];
            if (func_BFC08720(buf))
                memcpy(&D_A000B9E8[port][D_A0009F30[port]], buf, 4);
            if (++D_A0009F30[port] < 20) {
                if (B__card_read(chan, D_A0009F30[port] + 0x10, buf) != 1)
                    CARD_ERROR(port);
                return;
            }
            func_BFC0BFF0(port, 4);
            return;
        }
    default:
error:
        CARD_ERROR(port);
        return;
    }
}

/* end of an async card operation: clear the port state and deliver the event */
void func_BFC0BFF0(int port, long spec)
{
    D_A0009F20[port] = 0;
    D_A0009F28[port] = 0;
    D_A0009F30[port] = 0;
    B_DeliverEvent(0xF4000001, spec);
}

int card_write_test(int chan)
{
    int port;

    port = chan / 16;
    D_A0009F20[port] = 8;
    B__new_card();
    if (B__card_write(chan, 0x3F, D_A000BE48[port]) == 0) {
        D_A0009F20[port] = 0;
        return 0;
    }
    return 1;
}

int _card_info(int chan)
{
    D_A0009F20[chan / 16] = 1;
    if (B__card_info_subfunc(chan) == 0) {
        D_A0009F20[chan / 16] = 0;
        return 0;
    }
    return 1;
}

int _card_load(int chan)
{
    D_A0009F20[chan / 16] = 4;
    if (B__card_read(chan, 0, D_A000BE48[chan / 16]) == 0) {
        D_A0009F20[chan / 16] = 0;
        return 0;
    }
    D_A0009F20[chan / 16] = 4;
    D_A0009F28[chan / 16] = 1;
    return 1;
}

long _card_auto(long flag)
{
    long old;

    old = D_A0009F90;
    D_A0009F90 = flag;
    return old;
}

void func_BFC0C1F4(void)
{
}

static long D_BFC0E3D0[5] = { 0, -2, -1, 1, -2 };     /* unreferenced */

struct DCB D_BFC0E3E4 = {
    "bu", 0x14, 0x80, "MEMORY CARD",
    func_BFC06FDC, dev_card_open, func_BFC06FDC, dev_card_close, func_BFC06FDC, dev_card_read,
    dev_card_write, dev_card_erase, dev_card_undelete, dev_card_firstfile, dev_card_nextfile,
    dev_card_format, (int (*)())func_BFC0C1F4, dev_card_rename, (int (*)())func_BFC0994C,
    (int (*)())func_BFC0C1F4,
};

void AddMemCardDevice(void)
{
    B_AddDrv(&D_BFC0E3E4);
}

void bufs_cb_0(void)
{
    D_A000B9D0[0] = 1;
    func_BFC0B648();
}

void bufs_cb_1(void)
{
    D_A000B9D0[1] = 1;
    func_BFC0B5A0();
}

void bufs_cb_2(void)
{
    D_A000B9D0[2] = 1;
    func_BFC0B54C();
}

void bufs_cb_3(void)
{
    D_A000B9D0[3] = 1;
    func_BFC0B5F4();
}

void bufs_cb_4(void)
{
    D_A000B9D0[4] = 1;
    func_BFC0B394();
}

void func_BFC0C2E8(void)
{
    B_InitCARD2(0);
    B_StartCARD2();
    _bu_init();
}

void func_BFC0C318(void)
{
    unsigned char buf[128];

    bzero(buf, 128);
    B__card_write(0, 0, buf);
    func_BFC09144();
}

void func_BFC0C354(void)
{
    B_UnDeliverEvent(0xF4000001, 0x0004);
    B_UnDeliverEvent(0xF4000001, 0x8000);
    B_UnDeliverEvent(0xF4000001, 0x2000);
    B_UnDeliverEvent(0xF4000001, 0x0100);
}

/* unreferenced bench test: write 0x1E000 random bytes to bu00:s002 and read them back */
void func_BFC0C3AC(void)
{
    int fd, i, j;
    int unused[2];
    unsigned char rbuf[0x20000];
    unsigned char wbuf[0x20000];

    for (i = 0; i < 0x20000; i++) {
        rbuf[i] = 0xFF;
        wbuf[i] = rand();
    }
    printf("creat\n");
    B_close(B_open("bu00:s002", 0xF0200));
    printf("write\n");
    fd = B_open("bu00:s002", 2);
    printf("fd=%d\n", fd);
    B_getchar();
    printf("write=%x\n", B_write(fd, wbuf, 0x1E000));
    B_close(fd);
    B_getchar();
    B_cd("bu00:");
    fd = B_open("bu00:s002", 1);
    printf("read=%x\n", B_read(fd, rbuf, 0x1E000));
    B_close(fd);
    for (i = 0; i < 0x1E000; i++) {
        if (rbuf[i] != wbuf[i]) {
            printf("error(%d,%d)\n", i, j);    /* sic: j is never set */
            break;
        }
    }
    B_close(fd);
}
