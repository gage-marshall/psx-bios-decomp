/*
 * shell: software drawing into a framebuffer buffer: Bresenham line and filled rectangle,
 * built on a plot-pixel routine (func_8004A220).
 */
#include "common.h"

#define ABS(a) ((a) < 0 ? -(a) : (a))

extern void func_8004A220();    /* plot pixel (buf, x, y, color) */

/* NON_MATCHING: 45 diffs; body and register choice match, but the ROM frame is 88 bytes (mine 96) and has a trailing nop */
void func_8004B1D0(buf, x, y, x1, y1, color)
    int buf;
    short x, y, x1, y1;
    int color;
{
    int sx, sy, dx, dy, err, i, err2, j;

    if (x < x1) {
        sx = 1;
    } else {
        sx = -1;
    }
    if (y < y1) {
        sy = 1;
    } else {
        sy = -1;
    }
    dx = ABS(x1 - x);
    dy = ABS(y1 - y);
    err = dy >> 1;
    if (dy < dx) {
        err2 = dx >> 1;
        for (i = 0; i <= dx; i++) {
            func_8004A220(buf, x, y, color);
            err2 += dy;
            if (err2 > dx) {
                err2 -= dx;
                y += sy;
            }
            x += sx;
        }
    } else {
        for (j = 0; j <= dy; j++) {
            func_8004A220(buf, x, y, color);
            err += dx;
            if (err > dy) {
                err -= dy;
                x += sx;
            }
            y += sy;
        }
    }
}

/* rect: x, y, w, h */
void func_8004B388(buf, rect, color)
    int buf;
    short *rect;
    int color;
{
    short y;

    for (y = rect[1]; y < rect[1] + rect[3]; y++) {
        func_8004B1D0(buf, rect[0], y, rect[0] + rect[2] - 1, y, color);
    }
}
