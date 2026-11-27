/*
 * shell: Sony SPU library, transfer-status and sound-RAM allocator (SpuIsTransferCompleted,
 * SpuInitMalloc, SpuMalloc, SpuMallocWithStartAddr, SpuFree). The allocator keeps a table of
 * {addr, size} pairs in main RAM; bit 31 of addr marks a free block, bit 30 the end marker.
 */
#include "common.h"

extern int D_80079F64, D_80079F68, D_80079F6C;
extern int func_8005AA40();

int SpuIsTransferCompleted(wait)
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

void spu_set_transfer_pending(mode)
    int mode;
{
    if (mode == 1) {
        D_80079F68 = 0;
        return;
    }
    D_80079F68 = 1;
}

int spu_transfer_pending()
{
    if (D_80079F68 == 0)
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
static unsigned short *D_80079C30 = (unsigned short *)0x1F801C00;   /* SPU registers */
static int D_80079C34 = 0, D_80079C38 = 0;
static char D_80079C3C[] = "[%d] %08x / %08x\n";

static int D_800DEE80;
static BLK *D_800DEE84;

/* NON_MATCHING: 79/133 (was 125). Unrotated skip loop (while(1){b=p->addr; if (b != DEAD) break; p++;}), `break` out of the swap loop with i = i + 1, swap through a temp t = cur->addr, mirrored size compare. Remaining: in the merge loop the ROM indexes p with the copy j ($7) and sets i from the shared i+1 temp ($8); ours does the opposite; constant-first bne on BLK_DEAD; 0x40000000 const in $16 */
void spu_mem_compact()
{
    int i, j, n;
    BLK *tbl, *cur, *p;
    unsigned long a, b, size, t;

    i = 0;
    n = D_80079C34;
    tbl = D_800DEE84;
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

int SpuInitMalloc(n, tbl)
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
    round = 1 << D_800DEE80;
    if (D_80079F6C == 0)
        reserve = 0;
    else
        reserve = (0x10000 - D_80079950[D_8013E44C]) << D_800DEE80;
    round = round - 1;
    if (size & ~round)
        up = round;
    else
        up = 0;
    size = size + up;
    size = (long)size >> D_800DEE80;
    size = size << D_800DEE80;
    if (D_800DEE84->addr & BLK_END) {
        idx = 0;
    } else {
        spu_mem_compact();
        if (D_80079C34 > 0) {
            b = D_800DEE84;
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
            } while (i < D_80079C34);
        }
    }
    if (idx == -1)
        return -1;
    b = D_800DEE84 + idx;
    a = b->addr;
    if (a & BLK_END) {
        if (idx < D_80079C34) {
            if (b->size - reserve >= size) {
                nb = D_800DEE84 + (idx + 1);
                nb->addr = ((a & BLK_MASK) + size) | BLK_END;
                nb->size = b->size - size;
                b->size = size;
                b->addr = b->addr & BLK_MASK;
                D_80079C38 = idx + 1;
                return b->addr;
            }
            return -1;
        }
        return -1;
    }
    avail = b->size;
    if (size < avail && D_80079C38 < D_80079C34) {
        nb = D_800DEE84 + D_80079C38;
        rest = nb->size;
        nb[1].addr = nb->addr;
        nb->addr = (a + size) | BLK_FREE;
        nb->size = avail - size;
        nb[1].size = rest;
        D_80079C38++;
    }
    b->addr = b->addr & BLK_MASK;
    b->size = size;
    return b->addr;
}

/* NON_MATCHING: 197/211 by the aligned metric (was 191) but now the ROM's size 0x34c: the `n - 2 < idx` compare is written `D_80079C38 > D_80079C34 - 2` (gives the ROM's addiu -2 / slt order) and the tail is `nb++; nb->addr..; nb->size..` (ROM's trailing addiu nb,8). Remaining: ent in $v0 (ours $v1), a copied into $v1 (ours no copy), nb in $a3 (ours $t1 plus a `move` copy), frame 0x30 vs 0x28, the ROM's dead `addiu nb, 8` in the gap>0 arm. Earlier notes: Rebuilt against the ROM: volatile `left` (the ROM stores it to 0($sp) and reloads at each use), D_80079C38 used directly (promoted into $t1), the common code duplicated per END/not-END arm. Remaining: register numbers (ROM: ent $v0, a copied $v1, nb $a3, reserve $t3), the ROM's dead `addiu nb, 8` after stores (nb++ in the source?), frame 0x28 vs 0x30 */
int spu_mem_carve(idx, start, size)
    int idx;
    unsigned long start;
    long size;
{
    BLK *ent, *nb;
    unsigned long a, base, t;
    long sz, gap, usable, reserve;
    volatile long left;

    ent = D_800DEE84 + idx;
    a = ent->addr;
    sz = ent->size;
    if (D_80079F6C == 0)
        reserve = 0;
    else
        reserve = (0x10000 - D_80079950[D_8013E44C]) << D_800DEE80;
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
            if (D_80079C38 > D_80079C34 - 2)
                return -1;
            nb = D_800DEE84 + D_80079C38;
            nb->addr = nb->addr & BLK_MASK;
            nb->addr = nb->addr | BLK_FREE;
            nb->size = gap;
            D_80079C38++;
            nb = D_800DEE84 + D_80079C38;
            nb->addr = start;
            nb->size = size;
        } else {
            if (D_80079C38 >= D_80079C34)
                return -1;
            nb = D_800DEE84 + D_80079C38;
            nb->addr = nb->addr & BLK_MASK;
            nb->size = size;
        }
        nb++;
        nb->addr = (base + gap + size) | BLK_END;
        D_80079C38++;
        nb->size = left - size;
        return start;
    }
    if (gap > 0) {
        if (usable == size) {
            if (D_80079C38 > D_80079C34 - 2)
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
        D_80079C38++;
        if (usable >= size) {
            nb[2].addr = nb[1].addr;
            nb[2].size = nb[1].size;
            nb[1].addr = (base + gap + size) | BLK_FREE;
            nb[1].size = usable - size;
            D_80079C38++;
        }
        return start;
    }
    if (size < usable) {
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

    mask = 1 << D_800DEE80;
    if (D_80079F6C == 0)
        reserve = 0;
    else
        reserve = (0x10000 - D_80079950[D_8013E44C]) << D_800DEE80;
    mask = mask - 1;
    if (a1 & ~mask)
        rb = mask;
    else
        rb = 0;
    a1 = a1 + rb;
    a1 = a1 >> D_800DEE80;
    a1 = a1 << D_800DEE80;
    if (a0 & ~mask)
        rb = mask;
    else
        rb = 0;
    a0 = a0 + rb;
    a0 = a0 >> D_800DEE80;
    a0 = a0 << D_800DEE80;
    if (a0 < 0x1000)
        return -1;
    end = a0 + a1;
    if ((0x10000 << D_800DEE80) - reserve < end)
        return -1;
    if (D_800DEE84->addr & BLK_END) {
        avail = ((D_800DEE84->size - a0) - a1) + 0x1000;
        if (a0 > 0x1000) {
            if (D_80079C38 > D_80079C34 - 2)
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
    spu_mem_compact();
    b = D_800DEE84;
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
        a = D_800DEE84[i].addr;
        if (!(a & BLK_FREE)) {
            if (a & BLK_END)
                break;
            if ((a & BLK_MASK) >= p)
                return 1;
            if (p < (a & BLK_MASK) + D_800DEE84[i].size)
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
    spu_mem_compact();
}

/* NON_MATCHING: 9/51; only register/schedule differences remain */
void spu_mem_dump()
{
    int i;
    BLK *b;

    spu_mem_compact();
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
