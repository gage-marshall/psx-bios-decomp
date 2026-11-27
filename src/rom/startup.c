/*
 * Boot screens (-signed): GPU setup, colour bars and fills. The SYSTEM.CNF parser after it is
 * an object of its own (cnf.c): on the DTL-H2000 it starts 16-byte aligned after padding.
 */
#include "common.h"

extern int printf();
extern int strlen(char *s);
extern int strncmp(char *a, char *b, int n);
extern char *strcpy(char *dst, char *src);
extern char *strncpy(char *dst, char *src, int n);
extern int toupper(int c);
extern void SendGP1Command(unsigned long cmd);
extern void GPU_cw(unsigned long cmd);
extern void GPU_cwp(unsigned long *p, int n);
extern void wait_vblank(void);
extern void delay4_rom(void);
extern char ctype[];           /* ctype */

#define isspace(c) ((ctype + 1)[(unsigned char)(c)] & 8)
#define isdigit(c) ((ctype + 1)[(unsigned char)(c)] & 4)
#define isxdigit(c) ((ctype + 1)[(unsigned char)(c)] & 0x44)

#ifdef BIOS_DTLH2000
/* GPU GP0/GP1 registers: unreferenced, the first data of this file */
static volatile unsigned long *gpu_regs[4] = {
    (unsigned long *)0x1F801810, (unsigned long *)0x1F801814,
};
#endif

void fill_screen(int r, int g, int b);
void clear_vram(void);
void fill_rect(int x, int y, int w, int h, int r, int g, int b);

/* colour bars */
#ifdef BIOS_DTLH2000
int color_bars(void)
{
    SendGP1Command(0x00000000);
    SendGP1Command(0x03000000);
    SendGP1Command(0x06C40240);
    GPU_cw(0xE1000400);
    GPU_cw(0xE3000000);
    GPU_cw(0xE407FFFF);
    GPU_cw(0xE5000000);
    SendGP1Command(0x08000000);
    SendGP1Command(0x08000000);
    clear_vram();
    SendGP1Command(0x08000000);
    clear_vram();
    fill_rect(0x00, 0, 0x20, 0xF1, 0xFF, 0xFF, 0xFF);
    fill_rect(0x20, 0, 0x20, 0xF1, 0xFF, 0xFF, 0x00);
    fill_rect(0x40, 0, 0x20, 0xF1, 0x00, 0xFF, 0xFF);
    fill_rect(0x60, 0, 0x20, 0xF1, 0x00, 0xFF, 0x00);
    fill_rect(0x80, 0, 0x20, 0xF1, 0xFF, 0x00, 0xFF);
    fill_rect(0xA0, 0, 0x20, 0xF1, 0xFF, 0x00, 0x00);
    fill_rect(0xC0, 0, 0x20, 0xF1, 0x00, 0x00, 0xFF);
    fill_rect(0xE0, 0, 0x20, 0xF1, 0x00, 0x00, 0x00);
    return 0;
}
#else
int color_bars(void)
{
    SendGP1Command(0x00000000);
    delay4_rom();
    SendGP1Command(0x03000000);
    delay4_rom();
    SendGP1Command(0x06C60260);
    delay4_rom();
    SendGP1Command(0x07040010);
    delay4_rom();
    GPU_cw(0xE1000400);
    delay4_rom();
    GPU_cw(0xE3000000);
    delay4_rom();
    GPU_cw(0xE407FFFF);
    delay4_rom();
    GPU_cw(0xE5000000);
    delay4_rom();
    SendGP1Command(0x08000000);
    delay4_rom();
    SendGP1Command(0x08000000);
    delay4_rom();
    clear_vram();
    SendGP1Command(0x08000000);
    delay4_rom();
    clear_vram();
    fill_rect(0x00, 0, 0x20, 0xF1, 0xFF, 0xFF, 0xFF);
    fill_rect(0x20, 0, 0x20, 0xF1, 0xFF, 0xFF, 0x00);
    fill_rect(0x40, 0, 0x20, 0xF1, 0x00, 0xFF, 0xFF);
    fill_rect(0x60, 0, 0x20, 0xF1, 0x00, 0xFF, 0x00);
    fill_rect(0x80, 0, 0x20, 0xF1, 0xFF, 0x00, 0xFF);
    fill_rect(0xA0, 0, 0x20, 0xF1, 0xFF, 0x00, 0x00);
    fill_rect(0xC0, 0, 0x20, 0xF1, 0x00, 0x00, 0xFF);
    fill_rect(0xE0, 0, 0x20, 0xF1, 0x00, 0x00, 0x00);
    return 0;
}
#endif

#ifndef BIOS_DTLH2000   /* not on the DTL-H2000 */
void fill_blue(void)
{
    wait_vblank();
    fill_screen(0, 0, 0x45);
}

void fill_green(void)
{
    wait_vblank();
    fill_screen(0, 0x45, 0);
}

/* fill the screen with one colour */
void fill_screen(int r, int g, int b)
{
    SendGP1Command(0x00000000);
    SendGP1Command(0x03000000);
    SendGP1Command(0x06C40240);
    GPU_cw(0xE1000400);
    GPU_cw(0xE3000000);
    GPU_cw(0xE407FFFF);
    GPU_cw(0xE5000000);
    SendGP1Command(0x08000023);
    fill_rect(0, 0, 0x280, 0xF0, r, g, b);
}

#endif

/* clear VRAM */
void clear_vram(void)
{
    fill_rect(0x000, 0x000, 0x201, 0x101, 0, 0, 0);
    fill_rect(0x000, 0x100, 0x201, 0x101, 0, 0, 0);
    fill_rect(0x200, 0x000, 0x201, 0x101, 0, 0, 0);
    fill_rect(0x200, 0x100, 0x201, 0x101, 0, 0, 0);
}

/* flat rectangle */
void fill_rect(int x, int y, int w, int h, int r, int g, int b)
{
    unsigned long p[5];

    p[0] = 0x28000000 | ((b & 0xFF) << 16) | ((g & 0xFF) << 8) | (r & 0xFF);
    p[1] = (y << 16) | x;
    p[2] = (y << 16) | (x + w);
    p[3] = ((y + h) << 16) | x;
    p[4] = ((y + h) << 16) | (x + w);
    GPU_cwp(p, 5);
}
