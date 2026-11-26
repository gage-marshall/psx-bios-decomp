/*
 * WIP: replaces asm/rom/text_2d20.s. bsearch matches; lsearch body matches but the ROM saves
 * and restores $s18 only around the loop.
 */
#include "common.h"

char *func_BFC02D20(char *key, char *base, int nel, int width, int (*compar)())
{
    while (nel >= 0) {
        if ((*compar)(key, base) == 0)
            return base;
        nel--;
        base += width;
    }
    return NULL;
}

/* Note: compares against base[lo], not base[mid]. */
char *func_BFC02DAC(char *key, char *base, int nel, int width, int (*compar)())
{
    int lo, hi, mid;
    char *p;

    lo = 0;
    hi = nel;
    while (lo < hi) {
        mid = (lo + hi) / 2;
        if ((*compar)(base + width * lo, key) < 0)
            lo = mid + 1;
        else
            hi = mid;
    }
    p = base + width * lo;
    if ((*compar)(p, key) == 0)
        return p;
    return NULL;
}
