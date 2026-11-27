/*
 * WIP: replaces asm/rom/text_22c0.s (needs -signed); owns the .rdata double at 0xDC60.
 * 6/10 match. strtoul/strtol/atoi: same code shape, but uopt gives the $s registers to the
 *   variables in a different order (permuter running on strtoul). strtol needs a volatile
 *   `cutoff` (the ROM reloads it each iteration and never uses it). atoi also keeps a dead
 *   ULONG_MAX / base. strtod: 23 off (FP register choice, compare operand order).
 */
#include "common.h"

/* Numeric conversions (A(0Ah)..A(0Fh), atob, strtod). Built with -signed. */

extern char ctype[];   /* character class table (_ctype) */
#define _U 1
#define _L 2
#define _N 4
#define _S 8
#define isspace(c) ((ctype + 1)[(unsigned char)(c)] & _S)
#define isdigit(c) ((ctype + 1)[(unsigned char)(c)] & _N)
#define isalpha(c) ((ctype + 1)[(unsigned char)(c)] & (_U | _L))

extern int toupper(int c);
extern int tolower(int c);
long strtol(char *s, char **endp, unsigned int base);

/* value of digit c in bases up to 36; a huge value for anything else */
unsigned long todigit(int c)
{
    unsigned long d;

    c = (char)c;
    if (isdigit(c))
        d = c - '0';
    else if (isalpha(c))
        d = tolower(c) - 'a' + 10;
    else
        d = 9999999;
    return d;
}

double strtod(char *s, char **endp)
{
    double val, scale;
    int flags, exp, e;

    flags = 0;
    exp = 0;
    val = 0.0;
    while (isspace(*s))
        ++s;
    if (*s == '+') {
        ++s;
    } else if (*s == '-') {
        ++s;
        flags = 1;
    }
    for (;;) {
        if (isdigit(*s)) {
            val = val * 10.0 + (*s - '0');
            if (flags & 4)
                exp--;
        } else if (*s == '.') {
            flags |= 4;
        } else {
            break;
        }
        ++s;
    }
    if (*s == 'e' || *s == 'E') {
        e = 0;
        ++s;
        if (*s == '+') {
            ++s;
        } else if (*s == '-') {
            ++s;
            flags |= 2;
        }
        while (isdigit(*s)) {
            if (e < 1000)
                e = e * 10 + *s - '0';
            ++s;
        }
        if (flags & 2)
            exp -= e;
        else
            exp += e;
    }
    if (exp > 350)
        exp = 350;
    else if (exp < -350)
        exp = -350;
    if (endp != NULL)
        *endp = s;
    if (val == 0.0)
        return 0.0;
    scale = 10.0;
    if (exp < 0) {
        scale = 0.1;
        exp = -exp;
    }
    while (exp-- > 0)
        val *= scale;
    return (flags & 1) ? -val : val;
}

double atof(char *s)
{
    return strtod(s, NULL);
}

unsigned long strtoul(char *s, char **endp, int base)
{
    unsigned long val, d;

    val = 0;
    if (s == NULL)
        return 0;
    while (isspace(*s))
        s++;
    if (base < 2 || base > 36)
        base = 0;
    if (base == 0)
        base = 10;
    if (*s == '0') {
        s++;
        switch (*s) {
        case 'X':
        case 'x':
            s++;
            base = 16;
            break;
        case 'B':
        case 'b':
            s++;
            base = 2;
            break;
        }
    } else if (toupper(*s) == 'O') {
        s++;
        base = 8;
    }
    while ((d = todigit(*s++)) < base) {
        val *= base;
        val += d;
    }
    *endp = --s;
    return val;
}

long strtol(char *s, char **endp, unsigned int base)
{
    unsigned long val, d;
    unsigned long cutoff;
    int sign;

    sign = 1;
    val = 0;
    if (s == NULL)
        return 0;
    while (isspace(*s))
        s++;
    while (*s == '-') {
        s++;
        sign = -sign;
    }
    if (base < 2 || base > 36)
        base = 0;
    if (base == 0)
        base = 10;
    if (*s == '0') {
        s++;
        switch (*s) {
        case 'X':
        case 'x':
            s++;
            base = 16;
            break;
        case 'B':
        case 'b':
            s++;
            base = 2;
            break;
        }
    } else if (toupper(*s) == 'O') {
        s++;
        base = 8;
    }
    if ((d = todigit(*s++)) < base) {
        cutoff = (unsigned long)-1 / base;
        do {
            if (val > cutoff) {
                /* overflow: the handling (LONG_MIN or LONG_MAX by sign) is compiled
                 * out of this build, but the test on sign still shapes the code */
                if (sign < 0)
                    ;
            }
            val *= base;
            val += d;
        } while ((d = todigit(*s++)) < base);
    }
    *endp = --s;
    return val * sign;
}

int abs(int n)
{
    int r;

    if (n >= 0)
        r = n;
    else
        r = -n;
    return r;
}

long labs(long n)
{
    long r;

    if (n >= 0)
        r = n;
    else
        r = -n;
    return r;
}

/* NON_MATCHING: frame 8 bytes larger here (save slots shift), nothing else; see duart_getc. Ours has
 * exactly one VREG (the `switch (*s)` selector temp); tried: all 720 declaration orders, block-scoped
 * max, switch on s[0] / *++s, if-chain instead of switch, d = todigit() as its own statement */
int atoi(char *s)
{
    unsigned long val, d, base, max, cutoff;
    int sign;

    sign = 1;
    base = 10;
    val = 0;
    max = 0;
    if (s == NULL)
        return 0;
    while (isspace(*s))
        s++;
    while (*s == '-') {
        s++;
        sign = -sign;
    }
    cutoff = (unsigned long)-1;    /* the limit; divided by the base below */
    if (*s == '0') {
        s++;
        switch (*s) {
        case 'X':
        case 'x':
            s++;
            base = 16;
            break;
        case 'B':
        case 'b':
            s++;
            base = 2;
            break;
        default:
            base = 8;
            break;
        }
    }
    if ((d = todigit(*s++)) < base) {
        max = cutoff;
        cutoff = max / base;
        do {
            if (val > cutoff) {
                /* overflow: the handling is compiled out of this build, but its
                 * test against max still shapes the code */
                if (val > max)
                    ;
            }
            val *= base;
            val += d;
        } while ((d = todigit(*s++)) < base);
    }
    return val * sign;
}

long atol(char *s)
{
    return atoi(s);
}

/* returns where the number ended */
char *atob(char *s, int *res)
{
    char *end;

    *res = strtol(s, &end, 10);
    return end;
}
