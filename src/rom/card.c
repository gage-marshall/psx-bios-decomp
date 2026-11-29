/*
 * memory card file system; needs -signed and owns its .data
 * (unreferenced 5-word table, the "bu" DCB, test strings).
 * 50/56 match (genuine BIOS compiler, -O2 -G 0 -signed). Remaining: card_mount, card_check_chain,
 * card_replace_sector, card_write_dir_frames (4 off), dev_card_open, card_find_file (6 off), dev_card_erase,
 * dev_card_undelete, card_format, card_ev_done (completion state machine, jump table at 0xDC90).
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
extern int dev_ok();

extern volatile long card_events[5];          /* card event flags */
extern long card_load_state[2];
extern long card_mount_index[2];
extern void B_DeliverEvent(unsigned long class, long spec);
extern long card_async_next[2];         /* async: next sector */
extern long card_async_left[2];         /* async: sectors left */
extern struct FCB *card_async_fcb[2];  /* async: file */
extern unsigned char *card_async_buf[2];   /* async: buffer */
extern short card_async_sector[2];        /* async: sector being written */
extern long card_async_repl_slot[2];         /* async: replacement slot */
extern long card_async_repl_sector[2];         /* async: sector being replaced */
extern long card_last_result[2];
extern struct cardent card_dir[2][15];
extern struct cardent card_dir_backup[2][15];
extern unsigned char card_sector_buf[2][128];   /* sector buffers */
extern long card_broken_list[2][20];      /* broken-sector list */
/* file-local in the original: as1 only shares the `lui $at` of adjacent stores for a symbol defined in
   its own unit (_bu_init, card_init_state). Needs bss.yaml ownership when this file is linked. */
static long card_async_state[2];         /* async operation state, per port */
extern long card_auto_format;

void card_undeliver_events(void);
int card_file_sector(int port, int first, int n);
void card_async_end(int port, long spec);
int card_read_sectors(int chan, int sector, int n, unsigned char *buf);
int card_write_sectors(int chan, int sector, int n, unsigned char *buf);
int card_replace_sector(int chan, int sector, unsigned char *buf);
int card_find_file(int chan, int start, char *name);
int card_flush_dir(int chan, long *attr);
extern void C_set_card_find_mode(int mode);
extern char *strncpy(char *dst, char *src, int n);
extern char *strcpy(char *dst, char *src);
extern int strlen(char *s);
extern int C_get_card_find_mode(void);
extern long card_last_found;             /* last directory index found */
extern char card_ff_pattern[20];         /* firstfile pattern */
int card_match_name(char *name, char *pat);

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
int card_remap_sector(int port, int sector);
int card_wait_done(void);
int card_write_dir_frames(int chan, void *jb, int (*skip)(), long *arg);
void card_ev_write_error(void);
void card_ev_error(void);
void card_ev_new(void);
void card_ev_timeout(void);
void card_ev_done(void);
int _bu_init(void);
int dev_card_open(), dev_card_close(), dev_card_read(), dev_card_write(), dev_card_erase();
int dev_card_undelete(), dev_card_format(), dev_card_rename();
struct DIRENTRY *dev_card_firstfile(), *dev_card_nextfile();
void card_reset(void);
void card_dummy(void);
int card_mount(int chan);
int card_check_chain(int port, int n);
int card_format(int chan);

/* frame checksum: XOR of the first 127 bytes == byte 127 */
int card_check_frame(unsigned char *p)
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

void card_set_checksum(unsigned char *p)
{
    int sum;
    int i;

    sum = 0;
    for (i = 0; i < 127; i++)
        sum = (sum ^ *p++) & 0xFF;
    *p = sum;
}

void card_reset_events(void)
{
    int i;

    for (i = 0; i < 5; i++)
        card_events[i] = 0;
    card_undeliver_events();
}

void card_init_state(void)
{
    int i;

    card_async_state[1] = 0;
    card_async_state[0] = 0;
    card_auto_format = 0;
    card_reset_events();
    for (i = 0; i < 15; i++) {
        bzero(&card_dir[0][i], 0x20);
        bzero(&card_dir_backup[0][i], 0x20);
        card_dir[0][i].attr = 0xA0;
        card_dir[1][i].attr = 0xA0;
        card_dir[0][i].next = 0xFFFF;
        card_dir[1][i].next = 0xFFFF;
        card_dir[0][i].size = 0;
        card_dir[1][i].size = 0;
    }
}

void card_nop(void)
{
}

/* wait for one of the five card events; returns which */
int card_wait_event(void)
{
    int i;

    for (;;) {
        for (i = 0; i < 5; i++) {
            if (card_events[i] == 1) {
                card_reset_events();
                return i;
            }
        }
    }
}

int card_check_header(int chan)
{
    unsigned char *buf;
    int i, r;

    buf = card_sector_buf[chan / 16];
    if (B__card_read(chan, 0, buf) == 1) {
        if ((r = card_wait_event()) == 0) {
            if (buf[0] != 'M' || buf[1] != 'C') {
                if (card_auto_format == 1)
                    return card_format(chan);
            } else
                return 1;
        } else {
            if (r != 3)
                return 0;
            return card_mount(chan);
        }
    }
    for (i = 0; i < 15; i++)
        bzero(&card_dir[chan / 16][i], 0x20);
    for (i = 0; i < 20; i++)
        card_broken_list[chan / 16][i] = -1;
    return 0;
}

/* mount: read and check the header, directory and broken-sector list of a card */
/* NON_MATCHING: stack slot assignment only (a call-spanning spill at sp+72 in the ROM, sp+64 here).
 * Tried: all 720 declaration orders, 1-2 dead locals at every position, `!f()` forms of the call-result
 * tests (the only VREGs, two, come from the first read/wait test) */
int card_mount(int chan)
{
    struct cardent *dir;
    int port, i, k;
    int next;
    long refs[15];

    B__new_card();
    port = chan / 16;
    dir = card_dir[port];
    if (B__card_read(chan, 0, card_sector_buf[port]) != 1 || card_wait_done() == 0)
        goto clear;
    if (card_sector_buf[port][0] != 'M' || card_sector_buf[port][1] != 'C') {
        if (card_auto_format == 1)
            return card_format(chan);
        goto clear;
    }
    B__new_card();
    B__card_write(chan, 0x3F, card_sector_buf[port]);
    card_wait_done();
    for (i = 0; i != 15; i++) {
        bzero(&dir[i], 0x20);
        dir[i].attr = 0xA0;
        dir[i].size = 0;
    }
    for (i = 0; i != 15; i++) {
        if (B__card_read(chan, i + 1, card_sector_buf[port]) != 1 || card_wait_done() == 0)
            goto clear;
        if (card_check_frame(card_sector_buf[port]) == 0)
            goto clear;
        memcpy(&card_dir[port][i], card_sector_buf[port], 0x20);
    }
    for (i = 0; i != 15; i++) {
        refs[i] = 0;
        if (card_check_chain(port, i) == 1)
            refs[i] = 0x52;
    }
    for (i = 0; i < 15; i++)    /* BIOS quirk: clears what the loop above just set */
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
    for (i = 0; i != 20; i++) {
        if (B__card_read(chan, i + 0x10, card_sector_buf[port]) != 1 || card_wait_done() == 0)
            goto clear;
        if (card_check_frame(card_sector_buf[port]) == 0)
            goto clear;
        memcpy(&card_broken_list[port][i], card_sector_buf[port], 4);
    }
    return 1;
clear:
    for (i = 0; i != 15; i++)
        bzero(&dir[i], 0x20);
    for (i = 0; i < 20; i++)
        card_broken_list[port][i] = -1;
    return 0;
}

/* check the block chain of directory entry n; if it runs into another file's first block,
   free the whole chain and return 1 */
/* NON_MATCHING: 4/31. want reads the attr byte itself, the first loop indexes dir[next], the
 * second loop's next goes through ok and ok = 1 comes first. Register order is unchanged by
 * declaration: all 720 orders of dir/e/want/blocks/k/first are 4/31 (b/ok/next held fixed).
 * Folding first into next is 12/44. The 4 edits are the failure path: the ROM copies `return 0`
 * into the bnez delay slot, copies blocks into k before the attr stores, and puts the 0xFFFF
 * store in the blez delay slot. Hoisting `k = blocks` and one-lining that block don't move them. */
int card_check_chain(int port, int n)
{
    struct cardent *dir, *e, *b;
    int want, ok, blocks, k;
    int first, next;

    dir = card_dir[port];
    e = &dir[n];
    want = (unsigned char)e->attr;
    if (want == 0x51)
        want = 0xA0;
    else if (want == 0xA1)
        want = 0x50;
    else
        return 0;
    ok = 1;
    blocks = e->size / 0x2000 - 1;
    first = e->next;
    next = first;
    for (k = blocks; k > 0 && next != 0xFFFF; k--) {
        if (want == (dir[next].attr & 0xF0)) {
            ok = 0;
            break;
        }
        next = dir[next].next;
    }
    if (ok == 0) {
        e->name[0] = 0;
        e->attr = 0xA0;
        e->size = 0;
        e->next = 0xFFFF;
        next = first;
        for (k = blocks; k > 0 && next != 0xFFFF; k--) {
            b = &dir[next];
            ok = b->next;
            b->attr = 0xA0;
            b->size = 0;
            b->next = 0xFFFF;
            next = ok;
        }
        return 1;
    }
    return 0;
}

/* wait for card event 0 (done: 1) or 1..4 (error: 0) */
int card_wait_done(void)
{
    int i;

    for (;;) {
        if (card_events[0] == 1) {
            card_reset_events();
            return 1;
        }
        for (i = 1; i < 5; i++) {
            if (card_events[i] == 1) {
                card_reset_events();
                return 0;
            }
        }
    }
}

/* read n sectors starting at sector into buf (remapping broken sectors) */
int card_read_sectors(int chan, int sector, int n, unsigned char *buf)
{
    int port, i, total, s;

    i = 0;
    total = 0;
    port = chan / 16;
    while (i < n) {
        if ((s = card_remap_sector(port, sector)) == -1)
            s = sector;
        if (B__card_read(chan, s, buf) != 1)
            return 0;
        if ((s = card_wait_event()) != 0) {
            card_last_result[port] = s;
            return total;
        }
        i++;
        buf += 128;
        total += 128;
        sector++;
    }
    return total;
}

/* write n sectors, replacing sectors the card reports as broken */
int card_write_sectors(int chan, int sector, int n, unsigned char *buf)
{
    int port, i, total, s, r;

    i = 0;
    total = 0;
    if (n > 0) {
        port = chan / 16;
        for (;;) {
            if ((s = card_remap_sector(port, sector)) == -1)
                s = sector;
            if (B__card_write(chan, s, buf) != 1)
                return 0;
            if ((r = card_wait_event()) == 4) {
                if ((s = card_remap_sector(port, sector - 1)) == -1)
                    s = sector - 1;
                if (card_replace_sector(chan, s, buf - 128) == 0) {
                    card_last_result[port] = 1;
                    return -1;
                }
            } else {
                if (r > 0) {
                    card_last_result[port] = r;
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
    if ((r = card_wait_event()) == 4) {
        port = chan / 16;
        if ((s = card_remap_sector(port, sector - 1)) == -1)
            s = sector;                     /* sic: not sector - 1 */
        if (card_replace_sector(chan, s, buf - 128) == 0) {
            card_last_result[port] = 1;
            return -1;
        }
    }
    if (r > 0) {
        card_last_result[chan / 16] = r;
        return -1;
    }
    return total;
}

/* replacement sector for a broken one, or -1 */
int card_remap_sector(int port, int sector)
{
    long *p;
    int i;

    sector = (short)sector;
    p = card_broken_list[port];
    for (i = 0; i < 20; i++, p++)
        if (sector == *p)
            return i + 0x24;
    return -1;
}

/* allocate a replacement for broken sector `sector`, write buf there, record it */
int card_replace_sector(int chan, int sector, unsigned char *buf)
{
    int i;
    int port;

    port = chan / 16;
    for (;;) {
        for (i = 0; i < 20; i++)
            if (card_broken_list[chan / 16][i] == -1)
                break;
        if (i >= 20)
            return 0;
        card_broken_list[port][i] = -2;
        if (B__card_write(chan, i + 0x24, buf) == 1 && card_wait_done() != 0)
            break;
    }
    card_broken_list[chan / 16][i] = sector;
    bzero(card_sector_buf[chan / 16], 128);
    memcpy(card_sector_buf[chan / 16], &card_broken_list[chan / 16][i], 4);
    card_set_checksum(card_sector_buf[chan / 16]);
    if (B__card_write(chan, i + 0x10, card_sector_buf[chan / 16]) != 1)
        return 0;
    return card_wait_done();
}

/* write back the directory frames for which skip(attr[i]) is false */
int card_write_dir_frames(int chan, void *jb, int (*skip)(), long *attr)
{
    unsigned char *buf;
    int port, i;

    for (i = 0; i != 15; i++) {
        if (skip != NULL && (*skip)(attr[i]) != 0)
            continue;
        port = chan / 16;
        buf = card_sector_buf[port];
        memcpy(buf, &card_dir[port][i], 0x20);
        card_set_checksum(buf);
        if (B__card_write(chan, i + 1, buf) != 1 || card_wait_done() == 0)
            longjmp(jb, 1);
    }
    if (_card_info(chan) != 1 || card_wait_done() == 0)
        longjmp(jb, 1);
    return 1;
}
int card_skip_unless_mid(int attr)
{
    return attr != 0x52;
}

int card_skip_unless_first(int attr)
{
    return attr != 0x51;
}

int card_flush_dir(int chan, long *arg)
{
    long jb[12];

    if (setjmp(jb) == 0) {
        card_write_dir_frames(chan, jb, card_skip_unless_mid, arg);
        card_write_dir_frames(chan, jb, card_skip_unless_first, arg);
        return 0;
    }
    return 1;
}

int _bu_init(void)
{
    card_async_state[1] = 0;
    card_async_state[0] = 0;
    card_init_state();
    card_mount(0);
    card_mount(0x10);
    return 0;
}

void card_reset(void)
{
    card_reset_events();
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
    if (card_async_state[port] != 0)
        return 1;
    card_reset_events();
    if ((mode & 0x8000) != 0x8000 && card_check_header(f->unit) == 0)
        return 1;
    if ((mode & 0x200) == 0x200) {          /* create */
        C_set_card_find_mode(0);
        if ((n = card_find_file(f->unit, 0, name)) != -1) {
            f->errno = 17;
            return 1;
        }
        for (i = 0, e = card_dir[port], nfree = 0; i < 15; i++, e++) {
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
            for (i = 0, e = card_dir[port]; i != 15; i++, e++) {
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
                        card_dir[port][prev].next = i;
                        prev = i;
                        e->attr = 0x52;
                        if (attr[i] != 0x51)
                            attr[i] = 0x52;
                    }
                    used++;
                    if (used >= blocks) {
                        e->next = 0xFFFF;
                        if (used >= 2)
                            e->attr = 0x53;
                        if (card_flush_dir(f->unit, attr) != 0) {
                            do {                /* sic: reads back the 0xFFFF it just wrote */
                                p = &card_dir[port][first];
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
                }
            }
        } else {
            f->errno = 28;
            return 1;
        }
    } else {
        C_set_card_find_mode(0);
        if ((n = card_find_file(f->unit, 0, name)) == -1) {
            f->errno = 2;
            return 1;
        }
    }
    f->lba = n;
    f->pos = 0;
    f->errno = 0;
    f->size = card_dir[port][n].size;
    return 0;
}

int dev_card_close(struct FCB *f)
{
    if (card_async_state[f->unit / 16] != 0)
        return 1;
    card_reset_events();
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
        if (card_async_state[port] != 0)
        return -1;
    card_reset_events();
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
        if (card_async_state[port] != 0)
            return -1;
        card_async_state[port] = 2;
        card_async_next[port] = sector;
        card_async_left[port] = n;
        card_async_buf[port] = buf;
        card_async_fcb[port] = f;
        card_reset_events();
        if (n == 0) {
            f->errno = 0;
            card_events[0] = 1;
            card_async_end(port, 4);
            return 0;
        }
        s = card_file_sector(port, card_async_fcb[port]->lba, card_async_next[port]);
        if ((r = card_remap_sector(port, s)) == -1)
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
        if (card_read_sectors(f->unit, card_file_sector(port, f->lba, sector), k, buf) != k << 7) {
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
    card_async_state[port] = 0;
    if (total == done << 7)
        return total;
    return -card_last_result[port];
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
    if (card_async_state[port] != 0)
        return -1;
    card_reset_events();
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
        if (card_async_state[port] != 0)
            return -1;
        card_async_state[port] = 3;
        card_async_next[port] = sector;
        card_async_left[port] = n;
        card_async_buf[port] = buf;
        card_async_fcb[port] = f;
        card_reset_events();
        if (n == 0) {
            f->errno = 0;
            card_events[0] = 1;
            card_async_end(port, 4);
            return 0;
        }
        s = card_file_sector(port, card_async_fcb[port]->lba, card_async_next[port]);
        if ((r = card_remap_sector(port, s)) == -1)
            r = s;
        card_async_sector[port] = r;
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
        if (card_write_sectors(f->unit, card_file_sector(port, f->lba, sector), k, buf) != k << 7) {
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
    card_async_state[port] = 0;
    if (total == done << 7)
        return total;
    return -card_last_result[port];
}

/* card sector of the file sector `sector` in the file starting at directory block `block` */
int card_file_sector(int port, int block, int sector)
{
    while (sector >= 64) {
        block = card_dir[port][block].next;
        sector -= 64;
        if (block == 0xFFFF)
            return -1;
    }
    return (block << 6) + sector + 64;
}

/* name matches pattern, '?' matching any character */
int card_match_name(char *name, char *pat)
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
struct DIRENTRY *dev_card_nextfile(struct FCB *f, struct DIRENTRY *d)
{
    int chan;
    int i;

    chan = f->unit;
    if (card_async_state[chan / 16] != 0) {
        f->errno = 16;
        return NULL;
    }
    card_reset_events();
    if ((i = card_find_file(chan, card_last_found + 1, card_ff_pattern)) == -1) {
        f->errno = 2;
        return NULL;
    }
    d->attr = card_dir[chan / 16][i].attr & 0xF0;
    d->size = card_dir[chan / 16][i].size;
    d->head = (i << 6) + 64;
    strcpy(d->name, card_dir[chan / 16][i].name);
    f->errno = 0;
    return d;
}

struct DIRENTRY *dev_card_firstfile(struct FCB *f, char *pattern, struct DIRENTRY *d)
{
    int chan;
    char *p, *q;

    chan = f->unit;
    f->errno = 16;
    if (card_async_state[chan / 16] != 0)
        return NULL;
    card_reset_events();
    if (card_check_header(chan) == 0)
        return NULL;
    p = pattern;
    q = card_ff_pattern;
    if (strlen(pattern) == 0) {
        while (q < card_ff_pattern + 20)
            *q++ = '?';
    } else {
        while (*p != '\0') {
            if (*p == '*')
                break;
            *q++ = *p++;
        }
        if (*p == '*')
            while (q < card_ff_pattern + 20)
                *q++ = '?';
    }
    *q = '\0';
    card_last_found = -1;
    return dev_card_nextfile(f, d);
}

int card_find_file(int chan, int start, char *name)
{
    struct cardent *dir, *e;
    int i;

    dir = card_dir[chan / 16];
    for (i = start; i < 15; i++) {
        e = &dir[i];
        if (C_get_card_find_mode() == 0) {
            if (e->attr == 0x51) {
                if (strlen(e->name) && card_match_name(e->name, name)) {
                    card_last_found = i;
                    return i;
                }
            }
        } else if (e->attr == 0xA1) {
            if (strlen(e->name) && card_match_name(e->name, name)) {
                card_last_found = i;
                return i;
            }
        }
    }
    return -1;
}

int dev_card_erase(struct FCB *f, char *name)
{
    unsigned n;
    int i;
    long attr[15];
    int k;
    int chan;
    int port;

    chan = f->unit;
    f->errno = 16;
    port = chan / 16;
    if (card_async_state[port] != 0)
        return 1;
    card_reset_events();
    if (card_check_header(chan) == 0)
        return 1;
    C_set_card_find_mode(0);
    if ((n = card_find_file(chan, 0, name)) == -1) {
        f->errno = 2;
        return 1;
    }
    for (i = 0; i < 15; i++)
        attr[i] = 0;
    card_dir[port][n].attr = 0xA1;
    attr[n] = 0x51;
    k = card_dir[port][n].size / 0x2000 - 1;
    n = card_dir[port][n].next;
    while (k > 0 && card_dir[port][n].next != 0xFFFF && card_dir[port][n].attr == 0x52) {
        card_dir[port][n].attr = 0xA2;
        attr[n] = 0x52;
        k--;
        n = card_dir[port][n].next;
    }
    if (k > 0 && card_dir[port][n].next == 0xFFFF && card_dir[port][n].attr == 0x53) {
        card_dir[port][n].attr = 0xA3;
        attr[n] = 0x52;
    }
    if (card_flush_dir(chan, attr) != 0) {
        for (i = 0; i != 15; i++) {
            if (attr[i] != 0) {
                card_dir[port][i].size = 0;
                card_dir[port][i].next = 0xFFFF;
                card_dir[port][i].attr = 0xA0;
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
    if (card_async_state[port] != 0)
        return 1;
    card_reset_events();
    if (card_check_header(chan) == 0)
        return 1;
    C_set_card_find_mode(0);
    if (card_find_file(chan, 0, new) != -1) {
        f->errno = 17;
        return 1;
    }
    if ((n = card_find_file(chan, 0, old)) == -1) {
        f->errno = 2;
        return 1;
    }
    for (i = 0; i < 15; i++)
        attr[i] = 0;
    strcpy(card_dir[port][n].name, new);
    attr[n] = 0x51;
    if (card_flush_dir(chan, attr) != 0) {
        strcpy(card_dir[port][n].name, old);
        f->errno = 16;
        return 1;
    }
    f->errno = 0;
    return 0;
}

/* NON_MATCHING: 2/50. Frame 0x90 and the spill of n at sp+0x88 match. The ROM keeps n in $a3,
 * the element pointer in $a2 and 0xA1/0xFFFF/0x52 in $t3/$a0/$v1 (ours n in $t4). Locals for
 * those constants grow the frame to 0x98; an element pointer local and moving n's declaration
 * don't put n in $a3. The 2 edits are `lw` of chan copied into two branch delay slots before
 * card_flush_dir; joining that if onto the call makes it 4 edits. */
int dev_card_undelete(struct FCB *f, char *name)
{
    int blk;
    int n;
    long attr[15];
    int port;
    int chan;
    unsigned next;
    int k;

    chan = f->unit;
    f->errno = 16;
    port = chan / 16;
    if (card_async_state[port] != 0)
        return 1;
    card_reset_events();
    if (!card_check_header(chan))
        return 1;
    C_set_card_find_mode(0);
    n = card_find_file(chan, 0, name);
    if (n != -1) {
        f->errno = 17;
        return 1;
    }
    C_set_card_find_mode(1);
    n = card_find_file(chan, 0, name);
    C_set_card_find_mode(0);
    if (n != -1) {
        if (card_dir[port][n].attr == 0xA1) {
            /* walk to the end of the deleted chain */
            blk = n;
            if (card_dir[port][n].next != 0xFFFF) {
                blk = card_dir[port][n].next;
                k = card_dir[port][n].size / 0x2000 - 1;
                while (k > 0 && (next = card_dir[port][blk].next) != 0xFFFF && card_dir[port][blk].attr == 0xA2) {
                    k--;
                    blk = next;
                }
            }
            if (card_dir[port][blk].attr == 0xA1 || card_dir[port][blk].attr == 0xA3) {
                k = card_dir[port][n].size / 0x2000 - 1;
                for (blk = 0; blk < 15; blk++)
                    attr[blk] = 0;
                card_dir[port][n].attr = 0x51;
                attr[n] = 0x51;
                blk = card_dir[port][n].next;
                while (k > 0 && blk != 0xFFFF && card_dir[port][blk].attr == 0xA2) {
                    card_dir[port][blk].attr = 0x52;
                    attr[blk] = 0x52;
                    blk = card_dir[port][blk].next;
                    k--;
                }
                if (k > 0 && blk != 0xFFFF) {
                    if (card_dir[port][blk].attr == 0xA3) {
                        card_dir[port][blk].attr = 0x53;
                        attr[blk] = 0x52;
                    }
                }
                if (card_flush_dir(chan, attr)) {
                    for (blk = 0; blk != 15; blk++) {
                        if (attr[blk] != 0) {
                            card_dir[port][blk].size = 0;
                            card_dir[port][blk].next = 0xFFFF;
                            card_dir[port][blk].attr = 0xA0;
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

int dev_card_ok(struct FCB *f)
{
    f->errno = 0;
    return 0;
}

int dev_card_format(struct FCB *f)
{
    if (card_async_state[f->unit / 16] != 0) {
        f->errno = 16;
        return 1;
    }
    card_reset_events();
    if (card_format(f->unit) == 0) {
        f->errno = 16;
        return 1;
    }
    f->errno = 0;
    return 0;
}

/* format: header frame "MC", 15 free directory frames, empty broken-sector list */
int card_format(int chan)
{
    unsigned char *buf;
    struct cardent *e;
    int i;

    buf = card_sector_buf[chan / 16];
    bzero(buf, 128);
    buf[0] = 'M';
    buf[1] = 'C';
    card_set_checksum(buf);
    B__new_card();
    if (B__card_write(chan, 0, buf) != 1)
        return 0;
    if (card_wait_done() == 0)
        ;   /* failure handling compiled out */
    for (i = 0; i != 15; i++) {
        e = &card_dir[chan / 16][i];
        bzero(e, 0x20);
        e->attr = 0xA0;
        e->size = 0;
        e->next = 0xFFFF;
        memcpy(buf, e, 0x20);
        card_set_checksum(buf);
        if (B__card_write(chan, i + 1, buf) != 1)
            return 0;
        card_wait_event();
    }
    for (i = 0; i != 20; i++) {
        card_broken_list[chan / 16][i] = -1;
        memcpy(card_sector_buf[chan / 16], &card_broken_list[chan / 16][i], 4);
        card_set_checksum(buf);
        if (B__card_write(chan, i + 0x10, buf) != 1)
            return 0;
        if (card_wait_event() != 1)
            ;   /* failure handling compiled out */
    }
    return 1;
}

/* card event: write error (broken sector) during an async write */
void card_ev_write_error(void)
{
    int chan;
    int port;
    int r;
    int i;
    int state;
    long *list;

    chan = B__card_chan();
    port = chan / 16;
    if ((state = card_async_state[port]) == 0)
        return;
    if (state == 3 || state == 5 || state == 6) {
        card_async_state[port] = 5;
        i = card_file_sector(port, card_async_fcb[port]->lba, card_async_next[port] - 1);
        if ((r = card_remap_sector(port, i)) == -1)
            r = i;
        list = card_broken_list[port];
        i = 0;
        for (;;) {
            if (*list == -1)
                break;
            list++;
            if (++i == 20)
                break;
        }
        if (i < 20 && B__card_write(chan, i + 0x24, card_async_buf[port] - 128) == 1) {
            *list = -2;
            card_async_repl_slot[port] = i;
            card_async_repl_sector[port] = r;
            card_events[4] = 0;
            return;
        }
    }
    card_async_end(port, 0x8000);
}

void card_ev_error(void)
{
    int port;

    port = B__card_chan() / 16;
    if (card_async_state[port] != 0)
        card_async_end(port, 0x100);
}

void card_ev_new(void)
{
    int port;

    port = B__card_chan() / 16;
    if (card_async_state[port] != 0)
        card_async_end(port, 0x8000);
}

void card_ev_timeout(void)
{
    int port;

    port = B__card_chan() / 16;
    if (card_async_state[port] != 0)
        card_async_end(port, 0x2000);
}

#define CARD_ERROR(port)                        \
    {                                           \
        card_events[0] = 0;                      \
        card_events[1] = 1;                      \
        card_async_end(port, 0x8000);            \
    }

/* card event: sector transfer finished; advances the async operation of the port */
void card_ev_done(void)
{
    int chan;
    int next;
    int port, r, i, k;
    long refs[15];

    chan = B__card_chan();
    port = chan / 16;
    if (card_async_state[port] == 0)
        return;
    switch (card_async_state[port]) {
    case 2:                     /* async read: next sector */
        if (--card_async_left[port] == 0) {
            card_async_end(port, 4);
            B_DeliverEvent(card_async_fcb[port]->fileid, 4);
            return;
        }
        card_async_buf[port] += 128;
        card_async_fcb[port]->pos += 128;
        card_async_next[port]++;
        i = card_file_sector(port, card_async_fcb[port]->lba, card_async_next[port]);
        if ((r = card_remap_sector(port, i)) == -1)
            r = i;
        if (B__card_read(chan, r, card_async_buf[port]) != 1)
            CARD_ERROR(port);
        return;
    case 3:                     /* async write: next sector */
write_next:
        if (--card_async_left[port] == 0) {
            card_events[0] = 0;
            if (_card_info(chan) != 1) {
                card_events[1] = 1;
                card_async_end(port, 0x8000);
            }
            card_async_state[port] = 7;
            return;
        }
        card_async_buf[port] += 128;
        card_async_fcb[port]->pos += 128;
        card_async_next[port]++;
        i = card_file_sector(port, card_async_fcb[port]->lba, card_async_next[port]);
        if ((r = card_remap_sector(port, i)) == -1)
            r = i;
        card_async_sector[port] = r;
        if (B__card_write(chan, r, card_async_buf[port]) != 1)
            CARD_ERROR(port);
        return;
    case 5:                     /* replacement sector written: record it */
        card_async_state[port] = 6;
        card_broken_list[port][card_async_repl_slot[port]] = card_async_repl_sector[port];
        bzero(card_sector_buf[port], 128);
        memcpy(card_sector_buf[port], &card_async_repl_sector[port], 4);
        card_set_checksum(card_sector_buf[port]);
        if (B__card_write(chan, card_async_repl_slot[port] + 0x10, card_sector_buf[port]) != 1)
            CARD_ERROR(port);
        return;
    case 6:                     /* broken sector replaced: carry on writing */
        card_async_state[port] = 3;
        goto write_next;
    case 7:                     /* write finished */
        B_DeliverEvent(card_async_fcb[port]->fileid, 4);
        card_async_fcb[port]->pos += 128;
    case 1:
    case 8:
        card_async_end(port, 4);
        return;
    case 4:                     /* async mount */
        switch (card_load_state[port]) {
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
            if (card_sector_buf[port][0] != 'M' || card_sector_buf[port][1] != 'C') {
                card_events[0] = 0;
                card_events[3] = 1;
                card_async_end(port, 0x2000);
                return;
            }
            for (i = 0; i != 15; i++) {
                bzero(&card_dir[port][i], 0x20);
                card_dir[port][i].size = 0;
                card_dir[port][i].next = 0xFFFF;
                card_dir[port][i].attr = 0xA0;
            }
            if (B__card_read(chan, 1, card_sector_buf[port]) != 1) {
                CARD_ERROR(port);
            } else {
                card_mount_index[port] = 0;
                card_load_state[port] = 2;
            }
            return;
        }
mount_dir:                      /* directory frames */
        {
            if (card_check_frame(card_sector_buf[port])) {
                i = card_mount_index[port];
                memcpy(&card_dir[port][i], card_sector_buf[port], 0x20);
            }
            if (++card_mount_index[port] < 15) {
                if (B__card_read(chan, card_mount_index[port] + 1, card_sector_buf[port]) != 1)
                    CARD_ERROR(port);
                return;
            }
            for (i = 0; i != 15; i++) {
                refs[i] = 0;
                if (card_check_chain(port, i) == 1)
                    refs[i] = 0x52;
            }
            for (i = 0; i < 15; i++)
                refs[i] = 0;
            for (i = 0; i < 15; i++) {
                if (card_dir[port][i].attr == 0x51) {
                    refs[i] = 1;
                    next = card_dir[port][i].next;
                    for (k = card_dir[port][i].size / 0x2000 - 1; k > 0 && next != 0xFFFF; k--) {
                        refs[next]++;
                        next = card_dir[port][next].next;
                    }
                }
            }
            for (i = 0; i != 15; i++)
                if (refs[i] == 0)
                    card_dir[port][i].attr = 0xA0;
            for (i = 0; i < 20; i++)
                card_broken_list[port][i] = -1;
            if (B__card_read(chan, 0x10, card_sector_buf[port]) != 1)
                card_async_end(port, 0x8000);
            card_mount_index[port] = 0;
            card_load_state[port] = 3;
            return;
        }
mount_bad:                      /* broken-sector list */
        {
            if (card_check_frame(card_sector_buf[port]))
                memcpy(&card_broken_list[port][card_mount_index[port]], card_sector_buf[port], 4);
            if (++card_mount_index[port] < 20) {
                if (B__card_read(chan, card_mount_index[port] + 0x10, card_sector_buf[port]) != 1)
                    CARD_ERROR(port);
                return;
            }
            card_async_end(port, 4);
            return;
        }
    default:
error:
        CARD_ERROR(port);
        return;
    }
}

/* end of an async card operation: clear the port state and deliver the event */
void card_async_end(int port, long spec)
{
    card_async_state[port] = 0;
    card_load_state[port] = 0;
    card_mount_index[port] = 0;
    B_DeliverEvent(0xF4000001, spec);
}

int card_write_test(int chan)
{
    int port;

    port = chan / 16;
    card_async_state[port] = 8;
    B__new_card();
    if (B__card_write(chan, 0x3F, card_sector_buf[port]) == 0) {
        card_async_state[port] = 0;
        return 0;
    }
    return 1;
}

int _card_info(int chan)
{
    card_async_state[chan / 16] = 1;
    if (B__card_info_subfunc(chan) == 0) {
        card_async_state[chan / 16] = 0;
        return 0;
    }
    return 1;
}

int _card_load(int chan)
{
    card_async_state[chan / 16] = 4;
    if (B__card_read(chan, 0, card_sector_buf[chan / 16]) == 0) {
        card_async_state[chan / 16] = 0;
        return 0;
    }
    card_async_state[chan / 16] = 4;
    card_load_state[chan / 16] = 1;
    return 1;
}

long _card_auto(long flag)
{
    long old;

    old = card_auto_format;
    card_auto_format = flag;
    return old;
}

void card_dummy(void)
{
}

static long card_unused_table[5] = { 0, -2, -1, 1, -2 };     /* unreferenced */

struct DCB card_dcb = {
    "bu", 0x14, 0x80, "MEMORY CARD",
    dev_ok, dev_card_open, dev_ok, dev_card_close, dev_ok, dev_card_read,
    dev_card_write, dev_card_erase, dev_card_undelete, dev_card_firstfile, dev_card_nextfile,
    dev_card_format, (int (*)())card_dummy, dev_card_rename, (int (*)())card_reset,
    (int (*)())card_dummy,
};

void AddMemCardDevice(void)
{
    B_AddDrv(&card_dcb);
}

void bufs_cb_0(void)
{
    card_events[0] = 1;
    card_ev_done();
}

void bufs_cb_1(void)
{
    card_events[1] = 1;
    card_ev_new();
}

void bufs_cb_2(void)
{
    card_events[2] = 1;
    card_ev_error();
}

void bufs_cb_3(void)
{
    card_events[3] = 1;
    card_ev_timeout();
}

void bufs_cb_4(void)
{
    card_events[4] = 1;
    card_ev_write_error();
}

void card_start(void)
{
    B_InitCARD2(0);
    B_StartCARD2();
    _bu_init();
}

void card_clear_header0(void)
{
    unsigned char buf[128];

    bzero(buf, 128);
    B__card_write(0, 0, buf);
    card_wait_done();
}

void card_undeliver_events(void)
{
    B_UnDeliverEvent(0xF4000001, 0x0004);
    B_UnDeliverEvent(0xF4000001, 0x8000);
    B_UnDeliverEvent(0xF4000001, 0x2000);
    B_UnDeliverEvent(0xF4000001, 0x0100);
}

/* unreferenced bench test: write 0x1E000 random bytes to bu00:s002 and read them back */
void card_bench_test(void)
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
