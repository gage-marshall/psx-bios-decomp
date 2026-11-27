/*
 * shell: Sony SPU library, transfer-status and sound-RAM allocator (SpuIsTransferCompleted,
 * SpuInitMalloc, SpuMalloc, SpuMallocWithStartAddr, SpuFree). The allocator keeps a table of
 * {addr, size} pairs in main RAM; bit 31 of addr marks a free block, bit 30 the end marker.
 */
#include "common.h"

extern int spu_transfer_event, spu_transfer_idle, spu_reverb_reserve;
extern int func_8005AA40();

int SpuIsTransferCompleted(wait)
    int wait;
{
    int r;

    if (spu_transfer_idle == 1)
        return 1;
    r = func_8005AA40(spu_transfer_event);
    if (wait == 1) {
        if (r == 0) {
            do {
                r = func_8005AA40(spu_transfer_event);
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

/* NON_MATCHING: 79/133 (was 125). Unrotated skip loop (while(1){b=p->addr; if (b != DEAD) break; p++;}), `break` out of the swap loop with i = i + 1, swap through a temp t = cur->addr, mirrored size compare. Remaining: in the merge loop the ROM indexes p with the copy j ($7) and sets i from the shared i+1 temp ($8); ours does the opposite; constant-first bne on BLK_DEAD; 0x40000000 const in $16 */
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
    cur = tbl;
    if (n > 0) {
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
                    a = cur->addr;
                    if ((b & BLK_MASK) < (a & BLK_MASK)) {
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
            a = cur->addr;
            if (a & BLK_END)
                break;
            if (a == BLK_DEAD) {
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
extern void func_8005A950();

/* NON_MATCHING: 125/169 (was 134); the rounding is three statements (`size = size + up; size = (long)size >> s; size = size << s;`), in place as in the ROM; the search loop now has the ROM's block layout (no `a` local there: fresh b->addr tests; `if (!(END)) { free test } else { idx = i; break; }` puts the END exit stub last). Remaining: register numbers (ROM: n $t2, reserve $t4, tbl $t5, 0x80000000 in $a0; ours runs out of temps and puts tbl in $31, plus a `move` copying a); 0x29c vs 0x2a4. Declaration order of the locals makes no difference (1500 permutations) */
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
                    if ((b->addr & BLK_FREE) && b->size >= size) {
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
    if (a & BLK_END) {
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

/* NON_MATCHING: 197/211 by the aligned metric (was 191) but now the ROM's size 0x34c: the `n - 2 < idx` compare is written `spu_malloc_next > spu_malloc_max - 2` (gives the ROM's addiu -2 / slt order) and the tail is `nb++; nb->addr..; nb->size..` (ROM's trailing addiu nb,8). Remaining: ent in $v0 (ours $v1), a copied into $v1 (ours no copy), nb in $a3 (ours $t1 plus a `move` copy), frame 0x30 vs 0x28, the ROM's dead `addiu nb, 8` in the gap>0 arm. Earlier notes: Rebuilt against the ROM: volatile `left` (the ROM stores it to 0($sp) and reloads at each use), spu_malloc_next used directly (promoted into $t1), the common code duplicated per END/not-END arm. Remaining: register numbers (ROM: ent $v0, a copied $v1, nb $a3, reserve $t3), the ROM's dead `addiu nb, 8` after stores (nb++ in the source?), frame 0x28 vs 0x30 */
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

/* NON_MATCHING: 141/206 (was 151), size 0x328 vs 0x338. The two roundings are written as three statements each (`a1 = a1 + rb; a1 = a1 >> s; a1 = a1 << s;`), which makes them in-place like the ROM's (the a1 one now matches exactly); `n - 2 < idx` is written `idx > n - 2`. Still different: the ROM rounds a0 into a separate register ($a1; a0's entry copy stays in $a3) with a `move` in a delay slot, tbl in $v1/i in $t0, saves at 40/60/24 of a 0x38 frame. Earlier: Rounding of both sizes is now if/else into ONE temp (as in the ROM), BLK.size is signed (the ROM compares sizes with slt, addresses with sltu). Remaining: register numbers (ROM keeps rounded a0 in $a1-style separate var, table pointer in $v1), the 0x38 frame and the spills across spu_mem_compact */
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
    if (a0 & ~mask)
        rb = mask;
    else
        rb = 0;
    a0 = a0 + rb;
    a0 = a0 >> spu_malloc_shift;
    a0 = a0 << spu_malloc_shift;
    if (a0 < 0x1000)
        return -1;
    end = a0 + a1;
    if ((0x10000 << spu_malloc_shift) - reserve < end)
        return -1;
    if (spu_malloc_tbl->addr & BLK_END) {
        avail = ((spu_malloc_tbl->size - a0) - a1) + 0x1000;
        if (a0 > 0x1000) {
            if (spu_malloc_next > spu_malloc_max - 2)
                return -1;
            spu_malloc_tbl[1].addr = a0;
            spu_malloc_tbl[1].size = a1;
            spu_malloc_tbl[2].addr = end | BLK_END;
            spu_malloc_tbl[0].addr = 0x80001000;
            spu_malloc_tbl[0].size = a0 - 0x1000;
            spu_malloc_tbl[2].size = avail;
            spu_malloc_next = 2;
            return a0;
        }
        if (spu_malloc_next >= spu_malloc_max)
            return -1;
        spu_malloc_tbl[0].addr = a0;
        spu_malloc_tbl[0].size = a1;
        spu_malloc_tbl[1].addr = end | BLK_END;
        spu_malloc_tbl[1].size = avail;
        spu_malloc_next = 1;
        return a0;
    }
    spu_mem_compact();
    b = spu_malloc_tbl;
    i = 0;
    for (;;) {
        addr = b->addr;
        if (addr & BLK_FREE) {
            unsigned long fa = addr & BLK_MASK;
            if (a0 >= fa) {
                avail = b->size - a0;
                if (a0 >= fa + b->size) {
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
                ret = spu_mem_carve(i, a0, a1);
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

/* NON_MATCHING: 9/51; only register/schedule differences remain */
void spu_mem_dump()
{
    int i;
    BLK *b;

    spu_mem_compact();
    i = 0;
    if (spu_malloc_max >= 0) {
        b = spu_malloc_tbl;
        do {
            func_8005A950(spu_malloc_dump_fmt, i, b->addr, b->size);
            b = spu_malloc_tbl + i;
            if (b->addr & BLK_END)
                return;
            i++;
            b++;
        } while (spu_malloc_max >= i);
    }
}
