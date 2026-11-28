/*
 * libgpu otag.c ("otag.c,v 1.1 1995/02/15"): ordering-table debug helpers (primitive code ->
 * name/length lookup, DrawOTag and DumpOTag with packet length checking). libsnd follows in
 * its own object (src/shell/libsnd/voice.c).
 */
#include "common.h"

#define getaddr(p)  ((*(u32 *)(p) << 8) >> 8)
#define getlen(p)   (*(u32 *)(p) >> 24)
#define nextprim(p) ((u32 *)(getaddr(p) | 0x80000000))

extern void (*gpu_printf)();            /* library printf hook */
char gpu_otag_rcsid[] = "otag.c,v 1.1 1995/02/15 05:00:07 shima Exp";
char *gpu_prim_names[24] = {            /* primitive names, indexed by (code - 0x20) / 4 */
    "F3", "FT3", "F4", "FT4", "G3", "GT3", "G4", "GT4", "LF", "LF", "LF", "LF",
    "GF", "GF", "GF", "GF", "T", "S", "T1", "S1", "T8", "S8", "T16", "S16",
};
unsigned char gpu_prim_lens[24] = {     /* primitive lengths in words, same index */
    4, 7, 5, 9, 6, 9, 8, 12, 3, 0, 0, 0, 4, 0, 0, 0, 3, 4, 2, 3, 2, 3, 2, 3,
};
char gpu_prim_name_bf[] = "BF";
char gpu_prim_name_unknown[] = "?";
char gpu_dumpotag_head_fmt[] = "OTag :prim\n%5d:";
char gpu_dumpotag_line_fmt[] = "\n%5d:";
char gpu_dumpotag_name1[] = "DumpOTage";
char gpu_dumpotag_prim_fmt[] = "-%s";
char gpu_dumpotag_name2[] = "DumpOTage";
char gpu_dumpotag_prim_nl_fmt[] = "-%s\n";
char gpu_badprim_fmt[] = "%s: bad prim:addr=%08X,type=%s,len=%d\n";

extern void DrawPrim();
extern char *gpu_prim_name();
extern int gpu_prim_len();
extern int CheckPrim();

char *gpu_prim_name(code)
    u8 code;
{
    if (code == 2)
        return gpu_prim_name_bf;
    if (code >= 0x20 && code < 0x80)
        return gpu_prim_names[(code - 0x20) >> 2];
    return gpu_prim_name_unknown;
}

int gpu_prim_len(code)
    u8 code;
{
    if (code == 2)
        return 3;
    if (code >= 0x20 && code < 0x80)
        return gpu_prim_lens[(code - 0x20) >> 2];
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

    n = 1; gpu_printf(gpu_dumpotag_head_fmt, 0);
    while (getaddr(ot) != 0xFFFFFF) {
        if ((getlen(ot) & 0xFF) == 0) {
            if (getlen(nextprim(ot)) & 0xFF)
                gpu_printf(gpu_dumpotag_line_fmt, n);
            n++;
        } else {
            CheckPrim(gpu_dumpotag_name1, ot);
            gpu_printf(gpu_dumpotag_prim_fmt, gpu_prim_name(((u8 *)ot)[7]));
        }
        ot = nextprim(ot);
    }
    CheckPrim(gpu_dumpotag_name2, ot);
    gpu_printf(gpu_dumpotag_prim_nl_fmt, gpu_prim_name(((u8 *)ot)[7]));
}

int CheckPrim(where, p)
    char *where;
    u32 *p;
{
    int len;

    len = gpu_prim_len(((u8 *)p)[7]);
    if (len != 0 && len != (getlen(p) & 0xFF)) {
        gpu_printf(gpu_badprim_fmt, where, p, gpu_prim_name(((u8 *)p)[7]), getlen(p) & 0xFF);
        return -1;
    }
    return 0;
}
