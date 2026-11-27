/*
 * shell: 2D sprite/menu object manager. D_80110F08 is a table of 0x60 objects (0x688 bytes each):
 * a 0x3C-byte header (type, id, position, key handlers), two double-buffered 0x70-byte sprites
 * and per-buffer animation frames. func_80045110 runs every object once per frame (animation,
 * the fly-in/fly-out transitions of the menu icons, fade levels) and then queues the sprites;
 * the rest are object allocation/lookup helpers.
 */
#include "common.h"

typedef struct {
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
extern int D_80078360, D_80078364, D_80078388;
extern int D_80079E64;
extern int D_80089DB0[];

extern void func_8004325C();
extern void func_80044320();
extern void func_80044410();
extern void func_80044824();
extern void func_80044A80();
extern void func_80047204();
extern int func_800465F0();

/* NON_MATCHING: 32/43; unrolled-by-4 id-clear loop not reproduced */
void func_80044C40()
{
    char *flag;
    MOVE *m;
    OBJ *o;

    m = D_800ED2E0;
    for (flag = D_8013E3E8; flag != D_8013E3E8 + NOBJ; flag++) {
        func_8004325C(m, 0x18);
        *flag = 0;
        m++;
    }
    o = D_80110F08;
    do {
        o[0].h.id = 0;
        o[1].h.id = 0;
        o[2].h.id = 0;
        o[3].h.id = 0;
        o += 4;
    } while (o != OBJ_END);
    D_80078360 = -1;
    D_80078364 = 0;
    D_80078388 = 0;
}

void func_80044CEC()
{
}

/* NON_MATCHING: 57/81; struct copy / sprite offsets differ (ROM copies via 12-byte loop, passes &spr[buf]) */
int func_80044CF4(src)
    OBJHDR *src;
{
    int n;
    OBJ *o;

    n = func_800465F0(0);
    if (n < 0)
        return -1;
    o = &D_80110F08[n];
    o->h = *src;
    func_80044320(&o->spr[D_80079E64 * 0 + 0], src->tim, 1);
    func_80044824(&o->spr[0], src->x, src->y);
    func_80044A80(&o->spr[0], 4);
    func_80047204(&o->spr[0], &o->spr[1], 0x70);
    o->level = 0x80;
    o->nframes = 0;
    return n;
}

/* NON_MATCHING: 52/83; as func_80044CF4 */
int func_80044E38(src, a, b)
    OBJHDR *src;
    int a, b;
{
    int n;
    OBJ *o;

    n = func_800465F0(0);
    if (n < 0)
        return -1;
    o = &D_80110F08[n];
    o->h = *src;
    func_80044410(&o->spr[0], a, b, 1);
    func_80044824(&o->spr[0], src->x, src->y);
    func_80044A80(&o->spr[0], 4);
    func_80047204(&o->spr[0], &o->spr[1], 0x70);
    o->level = 0x80;
    o->nframes = 0;
    return n;
}

/* NON_MATCHING: 48/84; as func_80044CF4 */
int func_80044F84(hdr, spr)
    OBJHDR *hdr;
    SPRITE *spr;
{
    int n;
    OBJ *o;

    n = func_800465F0(0);
    if (n < 0)
        return -1;
    o = &D_80110F08[n];
    o->h = *hdr;
    o->spr[0] = *spr;
    func_80047204(&o->spr[0], &o->spr[1], 0x70, n);
    o->nframes = 0;
    o->h.x = *(int *)(&o->spr[0].b[0x42]);
    o->level = 0x80;
    o->h.y = *(int *)(&o->spr[0].b[0x44]);
    return n;
}

/* NON_MATCHING: 14/15; ROM keeps the table end in $v0 and the walker in $v1 (and a dead leading move $v0,$zero) */
void func_800450D4(id)
    int id;
{
    OBJ *o;
    int i;

    i = 0;
    o = D_80110F08;
    do {
        if (id == o->h.id)
            o->h.id = 0;
        o++;
    } while (o != OBJ_END);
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
extern int D_80089DF0;
extern char D_800EDBE0[];

/*
 * NON_MATCHING: whole-function draft transcribed from the m2c output (ROM 0x136c bytes, this
 * version has not been brought close; expect hundreds of differing instructions).
 * Flag bits in OBJ.h.flags: 1 pulse+scale, 2 blink, 4 animate, 8 colour select (0x80 = alt),
 * 0x10 fade-out/explode into child icons, 0x20 fly-in A (drives D_80079F0C/F10/F14, loads a
 * sub-menu), 0x40 fly-in B, 0x80 colour alt.
 */
void func_80045110(layer)
    int layer;
{
    int i, k, n, cur, buf, v, d;
    int cnt, made, base, lvl_limit, slot, j, nth, fadecount;
    OBJ *o, *cursel;
    MOVE *m;
    char *done;
    int first, second, which;

    buf = D_80079E64;
    for (i = 0; i < NOBJ; i++) {
        o = &D_80110F08[i];
        if (o->h.id == 0)
            continue;
        if (o->h.update != NULL) {
            o->h.update(D_80078364 == o->h.id, &o->spr[buf], D_80138208);
            buf = D_80079E64;
            continue;
        }
        k = 0;
        if (D_80078364 == o->h.id && !(o->h.flags & 0xF0)) {
            if (o->h.flags & 4) {
                o->tick++;
                if (0x1E / o->nframes < o->tick) {
                    o->frame++;
                    if (o->frame >= o->nframes)
                        o->frame = 0;
                    o->spr[buf] = o->anim[buf][o->frame];
                    o->tick = 0;
                }
            }
            if (o->h.flags & 2)
                func_80044A88(&o->spr[i * 0 + buf], D_80078368, D_80078368, D_80078368);
            if (o->h.flags & 1) {
                func_80044A88(&o->spr[buf], o->level, o->level, o->level);
                func_800448D8(&o->spr[D_80079E64], D_80078378, D_80078378);
            }
            if (o->h.flags & 8) {
                int alt = o->h.flags & 0x80;
                func_80044A88(&o->spr[buf], 0xFF, alt ? 0xFF : 0, alt ? 0 : 0xFF);
            }
        } else {
            if (o->h.flags & 4) {
                o->tick++;
                if (0x1E / o->nframes < o->tick) {
                    o->frame++;
                    if (o->frame >= o->nframes)
                        o->frame = 0;
                    o->spr[buf] = o->anim[buf][o->frame];
                    o->tick = 0;
                }
                func_80044A88(&o->spr[buf], o->level / 2, o->level / 2, o->level / 2);
            }
            if (o->h.flags & 0x10) {
                /* explode into the child icons of this entry, one frame at a time */
                made = 0;
                cnt = func_80046F30(o->h.id);
                if (cnt > 0)
                    D_8007838C -= 0x20 / cnt;
                if (D_8007838C < 0) {
                    int lim, kind, tot;

                    D_8007838C = 0x1000;
                    cursel = &D_80110F08[D_80078360];
                    if (o->h.id < 0x3C) {
                        lim = 0x2D;
                        base = 0x1E;
                        kind = 0;
                    } else {
                        lim = 0x4B;
                        base = 0x3C;
                        kind = 1;
                    }
                    tot = 0;
                    for (j = base; j < o->h.id; j++)
                        tot += func_80046F30(j);
                    func_800450D4(o->h.id);
                    for (j = o->h.id + 1; j < lim; j++) {
                        int want = func_80046F30(j);

                        for (nth = 0; nth < want; nth++) {
                            slot = func_800465F0(j);
                            if (slot == -1)
                                break;
                            {
                                OBJ *c = &D_80110F08[slot];
                                short *pos = (short *)((char *)D_80066BF4 + kind * 0x3C + tot * 4);
                                MOVE *mv = &D_800ED2E0[slot];

                                c->h.id = j - 1;
                                mv->tx = pos[0] + 0x19;
                                mv->ty = pos[1] + 0x19;
                                mv->x = c->h.x;
                                tot++;
                                made = 1;
                                mv->y = c->h.y;
                                mv->dx = (c->h.x < mv->tx) ? 2 : -2;
                                mv->dy = (mv->y < mv->ty) ? 2 : -2;
                                c->h.flags |= 0x40;
                            }
                        }
                    }
                    if (made == 0)
                        D_80079F08 = 0;
                    if (cursel->h.id == 0)
                        func_8004647C(6);
                    buf = D_80079E64;
                } else {
                    func_80044A88(&o->spr[D_80079E64], o->level, o->level, o->level);
                    func_800448D8(&o->spr[D_80079E64], D_8007838C, D_8007838C);
                    goto tail;
                }
                continue;
            }
            m = &D_800ED2E0[i];
            done = &D_8013E3E8[i];
            if (o->h.flags & 0x20) {
                func_80044A88(&o->spr[buf], o->level / 2, o->level / 2, o->level / 2);
                cur = o->h.id;
                if (D_80079F0C == -1 && (D_80079F10 == -1 || D_80079F10 == cur)) {
                    D_80079F08 = 1;
                    if (D_80079F10 == -1) {
                        int tbl, idx;

                        which = 1;
                        if (cur < 0x3C) {
                            which = 0;
                            first = 1;
                            idx = cur - 0x1E;
                        } else {
                            first = 0;
                            idx = cur - 0x3C;
                        }
                        tbl = which * 0x5C0;
                        if (func_8003BD9C(first, &D_800EDBE0[tbl + idx * 0x5C + 0x78],
                                          *(int *)&D_800EDBE0[tbl + idx * 0x5C + 0x70]) != -1) {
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
                                func_8004325C(&D_800EDBE0[tbl + j * 0x5C], 0x5C, D_80138208);
                            D_80079F08 = 0;
                            D_80079F0C = -1;
                            buf = D_80079E64;
                            continue;
                        }
                    }
                    if (D_80079F14 != -1) {
                        buf = D_80079E64;
                        continue;
                    }
                    D_80079F0C = i;
                    D_80079F14 = i;
                } else if (D_80079F0C != i) {
                    buf = D_80079E64;
                    continue;
                }
                buf = D_80079E64;
                o->spr[buf].b[0x6C] = 1;
                if (*done == 0) {
                    d = m->dx;
                    o->h.x += d;
                    if ((d >= 0 && o->h.x >= m->tx) || (d < 0 && o->h.x < m->tx)) {
                        o->h.x = m->tx;
                        *done = 1;
                    }
                } else {
                    d = m->dy;
                    o->h.y += d;
                    if ((d >= 0 && o->h.y >= m->ty) || (d < 0 && o->h.y < m->ty)) {
                        o->h.y = m->ty;
                        o->h.flags &= ~0x20;
                        func_80044A80(&o->spr[buf], 0x203);
                        *done = 0;
                        D_80079F0C = -1;
                        o->tick = D_80110F08[D_80089DF0].tick;
                        o->frame = D_80110F08[D_80089DF0].frame;
                        if (D_80079F10 == -1) {
                            D_80079F08 = 0;
                            func_8003B584(0);
                        }
                    }
                }
                func_80044A88(&o->spr[buf], o->level, o->level, o->level);
                func_80044824(&o->spr[D_80079E64], o->h.x, o->h.y);
                for (j = 0; j < o->nframes; j++)
                    func_80044824(&o->anim[D_80079E64][j], o->h.x, o->h.y);
                if (D_80079F0C == -1) {
                    buf = D_80079E64;
                    continue;
                }
            } else if (o->h.flags & 0x40) {
                func_80044A80(&o->spr[buf], 1);
                if (*done == 0) {
                    d = m->dx;
                    o->h.x += d;
                    if ((d >= 0 && o->h.x >= m->tx) || (d < 0 && o->h.x < m->tx)) {
                        o->h.x = m->tx;
                        *done = 1;
                    }
                } else {
                    d = m->dy;
                    o->h.y += d;
                    if ((d >= 0 && o->h.y >= m->ty) || (d < 0 && o->h.y < m->ty)) {
                        o->h.y = m->ty;
                        o->h.flags &= ~0x40;
                        func_80044A80(&o->spr[D_80079E64], 0x203);
                        *done = 0;
                        D_80079F08 = 0;
                    }
                }
                func_80044A88(&o->spr[D_80079E64], o->level, o->level, o->level);
                func_80044824(&o->spr[D_80079E64], o->h.x, o->h.y);
                for (j = 0; j < o->nframes; j++)
                    func_80044824(&o->anim[D_80079E64][j], o->h.x, o->h.y);
            } else {
                func_800448D8(&o->spr[buf], 0x1000, 0x1000);
                func_80044A88(&o->spr[D_80079E64], o->level, o->level, o->level);
            }
        }
tail:
        k = 0;
        buf = D_80079E64;
        if (D_80110F08[D_80078360].h.type != o->h.type && o->h.type != 0 && o->h.type != 0x64)
            func_80044A88(&o->spr[buf], o->level / 2, o->level / 2, o->level / 2);
        for (j = 0; j < D_80078388; j++) {
            if (D_80089DB0[j] == o->h.id)
                func_80044A88(&o->spr[buf], D_8007836C, D_8007836C, D_8007836C);
        }
    }
    for (i = 0; i < NOBJ; i++) {
        o = &D_80110F08[i];
        if (o->h.id != 0 && *(int *)&o->spr[D_80079E64].b[0x6C] != 0x3FE)
            func_80044BB0(layer, &o->spr[D_80079E64]);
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
    return D_80110F08[D_80078360].h.type;
}

/* NON_MATCHING: 14/15; same register order issue as func_800450D4 */
void func_80046538(id, level)
    int id, level;
{
    OBJ *o;

    o = D_80110F08;
    do {
        if (id == o->h.id)
            o->level = level;
        o++;
    } while (o != OBJ_END);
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

SPRITE *func_80046630()
{
    return &D_80110F08[func_800465F0()].spr[D_80079E64] + 0;
}

SPRITE *func_8004668C()
{
    return &D_80110F08[func_800465F0()].spr[D_80079E64];
}

/* NON_MATCHING: 117/133; handler calls take different spills */
void func_800466E8(keys)
    int keys;
{
    OBJ *o;
    int cur;

    o = &D_80110F08[D_80078360];
    cur = D_80078360;
    if ((keys & o->h.keymask) && o->h.onkey != NULL) {
        D_80110F08[cur].h.onkey(keys, keys, cur, D_80110F08);
    } else {
        if ((keys & 0x80008000) && o->h.key_a != 0)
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

/* NON_MATCHING: 99/114; as func_800466E8 */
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

/* NON_MATCHING: 133/127; sprite struct copies are inline loops in the ROM */
int func_80046AC4(n, spr)
    int n;
    SPRITE *spr;
{
    OBJ *o;

    o = &D_80110F08[n];
    if (o->nframes == 0) {
        o->anim[D_80079E64][0] = D_80110F08[n].spr[D_80079E64];
        o->nframes++;
        o->tick = 0;
        o->frame = 0;
        o->h.flags |= 4;
    }
    o->anim[D_80079E64][o->nframes] = *spr;
    func_80044824(&o->anim[D_80079E64][o->nframes], *(int *)&o->spr[D_80079E64].b[0x42], *(int *)&o->spr[D_80079E64].b[0x44], o->nframes);
    o->nframes++;
    return 0;
}

/* NON_MATCHING: 17/18; register order */
void func_80046CC0(id, flags)
    int id, flags;
{
    OBJ *o;

    o = D_80110F08;
    do {
        if (id == o->h.id)
            o->h.flags |= flags;
        o++;
    } while (o != OBJ_END);
}

SPRITE *func_80046D08(n)
    int n;
{
    return &D_80110F08[n].spr[D_80079E64];
}

/* NON_MATCHING: 26/38; sprite copy expansion */
void func_80046D4C(spr)
    SPRITE *spr;
{
    D_80110F08[func_800465F0()].spr[D_80079E64] = *spr;
}

/* NON_MATCHING: 12/16; register order */
OBJ *func_80046DE4(id)
    int id;
{
    OBJ *o;

    o = D_80110F08;
    for (;;) {
        if (id == o->h.id)
            return o;
        o++;
        if (o == OBJ_END)
            return o;
    }
}

/* NON_MATCHING: 14/30 */
SPRITE *func_80046E24(id)
    int id;
{
    OBJ *o;
    int i;

    o = D_80110F08;
    i = 0;
    for (;;) {
        if (id == o->h.id)
            return &D_80110F08[i].spr[D_80079E64];
        i++;
        o++;
        if (i == NOBJ)
            return (SPRITE *)o;
    }
}

/* NON_MATCHING: 8/21; register order */
int func_80046E9C(id, nth)
    int id, nth;
{
    OBJ *o;
    int i, count;

    count = 0;
    o = D_80110F08;
    i = 0;
    for (;;) {
        if (id == o->h.id) {
            count++;
            if (nth < count)
                return i;
        }
        i++;
        o++;
        if (i == NOBJ)
            return -1;
    }
}

/* NON_MATCHING: 15/16; ROM has a leading dead move $v0,$zero and walker/end registers swapped */
int func_80046EF0(id)
    int id;
{
    OBJ *o;
    int n;

    n = 0;
    o = D_80110F08;
    do {
        if (id == o->h.id)
            n++;
        o++;
    } while (o != OBJ_END);
    return n;
}

/* NON_MATCHING: 15/16; as func_80046EF0 */
int func_80046F30(id)
    int id;
{
    OBJ *o;
    int n;

    n = 0;
    o = D_80110F08;
    do {
        if (id == o->h.id)
            n++;
        o++;
    } while (o != OBJ_END);
    return n;
}

/* NON_MATCHING: 61/98 */
int func_80046F70(id, base)
    int id, base;
{
    int n, i, slot;
    OBJ *o;
    MOVE *m;

    n = func_80046F30(id);
    i = 0;
    if (n > 0) {
        do {
            slot = func_800465F0(0);
            o = &D_80110F08[slot];
            func_80047204(&D_80110F08[func_80046E9C(id, i)], o, 0x688);
            if (id < 0x3C) {
                o->h.type = 4;
                o->h.id = base + 0x3C;
            } else {
                o->h.type = 3;
                o->h.id = base + 0x1E;
            }
            m = &D_800ED2E0[slot];
            m->x = o->h.x;
            m->y = o->h.y;
            i++;
        } while (i < n);
    }
    return D_80110F08[slot].h.id;
}

extern char D_801112C4[];
extern char D_80111024[];

/* NON_MATCHING: 30/67 */
void func_800470F8(n, x, y)
    int n, x, y;
{
    OBJ *o;
    int i;

    o = &D_80110F08[n];
    i = 0;
    if (o->nframes > 0) {
        do {
            func_80044824(&o->anim[0][i], x, y);
            func_80044824(&o->anim[1][i], x, y);
            i++;
        } while (i < o->nframes);
    }
}

/* NON_MATCHING: 3/15; the decrement sits after the pointer increments in the ROM */
void func_80047204(dst, src, len)
    char *dst, *src;
    int len;
{
    while (len--)
        *src++ = *dst++;
}
