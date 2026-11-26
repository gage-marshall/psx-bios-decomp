/*
 * WIP: replaces asm/rom/text_1b80.s (heap: InitHeap/malloc/free/realloc/calloc).
 * 4/7 match (InitHeap, free, realloc, calloc). Heap globals at 0xA0009000-0xA000900C are
 * file-statics (uopt keeps them in registers); 0xA000B060/64 are separate globals.
 * func_BFC01B80 (grow): 18 instructions off, tail scheduling. 01C8C: size now matches (61/102 off, register numbering + -4 constant hoisting; the three exits each reload *hdr, hence the gotos). 01E5C: rough draft. Both round sizes with WORDALIGN (three increments).
 */
#include "common.h"

/*
 * BIOS heap (A0-table InitHeap/malloc/free/calloc/realloc).
 * Every block starts with a header word: size in bytes | 1 while free.
 * A header of -2 marks the end of the arena.
 */
static unsigned long *D_A0009000; /* heap_top: current end-of-arena sentinel */
static unsigned long D_A0009004;  /* heap_size */
static unsigned long *D_A0009008; /* heap_end */
static int D_A000900C;            /* heap_initialized */
unsigned long *D_A000B060; /* heap_first */
unsigned long *D_A000B064; /* heap_rover */

extern char *bcopy(char *src, char *dst, int n);
extern char *bzero(char *p, int n);

int func_BFC01B80(unsigned long size);
void *func_BFC01C8C(void *ptr, unsigned long size);
void *malloc(unsigned long size);
void free(void *ptr);

int func_BFC01B80(unsigned long size)
{
    unsigned long n, big, small, avail;

    if (size != 0) {
        if (D_A0009004 >= size) { big = D_A0009004; small = size; }
        else { big = size; small = D_A0009004; }
        avail = (D_A0009008 - D_A0009000) * 4 - 4;
        if (avail >= big) n = big;
        else if (avail >= small) n = small;
        else return -1;
    } else {
        if (D_A0009000 >= D_A0009008) return -1;
        n = 0;
    }
    D_A0009000[(int)n / 4] = -2;
    D_A0009000[-1] = n | 1;
    D_A0009000 += (int)(n + 4) / 4;
    return 0;
}

/*
 * Round up to a whole word. The original spells this as three increments: each one
 * survives as its own addiu in both this function and malloc.
 */
#define WORDALIGN(n) ((n)++, (n)++, (n)++, (n) &= ~3)

/* NON_MATCHING: the ROM loads ptr[-1] twice and hoists only -2; we CSE the load and hoist -4 too */
void *func_BFC01C8C(void *ptr, unsigned long size)
{
    unsigned long *hdr, *p;
    unsigned long have, total, need;
    void *ret;

    WORDALIGN(size);
    if (((unsigned long *)ptr)[-1] == (unsigned long)-2)
        return 0;
    ret = ptr;
    hdr = (unsigned long *)ptr - 1;
    total = *hdr;
    have = total & ~1;
    if (have < size) {
        p = hdr;
        total = have;
        do {
            p += (*p >> 2) + 1;
            if (*p != (unsigned long)-2 && !(*p & 1)) {
                total = *hdr;
                have = total & ~1;
                goto done;
            }
            if (*p == (unsigned long)-2) {
                /* ROM bug: compares a word count with a byte count */
                need = size - total;
                if ((D_A0009008 - p) - 4 < need) {
                    total = *hdr;
                    have = total & ~1;
                    goto done;
                }
                p[need >> 2] = -2;
                *p = need | 1;
            }
            *hdr += *p & ~1;
            total += *p & ~1;
        } while (total < size);
        total = *hdr;
        have = total & ~1;
    }
done:   /* every exit above re-reads the header (the ROM duplicates this tail) */
    if (size < (total & ~3)) {
        p = hdr + (int)size / 4;
        p[1] = have - size - 4;
        ((long *)p)[1] |= 1;    /* header seen as signed: the ROM reloads it here */
        *hdr = size | (*hdr & 1);
    } else if (have < size)
        ret = 0;
    return ret;
}

void InitHeap(unsigned long *head, unsigned long size)
{
    D_A0009000 = head;
    *head = 0;
    D_A0009008 = head + (size >> 2) + 1;
    D_A0009004 = size;
    D_A000900C = 0;
}

/* NON_MATCHING: register numbering only (h&1 / size|1 temps in $2/$3 in the ROM) */
void *malloc(unsigned long size)
{
    int tries = 2;
    unsigned long h, next;
    unsigned long *p;

    WORDALIGN(size);
    if (D_A000900C == 0) {
        if (D_A0009000 >= D_A0009008)
            return 0;
        *D_A0009000 = -2;
        D_A000B064 = D_A0009000;
        D_A0009000++;
        if (func_BFC01B80(size) != 0)
            return 0;
        D_A000B060 = D_A000B064;
        D_A000900C = 1;
    }
    for (;;) {
        h = *D_A000B064;
        if (h & 1) {                    /* free block */
            if ((size | 1) == h) {
                *D_A000B064 = h & ~1;
                break;
            }
            if ((size | 1) < h) {       /* split */
                D_A000B064[(int)size / 4 + 1] = h - size - 4;
                *D_A000B064 = size;
                break;
            }
            if (h < size) {             /* too small: merge with the next block or move on */
                p = D_A000B064 + (h >> 2) + 1;
                next = *p;
                if (next == (unsigned long)-2) {
                    if (--tries <= 0) {
                        if (func_BFC01B80(size) != 0)
                            return 0;
                    } else
                        D_A000B064 = D_A000B060;
                } else if (next & 1)
                    *D_A000B064 = h + (next & ~1) + 4;
                else
                    D_A000B064 = p;
            }
        } else if (h != (unsigned long)-2)
            D_A000B064 += (h >> 2) + 1;
        else {                          /* end of the arena */
            if (--tries <= 0) {
                if ((p = (unsigned long *)func_BFC01B80(size)) != 0)
                    return p;
            } else
                D_A000B064 = D_A000B060;
        }
    }
    return D_A000B064 + 1;
}

void free(void *ptr)
{
    ((unsigned long *)ptr)[-1] |= 1;
}

void *realloc(void *ptr, unsigned long size)
{
    void *new;

    if (ptr == 0) {
        new = malloc(size);
    } else if (size == 0) {
        free(ptr);
    } else {
        new = func_BFC01C8C(ptr, size);
        if (new == 0) {
            new = malloc(size);
            if (new != 0) {
                bcopy(ptr, new, size);
                free(ptr);
            }
        }
    }
    return new;
}

void *calloc(unsigned long n, unsigned long size)
{
    void *p;

    if ((p = malloc(size * n)) == 0)
        return 0;
    bzero(p, size * n);
    return p;
}
