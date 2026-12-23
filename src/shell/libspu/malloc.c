/*
 * shell: Sony SPU library, transfer-status and sound-RAM allocator (SpuIsTransferCompleted,
 * SpuInitMalloc, SpuMalloc, SpuMallocWithStartAddr, SpuFree). The allocator keeps a table of
 * {addr, size} pairs in main RAM; bit 31 of addr marks a free block, bit 30 the end marker.
 */
#include "common.h"

extern int spu_transfer_event, spu_transfer_idle, spu_reverb_reserve;
extern int B_TestEvent();

int SpuIsTransferCompleted(wait)
    int wait;
{
    int r;

    if (spu_transfer_idle == 1)
        return 1;
    r = B_TestEvent(spu_transfer_event);
    if (wait == 1) {
        if (r == 0) {
            do {
                r = B_TestEvent(spu_transfer_event);
            } while (r == 0);
        }
        spu_transfer_idle = 1;
        return r;
    }
    if (r == 1)
        spu_transfer_idle = 1;
    return r;
}

void spu_set_transfer_pending(mode)
    int mode;
{
    if (mode == 1) {
        spu_transfer_idle = 0;
        return;
    }
    spu_transfer_idle = 1;
}

int spu_transfer_pending()
{
    if (spu_transfer_idle == 0)
        return 1;
    return 0;
}

typedef struct {
    unsigned long addr;     /* bit 31: free, bit 30: end marker, 0x2FFFFFFF: unused slot */
    long size;
} BLK;

#define BLK_FREE 0x80000000
#define BLK_END  0x40000000
#define BLK_MASK 0x0FFFFFFF
#define BLK_DEAD 0x2FFFFFFF

/* this file's .data (ROM 0x61C30) */
static unsigned short *spu_malloc_regs = (unsigned short *)0x1F801C00;   /* SPU registers */
static int spu_malloc_max = 0, spu_malloc_next = 0;
static char spu_malloc_dump_fmt[] = "[%d] %08x / %08x\n";

static int spu_malloc_shift;
static BLK *spu_malloc_tbl;

void spu_mem_compact()
{
    int i, j;
    unsigned long t, size;

    /* merge each free block with the free block that follows it */
    i = 0;
    while (i < spu_malloc_max) {
        if (spu_malloc_tbl[i].addr & BLK_FREE) {
            for (j = i + 1;; j++) {
                if (spu_malloc_tbl[j].addr != BLK_DEAD)
                    break;
            }
            if ((spu_malloc_tbl[j].addr & BLK_FREE) &&
                (spu_malloc_tbl[j].addr & BLK_MASK) == (spu_malloc_tbl[i].addr & BLK_MASK) + spu_malloc_tbl[i].size) {
                spu_malloc_tbl[j].addr = BLK_DEAD;
                spu_malloc_tbl[i].size += spu_malloc_tbl[j].size;
                continue;
            }
        }
        i++;
    }
    /* sort the blocks by address, up to the end marker */
    for (i = 0; i < spu_malloc_max; i++) {
        if (spu_malloc_tbl[i].addr & BLK_END)
            break;
        for (j = i + 1; j < spu_malloc_max; j++) {
            if (spu_malloc_tbl[j].addr & BLK_END)
                break;
            if ((spu_malloc_tbl[j].addr & BLK_MASK) < (spu_malloc_tbl[i].addr & BLK_MASK)) {
                t = spu_malloc_tbl[i].addr;
                spu_malloc_tbl[i].addr = spu_malloc_tbl[j].addr;
                size = spu_malloc_tbl[i].size;
                spu_malloc_tbl[i].size = spu_malloc_tbl[j].size;
                spu_malloc_tbl[j].addr = t;
                spu_malloc_tbl[j].size = size;
            }
        }
    }
    /* refill the first dead slot from the entry at spu_malloc_next, which becomes the next free slot */
    for (i = 0; i < spu_malloc_max; i++) {
        if (spu_malloc_tbl[i].addr & BLK_END)
            break;
        if (spu_malloc_tbl[i].addr == BLK_DEAD) {
            spu_malloc_tbl[i].addr = spu_malloc_tbl[spu_malloc_next].addr;
            spu_malloc_tbl[i].size = spu_malloc_tbl[spu_malloc_next].size;
            spu_malloc_next = i;
            break;
        }
    }
}

int SpuInitMalloc(n, tbl)
    int n;
    BLK *tbl;
{
    int shift;

    if (n > 0) {
        spu_malloc_tbl = tbl;
        spu_malloc_next = 0;
        tbl->addr = 0x40001000;
        spu_malloc_max = n;
        shift = ((spu_malloc_regs[0x1AC / 2] & 0xE) >> 1) + 1;
        tbl->size = (0x10000 << shift) - 0x1000;
        spu_malloc_shift = shift;
        return n;
    }
    return 0;
}

extern int spu_reverb_reserve;
extern int spu_reverb_type;
extern int spu_reverb_preset_sizes[];
extern int spu_mem_carve();
extern void printf();

int SpuMalloc(size)
    unsigned long size;
{
    int i, idx, up;
    int unused[2];
    unsigned long reserve;
    long round;

    i = 0;
    idx = -1;
    round = 1 << spu_malloc_shift;
    if (spu_reverb_reserve == 0)
        reserve = 0;
    else
        reserve = (0x10000 - spu_reverb_preset_sizes[spu_reverb_type]) << spu_malloc_shift;
    round = round - 1;
    if (size & ~round)
        up = round;
    else
        up = 0;
    size = size + up;
    size = (long)size >> spu_malloc_shift;
    size = size << spu_malloc_shift;
    if (spu_malloc_tbl->addr & BLK_END) {
        idx = 0;
    } else {
        spu_mem_compact();
        for (; i < spu_malloc_max; i++) {
            if (!(spu_malloc_tbl[i].addr & BLK_END)) {
                if ((spu_malloc_tbl[i].addr & BLK_FREE) && spu_malloc_tbl[i].size >= size) {
                    idx = i;
                    break;
                }
            } else {
                idx = i;
                break;
            }
        }
    }
    if (idx == -1)
        return -1;
    if (spu_malloc_tbl[idx].addr & BLK_END) {
        if (idx < spu_malloc_max) {
            if (spu_malloc_tbl[idx].size - reserve >= size) {
                spu_malloc_next = idx + 1;
                spu_malloc_tbl[spu_malloc_next].addr = ((spu_malloc_tbl[idx].addr & BLK_MASK) + size) | BLK_END;
                spu_malloc_tbl[spu_malloc_next].size = spu_malloc_tbl[idx].size - size;
                spu_malloc_tbl[idx].size = size;
                spu_malloc_tbl[idx].addr &= BLK_MASK;
                return spu_malloc_tbl[idx].addr;
            }
            return -1;
        }
        return -1;
    }
    if (size < spu_malloc_tbl[idx].size && spu_malloc_next < spu_malloc_max) {
        unsigned long left;
        long new_addr;

        left = spu_malloc_tbl[idx].size - size;
        new_addr = spu_malloc_tbl[idx].addr + size;
        spu_malloc_tbl[spu_malloc_next + 1].addr = spu_malloc_tbl[spu_malloc_next].addr;
        spu_malloc_tbl[spu_malloc_next + 1].size = spu_malloc_tbl[spu_malloc_next].size;
        spu_malloc_tbl[spu_malloc_next].addr = new_addr | BLK_FREE;
        spu_malloc_tbl[spu_malloc_next].size = left;
        spu_malloc_next++;
    }
    spu_malloc_tbl[idx].addr &= BLK_MASK;
    spu_malloc_tbl[idx].size = size;
    return spu_malloc_tbl[idx].addr;
}

/* The dead `gap` assignment before the reserve is what orders uopt's registers: it enters
 * `a & BLK_MASK` and the subtraction in uopt's expression table ahead of `reserve`, so they take
 * $a0 and $t2. Both arms assign gap again, so no code is generated for it. */
int spu_mem_carve(idx, start, size)
    int idx;
    long start;
    long size;
{
    long a, base;
    long sz, gap, usable, reserve;

    a = spu_malloc_tbl[idx].addr;
    sz = spu_malloc_tbl[idx].size;
    gap = start - (a & BLK_MASK);
    if (spu_reverb_reserve == 0)
        reserve = 0;
    else
        reserve = (0x10000 - spu_reverb_preset_sizes[spu_reverb_type]) << spu_malloc_shift;
    if (a & BLK_END) {
        base = a & BLK_MASK;
        gap = start - base;
        usable = sz - gap - reserve;
    } else {
        base = a & BLK_MASK;
        gap = start - base;
        usable = sz - gap;
    }
    if (usable < size)
        return -1;
    if (a & BLK_END) {
        if (gap > 0) {
            if (spu_malloc_next > spu_malloc_max - 2)
                return -1;
            spu_malloc_tbl[spu_malloc_next].addr &= BLK_MASK;
            spu_malloc_tbl[spu_malloc_next].addr |= BLK_FREE;
            spu_malloc_tbl[spu_malloc_next].size = gap;
            spu_malloc_next++;
            spu_malloc_tbl[spu_malloc_next].addr = start;
            spu_malloc_tbl[spu_malloc_next].size = size;
        } else {
            if (spu_malloc_next >= spu_malloc_max)
                return -1;
            spu_malloc_tbl[spu_malloc_next].addr &= BLK_MASK;
            spu_malloc_tbl[spu_malloc_next].size = size;
        }
        spu_malloc_tbl[spu_malloc_next + 1].addr = (base + gap + size) | BLK_END;
        spu_malloc_tbl[spu_malloc_next + 1].size = sz - gap - size;
        spu_malloc_next++;
    } else if (gap > 0) {
        if (usable == size) {
            if (spu_malloc_next > spu_malloc_max - 2)
                return -1;
        } else if (spu_malloc_next >= spu_malloc_max) {
            return -1;
        }
        spu_malloc_tbl[idx].size = gap;
        spu_malloc_tbl[spu_malloc_next + 1].addr = spu_malloc_tbl[spu_malloc_next].addr;
        spu_malloc_tbl[spu_malloc_next + 1].size = spu_malloc_tbl[spu_malloc_next].size;
        spu_malloc_tbl[spu_malloc_next].addr = start;
        spu_malloc_tbl[spu_malloc_next].size = size;
        spu_malloc_next++;
        if (usable >= size) {
            spu_malloc_tbl[spu_malloc_next + 1].addr = spu_malloc_tbl[spu_malloc_next].addr;
            spu_malloc_tbl[spu_malloc_next + 1].size = spu_malloc_tbl[spu_malloc_next].size;
            spu_malloc_tbl[spu_malloc_next].addr = (base + gap + size) | BLK_FREE;
            spu_malloc_tbl[spu_malloc_next].size = usable - size;
            spu_malloc_next++;
        }
    } else {
        if (size < usable) {
            if (spu_malloc_next >= spu_malloc_max)
                return -1;
        }
        spu_malloc_tbl[idx].addr &= BLK_MASK;
        spu_malloc_tbl[idx].size = size;
        if (size < usable) {
            spu_malloc_tbl[spu_malloc_next + 1].addr = spu_malloc_tbl[spu_malloc_next].addr;
            spu_malloc_tbl[spu_malloc_next + 1].size = spu_malloc_tbl[spu_malloc_next].size;
            spu_malloc_tbl[spu_malloc_next].addr = (base + size) | BLK_FREE;
            spu_malloc_tbl[spu_malloc_next].size = usable - size;
            spu_malloc_next++;
        }
    }
    return start;
}

/* The search loop indexes spu_malloc_tbl[i] under `while (1)` with no entry pointer, and the
 * first-block branch stores tbl[1], tbl[0], tbl[2]. The (long) casts on the masked address
 * passed to spu_mem_carve matter: without them uopt precolours the masked address to $a1 (the
 * argument register) and start loses $a1. `unused` holds a frame slot. */
int SpuMallocWithStartAddr(a0, a1)
    long a0, a1;
{
    long end;
    long mask;
    long avail;
    long start;
    long unused;
    long i;
    long ret;
    long reserve;

    mask = 1 << spu_malloc_shift;
    if (spu_reverb_reserve == 0)
        reserve = 0;
    else
        reserve = (0x10000 - spu_reverb_preset_sizes[spu_reverb_type]) << spu_malloc_shift;
    mask = mask - 1;
    a1 = a1 + ((a1 & ~mask) ? mask : 0);
    a1 = a1 >> spu_malloc_shift;
    a1 = a1 << spu_malloc_shift;
    start = a0;
    start = start + ((start & ~mask) ? mask : 0);
    start = start >> spu_malloc_shift;
    start = start << spu_malloc_shift;
    if (start < 0x1000)
        return -1;
    end = start + a1;
    if ((0x10000 << spu_malloc_shift) - reserve < end)
        return -1;
    if (spu_malloc_tbl->addr & BLK_END) {
        avail = ((spu_malloc_tbl->size - start) - a1) + 0x1000;
        if (start > 0x1000) {
            if (spu_malloc_next > spu_malloc_max - 2)
                return -1;
            spu_malloc_tbl[1].addr = start;
            spu_malloc_tbl[1].size = a1;
            spu_malloc_tbl[0].addr = 0x80001000;
            spu_malloc_tbl[0].size = start - 0x1000;
            spu_malloc_tbl[2].addr = end | BLK_END;
            spu_malloc_tbl[2].size = avail;
            spu_malloc_next = 2;
        } else {
            if (spu_malloc_next >= spu_malloc_max)
                return -1;
            spu_malloc_tbl[0].addr = start;
            spu_malloc_tbl[0].size = a1;
            spu_malloc_tbl[1].addr = end | BLK_END;
            spu_malloc_tbl[1].size = avail;
            spu_malloc_next = 1;
        }
        return start;
    }
    spu_mem_compact();
    i = 0;
    while (1) {
        if (spu_malloc_tbl[i].addr & BLK_FREE) {
            if (start >= (spu_malloc_tbl[i].addr & BLK_MASK)) {
                if (start >= (spu_malloc_tbl[i].addr & BLK_MASK) + spu_malloc_tbl[i].size) {
                    if (!(spu_malloc_tbl[i + 1].addr & BLK_END)) {
                        i++;
                        continue;
                    }
                }
                avail = (spu_malloc_tbl[i].size - start) + (spu_malloc_tbl[i].addr & BLK_MASK);
                if (avail < a1) {
                    i++;
                    continue;
                }
                ret = spu_mem_carve(i, start, a1);
                break;
            }
            avail = spu_malloc_tbl[i].size;
            if (avail < a1) {
                i++;
                continue;
            }
            ret = spu_mem_carve(i, (long)(spu_malloc_tbl[i].addr & BLK_MASK), a1);
            break;
        }
        if (!(spu_malloc_tbl[i].addr & BLK_END)) {
            i++;
            continue;
        }
        avail = spu_malloc_tbl[i].size - reserve;
        if (avail < a1)
            return -1;
        ret = spu_mem_carve(i, (long)(spu_malloc_tbl[i].addr & BLK_MASK), a1);
        break;
    }
    return ret;
}

int spu_mem_range_used(addr)
    unsigned long addr;
{
    int i;
    unsigned long a, p;

    p = addr;
    for (i = 0;; i++) {
        a = spu_malloc_tbl[i].addr;
        if (!(a & BLK_FREE)) {
            if (a & BLK_END)
                break;
            if ((a & BLK_MASK) >= p)
                return 1;
            if (p < (a & BLK_MASK) + spu_malloc_tbl[i].size)
                return 1;
        }
    }
    return 0;
}

void SpuFree(p)
    unsigned long p;
{
    unsigned long addr;
    int i, n;
    BLK *b;
    unsigned long a;

    addr = p;
    i = 0;
    n = spu_malloc_max;
    if (n > 0) {
        b = spu_malloc_tbl;
        do {
            a = b->addr;
            if (a & BLK_END)
                break;
            if (addr == a) {
                b->addr = a | BLK_FREE;
                break;
            }
            i++;
            b++;
        } while (i != n);
    }
    spu_mem_compact();
}

void spu_mem_dump()
{
    int i;

    spu_mem_compact();
    for (i = 0; i <= spu_malloc_max; i++) {
        printf(spu_malloc_dump_fmt, i, spu_malloc_tbl[i].addr, spu_malloc_tbl[i].size);
        if (spu_malloc_tbl[i].addr & BLK_END)
            return;
    }
}
