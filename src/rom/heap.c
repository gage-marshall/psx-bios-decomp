/*
 * WIP: replaces asm/rom/text_1b80.s (heap: InitHeap/malloc/free/realloc/calloc).
 * 6/7 match (all but heap_resize); malloc has no local for *D_A000B064 (fresh load at each use, constant-first compare). Heap globals at 0xA0009000-0xA000900C are
 * file-statics (uopt keeps them in registers); 0xA000B060/64 are separate globals.
 * heap_grow (grow): 18 instructions off, tail scheduling. 01C8C: size now matches (61/102 off, register numbering + -4 constant hoisting; the three exits each reload *hdr, hence the gotos). 01E5C: rough draft. Both round sizes with WORDALIGN (three increments).
 */
#include "common.h"

/*
 * BIOS heap (A0-table InitHeap/malloc/free/calloc/realloc).
 * Every block starts with a header word: size in bytes | 1 while free.
 * A header of -2 marks the end of the arena.
 */
static unsigned long *heap_top; /* heap_top: current end-of-arena sentinel */
static unsigned long heap_size;  /* heap_size */
static unsigned long *heap_end; /* heap_end */
static int heap_initialized;            /* heap_initialized */
unsigned long *D_A000B060; /* heap_first */
unsigned long *D_A000B064; /* heap_rover */

extern char *bcopy(char *src, char *dst, int n);
extern char *bzero(char *p, int n);

int heap_grow(unsigned long size);
void *heap_resize(void *ptr, unsigned long size);
void *malloc(unsigned long size);
void free(void *ptr);

int heap_grow(unsigned long size)
{
    unsigned long n, big, small, avail;

    if (size != 0) {
        if (heap_size >= size) { big = heap_size; small = size; }
        else { big = size; small = heap_size; }
        avail = (heap_end - heap_top) * 4 - 4;
        if (avail >= big) n = big;
        else if (avail >= small) n = small;
        else return -1;
    } else {
        if (heap_top >= heap_end) return -1;
        n = 0;
    }
    heap_top[(int)n / 4] = -2;
    heap_top[-1] = n | 1;
    heap_top += (int)(n + 4) / 4;
    return 0;
}

/*
 * Round up to a whole word. The original spells this as three increments: each one
 * survives as its own addiu in both this function and malloc.
 */
#define WORDALIGN(n) ((n)++, (n)++, (n)++, (n) &= ~3)

/* NON_MATCHING: 25/102, a register swap ($a3/$t0) after the header loads; the int/long header
 * accesses below give the ROM's separate loads and unshared -4 mask (card two-loads) */
void *heap_resize(void *ptr, unsigned long size)
{
    unsigned long *hdr, *p;
    unsigned long have, total, need;
    void *ret;

    hdr = (unsigned long *)ptr - 1;
    WORDALIGN(size);
    /* the free-block test reads the header as an int (likely a header macro); the ROM loads it
     * separately from the later unsigned reads */
    if ((unsigned long)((int *)ptr)[-1] == (unsigned long)-2)
        return 0;
    ret = ptr;
    total = *hdr;
    if ((total & ~1) < size) {
        p = hdr;
        total &= ~1;
        do {
            p += (*p >> 2) + 1;
            if (*p != (unsigned long)-2 && !(*p & 1)) {
                total = *hdr;
                goto done;
            }
            if (*p == (unsigned long)-2) {
                /* ROM bug: compares a word count with a byte count */
                need = size - total;
                if ((heap_end - p) - 4 < need) {
                    total = *hdr;
                    goto done;
                }
                p[need >> 2] = -2;
                *p = need | 1;
            }
            *hdr += *p & ~1;
            total += *p & ~1;
        } while (total < size);
        total = *hdr;
    }
done:   /* every exit above re-reads the header (the ROM duplicates this tail) */
    if (size < ((long)total & ~3)) {   /* header seen as signed: the ROM rebuilds the -4 mask */
        p = hdr + (int)size / 4;
        p[1] = (total & ~1) - size - 4;
        ((long *)p)[1] |= 1;    /* header seen as signed: the ROM reloads it here */
        *hdr = size | (*hdr & 1);
    } else if ((total & ~1) < size)
        ret = 0;
    return ret;
}

void InitHeap(unsigned long *head, unsigned long size)
{
    heap_top = head;
    *head = 0;
    heap_end = head + (size >> 2) + 1;
    heap_size = size;
    heap_initialized = 0;
}

void *malloc(unsigned long size)
{
    int tries = 2;
    unsigned long *p;

    WORDALIGN(size);
    if (heap_initialized == 0) {
        if (heap_top >= heap_end)
            return 0;
        *heap_top = -2;
        D_A000B064 = heap_top;
        heap_top++;
        if (heap_grow(size) != 0)
            return 0;
        D_A000B060 = D_A000B064;
        heap_initialized = 1;
    }
    for (;;) {
        if (*D_A000B064 & 1) {                    /* free block */
            if (*D_A000B064 == (size | 1)) {
                *D_A000B064 = *D_A000B064 & ~1;
                break;
            }
            if ((size | 1) < *D_A000B064) {       /* split */
                D_A000B064[(int)size / 4 + 1] = *D_A000B064 - size - 4;
                *D_A000B064 = size;
                break;
            }
            if (*D_A000B064 < size) {             /* too small: merge with the next block or move on */
                p = D_A000B064 + (*D_A000B064 >> 2) + 1;
                if (*p == (unsigned long)-2) {
                    if (--tries <= 0) {
                        if (heap_grow(size) != 0)
                            return 0;
                    } else
                        D_A000B064 = D_A000B060;
                } else if (*p & 1)
                    *D_A000B064 = *D_A000B064 + (*p & ~1) + 4;
                else
                    D_A000B064 = p;
            }
        } else if (*D_A000B064 != (unsigned long)-2)
            D_A000B064 += (*D_A000B064 >> 2) + 1;
        else {                          /* end of the arena */
            if (--tries <= 0) {
                if ((p = (unsigned long *)heap_grow(size)) != 0)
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
        new = heap_resize(ptr, size);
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
