/*
 * shell: 2D sprite/menu object manager. D_80110F08 is a table of 0x60 objects (0x688 bytes each):
 * a 0x3C-byte header (type, id, position, key handlers), two double-buffered 0x70-byte sprites
 * and per-buffer animation frames. obj_update_and_draw_all runs every object once per frame (animation,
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
/* this file's .data (ROM 0x60360) */
static int D_80078360 = 0, D_80078364 = 0;
int D_80078368 = 0x80, D_8007836C = 0xC0, D_80078370 = 0x40, D_80078374 = 0;
int D_80078378 = 0x1000, D_8007837C = 0x1400, D_80078380 = 0x1000, D_80078384 = 8;
static int D_80078388 = 0;
int D_8007838C = 0x1000;
extern int D_80079E64;
extern int D_80089DB0[];

extern void util_clear_bytes();
extern void spr_init_from_tim();
extern void spr_init_from_image();
extern void spr_set_position();
extern void spr_set_depth();
extern void obj_copy_bytes();
extern int obj_find_slot_by_id();

void obj_reset_all()
{
    int i;

    for (i = 0; i < NOBJ; i++) {
        util_clear_bytes(&D_800ED2E0[i], 0x18);
        D_8013E3E8[i] = 0;
    }
    for (i = 0; i < NOBJ; i++)
        D_80110F08[i].h.id = 0;
    D_80078360 = -1;
    D_80078364 = 0;
    D_80078388 = 0;
}

void obj_stub()
{
}

int obj_create_from_tim(src)
    OBJHDR *src;
{
    int n;

    n = obj_find_slot_by_id(0);
    if (n < 0)
        return -1;
    D_80110F08[n].h = *src;
    spr_init_from_tim(&D_80110F08[n].spr[0], src->tim, 1);
    spr_set_position(&D_80110F08[n].spr[0], src->x, src->y);
    spr_set_depth(&D_80110F08[n].spr[0], 4);
    obj_copy_bytes(&D_80110F08[n].spr[0], &D_80110F08[n].spr[1], 0x70);
    D_80110F08[n].level = 0x80;
    D_80110F08[n].nframes = 0;
    return n;
}

int obj_create_from_image(src, a, b)
    OBJHDR *src;
    int a, b;
{
    int n;

    n = obj_find_slot_by_id(0);
    if (n < 0)
        return -1;
    D_80110F08[n].h = *src;
    spr_init_from_image(&D_80110F08[n].spr[0], a, b, 1);
    spr_set_position(&D_80110F08[n].spr[0], src->x, src->y);
    spr_set_depth(&D_80110F08[n].spr[0], 4);
    obj_copy_bytes(&D_80110F08[n].spr[0], &D_80110F08[n].spr[1], 0x70);
    D_80110F08[n].level = 0x80;
    D_80110F08[n].nframes = 0;
    return n;
}

int obj_create_from_sprite(hdr, spr)
    OBJHDR *hdr;
    SPRITE *spr;
{
    int n;

    n = obj_find_slot_by_id(0);
    if (n < 0)
        return -1;
    D_80110F08[n].h = *hdr;
    D_80110F08[n].spr[0] = *spr;
    obj_copy_bytes(&D_80110F08[n].spr[0], &D_80110F08[n].spr[1], 0x70, n);
    D_80110F08[n].nframes = 0;
    D_80110F08[n].h.x = D_80110F08[n].spr[0].s.x;
    D_80110F08[n].h.y = D_80110F08[n].spr[0].s.y;
    D_80110F08[n].level = 0x80;
    return n;
}

void obj_remove_by_id(id)
    int id;
{
    int i;

    for (i = 0; i < NOBJ; i++)
        if (id == D_80110F08[i].h.id)
            D_80110F08[i].h.id = 0;
}

extern void spr_set_scale();
extern void spr_set_color();
extern void spr_add_to_ot_by_depth();
extern void mc_select_entry();
extern int mc_copy_file_step();
extern int obj_count_by_id_alt();
extern int obj_select();
extern int D_80066BE8;
typedef struct { short x, y; } Pt;
extern Pt D_80066BF4[][15];
extern int D_80079E28, D_80079F08, D_80079F0C, D_80079F10, D_80079F14;
static int D_80089DF0;
/* one directory entry of the memory card screen (0x5C bytes; 16 per card, entry 0 is the header) */
typedef struct {
    int f00, f04, f08, f0C, f10;
    int blocks;                 /* 0x14 */
    int id;                     /* 0x18 */
    char name[0x40];            /* 0x1C */
} SaveEnt;
extern SaveEnt D_800EDBE0[2][16];

/*
 * NON_MATCHING: size 0x1368 vs ROM 0x136c (one instruction), frame 176 = ROM. Remaining: uopt promotes
 * D_80079E64 into $s4, the ROM into $s5 (other saved registers permuted to follow); m/done pointer
 * locals dropped (indexed D_800ED2E0[i]/D_8013E3E8[i]) because they cost frame words.
 * Flag bits in OBJ.h.flags: 1 pulse+scale, 2 blink, 4 animate, 8 colour select (0x80 = alt),
 * 0x10 fade-out/explode into child icons, 0x20 fly-in A (drives D_80079F0C/F10/F14, loads a
 * sub-menu), 0x40 fly-in B, 0x80 colour alt.
 */
void obj_update_and_draw_all(layer)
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
                spr_set_color(&D_80110F08[i].spr[D_80079E64], D_80078368, D_80078368, D_80078368);
            if (D_80110F08[i].h.flags & 1) {
                spr_set_color(&D_80110F08[i].spr[D_80079E64], D_80110F08[i].level, D_80110F08[i].level, D_80110F08[i].level);
                spr_set_scale(&D_80110F08[i].spr[D_80079E64], D_80078378, D_80078378);
            }
            if (D_80110F08[i].h.flags & 8)
                spr_set_color(&D_80110F08[i].spr[D_80079E64], 0xFF,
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
            spr_set_color(&D_80110F08[i].spr[D_80079E64], D_80110F08[i].level / 2, D_80110F08[i].level / 2, D_80110F08[i].level / 2);
        }
        if (D_80110F08[i].h.flags & 0x10) {
            /* explode into the child icons of this entry, one frame at a time */
            int cnt, made, base, slot, nth, tot, lim, kind;

            made = 0;
            tot = 0;
            cnt = obj_count_by_id_alt(D_80110F08[i].h.id);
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
                    tot += obj_count_by_id_alt(j);
                obj_remove_by_id(D_80110F08[i].h.id);
                for (j = cur + 1; j < lim; j++) {
                    int want = obj_count_by_id_alt(j);

                    for (nth = 0; nth < want; nth++) {
                        slot = obj_find_slot_by_id(j);
                        if (slot == -1)
                            break;
                        D_80110F08[slot].h.id = j - 1;
                        D_800ED2E0[slot].tx = D_80066BF4[kind][tot].x + 0x19;
                        D_800ED2E0[slot].ty = D_80066BF4[kind][tot].y + 0x19;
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
                    obj_select(6);
                continue;
            }
            spr_set_color(&D_80110F08[i].spr[D_80079E64], D_80110F08[i].level, D_80110F08[i].level, D_80110F08[i].level);
            spr_set_scale(&D_80110F08[i].spr[D_80079E64], D_8007838C, D_8007838C);
        } else {
            done = &D_8013E3E8[i];
            if (D_80110F08[i].h.flags & 0x20) {
                spr_set_color(&D_80110F08[i].spr[D_80079E64], D_80110F08[i].level / 2, D_80110F08[i].level / 2, D_80110F08[i].level / 2);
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
                        if (mc_copy_file_step(first, D_800EDBE0[which][idx + 1].name,
                                          D_800EDBE0[which][idx + 1].blocks) != -1) {
                            D_80079F10 = cur;
                            obj_select(D_80066BE8);
                            mc_select_entry(1);
                            D_80089DF0 = i;
                        } else {
                            OBJ *p = D_80110F08;

                            do {
                                if (p->h.flags & 0x20)
                                    p->h.id = 0;
                                p++;
                            } while (p != OBJ_END);
                            for (j = idx + 1; j < 0x10; j++)
                                util_clear_bytes(&D_800EDBE0[which][j], 0x5C, D_80138208);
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
                        spr_set_depth(&D_80110F08[i].spr[D_80079E64], 0x203);
                        *done = 0;
                        D_80079F0C = -1;
                        D_80110F08[i].tick = D_80110F08[D_80089DF0].tick;
                        D_80110F08[i].frame = D_80110F08[D_80089DF0].frame;
                        if (D_80079F10 == -1) {
                            D_80079F08 = 0;
                            mc_select_entry(0);
                        }
                    }
                }
                spr_set_color(&D_80110F08[i].spr[D_80079E64], D_80110F08[i].level, D_80110F08[i].level, D_80110F08[i].level);
                spr_set_position(&D_80110F08[i].spr[D_80079E64], D_80110F08[i].h.x, D_80110F08[i].h.y);
                for (j = 0; j < D_80110F08[i].nframes; j++)
                    spr_set_position(&D_80110F08[i].anim[D_80079E64][j], D_80110F08[i].h.x, D_80110F08[i].h.y);
                if (D_80079F0C == -1)
                    break;
            } else if (D_80110F08[i].h.flags & 0x40) {
                spr_set_depth(&D_80110F08[i].spr[D_80079E64], 1);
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
                        spr_set_depth(&D_80110F08[i].spr[D_80079E64], 0x203);
                        *done = 0;
                        D_80079F08 = 0;
                    }
                }
                spr_set_color(&D_80110F08[i].spr[D_80079E64], D_80110F08[i].level, D_80110F08[i].level, D_80110F08[i].level);
                spr_set_position(&D_80110F08[i].spr[D_80079E64], D_80110F08[i].h.x, D_80110F08[i].h.y);
                for (j = 0; j < D_80110F08[i].nframes; j++)
                    spr_set_position(&D_80110F08[i].anim[D_80079E64][j], D_80110F08[i].h.x, D_80110F08[i].h.y);
            } else {
                spr_set_scale(&D_80110F08[i].spr[D_80079E64], 0x1000, 0x1000);
                spr_set_color(&D_80110F08[i].spr[D_80079E64], D_80110F08[i].level, D_80110F08[i].level, D_80110F08[i].level);
            }
        }
        }
        if (D_80110F08[D_80078360].h.type != D_80110F08[i].h.type && D_80110F08[i].h.type != 0 && D_80110F08[i].h.type != 0x64)
            spr_set_color(&D_80110F08[i].spr[D_80079E64], D_80110F08[i].level / 2, D_80110F08[i].level / 2, D_80110F08[i].level / 2);
        for (k = 0; k < D_80078388; k++) {
            if (D_80089DB0[k] == D_80110F08[i].h.id)
                spr_set_color(&D_80110F08[i].spr[D_80079E64], D_8007836C, D_8007836C, D_8007836C);
        }
    }
    for (i = 0; i < NOBJ; i++) {
        if (D_80110F08[i].h.id != 0 && D_80110F08[i].spr[D_80079E64].f.depth != 0x3FE)
            spr_add_to_ot_by_depth(layer, &D_80110F08[i].spr[D_80079E64]);
    }
    if (D_80079E28 != 0)
        D_80078378 = 0x1000;
    else
        D_80078378 = D_8007837C;
    D_80078368 += D_80078374;
    if (D_80078368 >= D_8007836C || D_80078368 <= D_80078370)
        D_80078374 = -D_80078374;
}

int obj_select(id)
    int id;
{
    int n;

    if (id <= 0)
        return -1;
    n = obj_find_slot_by_id();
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

int obj_get_selected_id()
{
    return D_80110F08[D_80078360].h.id;
}

void obj_set_level(id, level)
    int id, level;
{
    int i;

    for (i = 0; i < NOBJ; i++)
        if (id == D_80110F08[i].h.id)
            D_80110F08[i].level = level;
}

void obj_push_selection()
{
    D_80089DB0[D_80078388] = D_80078364;
    D_80078388++;
}

int obj_pop_selection()
{
    if (D_80078388 <= 0)
        return -1;
    D_80078388--;
    return D_80089DB0[D_80078388];
}

void obj_clear_selection_stack()
{
    D_80078388 = 0;
}

int obj_find_slot_by_id(id)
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

struct PolyFt4 *obj_get_poly()
{
    return &D_80110F08[obj_find_slot_by_id()].spr[D_80079E64].f.poly;
}

SPRITE *obj_get_sprite()
{
    return &D_80110F08[obj_find_slot_by_id()].spr[D_80079E64];
}

void obj_handle_keys(keys)
    int keys;
{
    int cur;

    cur = D_80078360;
    if ((keys & D_80110F08[cur].h.keymask) && D_80110F08[cur].h.onkey != NULL) {
        D_80110F08[cur].h.onkey(keys);
    } else {
        if ((keys & 0x80008000) && D_80110F08[cur].h.key_a != 0)
            obj_select(D_80110F08[cur].h.key_a, keys, cur, D_80110F08);
        if (keys & 0x20002000) {
            if (D_80110F08[cur].h.key_b != 0)
                obj_select(D_80110F08[cur].h.key_b, keys, cur, D_80110F08);
        }
        if (keys & 0x10001000) {
            if (D_80110F08[cur].h.key_c != 0)
                obj_select(D_80110F08[cur].h.key_c, keys, cur, D_80110F08);
        }
        if (keys & 0x40004000) {
            if (D_80110F08[cur].h.key_d != 0)
                obj_select(D_80110F08[cur].h.key_d, keys, cur, D_80110F08);
        }
    }
}

void obj_navigate_keys(keys)
    int keys;
{
    int cur;

    cur = D_80078360;
    if (keys & 0x80008000 && D_80110F08[cur].h.key_a != 0)
        obj_select(D_80110F08[cur].h.key_a);
    if (keys & 0x20002000) {
        if (D_80110F08[cur].h.key_b != 0)
            obj_select(D_80110F08[cur].h.key_b);
    }
    if (keys & 0x10001000) {
        if (D_80110F08[cur].h.key_c != 0)
            obj_select(D_80110F08[cur].h.key_c);
    }
    if (keys & 0x40004000) {
        if (D_80110F08[cur].h.key_d != 0)
            obj_select(D_80110F08[cur].h.key_d, keys, D_80110F08);
    }
}

int obj_add_anim_frame(n, spr)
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
    spr_set_position(&D_80110F08[n].anim[D_80079E64][D_80110F08[n].nframes], D_80110F08[n].spr[D_80079E64].s.x, D_80110F08[n].spr[D_80079E64].s.y);
    D_80110F08[n].nframes++;
    return 0;
}

void obj_set_flags(id, flags)
    int id, flags;
{
    int i;

    for (i = 0; i < NOBJ; i++)
        if (id == D_80110F08[i].h.id)
            D_80110F08[i].h.flags |= flags;
}

SPRITE *obj_get_sprite_by_slot(n)
    int n;
{
    return &D_80110F08[n].spr[D_80079E64];
}

/* `if (unused) ;` is a compiled-out use: it keeps the dead first parameter in its register (no home store) */
int obj_set_sprite(unused, spr)
    int unused;
    SPRITE *spr;
{
    if (unused) ;
    D_80110F08[obj_find_slot_by_id()].spr[D_80079E64] = *spr;
}

OBJ *obj_find_by_id(id)
    int id;
{
    int i;

    for (i = 0; i < NOBJ; i++)
        if (id == D_80110F08[i].h.id)
            return &D_80110F08[i];
}

SPRITE *obj_find_sprite_by_id(id)
    int id;
{
    int i;

    for (i = 0; i < NOBJ; i++)
        if (id == D_80110F08[i].h.id)
            return &D_80110F08[i].spr[D_80079E64];
}

int obj_find_nth_slot_by_id(id, nth)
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

int obj_count_by_id(id)
    int id;
{
    int i, n;

    n = 0;
    for (i = 0; i < NOBJ; i++)
        if (id == D_80110F08[i].h.id)
            n++;
    return n;
}

int obj_count_by_id_alt(id)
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
int obj_duplicate_group(id, base)
    int id, base;
{
    int slot, i;
    OBJ *o;
    int n;

    n = obj_count_by_id_alt(id);
    i = 0;
    if (n > 0) {
        do {
            slot = obj_find_slot_by_id(0);
            obj_copy_bytes(&D_80110F08[obj_find_nth_slot_by_id(id, i)], o = &D_80110F08[slot], 0x688);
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

void obj_move_anim_frames(n, x, y)
    int n, x, y;
{
    int i;

    for (i = 0; i < D_80110F08[n].nframes; i++) {
        spr_set_position(&D_80110F08[n].anim[0][i], x, y);
        spr_set_position(&D_80110F08[n].anim[1][i], x, y);
    }
}

void obj_copy_bytes(dst, src, len)
    char *dst, *src;
    int len;
{
    while (len--) {
        *src = *dst;
        dst++;
        src++;
    }
}
