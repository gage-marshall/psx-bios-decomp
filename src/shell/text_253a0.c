/*
 * shell: double-buffered GPU packet list upload. func_8003D784 copies a GPU ordering-table
 * packet chain (tag word = length << 24 | next address) into a buffer, relocating the links;
 * func_8003D5D0 queues a frame (draw env, display env, chain) into the buffer not on screen
 * and func_8003D3A0 (a root-counter/event callback) sends it once the counter has passed.
 */
#include "common.h"

struct Env1 { int w[23]; };     /* 0x5C bytes */
struct Env2 { char b[0x14]; };  /* 0x14 bytes, byte-aligned */

extern void func_8003D784();
extern void func_8003D8B4();
extern void func_8004F410();
extern void func_8004F464();
extern void func_8004F51C();
extern void func_80059E60();
extern int func_80059F08();
extern void func_80059F40();
extern void func_80059F84();
extern void func_80059FB8();
extern int func_8005AA10();
extern void func_8005AA20();
extern void func_8005AA50();
extern void func_8005AAD0();
extern void func_8005AB70();

extern int D_80066C80;
extern int D_80066C84;
extern int D_80079E20;
extern struct Env1 D_80083BB0[2];
extern struct Env2 D_80083C68[2];
extern volatile short D_80083C90;
extern volatile int D_80083C94;
extern int D_80083C98;
extern char D_800F0F08[2][0x10000];

/* NON_MATCHING: saved s0/s1 slots 4 bytes lower than the ROM (hidden 4-byte frame slot at sp+0x18) */
void func_8003D3A0() {
    int n;
    int limit;

    if (D_80083C94 != 0) {
        if (D_80079E20 != 0)
            n = 0x4A;
        else
            n = 0x16;
        func_80059FB8(0xF2000002);
        limit = n * 0x108;
        while (func_80059F08(0xF2000002) < limit)
            ;
        func_8004F464(&D_80083BB0[D_80083C90]);
        func_8004F51C(&D_80083C68[D_80083C90]);
        func_8004F410(D_800F0F08[D_80083C90]);
        D_80083C94--;
    }
}

void func_8003D4C0() {
    func_8005AAD0();
    D_80066C80 = func_8005AA10(0xF2000003, 2, 0x1000, func_8003D3A0);
    func_8005AA20(D_80066C80);
    func_80059E60(0xF2000003, 1, 0x1000);
    func_80059F40(0xF2000003);
    func_80059E60(0xF2000002, 0xFFFF, 0x2000);
    func_80059F40(0xF2000002);
    func_8005AA50();
    D_80083C94 = 0;
    D_80083C98 = 0;
    D_80083C90 = 0;
    D_80066C84 = 1;
}

void func_8003D574() {
    if (D_80066C84 != 0) {
        func_8005AB70(D_80066C80);
        func_80059E60(0xF2000002, 0, 0x2000);
        func_80059F84(0xF2000002);
        D_80066C84 = 0;
    }
}

void func_8003D5D0(list, env1, env2)
    unsigned *list;
    struct Env1 env1;
    struct Env2 env2;
{
    int i;

    i = D_80083C90 ^ 1;
    func_8003D784(list, D_800F0F08[i]);
    D_80083BB0[i] = env1;
    D_80083C68[i] = env2;
    D_80083C90 = i;
    D_80083C94 = 2;
}

int func_8003D708(mode) int mode; {
    if (mode == 1)
        while (D_80083C94 >= 2)
            ;
    if (mode == 0)
        while (D_80083C94 != 0)
            ;
    return D_80083C94;
}

struct Tag {
    unsigned addr : 24;
    unsigned len : 8;
};

/* NON_MATCHING: register allocation differs (61/76), logic identical */
void func_8003D784(src, dst)
    struct Tag *src;
    struct Tag *dst;
{
    unsigned n;
    struct Tag *p;
    unsigned len;

    n = 0;
    p = dst;
    for (;;) {
        len = src->len;
        if (n + len >= 0x4000)
            break;
        p = &dst[n];
        p->len = len;
        n++;
        if (src->len != 0) {
            func_8003D8B4(p + 1, src + 1, src->len);
            n += src->len;
        }
        if (src->addr == 0xFFFFFF)
            break;
        p->addr = (unsigned)&dst[n];
        src = (struct Tag *)src->addr;
    }
    p->len = 0;
    p->addr = 0xFFFFFF;
}

/* NON_MATCHING: 3 instructions: decrement of n scheduled differently in the copy loop */
void func_8003D8B4(dst, src, n)
    int *dst;
    int *src;
    int n;
{
    while (n--)
        *dst++ = *src++;
}
