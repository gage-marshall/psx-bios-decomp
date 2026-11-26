/*
 * WIP: replaces asm/rom/text_0da0.s (printf core) and owns .data 0xDD60..0xDDB0 (digit strings,
 * "(null)"). 4.3BSD-Tahoe _doprnt without floating point. Frame (0x230), spill slots and prologue
 * match; the dead _double/softsign/unused[] locals stand for the compiled-out FP code.
 * Remaining diffs (compiler): (a) hoisted case constants are numbered 68,50,45,42 instead of
 * 42,68,50,45 and the '.' test uses li $1,42 instead of the hoisted register; (b) digit loops
 * copy *fmt into $v0 (move $2,$3) where the ROM keeps using $v1; (c) for (n = x; n < y; n++)
 * loops end in bne instead of slt+bnez; (d) _ulong /= base: break 7 is emitted before mflo/sb.
 */
#include "common.h"

/*
 * printf core: 4.3BSD-Tahoe _doprnt (no floating point), writing through putchar.
 * Unlike BSD it doesn't count plain characters in the return value.
 */

extern int B_putchar(int c);
extern int strlen(char *s);
extern char *memchr(char *s, int c, int n);
extern char D_BFC0DDB0[];           /* ctype */

#define isascii(c) ((unsigned)(c) < 0x80)
#define isdigit(c) ((D_BFC0DDB0 + 1)[c] & 4)
#define todigit(c) ((c) - '0')

#define MAXEXP   308
#define MAXFRACT 39
#define BUF      (MAXEXP + MAXFRACT + 1)

#define LONGINT   0x01
#define LONGDBL   0x02
#define SHORTINT  0x04
#define ALT       0x08
#define LADJUST   0x10
#define ZEROPAD   0x20
#define HEXPREFIX 0x40

#define PUTC(c)   B_putchar(c)
#define ARG()                                                   \
    _ulong = flags & LONGINT ? *ap++ :                          \
             flags & SHORTINT ? (long)(short)*ap++ : (long)*ap++

int func_BFC00DA0(fd, fmt0, ap)
    int fd;
    unsigned char *fmt0;
    long *ap;
{
    register unsigned char *fmt;
    int ch;
    int cnt, n;
    char *t;
    double _double;                     /* dead: floating point compiled out */
    unsigned long _ulong;
    int base, dprec, fieldsz, flags, fpprec, prec, realsz, size, width;
    char sign;
    char softsign;                      /* dead */
    char *digs;
    char buf[BUF];
    int unused[3];                      /* dead (frame gap below buf) */

    if (fmt0 == NULL)
        return 0;
    digs = "0123456789abcdef";
    fmt = fmt0;
    for (cnt = 0;; ++fmt) {
        if ((ch = *fmt) == '\0')
            return cnt;
        flags = 0;
        if (ch != '%') {
            PUTC(ch);
            continue;
        }
        dprec = 0;
        fpprec = 0;
        width = 0;
        prec = -1;
        sign = '\0';
rflag:
        switch (*++fmt) {
        case ' ':
            if (!sign)
                sign = ' ';
            goto rflag;
        case '#':
            flags |= ALT;
            goto rflag;
        case '*':
            if ((width = *ap++) >= 0)
                goto rflag;
            width = -width;
            /* FALLTHROUGH */
        case '-':
            flags |= LADJUST;
            goto rflag;
        case '+':
            sign = '+';
            goto rflag;
        case '.':
            if (*++fmt == '*') {
                n = *ap++;
            } else {
                n = 0;
                while (isascii(*fmt) && isdigit(*fmt))
                    n = 10 * n + todigit(*fmt++);
                --fmt;
            }
            prec = n < 0 ? -1 : n;
            goto rflag;
        case '0':
            flags |= ZEROPAD;
            goto rflag;
        case '1': case '2': case '3': case '4':
        case '5': case '6': case '7': case '8': case '9':
            n = 0;
            do {
                n = 10 * n + todigit(*fmt);
            } while (isascii(*++fmt) && isdigit(*fmt));
            width = n;
            --fmt;
            goto rflag;
        case 'L':
            flags |= LONGDBL;
            goto rflag;
        case 'h':
            flags |= SHORTINT;
            goto rflag;
        case 'l':
            flags |= LONGINT;
            goto rflag;
        case 'c':
            *(t = buf) = *ap++;
            size = 1;
            sign = '\0';
            goto pforw;
        case 'D':
            flags |= LONGINT;
            /* FALLTHROUGH */
        case 'd':
        case 'i':
            ARG();
            if ((long)_ulong < 0) {
                _ulong = -_ulong;
                sign = '-';
            }
            base = 10;
            goto number;
        case 'n':
            if (flags & LONGINT)
                *(long *)*ap++ = cnt;
            else if (flags & SHORTINT)
                *(short *)*ap++ = cnt;
            else
                *(int *)*ap++ = cnt;
            break;
        case 'O':
            flags |= LONGINT;
            /* FALLTHROUGH */
        case 'o':
            ARG();
            base = 8;
            goto nosign;
        case 'p':
            _ulong = *ap++;
            base = 16;
            goto nosign;
        case 's':
            if (!(t = (char *)*ap++))
                t = "(null)";
            if (prec >= 0) {
                char *p;

                if (p = memchr(t, 0, prec)) {
                    size = p - t;
                    if (size > prec)
                        size = prec;
                } else {
                    size = prec;
                }
            } else {
                size = strlen(t);
            }
            sign = '\0';
            goto pforw;
        case 'U':
            flags |= LONGINT;
            /* FALLTHROUGH */
        case 'u':
            ARG();
            base = 10;
            goto nosign;
        case 'X':
            digs = "0123456789ABCDEF";
            /* FALLTHROUGH */
        case 'x':
            ARG();
            base = 16;
            if (flags & ALT && _ulong != 0)
                flags |= HEXPREFIX;
nosign:
            sign = '\0';
number:
            if ((dprec = prec) >= 0)
                flags &= ~ZEROPAD;
            t = buf + BUF;
            if (_ulong != 0 || prec != 0) {
                do {
                    *--t = digs[_ulong % base];
                    _ulong /= base;
                } while (_ulong);
                digs = "0123456789abcdef";
                if (flags & ALT && base == 8 && *t != '0')
                    *--t = '0';
            }
            size = buf + BUF - t;
pforw:
            fieldsz = size + fpprec;
            if (sign)
                fieldsz++;
            if (flags & HEXPREFIX)
                fieldsz += 2;
            realsz = dprec > fieldsz ? dprec : fieldsz;
            if ((flags & (LADJUST | ZEROPAD)) == 0 && width)
                for (n = realsz; n < width; n++)
                    PUTC(' ');
            if (sign)
                PUTC(sign);
            if (flags & HEXPREFIX) {
                PUTC('0');
                PUTC((char)*fmt);
            }
            if ((flags & (LADJUST | ZEROPAD)) == ZEROPAD)
                for (n = realsz; n < width; n++)
                    PUTC('0');
            for (n = fieldsz; n < dprec; n++)
                PUTC('0');
            for (n = size; --n >= 0; )
                PUTC(*t++);
            while (--fpprec >= 0)
                PUTC('0');
            if (flags & LADJUST)
                for (n = realsz; n < width; n++)
                    PUTC(' ');
            cnt += width > realsz ? width : realsz;
            break;
        case '\0':
            return cnt;
        default:
            PUTC((char)*fmt);
            cnt++;
        }
    }
}
