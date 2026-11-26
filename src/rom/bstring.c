#include "common.h"

/*
 * All three functions below match the ROM byte-for-byte when compiled with
 * MIPS compilers 2.10 (IDO 4.0) via tools/irix4cc: cc -c -EL -O2 -G 0.
 * They stay under NON_MATCHING until the build switches from IDO 5.3 to 2.10
 * (IDO 5.3's as1 encodes `move` as `or`, and its optimiser lays out bcmp
 * differently).
 */

#ifdef NON_MATCHING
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
#else
#pragma GLOBAL_ASM("asm/nonmatchings/rom/bstring/bcopy.s")
#endif

#ifdef NON_MATCHING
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
#else
#pragma GLOBAL_ASM("asm/nonmatchings/rom/bstring/bzero.s")
#endif

#ifdef NON_MATCHING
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
#else
#pragma GLOBAL_ASM("asm/nonmatchings/rom/bstring/bcmp.s")
#endif
