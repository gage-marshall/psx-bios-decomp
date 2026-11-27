/*
 * WIP: replaces asm/rom/text_2f20.s (qsort). 2/3 match (qsort, swap helper).
 * qsort_sub: written with two recursive calls (second one is a tail call that uopt turns
 * into the loop). Matches except $21/$22 (hi/compar) callee-saved numbering swapped. Globals at 0xA0009020/24 are likely statics.
 */
#include "common.h"

extern char *qsort_base; /* qsort base */
extern char *qsort_temp; /* qsort temp element */

extern void *malloc(unsigned long size); /* malloc */
extern void free(void *p);             /* free */
extern char *memcpy(char *dst, char *src, int n);

void qsort_swap(int a, int b, int width);

/* NON_MATCHING: hi and compar swap callee-saved registers ($21/$22) */
void qsort_sub(int lo, int hi, int width, int (*compar)())
{
    int i, j;

    if (lo < hi) {
        qsort_swap((lo + hi) / 2, hi, width);
        i = lo - 1;
        j = hi;
        while (i < j) {
            do
                i++;
            while ((*compar)(qsort_base + width * i, qsort_base + width * hi) < 0 && i < j);
            do
                j--;
            while (i < j && (*compar)(qsort_base + width * j, qsort_base + width * hi) > 0);
            if (i < j)
                qsort_swap(i, j, width);
        }
        qsort_swap(hi, i, width);
        qsort_sub(lo, i - 1, width, compar);
        qsort_sub(i + 1, hi, width, compar);
    }
}

void qsort(char *base, int nel, int width, int (*compar)())
{
    qsort_base = base;
    if ((qsort_temp = malloc(width)) != NULL) {
        qsort_sub(0, nel - 1, width, compar);
        free(qsort_temp);
    }
}

void qsort_swap(int a, int b, int width)
{
    char *pa, *pb;

    pa = qsort_base + width * a;
    pb = qsort_base + width * b;
    memcpy(qsort_temp, pa, width);
    memcpy(pa, pb, width);
    memcpy(pb, qsort_temp, width);
}
