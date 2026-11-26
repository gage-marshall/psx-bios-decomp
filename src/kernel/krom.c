#include "common.h"

/* Shift-JIS to kanji ROM font address (Krom2RawAdd). */

struct kromtab {
    unsigned short start, base;
};

extern unsigned char *func_00002114(unsigned char *src, unsigned char *dst, int n);  /* kernel memcpy */
extern struct kromtab D_00007300[];     /* non-kanji rows (0x81xx..0x84xx) */
extern struct kromtab D_0000734C[];     /* kanji rows, two per lead byte from 0x88 */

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

    func_00002114((unsigned char *)&sjis, c, 2);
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
        r = sjis - D_00007300[idx].start + D_00007300[idx].base;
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
        r = sjis - D_00007300[idx].start + D_00007300[idx].base;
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
        r = sjis - D_00007300[idx].start + D_00007300[idx].base;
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
        r = sjis - D_00007300[idx].start + D_00007300[idx].base;
        break;
    default:
        idx = c[1] * 2 + (c[0] < 0x7FU ? 0 : 1) - 0x111;
        r = sjis - D_0000734C[idx].start + D_0000734C[idx].base;
        break;
    }
    return r;
}
