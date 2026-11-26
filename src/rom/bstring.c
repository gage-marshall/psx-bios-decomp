#include "common.h"

/*
 * NON_MATCHING notes for this file (IDO 5.3 / 7.1):
 *  - IDO's assembler encodes `move` as `or rd,rs,$zero`; the BIOS's assembler
 *    used `addu rd,rs,$zero`. Otherwise bcopy and bzero match exactly.
 *  - bcmp: the ROM keeps a dead copy of `addiu a2,a2,-1` at +0x18 after the
 *    bnez delay slot was filled from its target (IDO moves it instead), and
 *    ca/cb are allocated to swapped registers.
 * Both point at an older MIPS compiler/assembler than IDO 5.3.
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
    char ca, cb;
    int r;

    if (a == NULL || b == NULL)
        return 0;
    while (--n >= 0) {
        cb = *b++;
        ca = *a++;
        if (ca != cb)
            break;
    }
    if (n < 0)
        r = 0;
    else
        r = *a - *b;
    return r;
}
#else
#pragma GLOBAL_ASM("asm/nonmatchings/rom/bstring/bcmp.s")
#endif
