/*
 * shell: 2D sprite/menu object manager. D_80110F08 is a table of 0x60 objects (0x688 bytes each):
 * a 0x3C-byte header (type, id, position, key handlers), two double-buffered 0x70-byte sprites
 * and per-buffer animation frames. func_80045110 runs every object once per frame (animation,
 * the fly-in/fly-out transitions of the menu icons, fade levels) and then queues the sprites;
 * the rest are object allocation/lookup helpers.
 */
#include "common.h"

struct Sprt {
    unsigned int tag;
    unsigned char r, g, b, code;
    short x, y;
    unsigned char u, v;
    unsigned short clut;
    short w, h;
};
struct PolyFt4 {
    unsigned int tag;
    unsigned char r, g, b, code;
    short x0, y0;
    unsigned char u0, v0;
    unsigned short clut;
    short x1, y1;
    unsigned char u1, v1;
    unsigned short tpage;
    short x2, y2;
    unsigned char u2, v2;
    unsigned short pad1;
    short x3, y3;
    unsigned char u3, v3;
    unsigned short pad2;
};
struct Sprite {
    short type;                 /* 0: SPRT, else POLY_FT4 */
    short pad;
    struct Sprt sprt;           /* 0x04 */
    struct PolyFt4 poly;        /* 0x18 */
    short tpage;                /* 0x40 */
    short x, y;                 /* 0x42 */
    short w, h;                 /* 0x46 */
    short cx, cy, cw, ch;       /* 0x4A clut rect */
    short ix, iy, iw, ih;       /* 0x52 image rect */
    short hw, hh;               /* 0x5A half size */
    short pad2;
    char mode[0xC];             /* 0x60 DR_MODE */
    int depth;                  /* 0x6C */
};

typedef union {
    struct {
        long w[0x10];
        short u40, x, y;        /* 0x42, 0x44: position */
    } s;
    struct Sprite f;            /* the real layout (text_2c320) */
    char b[0x70];
} SPRITE;

typedef struct {
    int type;           /* 0x00 */
    int id;             /* 0x04: 0 = free slot */
    int tim;            /* 0x08 */
    int x, y;           /* 0x0C, 0x10 */
    int u14, u18;
    int key_a;          /* 0x1C: handler id on buttons 0x8000 */
    int key_b;          /* 0x20: 0x2000 */
    int key_c;          /* 0x24: 0x1000 */
    int key_d;          /* 0x28: 0x4000 */
    int flags;          /* 0x2C */
    void (*update)();   /* 0x30 */
    void (*onkey)();    /* 0x34 */
    int keymask;        /* 0x38 */
} OBJHDR;

typedef struct {
    OBJHDR h;
    SPRITE spr[2];              /* 0x3C */
    SPRITE anim[2][6];          /* 0x11C */
    char pad[0x1C];
    int level;                  /* 0x678 */
    int tick;                   /* 0x67C */
    int frame;                  /* 0x680 */
    int nframes;                /* 0x684 */
} OBJ;

typedef struct {
    int x, y;                   /* 0x00 current */
    int tx, ty;                 /* 0x08 target */
    int dx, dy;                 /* 0x10 step */
} MOVE;

#define NOBJ 0x60
#define OBJ_END ((OBJ *)D_80138208)     /* the table is followed by the sprite buffers */

extern char D_80138208[];
extern OBJ D_80110F08[NOBJ];
extern MOVE D_800ED2E0[NOBJ];
extern char D_8013E3E8[NOBJ];
static int D_80078360, D_80078364, D_80078388;
extern int D_80079E64;
extern int D_80089DB0[];

extern void func_8004325C();
extern void func_80044320();
extern void func_80044410();
extern void func_80044824();
extern void func_80044A80();
extern void func_80047204();
extern int func_800465F0();

void func_80044C40()
{
    int i;

    for (i = 0; i < NOBJ; i++) {
        func_8004325C(&D_800ED2E0[i], 0x18);
        D_8013E3E8[i] = 0;
    }
    for (i = 0; i < NOBJ; i++)
        D_80110F08[i].h.id = 0;
    D_80078360 = -1;
    D_80078364 = 0;
    D_80078388 = 0;
}

void func_80044CEC()
{
}

int func_80044CF4(src)
    OBJHDR *src;
{
    int n;

    n = func_800465F0(0);
    if (n < 0)
        return -1;
    D_80110F08[n].h = *src;
    func_80044320(&D_80110F08[n].spr[0], src->tim, 1);
    func_80044824(&D_80110F08[n].spr[0], src->x, src->y);
    func_80044A80(&D_80110F08[n].spr[0], 4);
    func_80047204(&D_80110F08[n].spr[0], &D_80110F08[n].spr[1], 0x70);
    D_80110F08[n].level = 0x80;
    D_80110F08[n].nframes = 0;
    return n;
}

int func_80044E38(src, a, b)
    OBJHDR *src;
    int a, b;
{
    int n;

    n = func_800465F0(0);
    if (n < 0)
        return -1;
    D_80110F08[n].h = *src;
    func_80044410(&D_80110F08[n].spr[0], a, b, 1);
    func_80044824(&D_80110F08[n].spr[0], src->x, src->y);
    func_80044A80(&D_80110F08[n].spr[0], 4);
    func_80047204(&D_80110F08[n].spr[0], &D_80110F08[n].spr[1], 0x70);
    D_80110F08[n].level = 0x80;
    D_80110F08[n].nframes = 0;
    return n;
}

int func_80044F84(hdr, spr)
    OBJHDR *hdr;
    SPRITE *spr;
{
    int n;

    n = func_800465F0(0);
    if (n < 0)
        return -1;
    D_80110F08[n].h = *hdr;
    D_80110F08[n].spr[0] = *spr;
    func_80047204(&D_80110F08[n].spr[0], &D_80110F08[n].spr[1], 0x70, n);
    D_80110F08[n].nframes = 0;
    D_80110F08[n].h.x = D_80110F08[n].spr[0].s.x;
    D_80110F08[n].h.y = D_80110F08[n].spr[0].s.y;
    D_80110F08[n].level = 0x80;
    return n;
}

void func_800450D4(id)
    int id;
{
    int i;

    for (i = 0; i < NOBJ; i++)
        if (id == D_80110F08[i].h.id)
            D_80110F08[i].h.id = 0;
}

extern void func_800448D8();
extern void func_80044A88();
extern void func_80044BB0();
extern void func_8003B584();
extern int func_8003BD9C();
extern int func_80046F30();
extern int func_8004647C();
extern int D_80066BE8;
extern int D_80066BF4[];
extern int D_80078368, D_8007836C, D_80078370, D_80078374, D_80078378, D_8007837C, D_80078384;
extern int D_8007838C;
extern int D_80079E28, D_80079F08, D_80079F0C, D_80079F10, D_80079F14;
static int D_80089DF0;
extern char D_800EDBE0[];

/*
 * NON_MATCHING: size 0x1368 vs ROM 0x136c (one instruction), frame 176 = ROM. Remaining: uopt promotes
 * D_80079E64 into $s4, the ROM into $s5 (other saved registers permuted to follow); m/done pointer
 * locals dropped (indexed D_800ED2E0[i]/D_8013E3E8[i]) because they cost frame words.
 * Flag bits in OBJ.h.flags: 1 pulse+scale, 2 blink, 4 animate, 8 colour select (0x80 = alt),
 * 0x10 fade-out/explode into child icons, 0x20 fly-in A (drives D_80079F0C/F10/F14, loads a
 * sub-menu), 0x40 fly-in B, 0x80 colour alt.
 */
void func_80045110(layer)
    int layer;
{
    int i, k, cur, d;
    int j;
    char *done;

    for (i = 0; i < NOBJ; i++) {
        if (D_80110F08[i].h.id == 0)
            continue;
        if (D_80110F08[i].h.update != NULL) {
            D_80110F08[i].h.update(D_80078364 == D_80110F08[i].h.id, &D_80110F08[i].spr[D_80079E64], D_80138208);
            continue;
        }
        if (D_80078364 == D_80110F08[i].h.id && !(D_80110F08[i].h.flags & 0xF0)) {
            if (D_80110F08[i].h.flags & 4) {
                D_80110F08[i].tick++;
                if (0x1E / D_80110F08[i].nframes < D_80110F08[i].tick) {
                    D_80110F08[i].frame++;
                    if (D_80110F08[i].frame >= D_80110F08[i].nframes)
                        D_80110F08[i].frame = 0;
                    D_80110F08[i].spr[D_80079E64] = D_80110F08[i].anim[D_80079E64][D_80110F08[i].frame];
                    D_80110F08[i].tick = 0;
                }
            }
            if (D_80110F08[i].h.flags & 2)
                func_80044A88(&D_80110F08[i].spr[D_80079E64], D_80078368, D_80078368, D_80078368);
            if (D_80110F08[i].h.flags & 1) {
                func_80044A88(&D_80110F08[i].spr[D_80079E64], D_80110F08[i].level, D_80110F08[i].level, D_80110F08[i].level);
                func_800448D8(&D_80110F08[i].spr[D_80079E64], D_80078378, D_80078378);
            }
            if (D_80110F08[i].h.flags & 8)
                func_80044A88(&D_80110F08[i].spr[D_80079E64], 0xFF,
                              (D_80110F08[i].h.flags & 0x80) ? 0xFF : 0, (D_80110F08[i].h.flags & 0x80) ? 0 : 0xFF);
        } else {
        if (D_80110F08[i].h.flags & 4) {
            D_80110F08[i].tick++;
            if (0x1E / D_80110F08[i].nframes < D_80110F08[i].tick) {
                D_80110F08[i].frame++;
                if (D_80110F08[i].frame >= D_80110F08[i].nframes)
                    D_80110F08[i].frame = 0;
                D_80110F08[i].spr[D_80079E64] = D_80110F08[i].anim[D_80079E64][D_80110F08[i].frame];
                D_80110F08[i].tick = 0;
            }
            func_80044A88(&D_80110F08[i].spr[D_80079E64], D_80110F08[i].level / 2, D_80110F08[i].level / 2, D_80110F08[i].level / 2);
        }
        if (D_80110F08[i].h.flags & 0x10) {
            /* explode into the child icons of this entry, one frame at a time */
            int cnt, made, base, slot, nth, tot, lim, kind;

            made = 0;
            tot = 0;
            cnt = func_80046F30(D_80110F08[i].h.id);
            if (cnt > 0)
                D_8007838C -= 0x20 / cnt;
            if (D_8007838C < 0) {
                D_8007838C = 0x1000;
                cur = D_80110F08[i].h.id;
                if (cur < 0x3C) {
                    lim = 0x2D;
                    base = 0x1E;
                    kind = 0;
                } else {
                    lim = 0x4B;
                    base = 0x3C;
                    kind = 1;
                }
                for (j = base; j < cur; j++)
                    tot += func_80046F30(j);
                func_800450D4(D_80110F08[i].h.id);
                for (j = cur + 1; j < lim; j++) {
                    int want = func_80046F30(j);

                    for (nth = 0; nth < want; nth++) {
                        slot = func_800465F0(j);
                        if (slot == -1)
                            break;
                        D_80110F08[slot].h.id = j - 1;
                        D_800ED2E0[slot].tx = ((short *)((char *)D_80066BF4 + kind * 0x3C + tot * 4))[0] + 0x19;
                        D_800ED2E0[slot].ty = ((short *)((char *)D_80066BF4 + kind * 0x3C + tot * 4))[1] + 0x19;
                        D_800ED2E0[slot].x = D_80110F08[slot].h.x;
                        tot++;
                        made = 1;
                        D_800ED2E0[slot].y = D_80110F08[slot].h.y;
                        D_800ED2E0[slot].dx = (D_80110F08[slot].h.x < D_800ED2E0[slot].tx) ? 2 : -2;
                        D_800ED2E0[slot].dy = (D_800ED2E0[slot].y < D_800ED2E0[slot].ty) ? 2 : -2;
                        D_80110F08[slot].h.flags |= 0x40;
                    }
                }
                if (made == 0)
                    D_80079F08 = 0;
                if (D_80110F08[D_80078360].h.id == 0)
                    func_8004647C(6);
                continue;
            }
            func_80044A88(&D_80110F08[i].spr[D_80079E64], D_80110F08[i].level, D_80110F08[i].level, D_80110F08[i].level);
            func_800448D8(&D_80110F08[i].spr[D_80079E64], D_8007838C, D_8007838C);
        } else {
            done = &D_8013E3E8[i];
            if (D_80110F08[i].h.flags & 0x20) {
                func_80044A88(&D_80110F08[i].spr[D_80079E64], D_80110F08[i].level / 2, D_80110F08[i].level / 2, D_80110F08[i].level / 2);
                cur = D_80110F08[i].h.id;
                if (D_80079F0C == -1 && (D_80079F10 == -1 || D_80079F10 == cur)) {
                    D_80079F08 = 1;
                    if (D_80079F10 == -1) {
                        int idx, first, which;

                        which = 1;
                        if (cur < 0x3C) {
                            which = 0;
                            first = 1;
                            idx = cur - 0x1E;
                        } else {
                            first = 0;
                            idx = cur - 0x3C;
                        }
                        if (func_8003BD9C(first, &D_800EDBE0[which * 0x5C0 + idx * 0x5C + 0x78],
                                          *(int *)&D_800EDBE0[which * 0x5C0 + idx * 0x5C + 0x70]) != -1) {
                            D_80079F10 = cur;
                            func_8004647C(D_80066BE8);
                            func_8003B584(1);
                            D_80089DF0 = i;
                        } else {
                            OBJ *p = D_80110F08;

                            do {
                                if (p->h.flags & 0x20)
                                    p->h.id = 0;
                                p++;
                            } while (p != OBJ_END);
                            for (j = idx + 1; j < 0x10; j++)
                                func_8004325C(&D_800EDBE0[which * 0x5C0 + j * 0x5C], 0x5C, D_80138208);
                            D_80079F08 = 0;
                            D_80079F0C = -1;
                            continue;
                        }
                    }
                    if (D_80079F14 != -1)
                        continue;
                    D_80079F0C = i;
                    D_80079F14 = i;
                } else if (D_80079F0C != i)
                    continue;
                D_80110F08[i].spr[D_80079E64].f.depth = 1;
                if (*done == 0) {
                    d = D_800ED2E0[i].dx;
                    D_80110F08[i].h.x += d;
                    if ((d >= 0 && D_80110F08[i].h.x >= D_800ED2E0[i].tx) || (d < 0 && D_80110F08[i].h.x < D_800ED2E0[i].tx)) {
                        D_80110F08[i].h.x = D_800ED2E0[i].tx;
                        *done = 1;
                    }
                } else {
                    d = D_800ED2E0[i].dy;
                    D_80110F08[i].h.y += d;
                    if ((d >= 0 && D_80110F08[i].h.y >= D_800ED2E0[i].ty) || (d < 0 && D_80110F08[i].h.y < D_800ED2E0[i].ty)) {
                        D_80110F08[i].h.y = D_800ED2E0[i].ty;
                        D_80110F08[i].h.flags &= ~0x20;
                        func_80044A80(&D_80110F08[i].spr[D_80079E64], 0x203);
                        *done = 0;
                        D_80079F0C = -1;
                        D_80110F08[i].tick = D_80110F08[D_80089DF0].tick;
                        D_80110F08[i].frame = D_80110F08[D_80089DF0].frame;
                        if (D_80079F10 == -1) {
                            D_80079F08 = 0;
                            func_8003B584(0);
                        }
                    }
                }
                func_80044A88(&D_80110F08[i].spr[D_80079E64], D_80110F08[i].level, D_80110F08[i].level, D_80110F08[i].level);
                func_80044824(&D_80110F08[i].spr[D_80079E64], D_80110F08[i].h.x, D_80110F08[i].h.y);
                for (j = 0; j < D_80110F08[i].nframes; j++)
                    func_80044824(&D_80110F08[i].anim[D_80079E64][j], D_80110F08[i].h.x, D_80110F08[i].h.y);
                if (D_80079F0C == -1)
                    break;
            } else if (D_80110F08[i].h.flags & 0x40) {
                func_80044A80(&D_80110F08[i].spr[D_80079E64], 1);
                if (*done == 0) {
                    d = D_800ED2E0[i].dx;
                    D_80110F08[i].h.x += d;
                    if ((d >= 0 && D_80110F08[i].h.x >= D_800ED2E0[i].tx) || (d < 0 && D_80110F08[i].h.x < D_800ED2E0[i].tx)) {
                        D_80110F08[i].h.x = D_800ED2E0[i].tx;
                        *done = 1;
                    }
                } else {
                    d = D_800ED2E0[i].dy;
                    D_80110F08[i].h.y += d;
                    if ((d >= 0 && D_80110F08[i].h.y >= D_800ED2E0[i].ty) || (d < 0 && D_80110F08[i].h.y < D_800ED2E0[i].ty)) {
                        D_80110F08[i].h.y = D_800ED2E0[i].ty;
                        D_80110F08[i].h.flags &= ~0x40;
                        func_80044A80(&D_80110F08[i].spr[D_80079E64], 0x203);
                        *done = 0;
                        D_80079F08 = 0;
                    }
                }
                func_80044A88(&D_80110F08[i].spr[D_80079E64], D_80110F08[i].level, D_80110F08[i].level, D_80110F08[i].level);
                func_80044824(&D_80110F08[i].spr[D_80079E64], D_80110F08[i].h.x, D_80110F08[i].h.y);
                for (j = 0; j < D_80110F08[i].nframes; j++)
                    func_80044824(&D_80110F08[i].anim[D_80079E64][j], D_80110F08[i].h.x, D_80110F08[i].h.y);
            } else {
                func_800448D8(&D_80110F08[i].spr[D_80079E64], 0x1000, 0x1000);
                func_80044A88(&D_80110F08[i].spr[D_80079E64], D_80110F08[i].level, D_80110F08[i].level, D_80110F08[i].level);
            }
        }
        }
        if (D_80110F08[D_80078360].h.type != D_80110F08[i].h.type && D_80110F08[i].h.type != 0 && D_80110F08[i].h.type != 0x64)
            func_80044A88(&D_80110F08[i].spr[D_80079E64], D_80110F08[i].level / 2, D_80110F08[i].level / 2, D_80110F08[i].level / 2);
        for (k = 0; k < D_80078388; k++) {
            if (D_80089DB0[k] == D_80110F08[i].h.id)
                func_80044A88(&D_80110F08[i].spr[D_80079E64], D_8007836C, D_8007836C, D_8007836C);
        }
    }
    for (i = 0; i < NOBJ; i++) {
        if (D_80110F08[i].h.id != 0 && D_80110F08[i].spr[D_80079E64].f.depth != 0x3FE)
            func_80044BB0(layer, &D_80110F08[i].spr[D_80079E64]);
    }
    if (D_80079E28 != 0)
        D_80078378 = 0x1000;
    else
        D_80078378 = D_8007837C;
    D_80078368 += D_80078374;
    if (D_80078368 >= D_8007836C || D_80078368 <= D_80078370)
        D_80078374 = -D_80078374;
}

int func_8004647C(id)
    int id;
{
    int n;

    if (id <= 0)
        return -1;
    n = func_800465F0();
    if (n < 0)
        return -1;
    D_80078360 = n;
    D_80078364 = id;
    D_80078378 = 0x1000;
    D_80078384 = 0x40;
    D_80078368 = 0x80;
    D_80078374 = 6;
    return n;
}

int func_80046500()
{
    return D_80110F08[D_80078360].h.id;
}

void func_80046538(id, level)
    int id, level;
{
    int i;

    for (i = 0; i < NOBJ; i++)
        if (id == D_80110F08[i].h.id)
            D_80110F08[i].level = level;
}

void func_80046574()
{
    D_80089DB0[D_80078388] = D_80078364;
    D_80078388++;
}

int func_800465A4()
{
    if (D_80078388 <= 0)
        return -1;
    D_80078388--;
    return D_80089DB0[D_80078388];
}

void func_800465E4()
{
    D_80078388 = 0;
}

int func_800465F0(id)
    int id;
{
    OBJ *o;
    int i;

    o = D_80110F08;
    i = 0;
    for (;;) {
        if (id == o->h.id)
            return i;
        i++;
        o++;
        if (i == NOBJ)
            return -1;
    }
}

struct PolyFt4 *func_80046630()
{
    return &D_80110F08[func_800465F0()].spr[D_80079E64].f.poly;
}

SPRITE *func_8004668C()
{
    return &D_80110F08[func_800465F0()].spr[D_80079E64];
}

void func_800466E8(keys)
    int keys;
{
    int cur;

    cur = D_80078360;
    if ((keys & D_80110F08[cur].h.keymask) && D_80110F08[cur].h.onkey != NULL) {
        D_80110F08[cur].h.onkey(keys);
    } else {
        if ((keys & 0x80008000) && D_80110F08[cur].h.key_a != 0)
            func_8004647C(D_80110F08[cur].h.key_a, keys, cur, D_80110F08);
        if (keys & 0x20002000) {
            if (D_80110F08[cur].h.key_b != 0)
                func_8004647C(D_80110F08[cur].h.key_b, keys, cur, D_80110F08);
        }
        if (keys & 0x10001000) {
            if (D_80110F08[cur].h.key_c != 0)
                func_8004647C(D_80110F08[cur].h.key_c, keys, cur, D_80110F08);
        }
        if (keys & 0x40004000) {
            if (D_80110F08[cur].h.key_d != 0)
                func_8004647C(D_80110F08[cur].h.key_d, keys, cur, D_80110F08);
        }
    }
}

/* NON_MATCHING: 99/114; the ROM keeps keys ($a1), the table base ($a2, rematerialised lui/addiu after each call) and cur ($v1, spilled at 28) in caller-saved registers (keys spilled at its home); mine promotes keys/table into $s0/$s1. Calls pass (key, keys, table): 2 args gives the wrong frame, 4 args too short; cur/decl-order/flat-&& variants tried (func_800466E8 matched with the cur-based form + 1-arg onkey) */
void func_800468FC(keys)
    int keys;
{
    int cur;

    cur = D_80078360;
    if (keys & 0x80008000) {
        if (D_80110F08[D_80078360].h.key_a != 0)
            func_8004647C(D_80110F08[cur].h.key_a, keys, D_80110F08);
    }
    if (keys & 0x20002000) {
        if (D_80110F08[cur].h.key_b != 0)
            func_8004647C(D_80110F08[cur].h.key_b, keys, D_80110F08);
    }
    if (keys & 0x10001000) {
        if (D_80110F08[cur].h.key_c != 0)
            func_8004647C(D_80110F08[cur].h.key_c, keys, D_80110F08);
    }
    if (keys & 0x40004000) {
        if (D_80110F08[cur].h.key_d != 0)
            func_8004647C(D_80110F08[cur].h.key_d, keys, D_80110F08);
    }
}

int func_80046AC4(n, spr)
    int n;
    SPRITE *spr;
{
    if (D_80110F08[n].nframes == 0) {
        D_80110F08[n].anim[D_80079E64][0] = D_80110F08[n].spr[D_80079E64];
        D_80110F08[n].nframes++;
        D_80110F08[n].tick = 0;
        D_80110F08[n].frame = 0;
        D_80110F08[n].h.flags |= 4;
    }
    D_80110F08[n].anim[D_80079E64][D_80110F08[n].nframes] = *spr;
    func_80044824(&D_80110F08[n].anim[D_80079E64][D_80110F08[n].nframes], D_80110F08[n].spr[D_80079E64].s.x, D_80110F08[n].spr[D_80079E64].s.y);
    D_80110F08[n].nframes++;
    return 0;
}

void func_80046CC0(id, flags)
    int id, flags;
{
    int i;

    for (i = 0; i < NOBJ; i++)
        if (id == D_80110F08[i].h.id)
            D_80110F08[i].h.flags |= flags;
}

SPRITE *func_80046D08(n)
    int n;
{
    return &D_80110F08[n].spr[D_80079E64];
}

/* `if (unused) ;` is a compiled-out use: it keeps the dead first parameter in its register (no home store) */
int func_80046D4C(unused, spr)
    int unused;
    SPRITE *spr;
{
    if (unused) ;
    D_80110F08[func_800465F0()].spr[D_80079E64] = *spr;
}

OBJ *func_80046DE4(id)
    int id;
{
    int i;

    for (i = 0; i < NOBJ; i++)
        if (id == D_80110F08[i].h.id)
            return &D_80110F08[i];
}

SPRITE *func_80046E24(id)
    int id;
{
    int i;

    for (i = 0; i < NOBJ; i++)
        if (id == D_80110F08[i].h.id)
            return &D_80110F08[i].spr[D_80079E64];
}

int func_80046E9C(id, nth)
    int id, nth;
{
    int i, count;

    count = 0;
    for (i = 0; i < NOBJ; i++) {
        if (id == D_80110F08[i].h.id) {
            count++;
            if (nth < count)
                return i;
        }
    }
    return -1;
}

int func_80046EF0(id)
    int id;
{
    int i, n;

    n = 0;
    for (i = 0; i < NOBJ; i++)
        if (id == D_80110F08[i].h.id)
            n++;
    return n;
}

int func_80046F30(id)
    int id;
{
    int i, n;

    n = 0;
    for (i = 0; i < NOBJ; i++)
        if (id == D_80110F08[i].h.id)
            n++;
    return n;
}

/* NON_MATCHING: 39/98 (was 40); body in ROM order, locals declared slot, i, o, n (puts n at 72 like the ROM). Remaining: the lazily saved $s16/$s22/$s23/$s30 sit 4 bytes lower than the ROM's (ROM has a word free at 48 and 68; a dead local grows the frame to 96), and the loop tail schedules `lw $9/$10` before `addu $2` / `addiu i` after the `lw n` (ours leaves a nop; one instruction longer) */
int func_80046F70(id, base)
    int id, base;
{
    int slot, i;
    OBJ *o;
    int n;

    n = func_80046F30(id);
    i = 0;
    if (n > 0) {
        do {
            slot = func_800465F0(0);
            func_80047204(&D_80110F08[func_80046E9C(id, i)], o = &D_80110F08[slot], 0x688);
            if (id < 0x3C) {
                o->h.type = 4;
                o->h.id = base + 0x3C;
            } else {
                o->h.type = 3;
                o->h.id = base + 0x1E;
            }
            D_800ED2E0[slot].x = o->h.x;
            D_800ED2E0[slot].y = o->h.y;
            i++;
        } while (i < n);
    }
    return D_80110F08[slot].h.id;
}

extern char D_801112C4[];
extern char D_80111024[];

void func_800470F8(n, x, y)
    int n, x, y;
{
    int i;

    for (i = 0; i < D_80110F08[n].nframes; i++) {
        func_80044824(&D_80110F08[n].anim[0][i], x, y);
        func_80044824(&D_80110F08[n].anim[1][i], x, y);
    }
}

void func_80047204(dst, src, len)
    char *dst, *src;
    int len;
{
    while (len--) {
        *src = *dst;
        dst++;
        src++;
    }
}
