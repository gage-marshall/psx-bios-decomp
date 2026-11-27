/*
 * shell: software drawing into a framebuffer buffer: Bresenham line and filled rectangle,
 * built on a plot-pixel routine (bmp_set_pixel).
 */
#include "common.h"

#define ABS(a) ((a) < 0 ? -(a) : (a))

extern void bmp_set_pixel();    /* plot pixel (buf, x, y, color) */

void bmp_draw_line(buf, x, y, x1, y1, color)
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
            bmp_set_pixel(buf, x, y, color);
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
            bmp_set_pixel(buf, x, y, color);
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
void bmp_fill_rect(buf, rect, color)
    int buf;
    short *rect;
    int color;
{
    short y;

    for (y = rect[1]; y < rect[1] + rect[3]; y++) {
        bmp_draw_line(buf, rect[0], y, rect[0] + rect[2] - 1, y, color);
    }
}
