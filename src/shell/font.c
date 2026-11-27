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

extern char font_bad_sjis_fmt[];       /* "bad sjis code" format strings */
extern char font_bad_sjis_fmt_b[];
extern char font_bad_hankaku_fmt[];
extern SjisRun font_sjis_symbol_runs[];
extern SjisRun font_sjis_kanji_runs[];
extern u16 font_ascii_punct_sjis[];
extern SjisRun font_ascii_runs[];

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
        t = font_ascii_punct_sjis[c - off];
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
