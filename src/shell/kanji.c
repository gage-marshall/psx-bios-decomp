/*
 * shell: Shift-JIS text rendering.
 * kanji_render_string renders a string ("bad sjis code" is its error message) from the 16x15 kanji
 * and kana fonts stored in the BIOS ROM (0xBFC66000 kana/symbols, 0xBFC69D68 level-1 kanji,
 * 0x1E bytes per glyph) into a 4bpp TIM image with a 2-entry palette. (TIM loading, which follows
 * it in SCPH-5501's link, is its own object: tim.c; the Japanese shells link it after object.c.)
 */
#include "common.h"

typedef struct {
    unsigned short shift;
    unsigned short width;
} FONTADJ;

#define SWAP16(x) ((((x) & 0xFF) << 8) | (((x) >> 8) & 0xFF))

extern int font_sjis_to_glyph_index();         /* Shift-JIS code -> glyph index */
extern int font_ascii_to_sjis();         /* ASCII char -> Shift-JIS code */
extern void util_copy_bytes();        /* copy */
extern void util_clear_bytes();        /* clear */
extern void printf();        /* printf */

/* this file's .data (ROM 0x60240) */
FONTADJ font_width_adjust[62] = {            /* adjust for glyph indices 0x93..0xD0 */
    { 0, 16 }, { 2, 8 }, { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 },
    { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 },
    { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 },
    { 5, 8 }, { 1, 12 }, { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 },
    { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 },
    { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 },
#ifdef SHELL_V1X
    { 2, 12 }, { 2, 12 }, { 1, 12 }, { 1, 12 }, { 1, 12 }, { 2, 12 },
    { 1, 12 }, { 2, 12 }, { 5, 8 }, { 3, 8 }, { 2, 12 }, { 5, 8 },
#else
    { 2, 12 }, { 2, 12 }, { 2, 12 }, { 1, 12 }, { 2, 12 }, { 2, 12 },
    { 1, 12 }, { 2, 12 }, { 4, 8 }, { 3, 8 }, { 2, 12 }, { 5, 8 },
#endif
    { 0, 16 }, { 2, 12 }, { 1, 12 }, { 2, 12 }, { 1, 12 }, { 4, 8 },
    { 2, 12 }, { 2, 12 }, { 2, 12 }, { 0, 16 }, { 0, 16 }, { 2, 12 },
    { 2, 12 }, { 2, 12 }
};
FONTADJ font_width_adjust_default = { 5, 4 };     /* shift and width for codes outside the table */
char kanji_bad_sjis_fmt[] = "bad sjis code 0x%x\n";


/* pixel n of row `row` of glyph g */
#define PIX(n) ((glyph[g][row] >> (n)) & 1)
/* four bold pixels, t downwards: each ORed with its left neighbour (n for the first) */
#define BOLD(t, n) \
    (PIX(t) | PIX(n) | PIX((t) - 1) << 4 | PIX(t) << 4 \
        | PIX((t) - 2) << 8 | PIX((t) - 1) << 8 | PIX((t) - 3) << 12 | PIX((t) - 2) << 12)

/*
 * Render str into a TIM at out. (a2, a3) is the image position in VRAM, (x, y) the CLUT
 * position, c1/c0 the two CLUT colours. With bold set every pixel is ORed with its neighbour.
 * Returns 0, or -1 on an invalid character.
 */
int kanji_render_string(str, out, a2, a3, x, y, c1, c0, bold)
    unsigned char *str;
    unsigned long *out;
    int a2, a3, x, y, c1, c0, bold;
{
    int words;
    unsigned short code, v;
    unsigned short glyph[0x100][16];   /* raw 16x15 1bpp glyphs, 32 bytes each */
    unsigned short tex[0x8000];     /* expanded 4bpp texture, 64 shorts per row of 16 glyphs */
    int n;                          /* number of glyphs */
    int idx, row, col, g, pad, pos, page, blk;
    unsigned char width[0x100];     /* advance of each glyph, in pixels */
    unsigned char *font, *dst, *src;

    n = 0;
    pos = 0;
    util_clear_bytes(glyph, 0x2000);
    util_clear_bytes(tex, 0x10000);
    if (*str != 0) {
        do {
            if (*str == '\n') {
                if (width[n]) ;    /* (generates no code; needed to match) */
                n = (n / 16) * 16 + 16;
                str++;
            } else {
                if (*str >= 0x81 && *str < 0x99) {
                    code = (*str << 8) | str[1];
                    str += 2;
                } else {
                    code = font_ascii_to_sjis(*str);
                    if (code == 0) {
                        return -1;
                    }
                    str++;
                }
                if (code >= 0x8140 && code < 0x84BF) { dst = (unsigned char *)glyph[n]; font = (unsigned char *)0xBFC66000; }
                else if (code >= 0x889F && code < 0x9873) { dst = (unsigned char *)glyph[n]; font = (unsigned char *)0xBFC69D68; }
                else {
                    printf(kanji_bad_sjis_fmt, code);
                    return -1;
                }
                idx = font_sjis_to_glyph_index(code);
                src = font + idx * 0x1E;
                if (font == (unsigned char *)0xBFC66000 && idx >= 0x93 && idx < 0xD1) {
                    width[n] = font_width_adjust[idx - 0x93].width;
                    util_copy_bytes(src, dst, 0x1E);
                    for (row = 0; row < 15; row++) {
                        v = SWAP16(glyph[n][row]);
                        v = (v << font_width_adjust[idx - 0x93].shift) & 0xFFFF;
                        glyph[n][row] = SWAP16(v);
                    }
                } else if (font == (unsigned char *)0xBFC66000 && idx == 0) {
                    width[n] = font_width_adjust_default.width;
                    util_copy_bytes(src, dst, 0x1E);
                    for (row = 0; row < 15; row++) {
                        v = SWAP16(glyph[n][row]);
                        v = (v << font_width_adjust_default.shift) & 0xFFFF;
                        glyph[n][row] = SWAP16(v);
                    }
                } else {
                    width[n] = 0x10;
                    util_copy_bytes(src, dst, 0x1E);
                }
                n++;
            }
        } while (*str != 0 && n < 0x100);
    }
    /* expand 16 glyphs (one 256 pixel wide strip) at a time */
    blk = 0;
    do {
        for (row = 0; row < 16; row++) {
            pad = 0;
            for (col = 0; col < 16; col++) {
                g = blk * 16 + col;
                if (g >= n) {
                    pos += 4;
                } else {
                    if (bold) {
                        tex[pos] = BOLD(7, 8);
                        tex[pos + 1] = BOLD(3, 4);
                        tex[pos + 2] = BOLD(15, 0);
                        tex[pos + 3] = BOLD(11, 12);
                    } else {
                        tex[pos] = PIX(7) | PIX(6) << 4 | PIX(5) << 8 | PIX(4) << 12;
                        tex[pos + 1] = PIX(3) | PIX(2) << 4 | PIX(1) << 8 | PIX(0) << 12;
                        tex[pos + 2] = PIX(15) | PIX(14) << 4 | PIX(13) << 8 | PIX(12) << 12;
                        tex[pos + 3] = PIX(11) | PIX(10) << 4 | PIX(9) << 8 | PIX(8) << 12;
                    }
                    pad += 4 - (width[g] >> 2);
                    pos += width[g] >> 2;
                }
            }
            pos += pad;
        }
    } while (g < n && ++blk < 16);

    row = n - 1;    /* the last glyph */
    if (n < 0x10) {
        words = n << 5;
    } else {
        words = (row / 16) * 0x200 + 0x200;
    }
    util_clear_bytes(out, words * 4 + 0x40);
    out[0] = 0x10;
    out[1] = 8;
    out[2] = 0x2C;
    out[3] = (y << 16) | x;
    out[4] = 0x10010;
    out[5] = (c1 << 16) | c0;
    out[13] = words * 4 + 0xC;
    out[14] = (a3 << 16) | a2;
    out[15] = (((row / 16) * 16 + 0x10) << 16) | (n > 0x10 ? 0x40 : (row % 16) * 4 + 4);
    if (n < 0x10) {
        row = 0;
        g = 0;
        page = 0;
        for (; row < words; row++) {
            if (g % 64 >= n * 4) {
                page++;
                g = page << 6;
            }
            out[16 + row] = tex[g] | (tex[g + 1] << 16);
            g += 2;
        }
    } else {
        for (row = 0; row < words * 2; row += 2) {
            out[16 + row / 2] = tex[row] | (tex[row + 1] << 16);
        }
    }
    return 0;
}
