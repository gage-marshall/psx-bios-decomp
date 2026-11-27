/*
 * shell: Shift-JIS text rendering and TIM loading.
 * kanji_render_string renders a string ("bad sjis code" is its error message) from the 16x15 kanji
 * and kana fonts stored in the BIOS ROM (0xBFC66000 kana/symbols, 0xBFC69D68 level-1 kanji,
 * 0x1E bytes per glyph) into a 4bpp TIM image with a 2-entry palette; tim_upload_to_vram uploads a
 * TIM to VRAM using the page allocator in text_31800.c, tim_parse_header is its TIM header parser.
 */
#include "common.h"

typedef struct {
    short x, y, w, h;
} RECT;

#define setRECT(r, _x, _y, _w, _h) ((r)->x = (_x), (r)->y = (_y), (r)->w = (_w), (r)->h = (_h))

typedef struct {
    short x, y;
    unsigned short w, h;
} URECT;

typedef struct {            /* parsed TIM, like libgpu's TIM_IMAGE with the rects inline */
    unsigned long mode;
    URECT prect;            /* pixel rectangle */
    unsigned long *paddr;
    URECT crect;             /* palette rectangle */
    unsigned long *caddr;
} TIMIMG;

typedef struct {
    unsigned short shift;
    unsigned short width;
} FONTADJ;

#define SWAP16(x) ((((x) & 0xFF) << 8) | (((x) >> 8) & 0xFF))
#define BIT(v, n) (((v) >> (n)) & 1)

extern int font_sjis_to_glyph_index();         /* Shift-JIS code -> glyph index */
extern int font_ascii_to_sjis();         /* ASCII char -> Shift-JIS code */
extern void util_copy_bytes();        /* copy */
extern void util_clear_bytes();        /* clear */
extern void func_8005A950();        /* printf */
extern void vram_init(), vram_mark_pixel_rect(), vram_mark_clut_rect();
extern int vram_alloc_rects();
extern void LoadImage();
extern short GetTPage();
extern void tim_parse_header();

/* this file's .data (ROM 0x60240) */
FONTADJ font_width_adjust[62] = {            /* adjust for glyph indices 0x93..0xD0 */
    { 0, 16 }, { 2, 8 }, { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 },
    { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 },
    { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 },
    { 5, 8 }, { 1, 12 }, { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 },
    { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 },
    { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 }, { 0, 16 },
    { 2, 12 }, { 2, 12 }, { 2, 12 }, { 1, 12 }, { 2, 12 }, { 2, 12 },
    { 1, 12 }, { 2, 12 }, { 4, 8 }, { 3, 8 }, { 2, 12 }, { 5, 8 },
    { 0, 16 }, { 2, 12 }, { 1, 12 }, { 2, 12 }, { 1, 12 }, { 4, 8 },
    { 2, 12 }, { 2, 12 }, { 2, 12 }, { 0, 16 }, { 0, 16 }, { 2, 12 },
    { 2, 12 }, { 2, 12 }
};
FONTADJ font_width_adjust_default = { 5, 4 };     /* shift and width for codes outside the table */
char kanji_bad_sjis_fmt[] = "bad sjis code 0x%x\n";
static int vram_tim_pixel_x = 640, vram_tim_pixel_y = 0, vram_tim_clut_x = 0, vram_tim_clut_y = 480;
extern int gfx_hires_flag;

/* one byte of a bold glyph row: two halfwords; each macro use is its own block */
#define BOLD_BYTE2(k, t, n) \
    do { \
        tex[pos + (k)] = BIT(v, t) | BIT(v, n) | BIT(v, (t) - 1) << 4 | BIT(v, t) << 4 \
            | BIT(v, (t) - 2) << 8 | BIT(v, (t) - 1) << 8 | BIT(v, (t) - 3) << 12 | BIT(v, (t) - 2) << 12; \
        tex[pos + (k) + 1] = BIT(v, (t) - 4) | BIT(v, (t) - 3) | BIT(v, (t) - 5) << 4 | BIT(v, (t) - 4) << 4 \
            | BIT(v, (t) - 6) << 8 | BIT(v, (t) - 5) << 8 | BIT(v, (t) - 7) << 12 | BIT(v, (t) - 6) << 12; \
    } while (0)

/* NON_MATCHING: 721/808, size 8 short (frame 0x121D0 matches via a dead int unused[2]; the ROM's extra 8 bytes are really in
 * the low area below the saved registers, so every saved-register slot is 8 lower in ours). The ROM spills n and blk to memory
 * and hoists 10, 0xBFC66000 and 15 into registers in the string loop (and 16, 4 in the blit loop); ours keeps n in $fp and
 * hoists a lui instead, so every register number after the first loop differs. */
int kanji_render_string(str, out, a2, a3, x, y, c1, c0, bold)
    unsigned char *str;
    unsigned long *out;
    int a2, a3, x, y, c1, c0, bold;
{
    unsigned short code, v;
    int idx;
    unsigned short glyph[0x1000];   /* raw 16x15 1bpp glyphs, 32 bytes each */
    unsigned short tex[0x8000];     /* expanded 4bpp texture, 64 shorts per row of 16 glyphs */
    int n;
    int unused[2];
    int k, row, col, g, pad, pos, size, last;
    unsigned char width[0x100];     /* advance of each glyph, in pixels */
    int rows, words;
    unsigned char *font, *dst;
    int blk;

    n = 0;
    pos = 0;
    util_clear_bytes(glyph, 0x2000);
    util_clear_bytes(tex, 0x10000);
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
                    if (code == 0) {
                        return -1;
                    }
                    str++;
                }
                if (code >= 0x8140 && code < 0x84BF) {
                    dst = (unsigned char *)glyph + n * 32;
                    font = (unsigned char *)0xBFC66000;
                } else if (code >= 0x889F && code < 0x9873) {
                    dst = (unsigned char *)glyph + n * 32;
                    font = (unsigned char *)0xBFC69D68;
                } else {
                    func_8005A950(kanji_bad_sjis_fmt, code);
                    return -1;
                }
                idx = font_sjis_to_glyph_index(code);
                if (font == (unsigned char *)0xBFC66000 && idx >= 0x93 && idx < 0xD1) {
                    width[n] = font_width_adjust[idx - 0x93].width;
                    util_copy_bytes(font + idx * 0x1E, dst, 0x1E);
                    for (k = 0; k < 15; k++) {
                        v = SWAP16(glyph[n * 16 + k]);
                        v = (v << font_width_adjust[idx - 0x93].shift) & 0xFFFF;
                        glyph[n * 16 + k] = SWAP16(v);
                    }
                } else if (font == (unsigned char *)0xBFC66000 && idx == 0) {
                    width[n] = font_width_adjust_default.width;
                    util_copy_bytes(font + idx * 0x1E, dst, 0x1E);
                    for (k = 0; k < 15; k++) {
                        v = SWAP16(glyph[n * 16 + k]);
                        v = (v << font_width_adjust_default.shift) & 0xFFFF;
                        glyph[n * 16 + k] = SWAP16(v);
                    }
                } else {
                    width[n] = 0x10;
                    util_copy_bytes(font + idx * 0x1E, dst, 0x1E);
                }
                n++;
            }
        } while (*str != 0 && n < 0x100);
    }
    blk = 0;
    do {
        for (row = 0; row < 16; row++) {
            pad = 0;
            for (col = 0; col < 16; col++) {
                g = blk + col;
                if (g >= n) {
                    pos += 4;
                } else {
                    v = glyph[g * 16 + row];
                    if (bold) {
                        BOLD_BYTE2(0, 7, 8);
                        BOLD_BYTE2(2, 15, 0);
                    } else {
                        tex[pos] = BIT(v, 7) | BIT(v, 6) << 4 | BIT(v, 5) << 8 | BIT(v, 4) << 12;
                        tex[pos + 1] = BIT(v, 3) | BIT(v, 2) << 4 | BIT(v, 1) << 8 | BIT(v, 0) << 12;
                        tex[pos + 2] = BIT(v, 15) | BIT(v, 14) << 4 | BIT(v, 13) << 8 | BIT(v, 12) << 12;
                        tex[pos + 3] = BIT(v, 11) | BIT(v, 10) << 4 | BIT(v, 9) << 8 | BIT(v, 8) << 12;
                    }
                    pad += 4 - (width[g] >> 2);
                    pos += width[g] >> 2;
                }
            }
            pos += pad;
        }
    } while (g < n && (blk += 16) < 0x100);

    last = n - 1;
    if (n < 0x10) {
        words = n << 5;
        rows = last / 16;
    } else {
        rows = last / 16;
        words = rows * 0x200 + 0x200;
    }
    size = words * 4;
    util_clear_bytes(out, size + 0x40);
    out[1] = 8;
    out[0] = 0x10;
    out[2] = 0x2C;
    out[3] = (y << 16) | x;
    out[4] = 0x10010;
    out[5] = (c1 << 16) | c0;
    out[13] = size + 0xC;
    out[14] = (a3 << 16) | a2;
    out[15] = ((rows * 16 + 0x10) << 16) | (n > 0x10 ? 0x40 : (last % 16) * 4 + 4);
    if (n < 0x10) {
        col = 0;
        idx = 0;
        for (row = 0; row < words; row++) {
            if (col % 64 >= n * 4) {
                idx++;
                col = idx << 6;
            }
            out[16 + row] = tex[col] | (tex[col + 1] << 16);
            col += 2;
        }
    } else {
        for (row = 0; row < words * 2; row += 2) {
            out[16 + row / 2] = tex[row] | (tex[row + 1] << 16);
        }
    }
    return 0;
}

int gfx_get_hires_flag()
{
    return gfx_hires_flag;
}

void gfx_set_hires_flag(arg0)
    int arg0;
{
    gfx_hires_flag = arg0;
}

void gfx_reset_vram_pages()
{
    RECT a, b;

    setRECT(&a, 0, 0, 0x280, 0x1E0);
    setRECT(&b, 0, 0x1E0, 0x280, 0x20);
    vram_init(&a, &b);
}

int tim_upload_to_vram(tim, info, out)
    unsigned long *tim;
    TIMIMG *info;
    short *out;
{
    int unused;
    RECT r, ra, rb;

    if (*tim != 0x10) {
        return -1;
    }
    tim_parse_header(tim + 1, info);
    if ((info->mode & 8) == 0) {
        info->crect.w = 0;
        info->crect.h = 0;
    }
    info->mode &= 3;
    if (vram_alloc_rects((short)info->prect.w, (short)info->prect.h, (short)info->crect.w, (short)info->crect.h, &ra, &rb) != 0) {
        vram_tim_pixel_x = ra.x;
        vram_tim_pixel_y = ra.y;
        vram_mark_pixel_rect(&ra);
        if ((unsigned short)info->crect.w != 0 && (unsigned short)info->crect.h != 0) {
            vram_tim_clut_x = rb.x;
            vram_tim_clut_y = rb.y;
            vram_mark_clut_rect(&rb);
        }
    } else {
        return -1;
    }
    out[0] = GetTPage(info->mode & 7, 0, vram_tim_pixel_x, vram_tim_pixel_y);
    out[1] = vram_tim_pixel_x % 64;
    out[2] = vram_tim_pixel_y % 256;
    if (info->mode >= 2) {
        info->crect.x = 0;
        info->crect.y = 0;
        info->crect.h = 0;
        info->crect.w = 0;
    }
    info->prect.x = vram_tim_pixel_x;
    info->prect.y = vram_tim_pixel_y;
    r.x = info->prect.x;
    r.y = info->prect.y;
    r.w = (unsigned short)info->prect.w;
    r.h = (unsigned short)info->prect.h;
    LoadImage(&r, info->paddr);
    if (info->mode < 2) {
        info->crect.x = vram_tim_clut_x;
        r.x = vram_tim_clut_x;
        info->crect.y = vram_tim_clut_y;
        r.y = vram_tim_clut_y;
        r.w = (unsigned short)info->crect.w;
        r.h = (unsigned short)info->crect.h;
        LoadImage(&r, info->caddr);
    }
    return 0;
}

/* NON_MATCHING: 50/75; p++ steps now match the ROM, but the ROM hoists the p[1] length load as a temp ($t0) where mine
 * allocates a saved-length local to $v0 (q lands in $v1 instead of $v0) and places the first addiu later */
void tim_parse_header(p, t)
    unsigned long *p;
    TIMIMG *t;
{
    unsigned long *q, len;

    t->mode = p[0];
    if ((t->mode >> 3) & 1) {
        /* palette block, then pixel block */
        len = p[1];
        t->crect.x = p[2] & 0xFFFF;
        t->crect.y = (p[2] >> 16) & 0xFFFF;
        t->crect.w = p[3] & 0xFFFF;
        p++;
        t->crect.h = (p[2] >> 16) & 0xFFFF;
        q = p + (len >> 2);
        p++;
        p++;
        p++;
        t->caddr = p;
        t->prect.x = q[1] & 0xFFFF;
        q++;
        t->prect.y = (q[0] >> 16) & 0xFFFF;
        q++;
        t->prect.w = q[0] & 0xFFFF;
        q++;
        t->prect.h = (q[-1] >> 16) & 0xFFFF;
        t->paddr = q;
        return;
    }
    t->prect.x = p[2] & 0xFFFF;
    p++;
    t->prect.y = (p[1] >> 16) & 0xFFFF;
    p++;
    t->prect.w = p[1] & 0xFFFF;
    p++;
    t->prect.h = (p[0] >> 16) & 0xFFFF;
    p++;
    t->paddr = p;
}
