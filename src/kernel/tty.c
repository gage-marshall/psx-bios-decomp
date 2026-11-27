/* Kernel console I/O: getchar/putchar/gets/puts (_cdevscan/_cdevinput are cdev.c). */
#include "common.h"
#include "devboard.h"

struct ttybuf {
    long flags;
    char *head, *tail;
    char buf[256];
};

extern int read(int fd, void *buf, int n);
extern int write(int fd, void *buf, int n);
extern void delay4();

extern int tty_column;              /* output column */
extern char kctype_1[];       /* ctype table + 1 */

#define isprint(c) (kctype_1[(unsigned char)(c)] & 0x97)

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
        tty_column = 0;
        break;
    case '\t':
        do
            putchar(' ');
        while (tty_column % 8 != 0);
        return;
    default:
        if (isprint(c))
            tty_column++;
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
    *(volatile unsigned char *)POST_ADDR = c;
    delay4(c);
}
