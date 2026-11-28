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

#if defined(SHELL_JP11)
/* (v1.1: the four words before the strings are intro.c's last variables and padding) */
#elif defined(SHELL_JP10)
int font_unused_80d0[4] = { 0, -0x20, 0x1400, 0 };
#else
int font_unused_80d0[4] = { -0x154, 0x1700, 0, 0 };
#endif
char font_bad_sjis_fmt[] = "bad sjis code 0x%x\n";
char font_bad_sjis_fmt_b[] = "bad sjis code 0x%x\n";
SjisRun font_sjis_symbol_runs[19] = {   /* symbol rows 0x81-0x84: runs of codes with glyphs */
    { 0x8140, 0x000 }, { 0x8180, 0x03F }, { 0x81B8, 0x06C }, { 0x81C8, 0x074 },
    { 0x81DA, 0x07B }, { 0x81F0, 0x08A }, { 0x81FC, 0x092 }, { 0x824F, 0x093 },
    { 0x8260, 0x09D }, { 0x8281, 0x0B7 }, { 0x829F, 0x0D1 }, { 0x8340, 0x124 },
    { 0x8380, 0x163 }, { 0x839F, 0x17A }, { 0x83BF, 0x192 }, { 0x8440, 0x1AA },
    { 0x8470, 0x1CB }, { 0x8480, 0x1DA }, { 0x849F, 0x1EC },
};
SjisRun font_sjis_kanji_runs[32] = {    /* kanji rows from 0x889F: two runs per lead byte */
    { 0x889F, 0x000 }, { 0x8940, 0x05E }, { 0x899F, 0x0BC }, { 0x8A40, 0x11A },
    { 0x8A9F, 0x178 }, { 0x8B40, 0x1D6 }, { 0x8B9F, 0x234 }, { 0x8C40, 0x292 },
    { 0x8C9F, 0x2F0 }, { 0x8D40, 0x34E }, { 0x8D9F, 0x3AC }, { 0x8E40, 0x40A },
    { 0x8E9F, 0x468 }, { 0x8F40, 0x4C6 }, { 0x8F9F, 0x524 }, { 0x9040, 0x582 },
    { 0x909F, 0x5E0 }, { 0x9140, 0x63E }, { 0x919F, 0x69C }, { 0x9240, 0x6FA },
    { 0x929F, 0x758 }, { 0x9340, 0x7B6 }, { 0x939F, 0x814 }, { 0x9440, 0x872 },
    { 0x949F, 0x8D0 }, { 0x9540, 0x92E }, { 0x959F, 0x98C }, { 0x9640, 0x9EA },
    { 0x969F, 0xA48 }, { 0x9740, 0xAA6 }, { 0x979F, 0xB04 }, { 0x9840, 0xB62 },
};
SjisRun font_ascii_runs[3] = {          /* digits, upper case, lower case */
    { 0x824F, 0x030 }, { 0x8260, 0x041 }, { 0x8281, 0x061 },
};
u16 font_ascii_punct_sjis[33] = {       /* SJIS of ASCII punctuation: 0x20-0x2F, 0x3A-0x40, 0x5B-0x60, 0x7B-0x7E */
    0x8140, 0x8149, 0x8168, 0x8194, 0x8190, 0x8193, 0x8195, 0x8166,
    0x8169, 0x816A, 0x8196, 0x817B, 0x8143, 0x817C, 0x8144, 0x815E,
    0x8146, 0x8147, 0x8171, 0x8181, 0x8172, 0x8148, 0x8197, 0x816D,
    0x818F, 0x816E, 0x814F, 0x8151, 0x8165, 0x816F, 0x8162, 0x8170,
    0x8150,
};
char font_bad_hankaku_fmt[] = "bad hankaku code 0x%x\n";

extern void func_8005A950();    /* printf */

extern int font_sjis_to_glyph_index();
extern int font_ascii_to_sjis();
extern void util_copy_bytes();
extern void util_clear_bytes();

/* returns the size in bytes of the TIM needed to draw string str */
int font_get_tim_size(u8 *str)
{
    int n;
    int v;

    n = 0;
    if (*str != 0) {
        do {
            if (*str == '\n') {
                n = (n / 16) * 16 + 16;
                str++;
            } else {
                if (*str >= 0x81 && *str < 0x99)
                    str += 2;
                else
                    str++;
                n++;
            }
        } while (*str != 0 && n < 0x100);
    }
    if (n < 16)
        v = n << 5;
    else
        v = ((n - 1) / 16) * 0x200 + 0x200;
    return v * 4 + 0x40;
}

#define BIT(v, n) (((v) >> (n)) & 1)

/* one byte of a bold glyph row: two halfwords; each macro use is its own block */
#define BOLD_BYTE(k, t, n) \
    do { \
        buf[j + (k)] = BIT(v, t) | BIT(v, n) | BIT(v, (t) - 1) << 4 | BIT(v, t) << 4 \
            | BIT(v, (t) - 2) << 8 | BIT(v, (t) - 1) << 8 | BIT(v, (t) - 3) << 12 | BIT(v, (t) - 2) << 12; \
        buf[j + (k) + 1] = BIT(v, (t) - 4) | BIT(v, (t) - 3) | BIT(v, (t) - 5) << 4 | BIT(v, (t) - 4) << 4 \
            | BIT(v, (t) - 6) << 8 | BIT(v, (t) - 5) << 8 | BIT(v, (t) - 7) << 12 | BIT(v, (t) - 6) << 12; \
    } while (0)

/*
 * Render str into a TIM at out. (x, y) is the image position in VRAM, (cx, cy) the CLUT
 * position, c1/c0 the two CLUT colours. With bold set every pixel is ORed with its
 * neighbour. Returns 0, or -1 on an invalid character.
 */
/* NON_MATCHING: 360/468 differ positionally. ROM keeps idx in $ra and a copy in $s3 (slt s3,n at the loop exit), spills x and y (ours keeps y in $fp), hoists 0x8140/0x84BF/10 only; frame is 0x120B8 as in the ROM but its saves sit 8 higher (two more temp homes). See build/exp/nearmiss_brief.md notes */
int font_render_string(str, out, x, y, cx, cy, c1, c0, bold)
    u8 *str;
    u32 *out;
    int x, y, cx, cy, c1, c0, bold;
{
    int unused[3];
    u16 raw[0x1000];
    u16 buf[0x8000];
    u8 *rom;
    u8 *dst;
    int n, j, blk, row, col, idx;
    int nblk, words, size;
    u16 code;
    u16 v;


    n = 0;
    j = 0;
    util_clear_bytes(raw, 0x2000);
    util_clear_bytes(buf, 0x10000);
    if (*str != 0) {
        do {
            if (*str == '\n') {
                n = (n / 16) * 16 + 16;
                str++;
            } else {
                if (*str >= 0x81 && *str < 0x99) {
                    code = (*str << 8) | str[1];
                    str += 2;
                } else {
                    code = font_ascii_to_sjis(*str);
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
                    func_8005A950(font_bad_sjis_fmt, code);
                    return -1;
                }
                util_copy_bytes(rom + font_sjis_to_glyph_index(code) * 0x1E, dst, 0x1E);
                n++;
            }
        } while (*str != 0 && n < 0x100);
    }

    blk = 0;
    do {
        for (row = 0; row < 16; row++) {
            for (col = 0; col < 16; col++, j += 4) {
                if (blk + col < n) {
                    v = raw[(blk + col) * 16 + row];
                    if (bold) {
                        BOLD_BYTE(0, 7, 8);
                        BOLD_BYTE(2, 15, 0);

                    } else {
                        buf[j] = BIT(v, 7) | BIT(v, 6) << 4 | BIT(v, 5) << 8 | BIT(v, 4) << 12;
                        buf[j + 1] = BIT(v, 3) | BIT(v, 2) << 4 | BIT(v, 1) << 8 | BIT(v, 0) << 12;
                        buf[j + 2] = BIT(v, 15) | BIT(v, 14) << 4 | BIT(v, 13) << 8 | BIT(v, 12) << 12;
                        buf[j + 3] = BIT(v, 11) | BIT(v, 10) << 4 | BIT(v, 9) << 8 | BIT(v, 8) << 12;
                    }
                }
            }
        }
    } while (blk + 15 < n && (blk += 16) < 0x100);

    row = n - 1;
    if (n < 16) {
        words = n << 5;
        nblk = row / 16;
        size = words * 4;
    } else {
        nblk = row / 16;
        words = nblk * 0x200 + 0x200;
        size = words * 4;
    }
    util_clear_bytes(out, size + 0x40);
    out[1] = 8;
    out[0] = 0x10;
    out[2] = 0x2C;
    out[3] = (cy << 16) | cx;
    out[4] = 0x10010;
    out[5] = (c1 << 16) | c0;
    out[0xD] = size + 0xC;
    out[0xE] = (y << 16) | x;
    out[0xF] = (((nblk * 16) + 0x10) << 16) | (n < 0x11 ? (row % 16) * 4 + 4 : 0x40);
    if (n < 16) {
        col = 0;
        idx = 0;
        for (row = 0; row < words; row++) {
            if (col % 64 >= n * 4) {
                idx++;
                col = idx << 6;
            }
            out[0x10 + row] = buf[col] | (buf[col + 1] << 16);
            col += 2;
        }
    } else {
        for (row = 0; row < words * 2; row += 2)
            out[0x10 + row / 2] = buf[row] | (buf[row + 1] << 16);
    }
    return 0;
}

/* address of the ROM font glyph for a Shift-JIS code, or -1 */
int font_get_glyph_addr(int code)
{
    u32 c;
    int base;

    c = code & 0xFFFF;
    if (c >= 0x8140 && c < 0x84BF)
        base = 0xBFC66000;
    else if (c >= 0x889F && c < 0x9873)
        base = 0xBFC69D68;
    else {
        func_8005A950(font_bad_sjis_fmt_b, c);
        return -1;
    }
    return base + font_sjis_to_glyph_index(c) * 0x1E;
}

/* map a Shift-JIS code to its glyph index in the ROM font */
int font_sjis_to_glyph_index(u16 code)
{
    int t;
    u8 buf[2];
    u8 r;

    util_copy_bytes(&code, buf, 2);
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
        t = code - font_sjis_symbol_runs[r].lo + font_sjis_symbol_runs[r].index;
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
        t = code - font_sjis_symbol_runs[r].lo + font_sjis_symbol_runs[r].index;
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
        t = code - font_sjis_symbol_runs[r].lo + font_sjis_symbol_runs[r].index;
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
        t = code - font_sjis_symbol_runs[r].lo + font_sjis_symbol_runs[r].index;
        break;
    default:
        r = buf[1] * 2 + (buf[0] < 0x7F ? 0 : 1) - 0x111;
        t = code - font_sjis_kanji_runs[r].lo + font_sjis_kanji_runs[r].index;
        break;
    }
    return t;
}

/* map an ASCII character to its (Shift-JIS) glyph code; 0 on failure */
int font_ascii_to_sjis(u8 c)
{
    int off;
    u8 ch;
    int t;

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
        func_8005A950(font_bad_hankaku_fmt, c);
        return 0;
    }
    if (off != 0)
        t = font_ascii_punct_sjis[c - off - 0x1F];     /* off: where each range starts in the table, + 0x1F */
    else
        t = font_ascii_runs[ch].lo + c - font_ascii_runs[ch].index;
    return t;
}

void util_copy_bytes(src, dst, n)
    char *src, *dst;
    int n;
{
    while (n--) {
        *dst = *src;
        src++;
        dst++;
    }
}

void util_clear_bytes(dst, n)
    char *dst;
    int n;
{
    while (n--) {
        *dst = 0;
        dst++;
    }
}
