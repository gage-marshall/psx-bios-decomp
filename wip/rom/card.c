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

extern long D_A000B9D0[5];          /* card event flags */
extern struct cardent D_A000BA88[2][15];
extern struct cardent D_A000BC68[2][15];
extern unsigned char D_A000BE48[2][128];   /* sector buffers */
extern long D_A000B9E8[2][20];      /* broken-sector list */
extern long D_A0009F20, D_A0009F24;
extern long D_A0009F90;

void func_BFC0C354(void);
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
