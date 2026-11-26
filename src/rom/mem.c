#include "common.h"

char *memcpy(char *dst, char *src, int n)
{
    char *ret;

    if (dst == NULL)
        return NULL;
    ret = dst;
    while (n > 0) {
        n--;
        *dst++ = *src++;
    }
    return ret;
}

char *memset(char *p, int c, int n)
{
    char *ret;

    c &= 0xff;
    if (p == NULL || n <= 0)
        return NULL;
    ret = p;
    while (n > 0) {
        n--;
        *p++ = c;
    }
    return ret;
}

char *memmove(char *dst, char *src, int n)
{
    char *ret;

    if (dst == NULL)
        return NULL;
    if (src < dst && dst < src + n) {
        ret = dst;
        dst += n;
        src += n;
        while (n >= 0) {
            n--;
            *dst-- = *src--;
        }
    } else {
        ret = dst;
        while (n > 0) {
            n--;
            *dst++ = *src++;
        }
    }
    return ret;
}

/* Same code as bcmp: on a mismatch it compares the bytes *after* the differing pair. */
int memcmp(char *a, char *b, int n)
{
    if (a == NULL || b == NULL)
        return 0;
    while (--n >= 0) {
        if (*a++ != *b++)
            break;
    }
    return (n < 0) ? 0 : *a - *b;
}

char *memchr(char *p, int c, int n)
{
    c &= 0xff;
    if (p == NULL || n <= 0)
        return NULL;
    while (--n >= 0) {
        if (*p++ == c)
            return p - 1;
    }
    return NULL;
}
