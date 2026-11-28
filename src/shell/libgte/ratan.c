/*
 * shell/libgte/ratan: ratan2, new in the v4.x shells' libgte (its own object: the linker's 16-byte
 * padding before it). Its table, gte_atan_table, is defined after gte_sin_table in
 * libgte/transform.s's .data (in the original both were probably C data of their own files).
 */
#include "common.h"

extern short gte_atan_table[];      /* atan(0..1), 0x401 entries (transform.s .data) */

/* atan2 in 4096ths of a turn (0x400 = 90 degrees), from the 1/8-turn table (new in v4.x) */
long ratan2(y, x)
    long y, x;
{
    long v;
    int xneg, yneg;

    xneg = 0;
    yneg = 0;
    if (x < 0) {
        xneg = 1;
        x = -x;
    }
    if (y < 0) {
        yneg = 1;
        y = -y;
    }
    if (x == 0 && y == 0)
        return 0;
    if (x >= y)
        v = gte_atan_table[(y << 12) / x >> 2];
    else
        v = 0x400 - gte_atan_table[(x << 12) / y >> 2];
    if (xneg)
        v = 0x800 - v;
    if (yneg)
        v = -v;
    return v;
}
