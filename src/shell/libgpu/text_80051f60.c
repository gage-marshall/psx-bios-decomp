/*
 * libgpu otag.c ("otag.c,v 1.1 1995/02/15"): ordering-table debug helpers (primitive code ->
 * name/length lookup, DrawOTag and DumpOTag with packet length checking). libsnd follows in
 * its own object (src/shell/libsnd/text_800522f0.c).
 */
#include "common.h"

#define getaddr(p)  ((*(u32 *)(p) << 8) >> 8)
#define getlen(p)   (*(u32 *)(p) >> 24)
#define nextprim(p) ((u32 *)(getaddr(p) | 0x80000000))

extern void (*D_80079338)();            /* library printf hook */
extern char *D_800794EC[];              /* primitive names, indexed by (code - 0x20) / 4 */
extern unsigned char D_800795AC[];      /* primitive lengths, same index */
extern char D_800795C4[];
extern char D_800795C8[];
extern char D_800795CC[];
extern char D_800795DC[];
extern char D_800795E4[];
extern char D_800795F0[];
extern char D_800795F4[];
extern char D_80079600[];
extern char D_80079608[];

extern void func_8004F398();
extern char *func_80051F60();
extern int func_80051FC0();
extern int func_80052258();

char *func_80051F60(code)
    u8 code;
{
    if (code == 2)
        return D_800795C4;
    if (code >= 0x20 && code < 0x80)
        return D_800794EC[(code - 0x20) >> 2];
    return D_800795C8;
}

int func_80051FC0(code)
    u8 code;
{
    if (code == 2)
        return 3;
    if (code >= 0x20 && code < 0x80)
        return D_800795AC[(code - 0x20) >> 2];
    return 0;
}

void func_80052014(ot)
    u32 *ot;
{
    while (getaddr(ot) != 0xFFFFFF) {
        if (getlen(ot) & 0xFF)
            func_8004F398(ot);
        ot = nextprim(ot);
    }
    if (getlen(ot) & 0xFF)
        func_8004F398(ot);
}

void func_800520C4(ot)
    u32 *ot;
{
    int n;
    int unused[1];

    n = 1; D_80079338(D_800795CC, 0);
    while (getaddr(ot) != 0xFFFFFF) {
        if ((getlen(ot) & 0xFF) == 0) {
            if (getlen(nextprim(ot)) & 0xFF)
                D_80079338(D_800795DC, n);
            n++;
        } else {
            func_80052258(D_800795E4, ot);
            D_80079338(D_800795F0, func_80051F60(((u8 *)ot)[7]));
        }
        ot = nextprim(ot);
    }
    func_80052258(D_800795F4, ot);
    D_80079338(D_80079600, func_80051F60(((u8 *)ot)[7]));
}

int func_80052258(where, p)
    char *where;
    u32 *p;
{
    int len;

    len = func_80051FC0(((u8 *)p)[7]);
    if (len != 0 && len != (getlen(p) & 0xFF)) {
        D_80079338(D_80079608, where, p, func_80051F60(((u8 *)p)[7]), getlen(p) & 0xFF);
        return -1;
    }
    return 0;
}
