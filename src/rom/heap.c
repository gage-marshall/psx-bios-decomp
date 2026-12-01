/*
 * heap: InitHeap/malloc/free/realloc/calloc. Heap globals at 0xA0009000-0xA000900C are
 * file-statics (uopt keeps them in registers); 0xA000B060/64 are separate globals.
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
unsigned long *heap_first; /* heap_first */
unsigned long *heap_rover; /* heap_rover */

extern char *bcopy(char *src, char *dst, int n);
extern char *bzero(char *p, int n);

int heap_grow(unsigned long size);
void *heap_resize(unsigned long *ptr, int size);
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
 * survives as its own addiu (heap_resize writes them out).
 */
#define WORDALIGN(n) ((n)++, (n)++, (n)++, (n) &= ~3)

void *heap_resize(unsigned long *ptr, int size)
{
    unsigned long *hdr;
    unsigned long *next;
    unsigned long cur_size;
    unsigned long need;
    unsigned long *ret;

    size++;
    size++;
    size++;
    size &= ~3;
    hdr = ptr - 1;
    if (*hdr == (unsigned long)-2)
        return 0;
    ret = ptr;
    if ((*hdr & ~1) < size) {
        next = hdr;
        cur_size = *hdr & ~1;
        do {
            next = next + (*next >> 2) + 1;
            if (*next != (unsigned long)-2 && (*next & 1) == 0)
                break;
            if (*next == (unsigned long)-2) {
                need = size - cur_size;
                if ((unsigned long)((heap_end - next) - 4) < need)
                    break;
                next[need >> 2] = -2;
                *next = need | 1;
            }
            *hdr += *next & ~1;
            cur_size += *next & ~1;
        } while (cur_size < size);
    }
    if (size < (*hdr & ~3)) {
        next = hdr + (size / 4);
        next[1] = (*hdr & ~1) - size - 4;
        next[1] |= 1;
        *hdr = size | (*hdr & 1);
    } else if ((*hdr & ~1) < size) {
        ret = 0;
    }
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
        heap_rover = heap_top;
        heap_top++;
        if (heap_grow(size) != 0)
            return 0;
        heap_first = heap_rover;
        heap_initialized = 1;
    }
    for (;;) {
        if (*heap_rover & 1) {                    /* free block */
            if (*heap_rover == (size | 1)) {
                *heap_rover = *heap_rover & ~1;
                break;
            }
            if ((size | 1) < *heap_rover) {       /* split */
                heap_rover[(int)size / 4 + 1] = *heap_rover - size - 4;
                *heap_rover = size;
                break;
            }
            if (*heap_rover < size) {             /* too small: merge with the next block or move on */
                p = heap_rover + (*heap_rover >> 2) + 1;
                if (*p == (unsigned long)-2) {
                    if (--tries <= 0) {
                        if (heap_grow(size) != 0)
                            return 0;
                    } else
                        heap_rover = heap_first;
                } else if (*p & 1)
                    *heap_rover = *heap_rover + (*p & ~1) + 4;
                else
                    heap_rover = p;
            }
        } else if (*heap_rover != (unsigned long)-2)
            heap_rover += (*heap_rover >> 2) + 1;
        else {                          /* end of the arena */
            if (--tries <= 0) {
                if ((p = (unsigned long *)heap_grow(size)) != 0)
                    return p;
            } else
                heap_rover = heap_first;
        }
    }
    return heap_rover + 1;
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
