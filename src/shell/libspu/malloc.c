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

/* NON_MATCHING: 4 edits, 10 register differences (was 6/18), 133 words as in the ROM.
 * Set cur inside the sort guard and read the table entry directly in the sort and end
 * tests. The merge loop still uses the shared i+1 temp where the ROM uses the j copy,
 * and the skip compare and index scheduling differ. Moving j into the free-block arm,
 * reversing the compare, and assignment-in-condition forms did not fix them. */
void spu_mem_compact()
{
    int i, j, n;
    BLK *tbl, *cur, *p;
    unsigned long a, b, size, t;

    i = 0;
    n = spu_malloc_max;
    tbl = spu_malloc_tbl;
    if (n > 0) {
        cur = tbl;
        do {
            a = cur->addr;
            j = i + 1;
            if (a & BLK_FREE) {
                p = tbl + j;
                while (1) {
                    b = p->addr;
                    if (b != BLK_DEAD)
                        break;
                    p++;
                }
                if ((b & BLK_FREE) && (b & BLK_MASK) == (a & BLK_MASK) + cur->size) {
                    p->addr = BLK_DEAD;
                    cur->size = cur->size + p->size;
                    continue;
                }
            }
            i = j;
            cur++;
        } while (i < n);
        i = 0;
    }
    if (n > 0) {
        cur = tbl;
        do {
            if (cur->addr & BLK_END)
                break;
            j = i + 1;
            if (i < n - 1) {
                p = tbl + j;
                do {
                    b = p->addr;
                    if (b & BLK_END)
                        break;
                    if ((b & BLK_MASK) < (cur->addr & BLK_MASK)) {
                        t = cur->addr;
                        cur->addr = b;
                        size = cur->size;
                        cur->size = p->size;
                        p->addr = t;
                        p->size = size;
                    }
                    j++;
                    p++;
                } while (j < n);
            }
            i = i + 1;
            cur++;
        } while (i < n);
        i = 0;
    }
    if (n > 0) {
        cur = tbl;
        do {
            if (cur->addr & BLK_END)
                break;
            if (cur->addr == BLK_DEAD) {
                p = tbl + spu_malloc_next;
                cur->addr = p->addr;
                cur->size = p->size;
                spu_malloc_next = i;
                break;
            }
            i++;
            cur++;
        } while (i != n);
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

/* NON_MATCHING: 18 edits, 81 register differences (was 20/102). Testing the free
 * bit as a signed address and reading the END bit from the block directly reduce
 * register pressure. Rounding remains in three statements. The search-loop registers
 * and the final split/return scheduling still differ. Global indexing throughout
 * the search and replacing the bound with a local did not improve the result. */
int SpuMalloc(size)
    unsigned long size;
{
    int idx, i, up;
    unsigned long avail, rest;
    long reserve, round;
    BLK *b, *nb;
    unsigned long a;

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
        if (spu_malloc_max > 0) {
            b = spu_malloc_tbl;
            do {
                if (!(b->addr & BLK_END)) {
                    if ((long)b->addr < 0 && b->size >= size) {
                        idx = i;
                        break;
                    }
                } else {
                    idx = i;
                    break;
                }
                i++;
                b++;
            } while (i < spu_malloc_max);
        }
    }
    if (idx == -1)
        return -1;
    b = spu_malloc_tbl + idx;
    a = b->addr;
    if (b->addr & BLK_END) {
        if (idx < spu_malloc_max) {
            if (b->size - reserve >= size) {
                nb = spu_malloc_tbl + (idx + 1);
                nb->addr = ((a & BLK_MASK) + size) | BLK_END;
                nb->size = b->size - size;
                b->size = size;
                b->addr = b->addr & BLK_MASK;
                spu_malloc_next = idx + 1;
                return b->addr;
            }
            return -1;
        }
        return -1;
    }
    avail = b->size;
    if (size < avail && spu_malloc_next < spu_malloc_max) {
        nb = spu_malloc_tbl + spu_malloc_next;
        rest = nb->size;
        nb[1].addr = nb->addr;
        nb->addr = (a + size) | BLK_FREE;
        nb->size = avail - size;
        nb[1].size = rest;
        spu_malloc_next++;
    }
    b->addr = b->addr & BLK_MASK;
    b->size = size;
    return b->addr;
}

/* NON_MATCHING: 24 edits, 111 register/frame differences. The ROM has a 0x30 frame,
 * holds ent in $v0 and nb in $a3, and advances nb after the stores in the gap arm.
 * Keep the volatile left slot and the separate END/non-END calculations. Direct
 * table indexing, another address copy, and advancing nb explicitly in the gap arm
 * did not reduce the remaining differences overall. */
int spu_mem_carve(idx, start, size)
    int idx;
    unsigned long start;
    long size;
{
    BLK *ent, *nb;
    unsigned long a, base, t;
    long sz, gap, usable, reserve;
    volatile long left;

    ent = spu_malloc_tbl + idx;
    a = ent->addr;
    sz = ent->size;
    if (spu_reverb_reserve == 0)
        reserve = 0;
    else
        reserve = (0x10000 - spu_reverb_preset_sizes[spu_reverb_type]) << spu_malloc_shift;
    if (a & BLK_END) {
        base = a & BLK_MASK;
        gap = start - base;
        left = sz - gap;
        usable = left - reserve;
    } else {
        base = a & BLK_MASK;
        gap = start - base;
        left = sz - gap;
        usable = left;
    }
    if (usable < size)
        return -1;
    if (a & BLK_END) {
        if (gap > 0) {
            if (spu_malloc_next > spu_malloc_max - 2)
                return -1;
            nb = spu_malloc_tbl + spu_malloc_next;
            nb->addr = nb->addr & BLK_MASK;
            nb->addr = nb->addr | BLK_FREE;
            nb->size = gap;
            spu_malloc_next++;
            nb = spu_malloc_tbl + spu_malloc_next;
            nb->addr = start;
            nb->size = size;
        } else {
            if (spu_malloc_next >= spu_malloc_max)
                return -1;
            nb = spu_malloc_tbl + spu_malloc_next;
            nb->addr = nb->addr & BLK_MASK;
            nb->size = size;
        }
        nb++;
        nb->addr = (base + gap + size) | BLK_END;
        spu_malloc_next++;
        nb->size = left - size;
        return start;
    }
    if (gap > 0) {
        if (usable == size) {
            if (spu_malloc_next > spu_malloc_max - 2)
                return -1;
        } else if (spu_malloc_next >= spu_malloc_max) {
            return -1;
        }
        nb = spu_malloc_tbl + spu_malloc_next;
        ent->size = gap;
        t = nb->addr;
        sz = nb->size;
        nb->addr = start;
        nb->size = size;
        nb[1].addr = t;
        nb[1].size = sz;
        spu_malloc_next++;
        if (usable >= size) {
            nb[2].addr = nb[1].addr;
            nb[2].size = nb[1].size;
            nb[1].addr = (base + gap + size) | BLK_FREE;
            nb[1].size = usable - size;
            spu_malloc_next++;
        }
        return start;
    }
    if (size < usable) {
        if (spu_malloc_next >= spu_malloc_max)
            return -1;
    }
    ent->addr = a & BLK_MASK;
    ent->size = size;
    if (size < usable) {
        nb = spu_malloc_tbl + spu_malloc_next;
        nb[1].addr = nb->addr;
        sz = nb->size;
        nb->addr = (base + size) | BLK_FREE;
        nb->size = usable - size;
        nb[1].size = sz;
        spu_malloc_next++;
    }
    return start;
}

/* NON_MATCHING: 13 edits, 95 register/frame differences (was 16/86).
 * Copy the requested address to a separate start local before rounding. This gets
 * the extra copy the ROM emits but leaves start in $a3 instead of $a1. The spill
 * across spu_mem_compact and the search loop still differ. Indexing the global table
 * throughout and adding dead scalar/array locals did not fix the frame. */
int SpuMallocWithStartAddr(a0, a1)
    long a0, a1;
{
    unsigned long addr;
    long mask;
    long rb;
    long i;
    long end;
    long avail;
    long ret;
    long reserve;
    BLK *b;
    long start;

    mask = 1 << spu_malloc_shift;
    if (spu_reverb_reserve == 0)
        reserve = 0;
    else
        reserve = (0x10000 - spu_reverb_preset_sizes[spu_reverb_type]) << spu_malloc_shift;
    mask = mask - 1;
    if (a1 & ~mask)
        rb = mask;
    else
        rb = 0;
    a1 = a1 + rb;
    a1 = a1 >> spu_malloc_shift;
    a1 = a1 << spu_malloc_shift;
    start = a0;
    if (start & ~mask)
        rb = mask;
    else
        rb = 0;
    start = start + rb;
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
            spu_malloc_tbl[2].addr = end | BLK_END;
            spu_malloc_tbl[0].addr = 0x80001000;
            spu_malloc_tbl[0].size = start - 0x1000;
            spu_malloc_tbl[2].size = avail;
            spu_malloc_next = 2;
            return start;
        }
        if (spu_malloc_next >= spu_malloc_max)
            return -1;
        spu_malloc_tbl[0].addr = start;
        spu_malloc_tbl[0].size = a1;
        spu_malloc_tbl[1].addr = end | BLK_END;
        spu_malloc_tbl[1].size = avail;
        spu_malloc_next = 1;
        return start;
    }
    spu_mem_compact();
    b = spu_malloc_tbl;
    i = 0;
    for (;;) {
        addr = b->addr;
        if (addr & BLK_FREE) {
            unsigned long fa = addr & BLK_MASK;
            if (start >= fa) {
                avail = b->size - start;
                if (start >= fa + b->size) {
                    if (!(b[1].addr & BLK_END)) {
                        i++;
                        b++;
                        continue;
                    }
                }
                if ((long)(avail + fa) < a1) {
                    i++;
                    b++;
                    continue;
                }
                ret = spu_mem_carve(i, start, a1);
                break;
            }
            if (b->size < a1) {
                i++;
                b++;
                continue;
            }
            ret = spu_mem_carve(i, fa, a1);
            break;
        }
        if (!(addr & BLK_END)) {
            i++;
            b++;
            continue;
        }
        if (b->size - reserve < a1)
            return -1;
        ret = spu_mem_carve(i, addr & BLK_MASK, a1);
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
