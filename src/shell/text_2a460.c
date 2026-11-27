/*
 * shell: kanji text rendering. Converts a Shift-JIS / ASCII string into a 4bpp TIM image
 * built from the 15x15 (30 byte) glyph bitmaps stored in the BIOS ROM font (0xBFC66000 for
 * JIS level 1 symbols, 0xBFC69D68 for kanji). Prints "bad sjis code" on unknown codes.
 */
#include "common.h"

typedef struct {
    u16 lo;     /* first code of the run */
    u16 index;  /* glyph index of the first code */
} SjisRun;

extern char D_800780E0[];       /* "bad sjis code" format strings */
extern char D_800780F4[];
extern char D_80078224[];
extern SjisRun D_80078108[];
extern SjisRun D_80078154[];
extern u16 D_800781A2[];
extern SjisRun D_800781D4[];

extern void func_8005A950();    /* printf */

extern int func_80042D00();
extern u16 func_800430D8();
extern void func_8004322C();
extern void func_8004325C();

/* NON_MATCHING: only the operand order of the '\n' compare differs (1/44 instructions) */
/* returns the size in bytes of the TIM needed to draw string str */
int func_80042460(u8 *str)
{
    int n;
    int v;
    u8 c;

    n = 0;
    c = *str;
    if (c != 0) {
        do {
            if (c == '\n') {
                n = (n / 16) * 16 + 16;
                str++;
            } else {
                if (c >= 0x81 && c < 0x99)
                    str += 2;
                else
                    str++;
                n++;
            }
            c = *str;
        } while (c != 0 && n < 0x100);
    }
    if (n < 16)
        v = n << 5;
    else
        v = ((n - 1) / 16) * 0x200 + 0x200;
    return v * 4 + 0x40;
}

#define BIT(v, n) (((v) >> (n)) & 1)

/*
 * Render str into a TIM at out. (x, y) is the image position in VRAM, (cx, cy) the CLUT
 * position, c1/c0 the two CLUT colours. With bold set every pixel is ORed with its
 * neighbour. Returns 0, or -1 on an invalid character.
 */
/* NON_MATCHING: ~497/468 instructions differ; uopt hoists the ROM font constants and spills n (frame is 0x18 bytes larger) */
int func_80042510(str, out, x, y, cx, cy, c1, c0, bold)
    u8 *str;
    u8 *out;
    int x, y, cx, cy, c1, c0, bold;
{
    u16 raw[0x1000];
    u16 buf[0x8000];
    u32 *hdr;
    u8 *rom;
    u8 *dst;
    int n, j, blk, row, col, idx;
    int nblk, words, size;
    int i, k, a;
    u16 code;
    u16 v;
    u8 c;

    n = 0;
    j = 0;
    func_8004325C(raw, 0x2000);
    func_8004325C(buf, 0x10000);
    c = *str;
    if (c != 0) {
        do {
            if (c == '\n') {
                n = (n / 16) * 16 + 16;
                str++;
            } else {
                if (c >= 0x81 && c < 0x99) {
                    code = (c << 8) | str[1];
                    str += 2;
                } else {
                    code = func_800430D8(c);
                    if (code == 0)
                        return -1;
                    str++;
                }
                if (code >= 0x8140 && code < 0x84BF) {
                    dst = (u8 *)raw + n * 32;
                    rom = (u8 *)0xBFC66000;
                } else if (code >= 0x889F && code < 0x9873) {
                    dst = (u8 *)raw + n * 32;
                    rom = (u8 *)0xBFC69D68;
                } else {
                    func_8005A950(D_800780E0, code);
                    return -1;
                }
                func_8004322C(rom + func_80042D00(code) * 0x1E, dst, 0x1E);
                n++;
            }
            c = *str;
        } while (c != 0 && n < 0x100);
    }

    blk = 0;
    do {
        for (row = 0; row < 16; row++) {
            for (col = 0, idx = blk; col < 16; col++, idx++, j += 4) {
                if (idx < n) {
                    v = raw[idx * 16 + row];
                    if (bold) {
                        buf[j] = BIT(v, 7) | BIT(v, 8) | BIT(v, 6) << 4 | BIT(v, 7) << 4
                            | BIT(v, 5) << 8 | BIT(v, 6) << 8 | BIT(v, 4) << 12 | BIT(v, 5) << 12;
                        buf[j + 1] = BIT(v, 3) | BIT(v, 4) | BIT(v, 2) << 4 | BIT(v, 3) << 4
                            | BIT(v, 1) << 8 | BIT(v, 2) << 8 | BIT(v, 0) << 12 | BIT(v, 1) << 12;
                        buf[j + 2] = BIT(v, 15) | BIT(v, 0) | BIT(v, 14) << 4 | BIT(v, 15) << 4
                            | BIT(v, 13) << 8 | BIT(v, 14) << 8 | BIT(v, 12) << 12 | BIT(v, 13) << 12;
                        buf[j + 3] = BIT(v, 11) | BIT(v, 12) | BIT(v, 10) << 4 | BIT(v, 11) << 4
                            | BIT(v, 9) << 8 | BIT(v, 10) << 8 | BIT(v, 8) << 12 | BIT(v, 9) << 12;
                    } else {
                        buf[j] = BIT(v, 7) | BIT(v, 6) << 4 | BIT(v, 5) << 8 | BIT(v, 4) << 12;
                        buf[j + 1] = BIT(v, 3) | BIT(v, 2) << 4 | BIT(v, 1) << 8 | BIT(v, 0) << 12;
                        buf[j + 2] = BIT(v, 15) | BIT(v, 14) << 4 | BIT(v, 13) << 8 | BIT(v, 12) << 12;
                        buf[j + 3] = BIT(v, 11) | BIT(v, 10) << 4 | BIT(v, 9) << 8 | BIT(v, 8) << 12;
                    }
                }
            }
        }
    } while (idx - 1 < n && (blk += 16) < 0x100);

    i = n - 1;
    if (n < 16) {
        words = n << 5;
        nblk = i / 16;
        size = words * 4;
    } else {
        nblk = i / 16;
        words = nblk * 0x200 + 0x200;
        size = words * 4;
    }
    func_8004325C(out, size + 0x40);
    hdr = (u32 *)out;
    hdr[1] = 8;
    hdr[0] = 0x10;
    hdr[2] = 0x2C;
    hdr[3] = (cy << 16) | cx;
    hdr[4] = 0x10010;
    hdr[5] = (c1 << 16) | c0;
    hdr[0xD] = size + 0xC;
    hdr[0xE] = (y << 16) | x;
    hdr[0xF] = (((nblk * 16) + 0x10) << 16) | (n < 0x11 ? (i % 16) * 4 + 4 : 0x40);
    if (n < 16) {
        k = 0;
        a = 0;
        for (i = 0; i < words; i++) {
            if (k % 64 >= n * 4) {
                a++;
                k = a << 6;
            }
            hdr[0x10 + i] = buf[k] | (buf[k + 1] << 16);
            k += 2;
        }
    } else {
        for (i = 0; i < words * 2; i += 2)
            hdr[0x10 + i / 2] = buf[i] | (buf[i + 1] << 16);
    }
    return 0;
}

/* address of the ROM font glyph for a Shift-JIS code, or -1 */
int func_80042C60(int code)
{
    u32 c;
    int base;

    c = code & 0xFFFF;
    if (c >= 0x8140 && c < 0x84BF)
        base = 0xBFC66000;
    else if (c >= 0x889F && c < 0x9873)
        base = 0xBFC69D68;
    else {
        func_8005A950(D_800780F4, c);
        return -1;
    }
    return base + func_80042D00(c) * 0x1E;
}

/* NON_MATCHING: 26/246 instructions; the ROM's uninitialised `r` slot is at sp+0x1C, ours at sp+0x24 */
/* map a Shift-JIS code to its glyph index in the ROM font */
int func_80042D00(u16 code)
{
    u8 r;
    u8 buf[2];
    int t;

    func_8004322C(&code, buf, 2);
    switch (buf[1]) {
    case 0x81:
        if (buf[0] >= 0x40 && buf[0] < 0x7F)
            r = 0;
        else if (buf[0] >= 0x80 && buf[0] < 0xAD)
            r = 1;
        else if (buf[0] >= 0xB8 && buf[0] < 0xC0)
            r = 2;
        else if (buf[0] >= 0xC8 && buf[0] < 0xCF)
            r = 3;
        else if (buf[0] >= 0xDA && buf[0] < 0xE9)
            r = 4;
        else if (buf[0] >= 0xF0 && buf[0] < 0xF8)
            r = 5;
        else if (buf[0] == 0xFC)
            r = 6;
        t = code - D_80078108[r].lo + D_80078108[r].index;
        break;
    case 0x82:
        if (buf[0] >= 0x4F && buf[0] < 0x59)
            r = 7;
        else if (buf[0] >= 0x60 && buf[0] < 0x7A)
            r = 8;
        else if (buf[0] >= 0x81 && buf[0] < 0x9B)
            r = 9;
        else if (buf[0] >= 0x9F && buf[0] < 0xF2)
            r = 10;
        t = code - D_80078108[r].lo + D_80078108[r].index;
        break;
    case 0x83:
        if (buf[0] >= 0x40 && buf[0] < 0x7F)
            r = 11;
        else if (buf[0] >= 0x80 && buf[0] < 0x97)
            r = 12;
        else if (buf[0] >= 0x9F && buf[0] < 0xB7)
            r = 13;
        else if (buf[0] >= 0xBF && buf[0] < 0xD7)
            r = 14;
        t = code - D_80078108[r].lo + D_80078108[r].index;
        break;
    case 0x84:
        if (buf[0] >= 0x40 && buf[0] < 0x61)
            r = 15;
        else if (buf[0] >= 0x70 && buf[0] < 0x7F)
            r = 16;
        else if (buf[0] >= 0x80 && buf[0] < 0x92)
            r = 17;
        else if (buf[0] >= 0x9F && buf[0] < 0xBF)
            r = 18;
        t = code - D_80078108[r].lo + D_80078108[r].index;
        break;
    default:
        r = (buf[1] * 2 + (buf[0] < 0x7F ? 0 : 1) - 0x111) & 0xFF;
        t = code - D_80078154[r].lo + D_80078154[r].index;
        break;
    }
    return t;
}

/* NON_MATCHING: 22/85 instructions; the ROM keeps the offset in $v0 and the result via $v1 */
/* map an ASCII character to its (Shift-JIS) glyph code; 0 on failure */
u16 func_800430D8(u8 c)
{
    u8 ch;
    int off;

    off = 0;
    if (c >= 0x20 && c < 0x30)
        off = 1;
    else if (c >= 0x30 && c < 0x3A)
        ch = 0;
    else if (c >= 0x3A && c < 0x41)
        off = 0xB;
    else if (c >= 0x41 && c < 0x5B)
        ch = 1;
    else if (c >= 0x5B && c < 0x61)
        off = 0x25;
    else if (c >= 0x61 && c < 0x7B)
        ch = 2;
    else if (c >= 0x7B && c < 0x7F)
        off = 0x3F;
    else {
        func_8005A950(D_80078224, c);
        return 0;
    }
    if (off != 0)
        return D_800781A2[c - off];
    return D_800781D4[ch].lo + c - D_800781D4[ch].index;
}

void func_8004322C(src, dst, n)
    char *src, *dst;
    int n;
{
    while (n--) {
        *dst = *src;
        src++;
        dst++;
    }
}

void func_8004325C(dst, n)
    char *dst;
    int n;
{
    while (n--) {
        *dst = 0;
        dst++;
    }
}
