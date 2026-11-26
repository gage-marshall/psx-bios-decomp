/*
 * WIP: replaces asm/kernel/text_10b30.s (kernel memory; same allocator as the ROM heap).
 * 2/4. func_00001030 is 18 off exactly like the ROM heap grow function (func_BFC01B80).
 */
#include "common.h"

/*
 * Kernel memory (SysInitMemory / alloc_kernel_memory / free_kernel_memory): the same
 * allocator as the ROM heap. Each block has a header word: size | 1 while free; -2 marks
 * the end of the arena.
 */
static unsigned long *D_00007460;   /* arena top (end sentinel) */
static unsigned long D_00007464;    /* arena size */
static unsigned long *D_00007468;   /* arena end */
int D_00006D30 = 0;                 /* initialised */
extern unsigned long *D_85F8;       /* first block */
extern unsigned long *D_85FC;       /* rover */

/* grow the arena by size bytes (or by its whole size, if larger) */
int func_00001030(unsigned long size)
{
    unsigned long n, big, small, avail;

    if (size != 0) {
        if (D_00007464 >= size) {
            big = D_00007464;
            small = size;
        } else {
            big = size;
            small = D_00007464;
        }
        avail = (D_00007468 - D_00007460) * 4 - 4;
        if (avail >= big)
            n = big;
        else if (avail >= small)
            n = small;
        else
            return -1;
    } else {
        if (D_00007460 >= D_00007468)
            return -1;
        n = 0;
    }
    D_00007460[(int)n / 4] = -2;
    D_00007460[-1] = n | 1;
    D_00007460 += (int)(n + 4) / 4;
    return 0;
}

void SysInitMemory(unsigned long *head, unsigned long size)
{
    D_00007460 = head;
    *head = 0;
    D_00007468 = head + (size >> 2) + 1;
    D_00007464 = size;
    D_00006D30 = 0;
}

void *alloc_kernel_memory(unsigned long size)
{
    int tries = 2;
    unsigned long h, want;
    unsigned long *p;
    int r;

    size = (size + 3) & ~3;
    if (D_00006D30 == 0) {
        if (D_00007460 >= D_00007468)
            return 0;
        *D_00007460 = -2;
        D_85FC = D_00007460;
        D_00007460++;
        if (func_00001030(size) != 0)
            return 0;
        D_85F8 = D_85FC;
        D_00006D30 = 1;
    }
    h = *D_85FC;
    for (;;) {
        if (h & 1) {
            want = size | 1;
            if (want == h) {
                *D_85FC = h & ~1;
                return D_85FC + 1;
            }
            if (want < h) {
                D_85FC[(int)size / 4 + 1] = h - size - 4;
                *D_85FC = size;
                return D_85FC + 1;
            }
            if (h < size) {
                p = D_85FC + (h >> 2);
                if (p[1] == (unsigned long)-2) {
                    if (--tries <= 0) {
                        if (func_00001030(size) != 0)
                            return 0;
                    } else {
                        D_85FC = D_85F8;
                    }
                } else if (p[1] & 1) {
                    *D_85FC = h + (p[1] & ~1) + 4;
                } else {
                    D_85FC = p + 1;
                }
                h = *D_85FC;
            }
        } else if (h != (unsigned long)-2) {
            D_85FC = D_85FC + (h >> 2) + 1;
            h = *D_85FC;
        } else {
            if (--tries <= 0) {
                if ((r = func_00001030(size)) != 0)
                    return (void *)r;
            } else {
                D_85FC = D_85F8;
            }
            h = *D_85FC;
        }
    }
}

void free_kernel_memory(void *ptr)
{
    ((unsigned long *)ptr)[-1] |= 1;
}
