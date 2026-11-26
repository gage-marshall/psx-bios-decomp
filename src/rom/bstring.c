#include "common.h"

char *bcopy(char *src, char *dst, int n)
{
    char *ret;

    if (src == NULL)
        return NULL;
    ret = src;
    while (n > 0) {
        n--;
        *dst = *src;
        src++;
        dst++;
    }
    return ret;
}

char *bzero(char *p, int n)
{
    char *ret;

    if (p == NULL || n <= 0)
        return NULL;
    ret = p;
    while (n > 0) {
        n--;
        *p = 0;
        p++;
    }
    return ret;
}

/* Note: on a mismatch this compares the bytes *after* the differing pair. */
int bcmp(char *a, char *b, int n)
{
    if (a == NULL || b == NULL)
        return 0;
    while (--n >= 0) {
        if (*a++ != *b++)
            break;
    }
    return (n < 0) ? 0 : *a - *b;
}
