/*
 * shell: Sony SPU library, transfer-status and sound-RAM allocator (SpuIsTransferCompleted,
 * SpuInitMalloc, SpuMalloc, SpuMallocWithStartAddr, SpuFree). The allocator keeps a table of
 * {addr, size} pairs in main RAM; bit 31 of addr marks a free block, bit 30 the end marker.
 */
#include "common.h"

extern int D_80079F64, D_80079F68, D_80079F6C;
extern int func_8005AA40();

int func_80056050(wait)
    int wait;
{
    int r;

    if (D_80079F68 == 1)
        return 1;
    r = func_8005AA40(D_80079F64);
    if (wait == 1) {
        if (r == 0) {
            do {
                r = func_8005AA40(D_80079F64);
            } while (r == 0);
        }
        D_80079F68 = 1;
        return r;
    }
    if (r == 1)
        D_80079F68 = 1;
    return r;
}

void func_800560F0(mode)
    int mode;
{
    if (mode == 1) {
        D_80079F68 = 0;
        return;
    }
    D_80079F68 = 1;
}

int func_80056118()
{
    if (D_80079F68 == 0)
        return 1;
    return 0;
}

typedef struct {
    unsigned long addr;     /* bit 31: free, bit 30: end marker, 0x2FFFFFFF: unused slot */
    unsigned long size;
} BLK;

#define BLK_FREE 0x80000000
#define BLK_END  0x40000000
#define BLK_MASK 0x0FFFFFFF
#define BLK_DEAD 0x2FFFFFFF

static int D_80079C34, D_80079C38;
static BLK *D_800DEE84;
static int D_800DEE80;
extern unsigned short *D_80079C30;

/* NON_MATCHING: 128/133; the ROM reloads D_800DEE84 in each branch instead of hoisting it above the first test */
void func_80056140()
{
    int i, j, n;
    BLK *tbl, *cur, *p;
    unsigned long a, b, size;

    n = D_80079C34;
    i = 0;
    tbl = D_800DEE84;
    if (n > 0) {
        cur = tbl;
        do {
            a = cur->addr;
            if (a & BLK_FREE) {
                p = tbl + (i + 1);
                while (p->addr == BLK_DEAD)
                    p++;
                b = p->addr;
                if ((b & BLK_FREE) && (a & BLK_MASK) + cur->size == (b & BLK_MASK)) {
                    p->addr = BLK_DEAD;
                    cur->size = cur->size + p->size;
                    continue;
                }
            }
            i++;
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
                    i = j;
                    if (b & BLK_END)
                        goto next;
                    a = cur->addr;
                    if ((b & BLK_MASK) < (a & BLK_MASK)) {
                        cur->addr = b;
                        size = cur->size;
                        cur->size = p->size;
                        p->addr = a;
                        p->size = size;
                    }
                    j++;
                    p++;
                } while (j < n);
            }
            i = i + 1;
        next:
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
                p = tbl + D_80079C38;
                cur->addr = p->addr;
                cur->size = p->size;
                D_80079C38 = i;
                break;
            }
            i++;
            cur++;
        } while (i != n);
    }
}

int func_80056354(n, tbl)
    int n;
    BLK *tbl;
{
    int shift;

    if (n > 0) {
        D_800DEE84 = tbl;
        D_80079C38 = 0;
        tbl->addr = 0x40001000;
        D_80079C34 = n;
        shift = ((D_80079C30[0x1AC / 2] & 0xE) >> 1) + 1;
        tbl->size = (0x10000 << shift) - 0x1000;
        D_800DEE80 = shift;
        return n;
    }
    return 0;
}

extern int D_80079F6C;
extern int D_8013E44C;
extern int D_80079950[];
extern char D_80079C3C[];
extern int func_80056664();
extern void func_8005A950();

/* NON_MATCHING: 167/169; ROM keeps D_800DEE80 in $a3 from function entry and saves live values across the func_80056140 call, mine re-reads the global */
int func_800563C0(size)
    unsigned long size;
{
    int idx, i, n;
    unsigned long need, avail, rest;
    long reserve, round;
    BLK *tbl, *b, *nb;
    unsigned long a;
    int sh;

    sh = D_800DEE80;
    if (D_80079F6C == 0)
        reserve = 0;
    else
        reserve = (0x10000 - D_80079950[D_8013E44C]) << sh;
    round = (1 << sh) - 1;
    i = 0;
    if (size & ~round)
        i = round;
    tbl = D_800DEE84;
    need = ((long)(size + i) >> sh) << sh;
    if (tbl->addr & BLK_END) {
        idx = 0;
    } else {
        func_80056140();
        i = 0;
        idx = -1;
        if (D_80079C34 > 0) {
            b = D_800DEE84;
            do {
                a = b->addr;
                if (a & BLK_END) {
                    idx = i;
                    break;
                }
                if ((a & BLK_FREE) && b->size >= need) {
                    idx = i;
                    break;
                }
                i++;
                b++;
            } while (i < D_80079C34);
        }
    }
    if (idx == -1)
        return -1;
    b = tbl + idx;
    a = b->addr;
    if (a & BLK_END) {
        if (idx < D_80079C34) {
            if (b->size - reserve >= need) {
                nb = tbl + (idx + 1);
                nb->addr = ((a & BLK_MASK) + need) | BLK_END;
                nb->size = b->size - need;
                b->size = need;
                b->addr = b->addr & BLK_MASK;
                D_80079C38 = idx + 1;
                return b->addr;
            }
            return -1;
        }
        return -1;
    }
    avail = b->size;
    if (need < avail && D_80079C38 < D_80079C34) {
        nb = tbl + D_80079C38;
        rest = nb->size;
        nb[1].addr = nb->addr;
        nb->addr = (a + need) | BLK_FREE;
        nb->size = avail - need;
        nb[1].size = rest;
        D_80079C38++;
    }
    b->addr = b->addr & BLK_MASK;
    b->size = need;
    return b->addr;
}

/* NON_MATCHING: first draft from the m2c output, not compared in detail */
int func_80056664(idx, start, size)
    int idx;
    unsigned long start;
    long size;
{
    BLK *ent, *nb;
    unsigned long a, base, t;
    long sz, gap, left, usable, reserve, slot;

    ent = D_800DEE84 + idx;
    a = ent->addr;
    sz = ent->size;
    if (D_80079F6C == 0)
        reserve = 0;
    else
        reserve = (0x10000 - D_80079950[D_8013E44C]) << D_800DEE80;
    base = a & BLK_MASK;
    gap = start - base;
    left = sz - gap;
    if (a & BLK_END)
        usable = left - reserve;
    else
        usable = left;
    if (usable < size)
        return -1;
    if (a & BLK_END) {
        if (gap > 0) {
            if (D_80079C34 - 2 < D_80079C38)
                return -1;
            nb = D_800DEE84 + D_80079C38;
            nb->addr = (nb->addr & BLK_MASK) | BLK_FREE;
            nb->size = gap;
            slot = D_80079C38 + 1;
            nb = D_800DEE84 + slot;
            nb->addr = start;
        } else {
            slot = D_80079C38;
            if (slot >= D_80079C34)
                return -1;
            nb = D_800DEE84 + slot;
            nb->addr &= BLK_MASK;
        }
        nb->size = size;
        nb[1].addr = (base + gap + size) | BLK_END;
        nb[1].size = left - size;
        D_80079C38 = slot + 1;
        return start;
    }
    if (gap > 0) {
        if (usable == size) {
            if (D_80079C34 - 2 < D_80079C38)
                return -1;
        } else if (D_80079C38 >= D_80079C34) {
            return -1;
        }
        nb = D_800DEE84 + D_80079C38;
        ent->size = gap;
        t = nb->addr;
        sz = nb->size;
        nb->addr = start;
        nb->size = size;
        nb[1].addr = t;
        nb[1].size = sz;
        slot = D_80079C38 + 1;
        if (usable >= size && usable != size) {
            nb[2].addr = nb[1].addr;
            nb[2].size = nb[1].size;
            nb[1].addr = (base + gap + size) | BLK_FREE;
            nb[1].size = usable - size;
            slot++;
        }
        D_80079C38 = slot;
        return start;
    }
    if (size >= usable) {
        if (D_80079C38 >= D_80079C34)
            return -1;
    }
    ent->addr = a & BLK_MASK;
    ent->size = size;
    if (size < usable) {
        nb = D_800DEE84 + D_80079C38;
        nb[1].addr = nb->addr;
        sz = nb->size;
        nb->addr = (base + size) | BLK_FREE;
        nb->size = usable - size;
        nb[1].size = sz;
        D_80079C38++;
    }
    return start;
}

/* NON_MATCHING: 179/206 instrs differ, size 0x31c vs 0x338. Structure matches (rounded sizes,
 * reserve, empty-table case, free-block search with the increment duplicated at each `continue`,
 * call result returned through `ret`); the ROM additionally has a 0x38 frame (a0 and a1 copied to
 * $a3/$t1 and a local spilled at 0x28 across func_80056140) and different register numbering. */
int func_800569B0(a0, a1)
    long a0, a1;
{
    long mask;
    long rb;
    long ra;
    long end;
    long i;
    long avail;
    long reserve;
    BLK *b;
    unsigned long addr;
    long ret;

    mask = 1 << D_800DEE80;
    if (D_80079F6C == 0)
        reserve = 0;
    else
        reserve = (0x10000 - D_80079950[D_8013E44C]) << D_800DEE80;
    mask = mask - 1;
    rb = 0;
    if (a1 & ~mask)
        rb = mask;
    a1 = ((a1 + rb) >> D_800DEE80) << D_800DEE80;
    ra = 0;
    if (a0 & ~mask)
        ra = mask;
    a0 = ((a0 + ra) >> D_800DEE80) << D_800DEE80;
    if (a0 < 0x1000)
        return -1;
    end = a0 + a1;
    if ((0x10000 << D_800DEE80) - reserve < end)
        return -1;
    if (D_800DEE84->addr & BLK_END) {
        avail = ((D_800DEE84->size - a0) - a1) + 0x1000;
        if (a0 > 0x1000) {
            if (D_80079C34 - 2 < D_80079C38)
                return -1;
            D_800DEE84[1].addr = a0;
            D_800DEE84[1].size = a1;
            D_800DEE84[2].addr = end | BLK_END;
            D_800DEE84[0].addr = 0x80001000;
            D_800DEE84[0].size = a0 - 0x1000;
            D_800DEE84[2].size = avail;
            D_80079C38 = 2;
            return a0;
        }
        if (D_80079C38 >= D_80079C34)
            return -1;
        D_800DEE84[0].addr = a0;
        D_800DEE84[0].size = a1;
        D_800DEE84[1].addr = end | BLK_END;
        D_800DEE84[1].size = avail;
        D_80079C38 = 1;
        return a0;
    }
    func_80056140();
    i = 0;
    b = D_800DEE84;
    for (;;) {
        addr = b->addr;
        if (addr & BLK_FREE) {
            unsigned long fa = addr & BLK_MASK;
            if ((unsigned long)a0 >= fa) {
                avail = b->size - a0;
                if ((unsigned long)a0 >= fa + b->size) {
                    if (!(b[1].addr & BLK_END)) {
                        i++;
                        b++;
                        continue;
                    }
                }
                if (avail + fa < a1) {
                    i++;
                    b++;
                    continue;
                }
                ret = func_80056664(i, a0, a1);
                break;
            }
            if (b->size < a1) {
                i++;
                b++;
                continue;
            }
            ret = func_80056664(i, fa, a1);
            break;
        }
        if (!(addr & BLK_END)) {
            i++;
            b++;
            continue;
        }
        if (b->size - reserve < a1)
            return -1;
        ret = func_80056664(i, addr & BLK_MASK, a1);
        break;
    }
    return ret;
}

/* NON_MATCHING: 33/34; layout matches; ROM has b in $v1 and the loaded word in $v0 with the masked value in a separate $a1, mine reuses the word register */
int func_80056CE8(addr)
    unsigned long addr;
{
    BLK *b;
    unsigned long a;
    int r;

    r = 0;
    b = D_800DEE84;
    for (;; b++) {
        a = b->addr;
        if (!(a & BLK_FREE)) {
            if (a & BLK_END)
                break;
            a &= BLK_MASK;
            if (a >= addr)
                return 1;
            if (addr < a + b->size)
                return 1;
        }
    }
    return r;
}

void func_80056D70(p)
    unsigned long p;
{
    unsigned long addr;
    int i, n;
    BLK *b;
    unsigned long a;

    addr = p;
    i = 0;
    n = D_80079C34;
    if (n > 0) {
        b = D_800DEE84;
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
    func_80056140();
}

/* NON_MATCHING: 9/51; only register/schedule differences remain */
void func_80056DE4()
{
    int i;
    BLK *b;

    func_80056140();
    i = 0;
    if (D_80079C34 >= 0) {
        b = D_800DEE84;
        do {
            func_8005A950(D_80079C3C, i, b->addr, b->size);
            b = D_800DEE84 + i;
            if (b->addr & BLK_END)
                return;
            i++;
            b++;
        } while (D_80079C34 >= i);
    }
}
