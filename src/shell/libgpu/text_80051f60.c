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

extern void DrawPrim();
extern char *gpu_prim_name();
extern int gpu_prim_len();
extern int CheckPrim();

char *gpu_prim_name(code)
    u8 code;
{
    if (code == 2)
        return D_800795C4;
    if (code >= 0x20 && code < 0x80)
        return D_800794EC[(code - 0x20) >> 2];
    return D_800795C8;
}

int gpu_prim_len(code)
    u8 code;
{
    if (code == 2)
        return 3;
    if (code >= 0x20 && code < 0x80)
        return D_800795AC[(code - 0x20) >> 2];
    return 0;
}

void gpu_draw_otag_checked(ot)
    u32 *ot;
{
    while (getaddr(ot) != 0xFFFFFF) {
        if (getlen(ot) & 0xFF)
            DrawPrim(ot);
        ot = nextprim(ot);
    }
    if (getlen(ot) & 0xFF)
        DrawPrim(ot);
}

void DumpOTag(ot)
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
            CheckPrim(D_800795E4, ot);
            D_80079338(D_800795F0, gpu_prim_name(((u8 *)ot)[7]));
        }
        ot = nextprim(ot);
    }
    CheckPrim(D_800795F4, ot);
    D_80079338(D_80079600, gpu_prim_name(((u8 *)ot)[7]));
}

int CheckPrim(where, p)
    char *where;
    u32 *p;
{
    int len;

    len = gpu_prim_len(((u8 *)p)[7]);
    if (len != 0 && len != (getlen(p) & 0xFF)) {
        D_80079338(D_80079608, where, p, gpu_prim_name(((u8 *)p)[7]), getlen(p) & 0xFF);
        return -1;
    }
    return 0;
}
