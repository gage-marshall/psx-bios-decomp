/*
 * shell: 2D sprite/menu object manager. obj_table is a table of 0x60 objects (0x688 bytes each):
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
#ifndef SHELL_V1X                       /* (v1.x: a 0x34-byte header, 0x680-byte objects) */
    int u14, u18;
#endif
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

#ifdef SHELL_V1X
#define NOBJ 0x50
#define OBJ_END ((OBJ *)obj_selection_stack)   /* (v1.x: 80 objects, followed by the selection stack) */
#elif defined(SHELL_V41ON)
#define NOBJ 0x60
#define OBJ_END ((OBJ *)scope_buffer)          /* (v4.1 on: followed by the sound scope's buffers) */
extern char scope_buffer[];
#else
#define NOBJ 0x60
#define OBJ_END ((OBJ *)shell_sprite_pool)     /* the table is followed by the sprite buffers */
#endif

extern char shell_sprite_pool[];
extern OBJ obj_table[NOBJ];
extern MOVE obj_move_state[NOBJ];
extern char obj_move_done[NOBJ];
/* this file's .data (ROM 0x60360) */
static int obj_selected_slot = 0, obj_selected_id = 0;
int obj_blink_level = 0x80, obj_blink_max = 0xC0, obj_blink_min = 0x40, obj_blink_step = 0;
int obj_select_scale = 0x1000, obj_select_scale_big = 0x1400, obj_unused_scale = 0x1000, obj_unused_84 = 8;
static int obj_selection_depth = 0;
static int obj_explode_scale = 0x1000;
extern int disp_buffer_index;
extern int shell_is_pal;
#ifdef SHELL_V41
#define PAL_Y(y)        (((y) << 9) / 440 - 28)   /* 480 lines onto the PAL screen's */
#else
#define PAL_Y(y)        (y)                       /* (PS one: the same either way) */
#endif
extern int obj_selection_stack[];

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
        util_clear_bytes(&obj_move_state[i], 0x18);
        obj_move_done[i] = 0;
    }
    for (i = 0; i < NOBJ; i++)
        obj_table[i].h.id = 0;
    obj_selected_slot = -1;
    obj_selected_id = 0;
    obj_selection_depth = 0;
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
    obj_table[n].h = *src;
    spr_init_from_tim(&obj_table[n].spr[0], src->tim, 1);
#ifdef SHELL_V41ON
    spr_set_position(&obj_table[n].spr[0], src->x, shell_is_pal ? PAL_Y(src->y) : src->y);
#else
    spr_set_position(&obj_table[n].spr[0], src->x, src->y);
#endif
    spr_set_depth(&obj_table[n].spr[0], 4);
    obj_copy_bytes(&obj_table[n].spr[0], &obj_table[n].spr[1], 0x70);
    obj_table[n].level = 0x80;
    obj_table[n].nframes = 0;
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
    obj_table[n].h = *src;
    spr_init_from_image(&obj_table[n].spr[0], a, b, 1);
#ifdef SHELL_V41ON
    spr_set_position(&obj_table[n].spr[0], src->x, shell_is_pal ? PAL_Y(src->y) : src->y);
#else
    spr_set_position(&obj_table[n].spr[0], src->x, src->y);
#endif
    spr_set_depth(&obj_table[n].spr[0], 4);
    obj_copy_bytes(&obj_table[n].spr[0], &obj_table[n].spr[1], 0x70);
    obj_table[n].level = 0x80;
    obj_table[n].nframes = 0;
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
    obj_table[n].h = *hdr;
    obj_table[n].spr[0] = *spr;
    obj_copy_bytes(&obj_table[n].spr[0], &obj_table[n].spr[1], 0x70, n);
    obj_table[n].nframes = 0;
    obj_table[n].h.x = obj_table[n].spr[0].s.x;
    obj_table[n].h.y = obj_table[n].spr[0].s.y;
    obj_table[n].level = 0x80;
    return n;
}

void obj_remove_by_id(id)
    int id;
{
    int i;

    for (i = 0; i < NOBJ; i++)
        if (id == obj_table[i].h.id)
            obj_table[i].h.id = 0;
}

extern void spr_set_scale();
extern void spr_set_color();
extern void spr_add_to_ot_by_depth();
extern void mc_select_entry();
extern int mc_copy_file_step();
extern int obj_count_by_id_alt();
extern int obj_select();
extern int mc_last_button;
typedef struct { short x, y; } Pt;
extern Pt mc_icon_positions[][15];
#ifdef SHELL_V41ON
extern Pt mc_icon_positions_pal[][15];
#endif
extern int obj_select_scale_off, mc_input_lock, mc_fly_slot, mc_copy_group_id, mc_copy_slot;
static int obj_copy_src_slot;
/* one directory entry of the memory card screen (0x5C bytes; 16 per card, entry 0 is the header) */
typedef struct {
    int f00, f04, f08, f0C, f10;
    int blocks;                 /* 0x14 */
    int id;                     /* 0x18 */
    char name[0x40];            /* 0x1C */
} SaveEnt;
extern SaveEnt mc_dir_entries[2][16];

#ifdef SHELL_PSONE                      /* (PS one: the other icons aren't dimmed) */
#define DIM(level)      (level)
#else
#define DIM(level)      ((level) / 2)
#endif

/*
 * NON_MATCHING: 5 edits (every shell build; SCPH-5501 71 register differences, mostly branch
 * offsets), frame 176 as in the ROM. Left: one addu/slti pair scheduled the other way in the
 * explode block, and uopt reloads disp_buffer_index at the top of fly-in A's arrival block (the
 * ROM doesn't, and keeps a nop after the reload that follows mc_select_entry).
 * The three empty tests stand in for unknown compiled-out checks: they make the ROM's order for
 * the selected slot's address, keep the loop bound from being reloaded, and give fly-in A's
 * temporaries their numbers (261 -> 69 register differences).
 * Levers that got it here (from 54/520): mc_copy_slot's `else continue`; the source index
 * stored after the if; obj_explode_scale static; the explode block's own counter n, reused for
 * the count; lim at function scope; the card's x, y read before its target; the card list
 * cleared by index; util_clear_bytes with two arguments; `tick > 0x1E / nframes`.
 * No effect: a local for the selected object, declaration order inside the explode block,
 * `[2][15]` or a row pointer for the icon positions, rewriting `&= ~0x20`. A flat
 * `[0][tot + kind * 15]` index removed edits before the x/y order was found but shifted every
 * later temporary.
 * Flag bits in OBJ.h.flags: 1 pulse+scale, 2 blink, 4 animate, 8 colour select (0x80 = alt),
 * 0x10 fade-out/explode into child icons, 0x20 fly-in A (drives mc_fly_slot/F10/F14, loads a
 * sub-menu), 0x40 fly-in B, 0x80 colour alt.
 */
void obj_update_and_draw_all(layer)
    int layer;
{
    int i, k, cur, d;
    int j;
    char *done;
    int lim;

    for (i = 0; i < NOBJ; i++) {
        if (obj_table[i].h.id == 0)
            continue;
        if (obj_table[i].h.update != NULL) {
            obj_table[i].h.update(obj_selected_id == obj_table[i].h.id, &obj_table[i].spr[disp_buffer_index]);
            continue;
        }
        if (obj_selected_id == obj_table[i].h.id && !(obj_table[i].h.flags & 0xF0)) {
            if (obj_table[i].h.flags & 4) {
                obj_table[i].tick++;
                if (obj_table[i].tick > 0x1E / obj_table[i].nframes) {
                    obj_table[i].frame++;
                    if (obj_table[i].frame >= obj_table[i].nframes)
                        obj_table[i].frame = 0;
                    obj_table[i].spr[disp_buffer_index] = obj_table[i].anim[disp_buffer_index][obj_table[i].frame];
                    obj_table[i].tick = 0;
                }
            }
            if (obj_table[i].h.flags & 2)
                spr_set_color(&obj_table[i].spr[disp_buffer_index], obj_blink_level, obj_blink_level, obj_blink_level);
            if (obj_table[i].h.flags & 1) {
                spr_set_color(&obj_table[i].spr[disp_buffer_index], obj_table[i].level, obj_table[i].level, obj_table[i].level);
                spr_set_scale(&obj_table[i].spr[disp_buffer_index], obj_select_scale, obj_select_scale);
            }
            if (obj_table[i].h.flags & 8)
                spr_set_color(&obj_table[i].spr[disp_buffer_index], 0xFF,
                              (obj_table[i].h.flags & 0x80) ? 0xFF : 0, (obj_table[i].h.flags & 0x80) ? 0 : 0xFF);
        } else {
        if (obj_table[i].h.flags & 4) {
            obj_table[i].tick++;
            if (obj_table[i].tick > 0x1E / obj_table[i].nframes) {
                obj_table[i].frame++;
                if (obj_table[i].frame >= obj_table[i].nframes)
                    obj_table[i].frame = 0;
                obj_table[i].spr[disp_buffer_index] = obj_table[i].anim[disp_buffer_index][obj_table[i].frame];
                obj_table[i].tick = 0;
            }
            spr_set_color(&obj_table[i].spr[disp_buffer_index], DIM(obj_table[i].level), DIM(obj_table[i].level), DIM(obj_table[i].level));
        }
        if (obj_table[i].h.flags & 0x10) {
            /* explode into the child icons of this entry, one frame at a time */
            int n, made, base, slot, nth, tot, kind;

            made = 0;
            tot = 0;
            n = obj_count_by_id_alt(obj_table[i].h.id);
            if (n > 0)
                obj_explode_scale -= 0x20 / n;
            if (obj_explode_scale < 0) {
                cur = obj_table[i].h.id;
                if (obj_table[obj_selected_slot].h.id) ;   /* (compiled-out check) */
                obj_explode_scale = 0x1000;
                if (cur < 0x3C) {
                    lim = 0x2D;
                    base = 0x1E;
                    kind = 0;
                } else {
                    lim = 0x4B;
                    base = 0x3C;
                    kind = 1;
                }
                for (n = base; n < cur; n++)
                    tot += obj_count_by_id_alt(n);
                obj_remove_by_id(obj_table[i].h.id);
                for (n = cur + 1; n < lim; n++) {
                    int want = obj_count_by_id_alt(n);

                    for (nth = 0; nth < want; nth++) {
                        slot = obj_find_slot_by_id(n);
                        if (slot == -1)
                            break;
                        obj_table[slot].h.id = n - 1;
#ifdef SHELL_V41ON
                        obj_move_state[slot].x = obj_table[slot].h.x;
                        obj_move_state[slot].y = obj_table[slot].h.y;
                        made = 1;
                        if (shell_is_pal) {     /* (the PAL screen's icon grid) */
                            obj_move_state[slot].tx = mc_icon_positions_pal[kind][tot].x + 0x19;
                            obj_move_state[slot].ty = mc_icon_positions_pal[kind][tot].y + 0x19;
                        } else {
                            obj_move_state[slot].tx = mc_icon_positions[kind][tot].x + 0x19;
                            obj_move_state[slot].ty = mc_icon_positions[kind][tot].y + 0x19;
                        }
                        tot++;
                        obj_move_state[slot].dx = (obj_move_state[slot].x < obj_move_state[slot].tx) ? 2 : -2;
#else
                        obj_move_state[slot].x = obj_table[slot].h.x;
                        obj_move_state[slot].y = obj_table[slot].h.y;
                        obj_move_state[slot].tx = mc_icon_positions[kind][tot].x + 0x19;
                        obj_move_state[slot].ty = mc_icon_positions[kind][tot].y + 0x19;
                        tot++;
                        made = 1;
                        obj_move_state[slot].dx = (obj_table[slot].h.x < obj_move_state[slot].tx) ? 2 : -2;
#endif
                        obj_move_state[slot].dy = (obj_move_state[slot].y < obj_move_state[slot].ty) ? 2 : -2;
                        obj_table[slot].h.flags |= 0x40;
                    }
                }
                if (made == 0)
                    mc_input_lock = 0;
                if (obj_table[obj_selected_slot].h.id == 0)
                    obj_select(6);
                continue;
            }
            spr_set_color(&obj_table[i].spr[disp_buffer_index], obj_table[i].level, obj_table[i].level, obj_table[i].level);
            spr_set_scale(&obj_table[i].spr[disp_buffer_index], obj_explode_scale, obj_explode_scale);
        } else {
            done = &obj_move_done[i];
            if (obj_table[i].h.flags & 0x20) {
                spr_set_color(&obj_table[i].spr[disp_buffer_index], DIM(obj_table[i].level), DIM(obj_table[i].level), DIM(obj_table[i].level));
                cur = obj_table[i].h.id;
                if (mc_fly_slot == -1 && (mc_copy_group_id == -1 || mc_copy_group_id == cur)) {
                    mc_input_lock = 1;
                    if (mc_copy_group_id == -1) {
                        int idx, first, which;

                        if (done) ;                 /* (compiled-out check) */
                        if (cur < 0x3C) {
                            which = 0;
                            first = 1;
                            idx = cur - 0x1E;
                        } else {
                            which = 1;
                            first = 0;
                            idx = cur - 0x3C;
                        }
#if defined(SHELL_V20) || defined(SHELL_V1X)
                        if (mc_copy_file_step(first, mc_dir_entries[which][idx + 1].name) != -1) {
#else
                        if (mc_copy_file_step(first, mc_dir_entries[which][idx + 1].name,
                                          mc_dir_entries[which][idx + 1].blocks) != -1) {
#endif
                            mc_copy_group_id = cur;
                            obj_select(mc_last_button);
                            mc_select_entry(1);
                        } else {
                            for (j = 0; j < NOBJ; j++)
                                if (obj_table[j].h.flags & 0x20)
                                    obj_table[j].h.id = 0;
                            for (j = idx + 1; j < 0x10; j++)
                                util_clear_bytes(&mc_dir_entries[which][j], 0x5C);
                            mc_input_lock = 0;
                            mc_fly_slot = -1;
                            continue;
                        }
                        obj_copy_src_slot = i;
                    }
                    if (mc_copy_slot == -1) {
                        mc_fly_slot = i;
                        mc_copy_slot = i;
                    } else
                        continue;
                } else if (mc_fly_slot != i)
                    continue;
                obj_table[i].spr[disp_buffer_index].f.depth = 1;
                if (*done == 0) {
                    if (obj_table[i].spr[disp_buffer_index].f.depth) ;   /* (compiled-out check) */
                    d = obj_move_state[i].dx;
                    obj_table[i].h.x += d;
                    if ((d >= 0 && obj_table[i].h.x >= obj_move_state[i].tx) || (d < 0 && obj_table[i].h.x < obj_move_state[i].tx)) {
                        obj_table[i].h.x = obj_move_state[i].tx;
                        *done = 1;
                    }
                } else {
                    d = obj_move_state[i].dy;
                    obj_table[i].h.y += d;
                    if ((d >= 0 && obj_table[i].h.y >= obj_move_state[i].ty) || (d < 0 && obj_table[i].h.y < obj_move_state[i].ty)) {
                        obj_table[i].h.y = obj_move_state[i].ty;
                        obj_table[i].h.flags &= ~0x20;
                        spr_set_depth(&obj_table[i].spr[disp_buffer_index], 0x203);
                        *done = 0;
                        mc_fly_slot = -1;
                        obj_table[i].tick = obj_table[obj_copy_src_slot].tick;
                        obj_table[i].frame = obj_table[obj_copy_src_slot].frame;
                        if (mc_copy_group_id == -1) {
                            mc_input_lock = 0;
                            mc_select_entry(0);
                        }
                    }
                }
                spr_set_color(&obj_table[i].spr[disp_buffer_index], obj_table[i].level, obj_table[i].level, obj_table[i].level);
                spr_set_position(&obj_table[i].spr[disp_buffer_index], obj_table[i].h.x, obj_table[i].h.y);
                for (j = 0; j < obj_table[i].nframes; j++)
                    spr_set_position(&obj_table[i].anim[disp_buffer_index][j], obj_table[i].h.x, obj_table[i].h.y);
                if (mc_fly_slot == -1)
                    break;
            } else if (obj_table[i].h.flags & 0x40) {
                spr_set_depth(&obj_table[i].spr[disp_buffer_index], 1);
                if (*done == 0) {
                    d = obj_move_state[i].dx;
                    obj_table[i].h.x += d;
                    if ((d >= 0 && obj_table[i].h.x >= obj_move_state[i].tx) || (d < 0 && obj_table[i].h.x < obj_move_state[i].tx)) {
                        obj_table[i].h.x = obj_move_state[i].tx;
                        *done = 1;
                    }
                } else {
                    d = obj_move_state[i].dy;
                    obj_table[i].h.y += d;
                    if ((d >= 0 && obj_table[i].h.y >= obj_move_state[i].ty) || (d < 0 && obj_table[i].h.y < obj_move_state[i].ty)) {
                        obj_table[i].h.y = obj_move_state[i].ty;
                        obj_table[i].h.flags &= ~0x40;
                        spr_set_depth(&obj_table[i].spr[disp_buffer_index], 0x203);
                        *done = 0;
                        mc_input_lock = 0;
                    }
                }
                spr_set_color(&obj_table[i].spr[disp_buffer_index], obj_table[i].level, obj_table[i].level, obj_table[i].level);
                spr_set_position(&obj_table[i].spr[disp_buffer_index], obj_table[i].h.x, obj_table[i].h.y);
                for (j = 0; j < obj_table[i].nframes; j++)
                    spr_set_position(&obj_table[i].anim[disp_buffer_index][j], obj_table[i].h.x, obj_table[i].h.y);
            } else {
                spr_set_scale(&obj_table[i].spr[disp_buffer_index], 0x1000, 0x1000);
                spr_set_color(&obj_table[i].spr[disp_buffer_index], obj_table[i].level, obj_table[i].level, obj_table[i].level);
            }
        }
        }
        if (obj_table[obj_selected_slot].h.type != obj_table[i].h.type && obj_table[i].h.type != 0 && obj_table[i].h.type != 0x64)
            spr_set_color(&obj_table[i].spr[disp_buffer_index], DIM(obj_table[i].level), DIM(obj_table[i].level), DIM(obj_table[i].level));
        for (k = 0; k < obj_selection_depth; k++) {
            if (obj_selection_stack[k] == obj_table[i].h.id)
                spr_set_color(&obj_table[i].spr[disp_buffer_index], obj_blink_max, obj_blink_max, obj_blink_max);
        }
    }
    for (i = 0; i < NOBJ; i++) {
        if (obj_table[i].h.id != 0 && obj_table[i].spr[disp_buffer_index].f.depth != 0x3FE)
            spr_add_to_ot_by_depth(layer, &obj_table[i].spr[disp_buffer_index]);
    }
#if defined(SHELL_V1X) || defined(SHELL_V41)   /* (v1.x, v4.1: no obj_select_scale_off) */
    obj_select_scale = obj_select_scale_big;
#else
    if (obj_select_scale_off != 0)
        obj_select_scale = 0x1000;
    else
        obj_select_scale = obj_select_scale_big;
#endif
    obj_blink_level += obj_blink_step;
    if (obj_blink_level >= obj_blink_max || obj_blink_level <= obj_blink_min)
        obj_blink_step = -obj_blink_step;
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
    obj_selected_slot = n;
    obj_selected_id = id;
    obj_select_scale = 0x1000;
    obj_unused_84 = 0x40;
    obj_blink_level = 0x80;
    obj_blink_step = 6;
    return n;
}

int obj_get_selected_id()
{
    return obj_table[obj_selected_slot].h.id;
}

void obj_set_level(id, level)
    int id, level;
{
    int i;

    for (i = 0; i < NOBJ; i++)
        if (id == obj_table[i].h.id)
            obj_table[i].level = level;
}

void obj_push_selection()
{
    obj_selection_stack[obj_selection_depth] = obj_selected_id;
    obj_selection_depth++;
}

int obj_pop_selection()
{
    if (obj_selection_depth <= 0)
        return -1;
    obj_selection_depth--;
    return obj_selection_stack[obj_selection_depth];
}

void obj_clear_selection_stack()
{
    obj_selection_depth = 0;
}

int obj_find_slot_by_id(id)
    int id;
{
    OBJ *o;
    int i;

    o = obj_table;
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
    return &obj_table[obj_find_slot_by_id()].spr[disp_buffer_index].f.poly;
}

SPRITE *obj_get_sprite()
{
    return &obj_table[obj_find_slot_by_id()].spr[disp_buffer_index];
}

void obj_handle_keys(keys)
    int keys;
{
    int cur;

    cur = obj_selected_slot;
    if ((keys & obj_table[cur].h.keymask) && obj_table[cur].h.onkey != NULL) {
        obj_table[cur].h.onkey(keys);
    } else {
        if ((keys & 0x80008000) && obj_table[cur].h.key_a != 0)
            obj_select(obj_table[cur].h.key_a, keys, cur, obj_table);
        if (keys & 0x20002000) {
            if (obj_table[cur].h.key_b != 0)
                obj_select(obj_table[cur].h.key_b, keys, cur, obj_table);
        }
        if (keys & 0x10001000) {
            if (obj_table[cur].h.key_c != 0)
                obj_select(obj_table[cur].h.key_c, keys, cur, obj_table);
        }
        if (keys & 0x40004000) {
            if (obj_table[cur].h.key_d != 0)
                obj_select(obj_table[cur].h.key_d, keys, cur, obj_table);
        }
    }
}

void obj_navigate_keys(keys)
    int keys;
{
    int cur;

    cur = obj_selected_slot;
    if (keys & 0x80008000 && obj_table[cur].h.key_a != 0)
        obj_select(obj_table[cur].h.key_a);
    if (keys & 0x20002000) {
        if (obj_table[cur].h.key_b != 0)
            obj_select(obj_table[cur].h.key_b);
    }
    if (keys & 0x10001000) {
        if (obj_table[cur].h.key_c != 0)
            obj_select(obj_table[cur].h.key_c);
    }
    if (keys & 0x40004000) {
        if (obj_table[cur].h.key_d != 0)
            obj_select(obj_table[cur].h.key_d, keys, obj_table);
    }
}

int obj_add_anim_frame(n, spr)
    int n;
    SPRITE *spr;
{
    if (obj_table[n].nframes == 0) {
        obj_table[n].anim[disp_buffer_index][0] = obj_table[n].spr[disp_buffer_index];
        obj_table[n].nframes++;
        obj_table[n].tick = 0;
        obj_table[n].frame = 0;
        obj_table[n].h.flags |= 4;
    }
    obj_table[n].anim[disp_buffer_index][obj_table[n].nframes] = *spr;
    spr_set_position(&obj_table[n].anim[disp_buffer_index][obj_table[n].nframes], obj_table[n].spr[disp_buffer_index].s.x, obj_table[n].spr[disp_buffer_index].s.y);
    obj_table[n].nframes++;
    return 0;
}

void obj_set_flags(id, flags)
    int id, flags;
{
    int i;

    for (i = 0; i < NOBJ; i++)
        if (id == obj_table[i].h.id)
            obj_table[i].h.flags |= flags;
}

SPRITE *obj_get_sprite_by_slot(n)
    int n;
{
    return &obj_table[n].spr[disp_buffer_index];
}

/* `if (unused) ;` is a compiled-out use: it keeps the dead first parameter in its register (no home store) */
int obj_set_sprite(unused, spr)
    int unused;
    SPRITE *spr;
{
    if (unused) ;
    obj_table[obj_find_slot_by_id()].spr[disp_buffer_index] = *spr;
}

OBJ *obj_find_by_id(id)
    int id;
{
    int i;

    for (i = 0; i < NOBJ; i++)
        if (id == obj_table[i].h.id)
            return &obj_table[i];
}

SPRITE *obj_find_sprite_by_id(id)
    int id;
{
    int i;

    for (i = 0; i < NOBJ; i++)
        if (id == obj_table[i].h.id)
            return &obj_table[i].spr[disp_buffer_index];
}

int obj_find_nth_slot_by_id(id, nth)
    int id, nth;
{
    int i, count;

    count = 0;
    for (i = 0; i < NOBJ; i++) {
        if (id == obj_table[i].h.id) {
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
        if (id == obj_table[i].h.id)
            n++;
    return n;
}

int obj_count_by_id_alt(id)
    int id;
{
    int i, n;

    n = 0;
    for (i = 0; i < NOBJ; i++)
        if (id == obj_table[i].h.id)
            n++;
    return n;
}

int obj_duplicate_group(id, base)
    int id, base;
{
    int slot, i, src, n;

    n = obj_count_by_id_alt(id);
    for (i = 0; i < n; i++) {
        slot = obj_find_slot_by_id(0);
        src = obj_find_nth_slot_by_id(id, i);
        obj_copy_bytes(&obj_table[src], &obj_table[slot], sizeof(OBJ));
        if (id < 0x3C) {
            obj_table[slot].h.type = 4;
            obj_table[slot].h.id = base + 0x3C;
        } else {
            obj_table[slot].h.type = 3;
            obj_table[slot].h.id = base + 0x1E;
        }
        obj_move_state[slot].x = obj_table[slot].h.x;
        obj_move_state[slot].y = obj_table[slot].h.y;
    }
    return obj_table[slot].h.id;
}

void obj_move_anim_frames(n, x, y)
    int n, x, y;
{
    int i;

    for (i = 0; i < obj_table[n].nframes; i++) {
        spr_set_position(&obj_table[n].anim[0][i], x, y);
        spr_set_position(&obj_table[n].anim[1][i], x, y);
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
