#include "common.h"

/* Memory card file system ("bu" device). */

struct DIRENTRY {
    char name[20];
    long attr, size;
    struct DIRENTRY *next;
    long head;
    char system[4];
};

struct cardent {                /* directory frame, 0x20 bytes kept per entry */
    long attr;                  /* 0xA0 free, 0x51 first block, ... */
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

extern long D_A000B9D0[5];          /* card event flags */
extern long D_A0009F28[2];
extern long D_A0009F80[2];
extern struct cardent D_A000BA88[2][15];
extern struct cardent D_A000BC68[2][15];
extern unsigned char D_A000BE48[2][128];   /* sector buffers */
extern long D_A000B9E8[2][20];      /* broken-sector list */
extern long D_A0009F20, D_A0009F24;
extern long D_A0009F90;

void func_BFC0C354(void);
int func_BFC09540(int port, int sector);
int func_BFC09144(void);
int func_BFC09720(int chan, void *jb, int (*skip)(), long *arg);
int func_BFC0B394(void);
int func_BFC0B54C(void);
int func_BFC0B5A0(void);
int func_BFC0B5F4(void);
int func_BFC0B648(void);
int _bu_init(void);
int dev_card_open(), dev_card_close(), dev_card_read(), dev_card_write(), dev_card_erase();
int dev_card_undelete(), dev_card_format(), dev_card_rename();
struct DIRENTRY *dev_card_firstfile(), *dev_card_nextfile();
void func_BFC0994C(void);
void func_BFC0C1F4(void);
int func_BFC08B3C(int chan);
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

    D_A0009F24 = 0;
    D_A0009F20 = 0;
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
    int port, i, r;

    port = chan / 16;
    buf = D_A000BE48[port];
    if (B__card_read(chan, 0, buf) == 1) {
        if ((r = func_BFC0895C()) == 0) {
            if (buf[0] == 'M' && buf[1] == 'C')
                return 1;
            if (D_A0009F90 == 1)
                return func_BFC0B170(chan);
        } else if (r == 3) {
            return func_BFC08B3C(chan);
        } else {
            return 0;
        }
    }
    for (i = 0; i < 15; i++)
        bzero(&D_A000BA88[port][i], 0x20);
    for (i = 0; i < 20; i++)
        D_A000B9E8[port][i] = -1;
    return 0;
}

/* check the block chain of directory entry n; if it runs into another file's first block,
   free the whole chain and return 1 */
int func_BFC08FFC(int port, int n)
{
    struct cardent *dir, *e, *b;
    int want, ok, blocks, k;
    unsigned short next;

    dir = D_A000BA88[port];
    e = &dir[n];
    if (e->attr == 0x51)
        want = 0xA0;
    else if (e->attr == 0xA1)
        want = 0x50;
    else
        return 0;
    blocks = e->size / 0x2000 - 1;
    next = e->next;
    ok = 1;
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
        next = e->next;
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
    long *p;

    for (;;) {
        if (D_A000B9D0[0] == 1) {
            func_BFC0884C();
            return 1;
        }
        for (p = &D_A000B9D0[1]; p != &D_A000B9D0[5]; p++) {
            if (*p == 1) {
                func_BFC0884C();
                return 0;
            }
        }
    }
}

/* read n sectors starting at sector into buf (remapping broken sectors) */
int func_BFC091CC(int chan, int sector, int n, unsigned char *buf)
{
    int port, i, total, s, r;

    i = 0;
    total = 0;
    if (n > 0) {
        port = chan / 16;
        for (;;) {
            if ((s = func_BFC09540(port, sector)) == -1)
                s = sector;
            if (B__card_read(chan, s, buf) != 1)
                return 0;
            if ((r = func_BFC0895C()) != 0) {
                D_A0009F80[port] = r;
                break;
            }
            i++;
            buf += 128;
            total += 128;
            sector++;
            if (i == n)
                break;
        }
    }
    return total;
}

/* replacement sector for a broken one, or -1 */
int func_BFC09540(int port, int sector)
{
    long *p;
    int i;

    p = D_A000B9E8[port];
    for (i = 0; i < 20; i++, p++)
        if (sector == *p)
            return i + 0x24;
    return -1;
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
    int r;

    r = 1;
    if (setjmp(jb) == 0) {
        func_BFC09720(chan, jb, func_BFC09890, arg);
        func_BFC09720(chan, jb, func_BFC0989C, arg);
        r = 0;
    }
    return r;
}

int _bu_init(void)
{
    D_A0009F24 = 0;
    D_A0009F20 = 0;
    func_BFC088A0();
    func_BFC08B3C(0);
    func_BFC08B3C(0x10);
    return 0;
}

void func_BFC0994C(void)
{
    func_BFC0884C();
}

int card_write_test(int chan)
{
    long *state;
    int port, r;

    port = chan / 16;
    state = &(&D_A0009F20)[port];
    *state = 8;
    B__new_card();
    r = 1;
    if (B__card_write(chan, 0x3F, D_A000BE48[port]) == 0) {
        r = 0;
        *state = 0;
    }
    return r;
}

int _card_load(int chan)
{
    long *state;
    int port;

    port = chan / 16;
    state = &(&D_A0009F20)[port];
    *state = 4;
    if (B__card_read(chan, 0, D_A000BE48[port]) == 0) {
        *state = 0;
        return 0;
    }
    *state = 4;
    D_A0009F28[port] = 1;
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
    unsigned char rbuf[0x1E000];
    unsigned char wbuf[0x1E000];
    int fd, i;

    for (i = 0; i < 0x1E000; i++) {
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
        if (wbuf[i] != rbuf[i]) {
            printf("error(%d,%d)\n", i, rbuf[i]);
            break;
        }
    }
    B_close(fd);
}
