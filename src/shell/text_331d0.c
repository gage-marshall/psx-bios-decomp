/*
 * shell: software drawing into a framebuffer buffer: Bresenham line and filled rectangle,
 * built on a plot-pixel routine (func_8004A220).
 */
#include "common.h"

#define ABS(a) ((a) < 0 ? -(a) : (a))

extern void func_8004A220();    /* plot pixel (buf, x, y, color) */

void func_8004B1D0(buf, x, y, x1, y1, color)
    int buf;
    short x, y, x1, y1;
    int color;
{
    int sx, sy, dx, dy, err, i;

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
    if (dy < dx) {
        err = dx >> 1;
        for (i = 0; i <= dx; i++) {
            func_8004A220(buf, x, y, color);
            err += dy;
            if (err > dx) {
                err -= dx;
                y += sy;
            }
            x += sx;
        }
    } else {
        err = dy >> 1;
        for (i = 0; i <= dy; i++) {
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
