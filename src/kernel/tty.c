/* Kernel console I/O: character devices, getchar/putchar/gets/puts. */
#include "common.h"

/* Kernel console I/O: character devices, getchar/putchar/gets/puts. */

struct FCB {
    unsigned long status, unit;
    char *taddr;
    unsigned long tlen, pos, flags, errno;
    void *dcb;
    unsigned long size, lba, fileid;
};

struct ttybuf {
    long flags;
    char *head, *tail;
    char buf[256];
};

extern int read(int fd, void *buf, int n);
extern int write(int fd, void *buf, int n);
extern int ioctl(int fd, int cmd, int arg);
extern void _circputc(int c, struct ttybuf *q);
extern void A_ioabort_raw(int code);
extern void delay4();

extern struct FCB fcbs[16];
extern int tty_ignore_xoff;              /* ignore ^S */
extern int D_8910;              /* output column */
extern char kctype_1[];       /* ctype table + 1 */

#define isprint(c) (kctype_1[(unsigned char)(c)] & 0x97)

void _cdevscan(void)
{
    struct FCB *f;

    for (f = fcbs; f < &fcbs[16]; f++)
        if (f->status & 0x1000)
            ioctl(f - fcbs, 0x6602, 0);
}

#ifdef BIOS_DTLH2000
extern long tty_abort_jmpbuf[];       /* the kernel's own ^C jump buffer */
extern void A_longjmp(long *jb, int v);
#endif

void _cdevinput(struct ttybuf *q, char c)
{
#ifdef BIOS_DTLH2000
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

char getchar(void)
{
    char c;

    read(0, &c, 1);
    return c & 0x7F;
}

char getc(int fd)
{
    char c;
    int unused[2];
    int n;

    if ((n = read(fd, &c, 1)) <= 0)
        return -1;
    return c & 0xFF;
}

void putchar(char c)
{
    switch (c) {
    case '\n':
        putchar('\r');
        D_8910 = 0;
        break;
    case '\t':
        do
            putchar(' ');
        while (D_8910 % 8 != 0);
        return;
    default:
        if (isprint(c))
            D_8910++;
        break;
    }
    write(1, &c, 1);
}

void putc(char c, int fd)
{
    write(fd, &c, 1);
}

char *gets(char *buf)
{
    char *p;
    char c;

    p = buf;
    for (;;) {
        c = getchar();
        switch (c) {
        case 22:                /* ^V: literal next */
            c = getchar();
            if (p < buf + 125) {
                *p++ = c;
                putchar(c);
            } else {
                putchar(7);
            }
            break;
        case '\n':
        case '\r':
            putchar('\n');
            *p = '\0';
            return buf;
        case 8:
        case 0x7F:
            if (buf < p) {
                p--;
                putchar(8);
                putchar(' ');
                putchar(8);
            }
            break;
        case '\t':
            c = ' ';
        default:
            if (isprint(c) && p < buf + 125) {
                *p++ = c;
                putchar(c);
            } else {
                putchar(7);
            }
            break;
        }
    }
}

void puts(char *s)
{
    char c;

    if (s == NULL)
        s = "<NULL>";
    while ((c = *s++) != '\0')
        putchar(c);
}

void post_tty_putc(unsigned char c)
{
    *(volatile unsigned char *)0x1F802041 = c;
    delay4(c);
}
