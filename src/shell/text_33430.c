/*
 * shell: 3x3 binary median filter over a 1-bit-per-pixel image (despeckle).
 * func_8004B430 walks the interior pixels, gathers the 3x3 neighbourhood with
 * func_8004A130 (get pixel) and writes the median back with func_8004A220 (set pixel).
 * func_8004B568 is the classic "median of 9" exchange network.
 */
#include "common.h"

struct image {
    short w;
    short h;
};

extern int func_8004A130();     /* get pixel */
extern void func_8004A220();    /* set pixel */
extern int func_8004B568();

/* order the pair so that a <= b */
#define SORT(a, b) { int d = (b) - (a); if (d < 0) { (a) += d; (b) -= d; } }

/* Matches. w[] is filled through an index k (uopt strength-reduces it to a pointer off the frame top);
 * h and ww are declared before w so they sit above it in the frame. */
void func_8004B430(img)
    struct image *img;
{
    int x, y, i, j, k;
    int h = img->h;
    int ww = img->w;
    int w[9];

    for (y = 1; y < h - 1; y++) {
        for (x = 1; x < ww - 1; x++) {
            k = 0;
            for (j = -1; j < 2; j++) {
                for (i = -1; i < 2; i++) {
                    w[k++] = func_8004A130(img, x + i, y + j);
                }
            }
            func_8004A220(img, x, y, func_8004B568(&w[0], &w[3], &w[6]) ? 1 : 0);
        }
    }
}

/* NON_MATCHING: same median-of-9 network, but ROM register allocation differs (86/110 words equal) */
int func_8004B568(a, b, c)
    int *a;
    int *b;
    int *c;
{
    int a0 = *a++, a1 = *a++, a2 = *a++;
    int b0 = *b++, b1 = *b++, b2 = *b++;
    int c0, c1, c2;

    SORT(a0, b0);
    SORT(a1, b1);
    SORT(a2, b2);
    SORT(a0, a1);
    SORT(a0, a2);
    SORT(b1, b2);
    SORT(b0, b2);
    c0 = *c++;
    SORT(c0, a1);
    SORT(a2, b0);
    SORT(c0, a2);
    SORT(c0, b1);
    SORT(b0, b1);
    SORT(a1, b1);
    c1 = *c++;
    SORT(c1, a1);
    SORT(a2, b0);
    SORT(c1, a2);
    SORT(a1, b0);
    c2 = *c++;
    SORT(a1, a2);
    SORT(c2, a2);
    SORT(c2, a1);
    return a1;
}
