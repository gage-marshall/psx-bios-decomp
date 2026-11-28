/*
 * Kernel character devices: _cdevscan polls the open character devices, _cdevinput queues a
 * received character (^C, ^S/^Q handling). A file of its own: the DTL-H2000 and v1.0 link getchar and
 * the rest of tty.c as a separate object after it.
 */
#include "common.h"

struct FCB {
    unsigned long status, unit;
    char *taddr;
    unsigned long tlen, pos, flags, errno;
    void *dcb;
    unsigned long size, lba, fileid;
#if defined(BIOS_DTLH2000) || defined(ROM_V1)
    unsigned long dtl_unknown[3];   /* 0x38 bytes here on the DTL-H2000, though its io.c's FCB is 0x28 */
#endif
};

#if defined(BIOS_DTLH2000) || defined(ROM_V1)
#define NFCB 4                  /* (scans 4 of them: this file's FCB is out of step with io.c's) */
#else
#define NFCB 16
#endif

struct ttybuf {
    long flags;
    char *head, *tail;
    char buf[256];
};

extern int ioctl(int fd, int cmd, int arg);
extern void _circputc(int c, struct ttybuf *q);
extern void A_ioabort_raw(int code);

extern struct FCB fcbs[NFCB];
extern int tty_ignore_xoff;              /* ignore ^S */

void _cdevscan(void)
{
    struct FCB *f;

    for (f = fcbs; f < &fcbs[NFCB]; f++)
        if (f->status & 0x1000)
            ioctl(f - fcbs, 0x6602, 0);
}

#if defined(BIOS_DTLH2000) || defined(ROM_V1)
extern long tty_abort_jmpbuf[];       /* the kernel's own ^C jump buffer */
extern void A_longjmp(long *jb, int v);
#endif

void _cdevinput(struct ttybuf *q, char c)
{
#if defined(BIOS_DTLH2000) || defined(ROM_V1)
    /* ^C aborts first, whatever the mode; flow control only with flag 1 set */
    if ((c & 0xFF) == 3 && (q->flags & 4))
        A_longjmp(tty_abort_jmpbuf, 1);
    if (c != 0 && (q->flags & 1)) {
#else
    if (c != 0 && !(q->flags & 1)) {
        if ((c & 0xFF) == 3 && (q->flags & 4))
            A_ioabort_raw(1);
#endif
        if ((c & 0x7F) == 0x13) {           /* ^S */
            if (tty_ignore_xoff == 0)
                q->flags |= 2;
            return;
        }
        if ((c & 0x7F) == 0x11) {           /* ^Q */
            q->flags &= ~2;
            return;
        }
    }
    if (!(q->flags & 2))
        _circputc(c, q);
}
