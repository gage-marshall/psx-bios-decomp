/*
 * kernel memory; same allocator as the ROM heap.
 * 4/4 match (alloc_kernel_memory: no local for *kmem_rover, fresh load at each use).
 */
#include "common.h"

#if defined(BIOS_DTLH2000) || defined(ROM_V1)
/* RCS ident, kept in the DTL-H2000 and v1.0-v2.0 kernels (ROM data before kmem_initialized);
 * gone from v2.1 on */
static char rcsid[] = "$Id: kmem.c,v 1.1 1994/01/24 09:25:31 kaol Exp $ : \tCopyright (C) by 1993, 1994 Sony Computer Entertainment Inc.";
#endif

/*
 * Kernel memory (SysInitMemory / alloc_kernel_memory / free_kernel_memory): the same
 * allocator as the ROM heap. Each block has a header word: size | 1 while free; -2 marks
 * the end of the arena.
 */
static unsigned long *kmem_top;   /* arena top (end sentinel) */
static unsigned long kmem_size;    /* arena size */
static unsigned long *kmem_end;   /* arena end */
int kmem_initialized = 0;                 /* initialised */
extern unsigned long *kmem_first;       /* first block */
extern unsigned long *kmem_rover;       /* rover */

/* grow the arena by size bytes (or by its whole size, if larger) */
int kmem_grow(unsigned long size)
{
    unsigned long n, big, small, avail;

    if (size != 0) {
        if (kmem_size >= size) {
            big = kmem_size;
            small = size;
        } else {
            big = size;
            small = kmem_size;
        }
        avail = (kmem_end - kmem_top) * 4 - 4;
        if (avail >= big)
            n = big;
        else if (avail >= small)
            n = small;
        else
            return -1;
    } else {
        if (kmem_top >= kmem_end)
            return -1;
        n = 0;
    }
    kmem_top[(int)n / 4] = -2;
    kmem_top[-1] = n | 1;
    kmem_top += (int)(n + 4) / 4;
    return 0;
}

void SysInitMemory(unsigned long *head, unsigned long size)
{
    kmem_top = head;
    *head = 0;
    kmem_end = head + (size >> 2) + 1;
    kmem_size = size;
    kmem_initialized = 0;
}

#define WORDALIGN(n) ((n)++, (n)++, (n)++, (n) &= ~3)   /* see the ROM heap */

void *alloc_kernel_memory(unsigned long size)
{
    int tries = 2;
    unsigned long *p;

    WORDALIGN(size);
    if (kmem_initialized == 0) {
        if (kmem_top >= kmem_end)
            return 0;
        *kmem_top = -2;
        kmem_rover = kmem_top;
        kmem_top++;
        if (kmem_grow(size) != 0)
            return 0;
        kmem_first = kmem_rover;
        kmem_initialized = 1;
    }
    for (;;) {
        if (*kmem_rover & 1) {                    /* free block */
            if (*kmem_rover == (size | 1)) {
                *kmem_rover = *kmem_rover & ~1;
                break;
            }
            if ((size | 1) < *kmem_rover) {       /* split */
                kmem_rover[(int)size / 4 + 1] = *kmem_rover - size - 4;
                *kmem_rover = size;
                break;
            }
            if (*kmem_rover < size) {             /* too small: merge with the next block or move on */
                p = kmem_rover + (*kmem_rover >> 2) + 1;
                if (*p == (unsigned long)-2) {
                    if (--tries <= 0) {
                        if (kmem_grow(size) != 0)
                            return 0;
                    } else
                        kmem_rover = kmem_first;
                } else if (*p & 1)
                    *kmem_rover = *kmem_rover + (*p & ~1) + 4;
                else
                    kmem_rover = p;
            }
        } else if (*kmem_rover != (unsigned long)-2)
            kmem_rover += (*kmem_rover >> 2) + 1;
        else {                          /* end of the arena */
            if (--tries <= 0) {
                if ((p = (unsigned long *)kmem_grow(size)) != 0)
                    return p;
            } else
                kmem_rover = kmem_first;
        }
    }
    return kmem_rover + 1;
}

void free_kernel_memory(void *ptr)
{
    ((unsigned long *)ptr)[-1] |= 1;
}
