/*
 * WIP: replaces asm/rom/text_2f20.s (qsort). 2/3 match (qsort, swap helper).
 * func_BFC02F20 (recursion): uopt rewrites the inner loop test as lo < hi+1 and hoists
 * invariants; the ROM tests hi < lo. Globals at 0xA0009020/24 are likely statics.
 */
#include "common.h"

extern char *D_A0009020; /* qsort base */
extern char *D_A0009024; /* qsort temp element */

extern void *func_BFC01E5C(unsigned long size); /* malloc */
extern void func_BFC020F0(void *p);             /* free */
extern char *memcpy(char *dst, char *src, int n);

void func_BFC03104(int a, int b, int width);

void func_BFC02F20(int lo, int hi, int width, int (*compar)())
{
    int i, j;

    while (lo < hi) {
        func_BFC03104((lo + hi) / 2, hi, width);
        i = lo - 1;
        j = hi;
        while (i < j) {
            do
                i++;
            while ((*compar)(D_A0009020 + width * i, D_A0009020 + width * hi) < 0 && i < j);
            do
                j--;
            while (i < j && (*compar)(D_A0009020 + width * j, D_A0009020 + width * hi) > 0);
            if (i < j)
                func_BFC03104(i, j, width);
        }
        func_BFC03104(hi, i, width);
        func_BFC02F20(lo, i - 1, width, compar);
        lo = i + 1;
    }
}

void func_BFC03098(char *base, int nel, int width, int (*compar)())
{
    D_A0009020 = base;
    if ((D_A0009024 = func_BFC01E5C(width)) != NULL) {
        func_BFC02F20(0, nel - 1, width, compar);
        func_BFC020F0(D_A0009024);
    }
}

void func_BFC03104(int a, int b, int width)
{
    char *pa, *pb;

    pa = D_A0009020 + width * a;
    pb = D_A0009020 + width * b;
    memcpy(D_A0009024, pa, width);
    memcpy(pa, pb, width);
    memcpy(pb, D_A0009024, width);
}
