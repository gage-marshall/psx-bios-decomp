#include "common.h"

/* Shift-JIS to kanji ROM font address (Krom2RawAdd). */

struct kromtab {
    unsigned short start, base;
};

extern unsigned char *kmemcpy(unsigned char *src, unsigned char *dst, int n);  /* kernel memcpy */
struct kromtab krom_rows[] = {   /* non-kanji rows (0x81xx..0x84xx): { first code, font row } */
    { 0x8140, 0x0000 }, { 0x8180, 0x003F }, { 0x81B8, 0x006C }, { 0x81C8, 0x0074 },
    { 0x81DA, 0x007B }, { 0x81F0, 0x008A }, { 0x81FC, 0x0092 }, { 0x824F, 0x0093 },
    { 0x8260, 0x009D }, { 0x8281, 0x00B7 }, { 0x829F, 0x00D1 }, { 0x8340, 0x0124 },
    { 0x8380, 0x0163 }, { 0x839F, 0x017A }, { 0x83BF, 0x0192 }, { 0x8440, 0x01AA },
    { 0x8470, 0x01CB }, { 0x8480, 0x01DA }, { 0x849F, 0x01EC },
};
struct kromtab krom_kanji_rows[] = {   /* kanji rows, two per lead byte from 0x88 */
    { 0x889F, 0x0000 }, { 0x8940, 0x005E }, { 0x899F, 0x00BC }, { 0x8A40, 0x011A },
    { 0x8A9F, 0x0178 }, { 0x8B40, 0x01D6 }, { 0x8B9F, 0x0234 }, { 0x8C40, 0x0292 },
    { 0x8C9F, 0x02F0 }, { 0x8D40, 0x034E }, { 0x8D9F, 0x03AC }, { 0x8E40, 0x040A },
    { 0x8E9F, 0x0468 }, { 0x8F40, 0x04C6 }, { 0x8F9F, 0x0524 }, { 0x9040, 0x0582 },
    { 0x909F, 0x05E0 }, { 0x9140, 0x063E }, { 0x919F, 0x069C }, { 0x9240, 0x06FA },
    { 0x929F, 0x0758 }, { 0x9340, 0x07B6 }, { 0x939F, 0x0814 }, { 0x9440, 0x0872 },
    { 0x949F, 0x08D0 }, { 0x9540, 0x092E }, { 0x959F, 0x098C }, { 0x9640, 0x09EA },
    { 0x969F, 0x0A48 }, { 0x9740, 0x0AA6 }, { 0x979F, 0x0B04 }, { 0x9840, 0x0B62 },
    { 0x0000, 0x0000 },
};

int Krom2Offset(unsigned short sjis);

long Krom2RawAdd(unsigned int sjis)
{
    int off;
    long base;

    sjis &= 0xFFFF;
    if (sjis >= 0x8140 && sjis < 0x84BF)
        base = 0xBFC66000;
    else if (sjis >= 0x889F && sjis < 0x9873)
        base = 0xBFC69D68;
    else
        return -1;
    off = Krom2Offset(sjis);
    return base + off * 30;
}

#define IN(c, lo, hi) ((c) >= (unsigned)(lo) && (c) < (unsigned)(hi))

/* glyph index of a Shift-JIS code; idx stays uninitialised for codes outside the rows */
int Krom2Offset(unsigned short sjis)
{
    int r;
    unsigned char c[2];
    unsigned char idx;

    kmemcpy((unsigned char *)&sjis, c, 2);
    switch (c[1]) {
    case 0x81:
        if (IN(c[0], 0x40, 0x7F))
            idx = 0;
        else if (IN(c[0], 0x80, 0xAD))
            idx = 1;
        else if (IN(c[0], 0xB8, 0xC0))
            idx = 2;
        else if (IN(c[0], 0xC8, 0xCF))
            idx = 3;
        else if (IN(c[0], 0xDA, 0xE9))
            idx = 4;
        else if (IN(c[0], 0xF0, 0xF8))
            idx = 5;
        else if (c[0] == 0xFC)
            idx = 6;
        r = sjis - krom_rows[idx].start + krom_rows[idx].base;
        break;
    case 0x82:
        if (IN(c[0], 0x4F, 0x59))
            idx = 7;
        else if (IN(c[0], 0x60, 0x7A))
            idx = 8;
        else if (IN(c[0], 0x81, 0x9B))
            idx = 9;
        else if (IN(c[0], 0x9F, 0xF2))
            idx = 10;
        r = sjis - krom_rows[idx].start + krom_rows[idx].base;
        break;
    case 0x83:
        if (IN(c[0], 0x40, 0x7F))
            idx = 11;
        else if (IN(c[0], 0x80, 0x97))
            idx = 12;
        else if (IN(c[0], 0x9F, 0xB7))
            idx = 13;
        else if (IN(c[0], 0xBF, 0xD7))
            idx = 14;
        r = sjis - krom_rows[idx].start + krom_rows[idx].base;
        break;
    case 0x84:
        if (IN(c[0], 0x40, 0x61))
            idx = 15;
        else if (IN(c[0], 0x70, 0x7F))
            idx = 16;
        else if (IN(c[0], 0x80, 0x92))
            idx = 17;
        else if (IN(c[0], 0x9F, 0xBF))
            idx = 18;
        r = sjis - krom_rows[idx].start + krom_rows[idx].base;
        break;
    default:
        idx = c[1] * 2 + (c[0] < 0x7FU ? 0 : 1) - 0x111;
        r = sjis - krom_kanji_rows[idx].start + krom_kanji_rows[idx].base;
        break;
    }
    return r;
}
