/*
 * shell: memory card manager screen. Reads the directory of both cards ("bu00:" / "bu10:"),
 * builds the file list with icons and names, handles the pad (select / copy / delete),
 * and loads save-file headers from the cards.
 */
#include "common.h"

/* one directory entry of the on-screen file list (0x5C bytes; 15 per card) */
typedef struct {
    int f00, f04, f08, f0C;     /* icon sprite position / size */
    int f10;                    /* packed icon palette indices */
    int blocks;                 /* 0x14 */
    int id;                     /* 0x18: icon texture address */
    char name[0x40];            /* 0x1C */
} SaveEnt;

/* per-card cursor state */
/* sprite (0x70 bytes): a textured quad plus two rects */
typedef struct { short x, y, w, h; } SRect;
typedef struct {
    u8 pad0[0x24];
    u8 u0, v0; u8 p26[6];
    u8 u1, v1; u8 p2E[6];
    u8 u2, v2; u8 p36[6];
    u8 u3, v3; u8 p3E[0x4A - 0x3E];
    SRect r0;   /* 0x4A */
    SRect r1;   /* 0x52 */
    u8 p5A[0x70 - 0x5A];
} Spr;

typedef struct {
    int f00;
    int f04;    /* number of header blocks read + 1 */
    int f08;
    int f0C;
    int f10;
} CardSlot;

/* a block header as read from the card (0x200 bytes) */
typedef struct {
    u8 id[2];
    s8 nblk;    /* 0x02: number of blocks in the file */
    s8 icons;   /* 0x03: number of icon frames */
    u8 pad[0x5C];
    char data[0x80];
} CardBlock;

/* block header `n` read from card `slot` (0x1E00 bytes per card, 0x200 per header) */
#define HDR(slot, n) ((CardBlock *)(D_8007FFA8 + (slot) * 0x1E00 + ((n) << 9)))

extern int D_8005AE5C;
extern char D_80066A30[], D_80066A38[], D_80066A40[], D_80066A48[], D_80066A50[], D_80066A54[];
extern char D_80066A58[], D_80066A5C[], D_80066A80[], D_80066AA4[], D_80066AC8[], D_80066AEC[];
extern char D_80066AF0[], D_80066AF4[], D_80066AF8[], D_80066AFC[], D_80066B00[], D_80066B08[];
extern char D_80066B10[], D_80066B20[], D_80066B38[], D_80066B40[], D_80066B48[], D_80066B50[];
extern char D_80066B58[], D_80066B64[], D_80066B70[], D_80066B7C[], D_80066B88[], D_80066B90[];
extern int D_80066B98[];
extern int D_80066B30, D_80066B34;
extern int D_80066BE8, D_80066BEC, D_80066BF0;
extern s16 D_80066BF4[];
extern int D_80079E50[];
extern int D_80079E64;
extern int D_80079F08, D_80079F0C, D_80079F10, D_80079F14;
extern int D_8007A160, D_8007A164, D_8007A168, D_8007A16C, D_8007A170, D_8007A174;
extern char D_8007A178[];
extern int D_8007A1B8[];
extern int D_8007A1C0;
extern char D_8007A1C8[];
extern int D_8007A208[];
extern int D_8007A210[];
extern s8 D_8007A213;
extern int D_8007A490, D_8007A494;
extern char D_8007A498[];
extern char D_8007A518[], D_8007A558[];
extern char D_8007A568[];
extern char D_8007A5D8[];
extern char D_8007A818[], D_8007A888[];
extern s8 D_8007A8E8;
extern int D_8007A8EC;
extern Spr D_8007A8F8[][99];
extern int D_8007FF98;
extern int D_8007FFA0[];
extern char D_8007FFA8[];
extern int D_80083BA8, D_80083BAC;
extern char D_800E86E8[];
extern SaveEnt D_800EDBE0[2][16];
extern CardSlot D_800F0EC0[];
extern int D_800F0ED0, D_800F0EE4;
typedef struct { int a, b; } E8;
extern E8 D_800F0EE8[], D_800F0EF8[];
extern char D_800EE760[];
extern char D_800EE144[];

extern int func_800308C4();
extern int func_80031A68();
extern int func_8003212C();
extern int func_80039454();
extern int func_8003E4D0();
extern int func_8003E580();
extern int func_8003E5F0();
extern int func_8003E640();
extern int func_80042510();
extern int func_8004322C();
extern int func_8004325C();
extern int func_80044320();
extern int func_80044824();
extern int func_800449B8();
extern int func_80044A80();
extern int func_80044B10();
extern int func_80044BB0();
extern int func_80044F84();
extern int func_800450D4();
extern int func_8004647C();
extern int func_80046500();
extern int func_80046574();
extern int func_800465A4();
extern int func_800465E4();
extern int func_800465F0();
extern void *func_8004668C();
extern int func_800468FC();
extern int func_80046AC4();
extern int func_80046CC0();
extern int func_80046E9C();
extern int func_80046EF0();
extern int func_80046F30();
extern int func_80046F70();
extern int func_80047CF4();
extern int func_80049A1C();
extern int func_80049C94();
extern int func_80049D44();
extern int func_80049DF4();
extern int func_80049EA4();
extern int func_8004F364();
extern int func_8005A940();
extern int func_8005A960();
extern int func_8005A9F0();
extern int func_8005AA10();
extern int func_8005AA20();
extern int func_8005AA40();
extern int func_8005AA50();
extern int func_8005AA60();
extern int func_8005AA70();
extern int func_8005AA80();
extern int func_8005AA90();
extern int func_8005AAA0();
extern int func_8005AAB0();
extern int func_8005AAC0();
extern int func_8005AAD0();
extern int func_8005AAE0();
extern int func_8005AAF0();
extern int func_8005AB00();
extern int func_8005AB10();
extern int func_8005AB20();
extern int func_8005AB30();
extern int func_8005AB40();
extern int func_8005AB50();
extern int func_8005AB60();
extern int func_8005AB70();

extern void func_8003992C();
extern void func_8003999C();
extern int func_80039AFC();
extern void func_8003A1C4();
extern int func_8003AE7C();
extern void func_8003AEF0();
extern void func_8003ABE0();
extern void func_8003B0D8();
extern void func_8003B124();
extern void func_8003B17C();
extern int func_8003B2AC();
extern int func_8003B33C();
extern void func_8003B560();
extern void func_8003B584();
extern int func_8003BD9C();
extern int func_8003CF10();
extern int func_8003D1B8();
extern int func_8003D210();
extern void func_8003D2CC();
extern void func_8003D32C();

/* per-frame update of the memory card screen */
void func_80039510(pad)
    int pad;
{
    int i;

    if (D_80079F10 == -1) {
        D_8007A174++;
        if (D_8007A174 >= 0x3D) {
            D_8007A174 = 0;
            func_8003CF10(0);
            func_8003CF10(1);
        }
    }
    if (D_8007A16C == 0) {
        if (D_8007A170 == 0) {
            func_8003999C(0);
            func_8003999C(1);
            D_8007A8EC = 1;
            func_8003E4D0();
        }
        D_8007A170++;
        if (D_8007A170 >= 3)
            D_8007A16C = 1;
        else
            return;
    }
    for (i = 0; i < D_8007FF98; i++) {
        if (*(int *)((char *)&D_8007A8F8[D_80079E64][i] + 0x6C) != 0x3FE)
            func_80044BB0(D_8005AE5C, &D_8007A8F8[D_80079E64][i]);
    }
    if (D_80066BF0 == 3)
        func_8003992C(pad);
    if (D_80066BF0 == 7) {
        if (func_80039AFC(0) != -1)
            func_80039AFC(1);
    } else if (D_80066BF0 != 0 && D_80066BEC != 0) {
        if (D_8007A1C0 != 0) {
            func_8003E580();
            func_80044A80(func_8004668C(0xA), 2);
            func_80044A80(func_8004668C(0xB), 2);
            func_80044A80(func_8004668C(0x11), 3);
            func_80044A80(func_8004668C(0x6E), 3);
            func_80044A80(func_8004668C(0x6F), 3);
            func_80044A80(D_800E86E8 + D_80079E64 * 0x1C00, 4);
            func_80044A80(func_8004668C(4), 0x3FE);
            func_80044A80(func_8004668C(5), 0x3FE);
            func_80046574();
            switch (D_80066BF0) {
            case 4:
                func_80044A80(func_8004668C(0xC), 3);
                func_80044A80(func_8004668C(0x12), 3);
                func_8004647C(0xA);
                break;
            case 5:
                func_80044A80(func_8004668C(0xC), 3);
                func_80044A80(func_8004668C(0x13), 3);
                func_8004647C(0xA);
                break;
            case 6:
                func_80044A80(func_8004668C(0xD), 3);
                func_80044A80(func_8004668C(0x12), 3);
                func_8004647C(0xB);
                break;
            }
            D_80066BE8 = D_80066BF0;
            D_8007A1C0 = 0;
            D_80066BF0 = 0;
        } else {
            func_800465E4();
            func_8004647C(D_80066BF0);
            D_80066BE8 = D_80066BF0;
            D_80066BEC = 0;
            D_80066BF0 = 0;
        }
    }
}

/* pad handler for the "no card" state */
void func_8003992C(pad)
    int pad;
{
    if (D_80079F08 == 0) {
        if (pad & 0xF000F0) {
            func_8003D32C();
            func_8003212C(pad);
        } else if (pad & 0x50005000) {
            func_800468FC();
        }
    }
}

/* read the directory of card `slot` into the file list */
void func_8003999C(slot)
    int slot;
{
    int n;
    char *d;
    char dirent[0x20];
    char pattern[8];
    int unused[1];

    n = 0;
    d = dirent;
    if (slot == 0)
        func_8005AA60(pattern, D_80066A30);
    else
        func_8005AA60(pattern, D_80066A38);
    if (func_8005AA70(pattern, d) == (int)d) {
        do {
            func_8005AA60(D_800EDBE0[slot][n + 1].name, d);
            D_800EDBE0[slot][n + 1].blocks = *(int *)(d + 0x18) / 0x2000;
            n++;
        } while (func_8005AA80(d) == (int)d);
    }
    D_8007FFA0[slot] = n;
}

/* NON_MATCHING: 338/434. blk is no longer a named local (HDR(slot, last) at each use; slightly closer). ROM keeps the header pointer as a stack temp (100($sp)) and has no 6th saved register: we promote it to $s4 and cs lands in $s5; 13 instructions too long */
/* per-frame handler while loading the file headers of card `slot` */
int func_80039AFC(slot)
    int slot;
{
    int unused[12];   /* dead: the ROM's frame has 0x30 bytes above path */
    char path[0x10];
    int period;
    int last;
    CardSlot *cs;
    int *count;
    int i;
    int nspr;
    char *spr;

    if (D_80066BF0 == 0)
        return;
    cs = &D_800F0EC0[slot];
    if (cs->f0C <= 0) {
        cs->f0C++;
        return;
    }
    if (func_8003CF10(slot) == -2)
        return -1;
    cs->f0C = 0;
    if (D_800F0ED0 == -1 && D_800F0EE4 == -1) {
        func_8003A1C4(0);
        func_8003A1C4(1);
        D_80066BF0 = 0;
        return;
    }
    if (cs->f10 == -1)
        return;
    count = &D_8007FFA0[slot];
    if (*count >= cs->f10) {
        if (slot == 0) {
            func_8005AA60(path, D_80066A40);
            period = 0x1E;
        } else {
            func_8005AA60(path, D_80066A48);
            period = 0x3C;
        }
        last = cs->f04 - 1;
        func_8005AA90(path, D_800EDBE0[slot][cs->f10].name);
        if (func_8003AE7C(path, HDR(slot, last)) != 0) {
            for (i = cs->f10; i < *count; i++)
                func_8005AA60(D_800EDBE0[slot][i].name, D_800EDBE0[slot][i + 1].name);
            func_8005AA60(D_800EDBE0[slot][i].name, D_80066A50);
            *count -= 1;
            return;
        }
        if (HDR(slot, last)->nblk < 0x11 || HDR(slot, last)->nblk >= 0x14) {
            for (i = cs->f10; i < *count; i++)
                func_8005AA60(D_800EDBE0[slot][i].name, D_800EDBE0[slot][i + 1].name);
            func_8005AA60(D_800EDBE0[slot][i].name, D_80066A54);
            *count -= 1;
            return;
        }
        HDR(slot, last)->icons = D_800EDBE0[slot][cs->f10].blocks;
        if (HDR(slot, last)->icons <= 0 || HDR(slot, last)->icons >= 0x10) {
            for (i = cs->f10; i < *count; i++)
                func_8005AA60(D_800EDBE0[slot][i].name, D_800EDBE0[slot][i + 1].name);
            func_8005AA60(D_800EDBE0[slot][i].name, D_80066A58);
            *count -= 1;
            return;
        }
        D_800EDBE0[slot][cs->f10].blocks = HDR(slot, last)->icons;
        D_8007A1B8[slot] += HDR(slot, last)->icons;
        nspr = HDR(slot, last)->nblk - 0x10;
        spr = D_800EE760 + slot * 0x13B0 + cs->f08 * 0x70;
        for (i = 0; i < nspr; i++, spr += 0x70) {
            func_80047CF4(0x80020000, 4, 0x10, 0, (char *)HDR(slot, last) + 0x80 + i * 0x80, HDR(slot, last)->data);
            func_80044320(spr, 0x80020000, 1);
            func_800449B8(spr, 0x20, 0x20);
            func_80044A80(spr, 0x203);
        }
        func_8003AEF0(slot, period, last);
        cs->f08 += nspr;
        cs->f04++;
        cs->f10++;
    } else {
        D_80079E50[slot] = cs->f08;
        cs->f10 = -1;
    }
}

/* NON_MATCHING: 329/347 instructions; the ROM's save-entry rectangle stores (q[]) and prologue allocation differ slightly (size 0x558 vs 0x56c). The ROM keeps `slot` in $s5 from entry (move $s5,$a0) and recomputes slot*0x1E00 each use; a `sl = slot` copy as first statement reproduces the $s5 but CSEs the address math (0x528, too short), and merging x1/y1 into x0/y0 trims the frame by 8 */
/* build the two title-line strings for card `slot` and fill its 16 save-icon entries (ent[0..15]; ent[k] is offset k*16 in y).
   The ROM loop writes 15 entries unrolled by hand 3x (the compiler's own 4x unroll gives a different shape). */
void func_8003A1C4(slot)
    int slot;
{
    char line1[0x201];
    char line2[0x201];
    CardSlot *cs;
    char *p;
    int i, len;

    func_8004325C(line1, 0x201);
    func_8004325C(line2, 0x201);
    if (slot == 0) {
        func_8005AA60(line1, D_80066A5C);
        func_8005AA60(line2, D_80066A80);
    } else {
        func_8005AA60(line1, D_80066AA4);
        func_8005AA60(line2, D_80066AC8);
    }
    cs = &D_800F0EC0[slot];
    i = 0;
    if (cs->f04 - 1 > 0) {
        p = D_8007FFA8 + slot * 0x1E00 + 4;
        do {
            len = func_8005A960(p);
            if (len < 0x20) {
                func_8005AAA0(line1, p, len);
                func_8005AA90(line1, D_80066AEC);
                func_8005AA90(line2, D_80066AF0);
            } else {
                func_8005AAA0(line1, p, 0x20);
                func_8005AAA0(line2, D_8007FFA8 + slot * 0x1E00 + (i << 9) + 0x24, len >= 0x41 ? 0x20 : len - 0x20);
                if (len < 0x40)
                    func_8005AA90(line2, D_80066AF4);
            }
            i++;
            p += 0x200;
        } while (i < cs->f04 - 1);
    }
    while (i < 0xF) {
        func_8005AA90(line1, D_80066AF8);
        func_8005AA90(line2, D_80066AFC);
        i++;
    }
    {
        SaveEnt *ent = D_800EDBE0[slot];
        int a, t, k, id;
        int f00, f04, f08, f0C;
        char *spr;
        char *q;
        int x0, y0, x1, y1;   /* rectangle corners read from the entry */

        a = func_8003B33C(((slot << 9) + slot) * 0x80 + 0x80166000, line1, 6);
        t = (a << 8) | func_8003B33C(((slot << 9) + slot) * 0x80 + 0x8016E040, line2, 7);
        id = a * 0x8040 + 0x80166000;
        ent->id = id;
        spr = D_8007A568 + D_80079E64 * 0x1C0;
        ent->f10 = t;
        f00 = *(u8 *)(spr + 0x24);
        ent->f00 = f00;
        f04 = *(u8 *)(spr + 0x94);
        ent->f04 = f04;
        f08 = *(u8 *)(spr + 0x25);
        ent->f08 = f08;
        f0C = *(u8 *)(spr + 0x95);
        ent->f0C = f0C;
        for (k = 1; k < 16; k += 3) {
            ent[k].f10 = t;
            ent[k].id = id;
            ent[k].f00 = f00;
            ent[k].f04 = f04;
            ent[k].f08 = f08 + (k << 4);
            ent[k].f0C = f0C + (k << 4);
            ent[k + 1].f10 = t;
            ent[k + 1].id = id;
            ent[k + 1].f00 = f00;
            ent[k + 1].f04 = f04;
            ent[k + 1].f08 = f08 + ((k + 1) << 4);
            ent[k + 1].f0C = f0C + ((k + 1) << 4);
            ent[k + 2].f10 = t;
            ent[k + 2].id = id;
            ent[k + 2].f00 = f00;
            ent[k + 2].f04 = f04;
            ent[k + 2].f08 = f08 + ((k + 2) << 4);
            ent[k + 2].f0C = f0C + ((k + 2) << 4);
        }
        if (ent == D_800EDBE0[0]) {
            D_8007FF98 += 2;
            func_8004322C(spr, D_8007A818 + D_80079E64 * 0x2B50 + D_8007FF98 * 0x70, 0x70);
            func_8004322C(D_8007A5D8 + D_80079E64 * 0x1C0, D_8007A888 + D_80079E64 * 0x2B50 + D_8007FF98 * 0x70, 0x70);
            q = (char *)D_8007A8F8 + D_80079E64 * 0x2B50 + D_8007FF98 * 0x70;
            x0 = ent->f00;
            q[-0xBC] = x0;
            y0 = ent->f08;
            q[-0xA3] = (y0 + 0xF) & 0xFF;
            q[-0xA4] = (x0 - 1) & 0xFF;
            q[-0xB3] = y0 & 0xFF;
            q[-0xBB] = y0 & 0xFF;
            q[-0xB4] = (x0 - 1) & 0xFF;
            q[-0xAC] = x0 & 0xFF;
            q[-0xAB] = (y0 + 0xF) & 0xFF;
            x1 = ent->f04;
            q[-0x4C] = x1;
            y1 = ent->f0C;
            q[-0x33] = (y1 + 0xF) & 0xFF;
            q[-0x34] = (x1 - 1) & 0xFF;
            q[-0x43] = y1 & 0xFF;
            q[-0x4B] = y1 & 0xFF;
            q[-0x44] = (x1 - 1) & 0xFF;
            q[-0x3C] = x1 & 0xFF;
            q[-0x3B] = (y1 + 0xF) & 0xFF;
        }
    }
    D_80079F08 = 0;
}

/* pad handler for the main card list */
void func_8003A730(pad)
    int pad;
{
    int unused[2];
    if (D_80079F08 != 0)
        return;
    if (pad & 0xF000F0) {
        D_80066BF0 = func_80046500() % 10;
        if (func_800465A4() < 0) {
            func_80046574();
            if (func_8004647C(0x1E) != -1) {
                func_8003B584(0x1E);
                func_8003E5F0();
            } else if (func_8004647C(0x3C) != -1) {
                func_8003B584(0x3C);
                func_8003E640();
            } else {
                while (func_800465A4() != -1)
                    ;
            }
        } else {
            func_8003B560(0);
            func_8003E4D0();
            while (func_800465A4() != -1)
                ;
        }
    } else if (pad & 0x50005000) {
        func_800468FC();
    } else if ((pad & 0x80008) && (pad & 0x20002) && (pad & 0x40004)) {
        if (pad & 0x10001) {
            if (func_8005AAB0(D_8007A178, D_80066B00, 5) == 0 || func_8005AAB0(D_8007A178, D_80066B08, 5) == 0) {
                if (func_8005AAC0(D_8007A178) == 0)
                    return;
                func_8003D32C();
                func_80031A68(1);
            }
        }
    }
}

/* initialise the card screen (full init when mode == 0) */
void func_8003A938(mode)
    int mode;
{
    
    D_80079E64 = 0;
    if (mode == 0) {
        D_8007A1C0 = 0;
        D_80079F08 = 1;
        D_80079F10 = -1;
        D_80079F0C = -1;
        D_80079F14 = -1;
        D_8007A174 = 0;
        D_8007FF98 = 0;
        D_8007A8E8 = 0;
        D_80083BA8 = 0;
        D_8007A16C = 0;
        D_8007A170 = 0;
        func_8004325C(D_800EDBE0, 0xB80);
        func_8004325C(D_8007A178, 0x40);
        {
        int i;
        for (i = 0; i < 2; i++) {
            D_800F0EC0[i].f00 = 0;
            D_800F0EC0[i].f04 = 1;
            D_800F0EC0[i].f08 = 0;
            D_800F0EC0[i].f0C = 0;
            D_800F0EC0[i].f10 = 1;
            D_8007A1B8[i] = 0;
            D_8007A208[i] = 0;
        }
        }
        func_80039454();
        func_8005AAD0();
        D_80083BAC = func_8005AA10(0xF4000001, 4, 0x2000, 0);
        D_8007A160 = func_8005AA10(0xF4000001, 0x8000, 0x2000, 0);
        D_8007A164 = func_8005AA10(0xF4000001, 0x100, 0x2000, 0);
        D_8007A168 = func_8005AA10(0xF4000001, 0x200, 0x2000, 0);
        func_8005AA20(D_80083BAC);
        func_8005AA20(D_8007A160);
        func_8005AA20(D_8007A164);
        func_8005AA20(D_8007A168);
        func_8005AA50();
    }
    if (mode != 0)
        D_80066BF0 = 7;
    else
        D_80066BF0 = 0;
    D_80066BE8 = 3;
    if (func_80049A1C(0x40, 0x100, 0x10, 1, &D_800F0EE8[mode], &D_800F0EF8[mode]) != 0) {
        func_80049C94(&D_800F0EE8[mode]);
        func_80049D44(&D_800F0EF8[mode]);
    }
    if (D_800F0EF8 != &D_800F0EF8[mode]) {
        func_8005AAE0(D_80066B10);
        return;
    }
    func_8005AAE0(D_80066B20);
}

/* pad handler for the file selection cursor */
void func_8003ABE0(pad)
    int pad;
{
    int sel;
    int i;
    int base;
    int n;

    sel = func_80046500();
    if (pad & 0x40004000) {
        do {
            sel--;
            if (sel == 0x1D) {
                sel++;
                break;
            } else if (sel == 0x3B) {
                sel++;
                break;
            }
        } while (func_8004647C(sel) < 0);
        func_8003B560(1);
        func_8003B584(sel);
    } else if (pad & 0x10001000) {
        sel++;
        if (func_8004647C(sel) < 0)
            sel--;
        func_8003B560(1);
        func_8003B584(sel);
    } else if (pad & 0x09000900) {
        n = func_800465A4(pad);
        if (n < 0)
            n = 4;
        func_8004647C(n % 10);
        while (func_800465A4() != -1)
            ;
        D_80066BF0 = 0;
        func_8003B560(0);
        func_8003E4D0();
    } else if (pad & 0xF000F0) {
        D_80066BEC = func_80046500(pad);
        sel = func_800465A4();
        if (sel < 0) {
            func_80046574();
            func_8004647C(D_80066BE8);
        } else {
            if (sel == 5) {
                for (i = 0; i != 0xF; i++) {
                    base = D_80066BEC < 0x3C ? 0x1E : 0x3C;
                    func_8004647C(base + i);
                    func_80046574();
                }
            }
            D_8007A1C0 = 1;
            func_8003E580();
        }
    } else if (pad & 0x80008000) {
        if (sel >= 0x3C && func_8004647C(0x1E) >= 0) {
            func_8003B560(1);
            func_8003B584(0x1E);
            func_8003E5F0();
        }
    } else if (pad & 0x20002000) {
        if (sel < 0x3C && func_8004647C(0x3C) >= 0) {
            func_8003B560(1);
            func_8003B584(0x3C);
            func_8003E640();
        }
    }
}

/* read the first sector of a file ("bu00:..." path) */
int func_8003AE7C(path, buf)
    char *path;
    void *buf;
{
    int fd;

    fd = func_8005AAF0(path, 3);
    if (fd == -1)
        return -1;
    if (func_8005AB00(fd, buf, 0x200) != 0x200) {
        func_8005AB10(fd);
        return -1;
    }
    func_8005AB10(fd);
    return 0;
}

/* NON_MATCHING: same code shape and size as the ROM (spr computed before the icons test, as in the ROM), but our frame is 16 bytes bigger (ROM 160: two fewer local slots; removing any one local gives 160 or 168 but they are all needed) and cs/spr/k land in $s4/$s5/$s6 where the ROM has spr $s4, cs $s5, k $s6 (spr outranks cs here) */
/* open the icon animation sprites of a file in the list */
void func_8003AEF0(slot, x0, blkno)
    int slot, x0, blkno;
{
    struct {
        int a, b, c;
        int d, e, f, g;
        int h, i, j, k;
        int mode;
        int z;
        void (*cb)();
        int color;
    } menu;
    CardSlot *cs;
    CardBlock *blk;
    char *spr;
    short *pos;
    int win, n, k, w;

    menu.a = slot + 3;
    menu.b = x0 + blkno;
    menu.c = 0;
    menu.d = 0x140;
    menu.e = 0x140;
    menu.f = 0x32;
    menu.g = 0x32;
    menu.h = 0;
    menu.i = 0;
    menu.j = 0;
    menu.k = 0;
    menu.mode = 2;
    menu.z = 0;
    menu.cb = func_8003ABE0;
    menu.color = 0xF9F0F9F0;
    blk = (CardBlock *)(D_8007FFA8 + slot * 0x1E00 + (blkno << 9));
    cs = &D_800F0EC0[slot];
    k = 0;
    w = blk->nblk - 0x10;
    spr = D_800EE760 + slot * 0x13B0 + cs->f08 * 0x70;
    if (blk->icons > 0) {
        do {
            pos = (short *)((char *)D_80066BF4 + slot * 0x3C + cs->f00 * 4);
            n = 1;
            func_80044824(spr, pos[0] + 0x19, pos[1] + 0x19);
            win = func_80044F84(&menu, spr);
            if (w >= 2) {
                char *s = spr + 0x70;
                do {
                    func_80046AC4(win, s);
                    n++;
                    s += 0x70;
                } while (n != w);
            }
            k++;
            cs->f00++;
        } while (k < blk->icons);
    }
}

void func_8003B0D0(void)
{
}

void func_8003B0D8(base)
    int base;
{
    int i;

    i = 0;
    do {
        func_800450D4(base + i);
        i++;
    } while (i != 0xF);
}

void func_8003B124(card, start)
    int card, start;
{
    int end;
    int i;

    if (card == 0)
        end = 0x2D;
    else
        end = 0x4B;
    for (i = start; i < end; i++)
        func_800450D4(i);
}

/* remove the entry of the file matching D_8007A1C8 from card `card`'s list */
void func_8003B17C(card)
    int card;
{
    int i, j;

    for (i = 1; i != 0x10; i++) {
        if (func_8005A940(D_8007A1C8, D_800EDBE0[card][i].name) == 0) {
            for (j = i; j < 0xF; j++)
                func_8004322C(&D_800EDBE0[card][j + 1], &D_800EDBE0[card][j], 0x5C);
            func_8004325C(D_800EE144 + card * 0x5C0, 0x5C);
            return;
        }
    }
}

int func_8003B2AC(name, card)
    char *name;
    int card;
{
    int i;

    for (i = 1; i != 0x10; i++) {
        if (func_8005A940(name, D_800EDBE0[card][i].name) == 0)
            return -1;
    }
    return 0;
}

/* render a text label into a texture and create its sprite; returns the sprite index */
#define CUR_SPR (D_8007A568 + D_80079E64 * 0x1C0 + D_8007A8E8 * 0x70)

int func_8003B33C(tex, text, x)
    char *tex, *text;
    int x;
{
    func_8004325C(tex, 0x8040);
    func_80042510(text, tex, 0, 0, 0, 0, 0xFFFF, 0, 1);
    if (D_8007A8E8 < 2) {
        D_8007A8E8 = D_8007A8E8;
        func_80049DF4((char *)D_800F0EE8 + D_8007A8E8 * 8);
        func_80049DF4((char *)D_800F0EF8 + D_8007A8E8 * 8);
        func_80044320(CUR_SPR, tex, 1);
        func_80044824(CUR_SPR, (x << 8) - 0x540, 0x19B);
        func_800449B8(CUR_SPR, 0x100, 0x20);
        func_80044B10(CUR_SPR, 1);
        func_80044A80(CUR_SPR, 2);
    }
    return D_8007A8E8++;
}

void func_8003B560(mode)
    int mode;
{
    if (mode == 0)
        func_8003B584();
}

/* sprite of the current display buffer (0x2B50 bytes per buffer, 0x70 per sprite) */
#define SPR(n) (&D_8007A8F8[D_80079E64][n])
/* one of the 4 template sprites of the current buffer */
#define TPL(n) ((Spr *)(D_8007A568 + D_80079E64 * 0x1C0 + (n) * 0x70))

/* NON_MATCHING: 517/518 instructions but registers differ: first/second are spilled instead of
 * living in s1/s2 (we CSE first*0x70 into a temp that outranks `first`). Typing the template
 * sprites as `extern Spr D_8007A568[][4]` with TPL(n) = &D_8007A568[D_80079E64][n] and dropping
 * the `v` local puts first/second in $s1/$s2 as in the ROM (E64 $s3, cur $s4) but the function
 * grows to ~525 instructions and the frame is 128 vs 160 (ROM has ~8 more local words: card at
 * 0x98, rect at 0x70, list at 0x40), so it is not applied */
/* move the cursor to entry `sel` of the file list and update the highlighted sprites */
void func_8003B584(sel)
    int sel;
{
    short rect[4];
    int card, cardi;
    int first, second;
    int idx;
    SaveEnt *list, *cur;
    int i;
    int v;
    int x, y, u, w;

    if (sel == 0) {
        card = 1;
        cardi = 0;
        idx = 0;
        first = 0;
        second = 1;
        list = D_800EDBE0[0];
        cur = D_800EDBE0[0];
    } else if (sel == 1) {
        card = 0;
        cardi = 1;
        idx = 0;
        first = 2;
        second = 3;
        list = D_800EDBE0[1];
        cur = D_800EDBE0[1];
    } else {
        cardi = 1;
        if (sel < 0x3C) {
            cardi = 0;
            card = 1;
            idx = sel - 0x1D;
        } else {
            card = 0;
            idx = sel - 0x3B;
        }
        list = D_800EDBE0[cardi];
        cur = &list[idx];
        v = cur->f10;
        first = (v >> 8) & 0xFF;
        second = v & 0xFF;
        if (first == 0 && second == 0) {
            first = 0;
            second = 1;
        }
    }
    if (D_80083BA8 != cur->id) {
        rect[0] = SPR(D_8007FF98 - 2)->r1.x;
        rect[1] = SPR(D_8007FF98 - 2)->r1.y;
        rect[2] = SPR(D_8007FF98 - 2)->r1.w;
        rect[3] = SPR(D_8007FF98 - 2)->r1.h;
        func_80049DF4(rect);
        rect[0] = SPR(D_8007FF98 - 2)->r0.x;
        rect[1] = SPR(D_8007FF98 - 2)->r0.y;
        rect[2] = SPR(D_8007FF98 - 2)->r0.w;
        rect[3] = SPR(D_8007FF98 - 2)->r0.h;
        func_80049EA4(rect);
        func_80044320(TPL(first), first * 0x8040 + 0x80166000, 1);
        func_80044824(TPL(first), 0xC0, 0x19B);
        func_800449B8(TPL(first), 0x100, 0x20);
        func_80044B10(TPL(first), 1);
        rect[0] = SPR(D_8007FF98 - 1)->r1.x;
        rect[1] = SPR(D_8007FF98 - 1)->r1.y;
        rect[2] = SPR(D_8007FF98 - 1)->r1.w;
        rect[3] = SPR(D_8007FF98 - 1)->r1.h;
        func_80049DF4(rect);
        rect[0] = SPR(D_8007FF98 - 1)->r0.x;
        rect[1] = SPR(D_8007FF98 - 1)->r0.y;
        rect[2] = SPR(D_8007FF98 - 1)->r0.w;
        rect[3] = SPR(D_8007FF98 - 1)->r0.h;
        func_80049EA4(rect);
        func_80044320(TPL(second), second * 0x8040 + 0x80166000, 1);
        func_80044824(TPL(second), 0x1C0, 0x19B);
        func_800449B8(TPL(second), 0x100, 0x20);
        func_80044B10(TPL(second), 1);
        if (D_80083BA8 == list->id) {
            x = list->f08;
            y = list->f0C;
        } else {
            x = D_800EDBE0[card][0].f08;
            y = D_800EDBE0[card][0].f0C;
        }
        for (i = 0; i < 16; i++) {
            if (D_80083BA8 != D_800EDBE0[cardi][i].id) {
                D_800EDBE0[cardi][i].f00 = TPL(first)->u0;
                D_800EDBE0[cardi][i].f04 = TPL(second)->u0;
                D_800EDBE0[cardi][i].f08 = TPL(first)->v0 + (D_800EDBE0[cardi][i].f08 - x);
                D_800EDBE0[cardi][i].f0C = TPL(second)->v0 + (D_800EDBE0[cardi][i].f0C - y);
            }
        }
        D_80083BA8 = cur->id;
    }
    func_800308C4(TPL(first), D_8007A818 + D_80079E64 * 0x2B50 + D_8007FF98 * 0x70, 0x70);
    func_800308C4(TPL(second), D_8007A888 + D_80079E64 * 0x2B50 + D_8007FF98 * 0x70, 0x70);
    SPR(D_8007FF98 - 2)->u0 = SPR(D_8007FF98 - 2)->u2 = cur->f00;
    SPR(D_8007FF98 - 1)->u0 = SPR(D_8007FF98 - 1)->u2 = cur->f04;
    SPR(D_8007FF98 - 2)->u1 = SPR(D_8007FF98 - 2)->u3 = cur->f00 + 0xFF;
    SPR(D_8007FF98 - 2)->v0 = SPR(D_8007FF98 - 2)->v1 = cur->f08;
    SPR(D_8007FF98 - 2)->v2 = SPR(D_8007FF98 - 2)->v3 = cur->f08 + 0xF;
    SPR(D_8007FF98 - 1)->v0 = SPR(D_8007FF98 - 1)->v1 = cur->f0C;
    SPR(D_8007FF98 - 1)->v2 = SPR(D_8007FF98 - 1)->v3 = cur->f0C + 0xF;
    SPR(D_8007FF98 - 1)->u1 = SPR(D_8007FF98 - 1)->u3 = cur->f04 + 0xFF;
}

/* NON_MATCHING: same logic and frame as the ROM, but uopt allocates $s1 (name, -1, &D_8007A558) where the ROM keeps name/nblk in memory and uses only $s0 (364 vs 339 instructions). The ROM also routes every `D_80066B30 = 0` / `D_80066B34 = 0` through the promoted global's temp ($v1/$a3: `addu $v1,$zero; sw $v1`), ours stores $zero; for(;;){ if (f() != -1) break; ... } loops drop the $s1 -1 but give a different loop shape */
/* copy a file between the cards: name != NULL opens source and creates the destination and reads the first
   0x80-byte header; later calls (name == NULL) copy one 0x80-byte sector per call, alternating read and write */
int func_8003BD9C(slot, name, nblk)
    int slot;
    char *name;
    int nblk;
{
    char dst[0x40];
    char tmp[0x40];
    char path[8];
    int retry;
    int fd;

    retry = 0;
    if (name != NULL) {
        if (slot == 0) {
            func_8005AA60(path, D_80066B38);
            func_8005AA60(D_8007A558, D_80066B40);
        } else {
            func_8005AA60(path, D_80066B48);
            func_8005AA60(D_8007A558, D_80066B50);
        }
        func_8005AA60(dst, path);
        func_8005AA60(D_8007A518, D_8007A558);
        func_8005AA60(tmp, D_8007A558);
        func_8005AA90(dst, name);
        func_8005AA90(D_8007A518, name);
        func_8005AA90(tmp, D_80066B58);
        func_8005AA60(D_8007A1C8, name);
        fd = func_8005AAF0(dst, 1);
        if (fd == -1) {
            D_80066B30 = 0;
            return -1;
        }
        D_80066B30 = fd;
        while (func_8005AB00(D_80066B30, D_8007A210, 0x80) == -1) {
            retry++;
            if (retry >= 10) {
                func_8005AB10(D_80066B30);
                D_80066B30 = 0;
                return -1;
            }
        }
        retry = 0;
        D_8007A213 = nblk;
        func_8005AAE0(tmp);
        fd = func_8005AAF0(tmp, (D_8007A213 << 16) | 0x200);
        if (fd == -1) {
            D_80066B34 = fd;
            func_8005AB10(D_80066B30);
            D_80066B30 = 0;
            return -1;
        }
        D_80066B34 = fd;
        func_8005AB10(fd);
        fd = func_8005AAF0(tmp, 2);
        if (fd == -1) {
            D_80066B34 = fd;
            func_8005AB10(D_80066B30);
            D_80066B30 = 0;
            func_8005AAE0(tmp);
            return -1;
        }
        D_80066B34 = fd;
        while (func_8005AB20(D_80066B34, D_8007A210, 0x80, D_80066B34) == -1) {
            retry++;
            if (retry >= 10) {
                func_8005AB10(D_80066B30);
                func_8005AB10(D_80066B34);
                D_80066B30 = 0;
                D_80066B34 = 0;
                func_8005AAE0(tmp);
                return -1;
            }
        }
        D_8007A490 = 0;
        D_8007A494 = 0x80;
        return 0x80;
    }
    if (D_80066B30 != 0) {
        if (D_8007A490 == 0) {
            while (func_8005AB00(D_80066B30, D_8007A498, 0x80) != 0x80) {
                retry++;
                if (retry >= 10) {
                    func_8005AB10(D_80066B34);
                    func_8005AB10(D_80066B30);
                    D_80066B30 = 0;
                    D_80066B34 = 0;
                    func_8005AA60(tmp, D_8007A558);
                    func_8005AA90(tmp, D_80066B64);
                    func_8005AAE0(tmp);
                    return -1;
                }
            }
            D_8007A490 = 1;
            return 0;
        }
        while (func_8005AB20(D_80066B34, D_8007A498, 0x80, D_80066B34) != 0x80) {
            retry++;
            if (retry >= 10) {
                func_8005AB10(D_80066B34);
                func_8005AB10(D_80066B30);
                D_80066B30 = 0;
                D_80066B34 = 0;
                func_8005AA60(tmp, D_8007A558);
                func_8005AA90(tmp, D_80066B70);
                func_8005AAE0(tmp);
                return -1;
            }
        }
        D_8007A490 = 0;
        D_8007A494 += 0x80;
        if (D_8007A494 >= (D_8007A213 << 13)) {
            func_8005AB10(D_80066B34);
            func_8005AB10(D_80066B30);
            D_80066B30 = 0;
            D_80066B34 = 0;
            func_8005AA60(tmp, D_8007A558);
            func_8005AA90(tmp, D_80066B7C);
            func_8005AB30(tmp, D_8007A518);
            return D_8007A213;
        }
        if (D_8007A494 % 8192 == 0)
            D_80079F14 = -1;
        return 0;
    }
    return 0;
}

/* continue a pending copy */
void func_8003C2E8(void)
{
    int r;
    int card;

    if (D_80079F10 != -1) {
        if (D_80079F14 != -1) {
            r = func_8003BD9C(0, NULL, 0);
            if (D_80079F10 < 0x3C)
                card = 0;
            else
                card = 1;
            if (r == -1) {
                func_8003B124(card, D_80079F10);
                func_8003B17C(card);
                D_80079F0C = -1;
                D_80079F08 = 0;
                D_80079F14 = -1;
                D_80079F10 = -1;
                func_8003B560(0);
            } else if (r > 0) {
                D_8007A1B8[card] += r;
                D_8007FFA0[card] += 1;
                D_80079F14 = -1;
                D_80079F10 = -1;
                if (D_80079F0C == -1) {
                    D_80079F08 = 0;
                    func_8003B560(0);
                }
            }
        }
    }
}

/* delete the selected file */
void func_8003C428(void)
{
    int idx, card, i;
    char path[0x40];

    if (D_80066BEC < 0x3C) {
        card = 0;
        idx = D_80066BEC - 0x1E;
        func_8005AA60(path, D_80066B88);
        func_8005AA90(path, D_800EDBE0[0][idx + 1].name);
    } else {
        card = 1;
        idx = D_80066BEC - 0x3C;
        func_8005AA60(path, D_80066B90);
        func_8005AA90(path, D_800EDBE0[1][idx + 1].name);
    }
    if (func_8005AAE0(path) != -1) {
        func_8005AA60(D_8007A178, path);
        D_8007A1B8[card] -= D_800EDBE0[card][idx + 1].blocks;
        for (i = idx; i < 0xE; i++)
            func_8004322C(&D_800EDBE0[card][i + 2], &D_800EDBE0[card][i + 1], 0x5C);
        func_8004325C(D_800EE144 + card * 0x5C0, 0x5C);
        func_80046CC0(D_80066BEC, 0x10);
        D_80066BEC = 0;
        func_8003B560(0);
        D_8007FFA0[card] -= 1;
        D_80079F08 = 1;
    }
}

typedef struct {
    int sx, sy;     /* start */
    int dx, dy;     /* destination */
    int vx, vy;     /* step per frame */
} IconAnim;

extern IconAnim D_800ED2E0[];

/* copy: look for a free slot on the other card */
void func_8003C650(void)
{
    int src, dst;
    int idx, base;
    int i, off;
    int file;
    int a;
    char path[0x40];
    int v;
    int k;
    short *p;

    func_8004325C(D_8007A178, 0x40);
    if (D_80066BEC < 0x3C) {
        src = 0;
        dst = 1;
        idx = D_80066BEC - 0x1E;
        if (func_8003B2AC(D_800EDBE0[0][idx + 1].name, 1) == -1)
            return;
        func_8005AA60(path, D_800EDBE0[0][idx + 1].name);
        base = 0x3C;
    } else {
        src = 1;
        dst = 0;
        idx = D_80066BEC - 0x3C;
        if (func_8003B2AC(D_800EDBE0[1][idx + 1].name, 0) == -1)
            return;
        func_8005AA60(path, D_800EDBE0[1][idx + 1].name);
        base = 0x1E;
    }
    if (D_8007A1B8[dst] + D_800EDBE0[src][idx + 1].blocks >= 0x10)
        return;
    for (i = 0, off = 0; i != 0xF; i++) {
        v = func_80046EF0(base + i);
        if (v == 0)
            break;
        off += v;
    }
    if (i == 0xF)
        return;
    func_8004322C(&D_800EDBE0[src][idx + 1], &D_800EDBE0[dst][i + 1], 0x5C);
    file = func_80046F70(D_80066BEC, i);
    for (k = 0; k < func_80046F30(file); k++) {
        a = func_80046E9C(file, k);
        p = (short *)((char *)D_80066BF4 + dst * 0x3C + off * 4 + k * 4);
        D_800ED2E0[a].dx = p[0] + 0x19;
        D_800ED2E0[a].dy = p[1] + 0x19;
        v = (func_8005A9F0(D_800ED2E0[a].dx - D_800ED2E0[a].sx) +
             func_8005A9F0(D_800ED2E0[a].dy - D_800ED2E0[a].sy)) / 128 + 1;
        if (D_800ED2E0[a].dx > D_800ED2E0[a].sx)
            D_800ED2E0[a].vx = v;
        else
            D_800ED2E0[a].vx = -v;
        if (D_800ED2E0[a].dy > D_800ED2E0[a].sy)
            D_800ED2E0[a].vy = v;
        else
            D_800ED2E0[a].vy = -v;
    }
    func_80046CC0(file, 0x20);
    D_80079F08 = 1;
    D_80066BEC = 0;
}

/* copy every file that fits on the other card */
void func_8003CA58(void)
{
    /* the original frame has 4 dead words between these (and 0x2C bytes below):
       unused locals of the compiled-out code, kept to reproduce the frame/slot layout */
    int idx;
    int unused1[2];
    int src;
    int dst;
    int unused2;
    int base_src;
    int size;
    int base_dst;
    int i, off;
    int file;
    int a, v, k;
    short *p;
    int unused3[11];

    size = 0;
    func_8004325C(D_8007A178, 0x40);
    if (D_80066BEC < 0x3C) {
        src = 0;
        dst = 1;
        base_dst = 0x3C;
        base_src = 0x1E;
    } else {
        dst = 0;
        src = 1;
        base_src = 0x3C;
        base_dst = 0x1E;
    }
    for (idx = 0; idx < 0xF; idx++) {
        if (func_800465F0(base_src + idx) == -1)
            continue;
        if (func_8003B2AC(D_800EDBE0[src][idx + 1].name, dst) == -1)
            continue;
        for (i = 0, off = 0; i != 0xF; i++) {
            int n = func_80046EF0(base_dst + i);
            if (n == 0)
                break;
            off += n;
        }
        if (i == 0xF)
            break;
        size += D_800EDBE0[src][idx + 1].blocks;
    }
    if (D_8007A1B8[dst] + size < 0x10) {
        for (idx = 0; idx < 0xF; idx++) {
            if (func_800465F0(base_src + idx) == -1)
                continue;
            if (func_8003B2AC(D_800EDBE0[src][idx + 1].name, dst) == -1)
                continue;
            for (i = 0, off = 0; i != 0xF; i++) {
                int n = func_80046EF0(base_dst + i);
                if (n == 0)
                    break;
                off += n;
            }
            if (i == 0xF)
                break;
            func_8004322C(&D_800EDBE0[src][idx + 1], &D_800EDBE0[dst][i + 1], 0x5C);
            file = func_80046F70(base_src + idx, i);
            if (file == -1)
                continue;
            for (k = 0; k < func_80046F30(file); k++) {
                a = func_80046E9C(file, k);
                p = (short *)((char *)D_80066BF4 + dst * 0x3C + off * 4 + k * 4);
                D_800ED2E0[a].dx = p[0] + 0x19;
                D_800ED2E0[a].dy = p[1] + 0x19;
                v = (func_8005A9F0(D_800ED2E0[a].dx - D_800ED2E0[a].sx) +
                     func_8005A9F0(D_800ED2E0[a].dy - D_800ED2E0[a].sy)) / 128 + 1;
                if (D_800ED2E0[a].dx > D_800ED2E0[a].sx)
                    D_800ED2E0[a].vx = v;
                else
                    D_800ED2E0[a].vx = -v;
                if (D_800ED2E0[a].dy > D_800ED2E0[a].sy)
                    D_800ED2E0[a].vy = v;
                else
                    D_800ED2E0[a].vy = -v;
            }
            func_80046CC0(file, 0x20);
            D_80079F08 = 1;
        }
        D_80066BEC = 0;
    }
}

/* poll the card event state; returns -1 (no card), 1 (new card), -2 (swapped), 0 (ok) */
int func_8003CF10(slot)
    int slot;
{
    int r;
    int period;
    int ev;
    int unused[3];

    if (slot == 0) {
        ev = 0;
        period = 0x1E;
    } else {
        ev = 0x10;
        period = 0x3C;
    }
    r = func_8003D1B8(ev);
    if (r == 0 && D_8007A208[slot] == -1) {
        r = 1;
        D_8007A208[slot] = 0;
    } else {
        D_8007A208[slot] = r;
    }
    if (r == -1) {
        if (D_8007FFA0[slot] != 0) {
            func_80044A80(func_8004668C(0xA, slot), 0x3FE);
            func_80044A80(func_8004668C(0xB), 0x3FE);
            func_80044A80(func_8004668C(0x6E), 0x3FE);
            func_80044A80(func_8004668C(0x6F), 0x3FE);
            func_80044A80(func_8004668C(0xC), 0x3FE);
            func_80044A80(func_8004668C(0xD), 0x3FE);
            func_80044A80(func_8004668C(0x11), 0x3FE);
            func_80044A80(func_8004668C(0x12), 0x3FE);
            func_80044A80(func_8004668C(0x13), 0x3FE);
            func_80044A80(D_800E86E8 + D_80079E64 * 0x1C00, 0x3FE);
            func_80044A80(func_8004668C(4), 4);
            func_80044A80(func_8004668C(5), 5);
            func_8003B0D8(period);
            while (func_800465A4() != -1)
                ;
            func_8004647C(D_80066BE8);
            func_8003E4D0();
            D_80066BEC = 0;
            func_8003B560(0);
            D_8007FFA0[slot] = 0;
            D_8007A1B8[slot] = 0;
            D_80079F08 = 0;
        }
        return -1;
    }
    if (r == 1) {
        D_80066BEC = 0;
        func_8003D32C(r, slot);
        func_8004F364(D_8005AE5C + 0x70, 0x400);
        func_80031A68(1);
        D_8007A8EC = 1;
        return -2;
    }
    return 0;
}

int func_8003D1B8(ev)
    int ev;
{
    func_8005AB40();
    if (func_8005AB50(ev) == 0)
        return -1;
    return D_80066B98[func_8003D210()];
}

/* wait for one of the four card events (ready / error / no card / new card) */
int func_8003D210(void)
{
    while (1) {
        if (func_8005AA40(D_80083BAC) == 1) {
            func_8003D2CC();
            return 0;
        }
        if (func_8005AA40(D_8007A160) == 1) {
            func_8003D2CC();
            return 1;
        }
        if (func_8005AA40(D_8007A164) == 1) {
            func_8003D2CC();
            return 2;
        }
        if (func_8005AA40(D_8007A168) == 1) {
            func_8003D2CC();
            return 3;
        }
    }
}

void func_8003D2CC(void)
{
    func_8005AB60(0xF4000001, 4);
    func_8005AB60(0xF4000001, 0x8000);
    func_8005AB60(0xF4000001, 0x100);
    func_8005AB60(0xF4000001, 0x200);
}

void func_8003D324(void)
{
}

void func_8003D32C(void)
{
    func_8005AAD0();
    func_8005AB70(D_80083BAC);
    func_8005AB70(D_8007A160);
    func_8005AB70(D_8007A164);
    func_8005AB70(D_8007A168);
    func_8005AA50();
}
