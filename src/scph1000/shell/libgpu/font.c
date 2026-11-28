/*
 * shell/libgpu: font.c 1.15 (1994) of the v1.1 shell (the v1.0 shell doesn't link it): the debug
 * print streams. FntLoad puts the built-in 128x32 font and its CLUT into VRAM, FntOpen makes a
 * stream (a background tile, a draw mode and a run of 8x8 sprites over a character buffer),
 * FntPrint formats into a stream (%d %x %X %c %s, width and zero padding) and FntFlush draws it.
 * SetDumpFnt points the library's printf hook at FntPrint. Unused by the shell itself.
 */
#include "common.h"

typedef struct {
    unsigned long tag;
    unsigned char r0, g0, b0, code;
    short x0, y0;
    short w, h;
} TILE;

typedef struct {
    unsigned long tag;
    unsigned long code[2];
} DR_MODE;

typedef struct {
    unsigned long tag;
    unsigned char r0, g0, b0, code;
    short x0, y0;
    unsigned char u0, v0;
    unsigned short clut;
} SPRT_8;

typedef struct {        /* a print stream */
    TILE tile;          /* its background */
    DR_MODE mode;       /* its draw mode; the sprites are linked after it */
    int maxchars;
    SPRT_8 *sprt;
    char *buf;
    int count;
} FNTSTREAM;

#define va_start(ap, last)  (ap = (char *)&(last) + sizeof(last))
#define va_arg(ap, t)       (*(t *)((ap += sizeof(t)) - sizeof(t)))

extern void (*gpu_printf)();
extern int LoadTPage(), LoadClut();
extern void SetDrawMode(), SetTile(), SetSprt8(), SetShadeTex(), AddPrim(), TermPrim(), DrawOTag();
extern void A_memset();
extern int func_8005A960();     /* strlen */
int FntPrint();

static char rcsid[] = "$Id: font.c,v 1.15 1994/08/23 08:30:13 suzu Exp $";
static FNTSTREAM fnt_stream[4] = { 0 };
static int fnt_nstream = 0;
static int fnt_default_id = 0;
static int fnt_nsprite = 0;
static char *fnt_hex = "0123456789ABCDEF";
static long fnt_unused[2] = { 0, 0 };     /* (unreferenced: 8 zero bytes before the CLUT) */
#include "fntdata.h"

/* this file's .bss */
static unsigned short fnt_tpage;
static unsigned short fnt_clut_id;
static char fnt_buf[0x400];
static SPRT_8 fnt_sprt[0x400];

void SetDumpFnt(id)
    int id;
{
    fnt_default_id = id;
    gpu_printf = (void (*)())FntPrint;
}

void FntLoad(tx, ty)
    int tx, ty;
{
    fnt_clut_id = LoadClut(fnt_clut, tx, ty + 0x80);
    fnt_tpage = LoadTPage(fnt_image, 0, 0, tx, ty, 0x80, 0x20);
    fnt_nstream = 0;
    A_memset(fnt_stream, 0, sizeof(fnt_stream));
}

int FntOpen(x, y, w, h, isbg, n)
    int x, y, w, h, isbg, n;
{
    int unused[1];
    int i;
    SPRT_8 *s;

    if (fnt_nstream >= 4)
        return -1;
    if (fnt_nstream == 0)
        fnt_nsprite = 0;
    if (fnt_nsprite + n >= 0x400)
        return -1;
    SetDrawMode(&fnt_stream[fnt_nstream].mode, 0, 0, fnt_tpage, 0);
    if (isbg) {
        SetTile(&fnt_stream[fnt_nstream].tile);
        fnt_stream[fnt_nstream].tile.r0 = 0;
        fnt_stream[fnt_nstream].tile.g0 = 0;
        fnt_stream[fnt_nstream].tile.b0 = 0;
    }
    fnt_stream[fnt_nstream].tile.x0 = x;
    fnt_stream[fnt_nstream].tile.y0 = y;
    fnt_stream[fnt_nstream].tile.w = w;
    fnt_stream[fnt_nstream].tile.h = h;
    fnt_stream[fnt_nstream].maxchars = n;
    fnt_stream[fnt_nstream].count = 0;
    fnt_stream[fnt_nstream].buf = &fnt_buf[fnt_nsprite];
    fnt_stream[fnt_nstream].sprt = &fnt_sprt[fnt_nsprite];
    fnt_stream[fnt_nstream].buf[0] = 0;
    for (s = fnt_stream[fnt_nstream].sprt, i = 0; i < n; i++, s++) {
        SetSprt8(s);
        SetShadeTex(s, 1);
        s->clut = fnt_clut_id;
    }
    fnt_nsprite += n;
    return fnt_nstream++;
}

DR_MODE *FntFlush(id)
    int id;
{
    int unused[3];
    FNTSTREAM *st;
    char *s;
    SPRT_8 *sp;
    int n;
    int x, y, xend, yend;
    int c;
    int nl;

    if (id < 0 || id >= fnt_nstream) {
        id = fnt_default_id;
        if (fnt_stream[id].buf == 0)
            return 0;
    }
    st = &fnt_stream[id];
    x = st->tile.x0;
    y = st->tile.y0;
    xend = st->tile.x0 + st->tile.w;
    yend = st->tile.y0 + st->tile.h;
    s = st->buf;
    sp = st->sprt;
    n = st->maxchars;
    TermPrim(&st->mode);
    for (; *s != 0 && n != 0; sp++, s++, n--) {
        nl = 0;
        switch (*s) {
        case '\n':
            nl = 1;
            break;
        case '\t':
            x += 0x20;
            if (x >= xend)
                nl = 1;
            break;
        case ' ':
            x += 8;
            if (x >= xend)
                nl = 1;
            break;
        default:
            if (*s >= 'a' && *s <= 'z')
                c = *s - 0x40;
            else
                c = *s - 0x20;
            sp->u0 = (c % 16) * 8; sp->x0 = x;
            sp->y0 = y; sp->v0 = (c / 16) * 8;
            AddPrim(&st->mode, sp);
            x += 8;
            if (x >= xend)
                nl = 1;
            break;
        }
        if (nl) {
            y += 8;
            x = st->tile.x0;
            if (y >= yend)
                break;
        }
    }
    if (st->tile.code)
        AddPrim(&st->mode, st);
    DrawOTag(&st->mode);
    fnt_stream[id].count = 0;
    *st->buf = 0;
    return &st->mode;
}

#define PUTC(id, ch)    (fnt_stream[id].buf[fnt_stream[id].count] = (ch), fnt_stream[id].count++)

int FntPrint(int id, char *fmt, ...)
{
    char *ap;
    int width;
    char *p;
    unsigned long v;
    int flag;
    int n;
    char c;
    char *f;
    char num[0x200];
    int unused[2];

    ap = (char *)&fmt;
    if (id < 0 || id >= fnt_nstream) {
        f = (char *)id;
        id = fnt_default_id;
        if (fnt_stream[id].buf == 0)
            return -1;
    } else {
        f = fmt;
        va_start(ap, fmt);
    }
    if (fnt_stream[id].maxchars < fnt_stream[id].count)
        return -1;
    for (c = *f; c != 0; c = *++f) {
        if (c != '%') {
            PUTC(id, c);
            continue;
        }
        c = *++f;
        if (c == '%') {
            PUTC(id, c);
            continue;
        }
        width = 0;
        p = num + sizeof(num);
        flag = (c == '0') ? 1 : 0;
        while (c >= '0' && c <= '9') {
            width = width * 10 + c - '0';
            c = *++f;
        }
        if (width <= 0)
            width = 1;
        switch (c) {
        case 'd':
            v = va_arg(ap, int);
            if ((long)v < 0) {
                v = -v;
                flag = '-';
            } else {
                flag = 0;
            }
            for (n = 0; n == 0 || v != 0; n++) {
                *--p = v % 10 + '0';
                v /= 10;
            }
            if (flag) {
                *--p = flag;
                n++;
            }
            break;
        case 'X':
        case 'x':
            v = va_arg(ap, unsigned long);
            for (n = 0; n == 0 || v != 0; n++, v >>= 4)
                *--p = fnt_hex[v & 0xF];
            if (flag) {
                while (n < width) {
                    *--p = '0';
                    n++;
                }
            }
            break;
        case 'c':
            *--p = va_arg(ap, int);
            n = 1;
            break;
        case 's':
            p = va_arg(ap, char *);
            n = func_8005A960(p);
            break;
        }
        while (n < width) {
            PUTC(id, ' ');
            width--;
        }
        while (n--)
            PUTC(id, *p++);
    }
    fnt_stream[id].buf[fnt_stream[id].count] = 0;
    return fnt_stream[id].count;
}
