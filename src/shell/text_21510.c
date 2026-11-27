/*
 * shell: memory card manager screen. Reads the directory of both cards ("bu00:" / "bu10:"),
 * builds the file list with icons and names, handles the pad (select / copy / delete),
 * and loads save-file headers from the cards.
 */
#include "common.h"

/* one directory entry of the on-screen file list (0x5C bytes; 15 per card) */
typedef struct {
    int f00, f04, f08, f0C;     /* icon sprite position / size */
    int f10;                    /* packed icon palette indices */
    int blocks;                 /* 0x14 */
    int id;                     /* 0x18: icon texture address */
    char name[0x40];            /* 0x1C */
} SaveEnt;

/* per-card cursor state */
/* sprite (0x70 bytes): a textured quad plus two rects */
typedef struct { short x, y, w, h; } SRect;
typedef struct {
    u8 pad0[0x24];
    u8 u0, v0; u8 p26[6];
    u8 u1, v1; u8 p2E[6];
    u8 u2, v2; u8 p36[6];
    u8 u3, v3; u8 p3E[0x4A - 0x3E];
    SRect r0;   /* 0x4A */
    SRect r1;   /* 0x52 */
    u8 p5A[0x6C - 0x5A];
    int tag;    /* 0x6C: 0x3FE = unused */
} Spr;

typedef struct {
    int f00;
    int f04;    /* number of header blocks read + 1 */
    int f08;
    int f0C;
    int f10;
} CardSlot;

/* a block header as read from the card (0x200 bytes) */
typedef struct {
    u8 id[2];
    s8 nblk;    /* 0x02: number of blocks in the file */
    s8 icons;   /* 0x03: number of icon frames */
    u8 pad[0x5C];
    char data[0x80];
} CardBlock;

/* block header `n` read from card `slot` (0x1E00 bytes per card, 0x200 per header) */
#define HDR(slot, n) ((CardBlock *)(D_8007FFA8 + (slot) * 0x1E00 + ((n) << 9)))

extern int D_8005AE5C;
extern char D_80066A30[], D_80066A38[], D_80066A40[], D_80066A48[], D_80066A50[], D_80066A54[];
extern char D_80066A58[], D_80066A5C[], D_80066A80[], D_80066AA4[], D_80066AC8[], D_80066AEC[];
extern char D_80066AF0[], D_80066AF4[], D_80066AF8[], D_80066AFC[], D_80066B00[], D_80066B08[];
extern char D_80066B10[], D_80066B20[], D_80066B38[], D_80066B40[], D_80066B48[], D_80066B50[];
extern char D_80066B58[], D_80066B64[], D_80066B70[], D_80066B7C[], D_80066B88[], D_80066B90[];
extern int D_80066B98[];
extern int D_80066B30, D_80066B34;
extern int D_80066BE8, D_80066BEC, D_80066BF0;
typedef struct { s16 x, y; } Pt;
extern Pt D_80066BF4[][15];
extern int D_80079E50[];
extern int D_80079E64;
extern int D_80079F08, D_80079F0C, D_80079F10, D_80079F14;
extern int D_8007A160, D_8007A164, D_8007A168, D_8007A16C, D_8007A170, D_8007A174;
extern char D_8007A178[];
extern int D_8007A1B8[];
extern int D_8007A1C0;
extern char D_8007A1C8[];
extern int D_8007A208[];
extern int D_8007A210[];
extern s8 D_8007A213;
extern int D_8007A490, D_8007A494;
extern char D_8007A498[];
extern char D_8007A518[], D_8007A558[];
extern char D_8007A568[];
extern char D_8007A5D8[];
extern char D_8007A818[], D_8007A888[];
extern s8 D_8007A8E8;
extern int D_8007A8EC;
extern Spr D_8007A8F8[][99];
/* one of the 4 template sprites of the current buffer */
#define TPL(n) ((Spr *)(D_8007A568 + D_80079E64 * 0x1C0 + (n) * 0x70))
/* sprite of the current display buffer (0x2B50 bytes per buffer, 0x70 per sprite) */
#define SPR(n) (&D_8007A8F8[D_80079E64][n])
extern int D_8007FF98;
extern int D_8007FFA0[];
extern char D_8007FFA8[];
extern int D_80083BA8, D_80083BAC;
extern char D_800E86E8[];
extern SaveEnt D_800EDBE0[2][16];
extern CardSlot D_800F0EC0[];
extern int D_800F0ED0, D_800F0EE4;
typedef struct { int a, b; } E8;
extern E8 D_800F0EE8[], D_800F0EF8[];
extern Spr D_800EE760[][45];
extern char D_800EE144[];

extern int util_copy_bytes_b();
extern int menu_setup_screen();
extern int menu_return_to_main();
extern int cdp_noop();
extern int ptr_set_bounds_center_panel();
extern int ptr_set_bounds_confirm_dialog();
extern int ptr_set_bounds_card1_list();
extern int ptr_set_bounds_card2_list();
extern int font_render_string();
extern int util_copy_bytes();
extern int util_clear_bytes();
extern int spr_init_from_tim();
extern int spr_set_position();
extern int spr_set_size();
extern int spr_set_depth();
extern int spr_set_shade_tex();
extern int spr_add_to_ot_by_depth();
extern int obj_create_from_sprite();
extern int obj_remove_by_id();
extern int obj_select();
extern int obj_get_selected_id();
extern int obj_push_selection();
extern int obj_pop_selection();
extern int obj_clear_selection_stack();
extern int obj_find_slot_by_id();
extern void *obj_get_sprite();
extern int obj_navigate_keys();
extern int obj_add_anim_frame();
extern int obj_set_flags();
extern int obj_find_nth_slot_by_id();
extern int obj_count_by_id();
extern int obj_count_by_id_alt();
extern int obj_duplicate_group();
extern int tim_build_image_packet();
extern int vram_alloc_rects();
extern int vram_mark_pixel_rect();
extern int vram_mark_clut_rect();
extern int vram_free_pixel_rect();
extern int vram_free_clut_rect();
extern int func_8004F364();
extern int func_8005A940();
extern int func_8005A960();
extern int func_8005A9F0();
extern int func_8005AA10();
extern int func_8005AA20();
extern int func_8005AA40();
extern int func_8005AA50();
extern int func_8005AA60();
extern int func_8005AA70();
extern int func_8005AA80();
extern int func_8005AA90();
extern int func_8005AAA0();
extern int func_8005AAB0();
extern int func_8005AAC0();
extern int func_8005AAD0();
extern int func_8005AAE0();
extern int func_8005AAF0();
extern int func_8005AB00();
extern int func_8005AB10();
extern int func_8005AB20();
extern int func_8005AB30();
extern int func_8005AB40();
extern int func_8005AB50();
extern int func_8005AB60();
extern int func_8005AB70();

extern void mc_handle_pad_no_card();
extern void mc_read_directory();
extern int mc_load_file_headers_step();
extern void mc_build_card_labels();
extern int mc_read_file_header();
extern void mc_create_icon_sprites();
extern void mc_handle_pad_cursor();
extern void mc_remove_card_entry_objects();
extern void mc_remove_entry_objects_from();
extern void mc_remove_file_from_list();
extern int mc_check_name_free();
extern int mc_render_label_sprite();
extern void mc_refresh_cursor();
extern void mc_select_entry();
extern int mc_copy_file_step();
extern int mc_poll_card_event();
extern int mc_get_card_status();
extern int mc_wait_card_event();
extern void mc_clear_card_events();
extern void mc_close_card_events();

/* per-frame update of the memory card screen */
void mc_update_screen(pad)
    int pad;
{
    int i;

    if (D_80079F10 == -1) {
        D_8007A174++;
        if (D_8007A174 >= 0x3D) {
            D_8007A174 = 0;
            mc_poll_card_event(0);
            mc_poll_card_event(1);
        }
    }
    if (D_8007A16C == 0) {
        if (D_8007A170 == 0) {
            mc_read_directory(0);
            mc_read_directory(1);
            D_8007A8EC = 1;
            ptr_set_bounds_center_panel();
        }
        D_8007A170++;
        if (D_8007A170 >= 3)
            D_8007A16C = 1;
        else
            return;
    }
    for (i = 0; i < D_8007FF98; i++) {
        if (D_8007A8F8[D_80079E64][i].tag != 0x3FE)
            spr_add_to_ot_by_depth(D_8005AE5C, &D_8007A8F8[D_80079E64][i]);
    }
    if (D_80066BF0 == 3)
        mc_handle_pad_no_card(pad);
    if (D_80066BF0 == 7) {
        if (mc_load_file_headers_step(0) != -1)
            mc_load_file_headers_step(1);
    } else if (D_80066BF0 != 0 && D_80066BEC != 0) {
        if (D_8007A1C0 != 0) {
            ptr_set_bounds_confirm_dialog();
            spr_set_depth(obj_get_sprite(0xA), 2);
            spr_set_depth(obj_get_sprite(0xB), 2);
            spr_set_depth(obj_get_sprite(0x11), 3);
            spr_set_depth(obj_get_sprite(0x6E), 3);
            spr_set_depth(obj_get_sprite(0x6F), 3);
            spr_set_depth(D_800E86E8 + D_80079E64 * 0x1C00, 4);
            spr_set_depth(obj_get_sprite(4), 0x3FE);
            spr_set_depth(obj_get_sprite(5), 0x3FE);
            obj_push_selection();
            switch (D_80066BF0) {
            case 4:
                spr_set_depth(obj_get_sprite(0xC), 3);
                spr_set_depth(obj_get_sprite(0x12), 3);
                obj_select(0xA);
                break;
            case 5:
                spr_set_depth(obj_get_sprite(0xC), 3);
                spr_set_depth(obj_get_sprite(0x13), 3);
                obj_select(0xA);
                break;
            case 6:
                spr_set_depth(obj_get_sprite(0xD), 3);
                spr_set_depth(obj_get_sprite(0x12), 3);
                obj_select(0xB);
                break;
            }
            D_80066BE8 = D_80066BF0;
            D_8007A1C0 = 0;
            D_80066BF0 = 0;
        } else {
            obj_clear_selection_stack();
            obj_select(D_80066BF0);
            D_80066BE8 = D_80066BF0;
            D_80066BEC = 0;
            D_80066BF0 = 0;
        }
    }
}

/* pad handler for the "no card" state */
void mc_handle_pad_no_card(pad)
    int pad;
{
    if (D_80079F08 == 0) {
        if (pad & 0xF000F0) {
            mc_close_card_events();
            menu_return_to_main(pad);
        } else if (pad & 0x50005000) {
            obj_navigate_keys();
        }
    }
}

/* read the directory of card `slot` into the file list */
void mc_read_directory(slot)
    int slot;
{
    int n;
    char *d;
    char dirent[0x20];
    char pattern[8];
    int unused[1];

    n = 0;
    d = dirent;
    if (slot == 0)
        func_8005AA60(pattern, D_80066A30);
    else
        func_8005AA60(pattern, D_80066A38);
    if (func_8005AA70(pattern, d) == (int)d) {
        do {
            func_8005AA60(D_800EDBE0[slot][n + 1].name, d);
            D_800EDBE0[slot][n + 1].blocks = *(int *)(d + 0x18) / 0x2000;
            n++;
        } while (func_8005AA80(d) == (int)d);
    }
    D_8007FFA0[slot] = n;
}

/* NON_MATCHING: 338/434. blk is no longer a named local (HDR(slot, last) at each use; slightly closer). ROM keeps the header pointer as a stack temp (100($sp)) and has no 6th saved register: we promote it to $s4 and cs lands in $s5; 13 instructions too long */
/* per-frame handler while loading the file headers of card `slot` */
int mc_load_file_headers_step(slot)
    int slot;
{
    int unused[12];   /* dead: the ROM's frame has 0x30 bytes above path */
    char path[0x10];
    int period;
    int last;
    CardSlot *cs;
    int *count;
    int i;
    int nspr;
    Spr *spr;

    if (D_80066BF0 == 0)
        return;
    cs = &D_800F0EC0[slot];
    if (cs->f0C <= 0) {
        cs->f0C++;
        return;
    }
    if (mc_poll_card_event(slot) == -2)
        return -1;
    cs->f0C = 0;
    if (D_800F0ED0 == -1 && D_800F0EE4 == -1) {
        mc_build_card_labels(0);
        mc_build_card_labels(1);
        D_80066BF0 = 0;
        return;
    }
    if (cs->f10 == -1)
        return;
    count = &D_8007FFA0[slot];
    if (*count >= cs->f10) {
        if (slot == 0) {
            func_8005AA60(path, D_80066A40);
            period = 0x1E;
        } else {
            func_8005AA60(path, D_80066A48);
            period = 0x3C;
        }
        last = cs->f04 - 1;
        func_8005AA90(path, D_800EDBE0[slot][cs->f10].name);
        if (mc_read_file_header(path, HDR(slot, last)) != 0) {
            for (i = cs->f10; i < *count; i++)
                func_8005AA60(D_800EDBE0[slot][i].name, D_800EDBE0[slot][i + 1].name);
            func_8005AA60(D_800EDBE0[slot][i].name, D_80066A50);
            *count -= 1;
            return;
        }
        if (HDR(slot, last)->nblk < 0x11 || HDR(slot, last)->nblk >= 0x14) {
            for (i = cs->f10; i < *count; i++)
                func_8005AA60(D_800EDBE0[slot][i].name, D_800EDBE0[slot][i + 1].name);
            func_8005AA60(D_800EDBE0[slot][i].name, D_80066A54);
            *count -= 1;
            return;
        }
        HDR(slot, last)->icons = D_800EDBE0[slot][cs->f10].blocks;
        if (HDR(slot, last)->icons <= 0 || HDR(slot, last)->icons >= 0x10) {
            for (i = cs->f10; i < *count; i++)
                func_8005AA60(D_800EDBE0[slot][i].name, D_800EDBE0[slot][i + 1].name);
            func_8005AA60(D_800EDBE0[slot][i].name, D_80066A58);
            *count -= 1;
            return;
        }
        D_800EDBE0[slot][cs->f10].blocks = HDR(slot, last)->icons;
        D_8007A1B8[slot] += HDR(slot, last)->icons;
        nspr = HDR(slot, last)->nblk - 0x10;
        spr = &D_800EE760[slot][cs->f08];
        for (i = 0; i < nspr; i++, spr++) {
            tim_build_image_packet(0x80020000, 4, 0x10, 0, (char *)HDR(slot, last) + 0x80 + i * 0x80, HDR(slot, last)->data);
            spr_init_from_tim(spr, 0x80020000, 1);
            spr_set_size(spr, 0x20, 0x20);
            spr_set_depth(spr, 0x203);
        }
        mc_create_icon_sprites(slot, period, last);
        cs->f08 += nspr;
        cs->f04++;
        cs->f10++;
    } else {
        D_80079E50[slot] = cs->f08;
        cs->f10 = -1;
    }
}

/* NON_MATCHING: 329/347 instructions; the ROM's save-entry rectangle stores (q[]) and prologue allocation differ slightly (size 0x558 vs 0x56c). The ROM keeps `slot` in $s5 from entry (move $s5,$a0) and recomputes slot*0x1E00 each use; a `sl = slot` copy as first statement reproduces the $s5 but CSEs the address math (0x528, too short), and merging x1/y1 into x0/y0 trims the frame by 8 */
/* build the two title-line strings for card `slot` and fill its 16 save-icon entries (ent[0..15]; ent[k] is offset k*16 in y).
   The ROM loop writes 15 entries unrolled by hand 3x (the compiler's own 4x unroll gives a different shape). */
void mc_build_card_labels(slot)
    int slot;
{
    char line1[0x201];
    char line2[0x201];
    CardSlot *cs;
    char *p;
    int i, len;

    util_clear_bytes(line1, 0x201);
    util_clear_bytes(line2, 0x201);
    if (slot == 0) {
        func_8005AA60(line1, D_80066A5C);
        func_8005AA60(line2, D_80066A80);
    } else {
        func_8005AA60(line1, D_80066AA4);
        func_8005AA60(line2, D_80066AC8);
    }
    cs = &D_800F0EC0[slot];
    i = 0;
    if (cs->f04 - 1 > 0) {
        p = D_8007FFA8 + slot * 0x1E00 + 4;
        do {
            len = func_8005A960(p);
            if (len < 0x20) {
                func_8005AAA0(line1, p, len);
                func_8005AA90(line1, D_80066AEC);
                func_8005AA90(line2, D_80066AF0);
            } else {
                func_8005AAA0(line1, p, 0x20);
                func_8005AAA0(line2, D_8007FFA8 + slot * 0x1E00 + (i << 9) + 0x24, len >= 0x41 ? 0x20 : len - 0x20);
                if (len < 0x40)
                    func_8005AA90(line2, D_80066AF4);
            }
            i++;
            p += 0x200;
        } while (i < cs->f04 - 1);
    }
    while (i < 0xF) {
        func_8005AA90(line1, D_80066AF8);
        func_8005AA90(line2, D_80066AFC);
        i++;
    }
    {
        SaveEnt *ent = D_800EDBE0[slot];
        int a, t, k, id;
        int f00, f04, f08, f0C;
        Spr *spr;
        int x0, y0, x1, y1;   /* rectangle corners read from the entry */

        a = mc_render_label_sprite(((slot << 9) + slot) * 0x80 + 0x80166000, line1, 6);
        t = (a << 8) | mc_render_label_sprite(((slot << 9) + slot) * 0x80 + 0x8016E040, line2, 7);
        id = a * 0x8040 + 0x80166000;
        ent->id = id;
        spr = TPL(0);
        ent->f10 = t;
        f00 = spr[0].u0;
        ent->f00 = f00;
        f04 = spr[1].u0;
        ent->f04 = f04;
        f08 = spr[0].v0;
        ent->f08 = f08;
        f0C = spr[1].v0;
        ent->f0C = f0C;
        for (k = 1; k < 16; k += 3) {
            ent[k].f10 = t;
            ent[k].id = id;
            ent[k].f00 = f00;
            ent[k].f04 = f04;
            ent[k].f08 = f08 + (k << 4);
            ent[k].f0C = f0C + (k << 4);
            ent[k + 1].f10 = t;
            ent[k + 1].id = id;
            ent[k + 1].f00 = f00;
            ent[k + 1].f04 = f04;
            ent[k + 1].f08 = f08 + ((k + 1) << 4);
            ent[k + 1].f0C = f0C + ((k + 1) << 4);
            ent[k + 2].f10 = t;
            ent[k + 2].id = id;
            ent[k + 2].f00 = f00;
            ent[k + 2].f04 = f04;
            ent[k + 2].f08 = f08 + ((k + 2) << 4);
            ent[k + 2].f0C = f0C + ((k + 2) << 4);
        }
        if (ent == D_800EDBE0[0]) {
            D_8007FF98 += 2;
            util_copy_bytes(spr, D_8007A818 + D_80079E64 * 0x2B50 + D_8007FF98 * 0x70, 0x70);
            util_copy_bytes(D_8007A5D8 + D_80079E64 * 0x1C0, D_8007A888 + D_80079E64 * 0x2B50 + D_8007FF98 * 0x70, 0x70);
            x0 = ent->f00;
            SPR(D_8007FF98 - 2)->u0 = x0;
            y0 = ent->f08;
            SPR(D_8007FF98 - 2)->v3 = (y0 + 0xF) & 0xFF;
            SPR(D_8007FF98 - 2)->u3 = (x0 - 1) & 0xFF;
            SPR(D_8007FF98 - 2)->v1 = y0 & 0xFF;
            SPR(D_8007FF98 - 2)->v0 = y0 & 0xFF;
            SPR(D_8007FF98 - 2)->u1 = (x0 - 1) & 0xFF;
            SPR(D_8007FF98 - 2)->u2 = x0 & 0xFF;
            SPR(D_8007FF98 - 2)->v2 = (y0 + 0xF) & 0xFF;
            x1 = ent->f04;
            SPR(D_8007FF98 - 1)->u0 = x1;
            y1 = ent->f0C;
            SPR(D_8007FF98 - 1)->v3 = (y1 + 0xF) & 0xFF;
            SPR(D_8007FF98 - 1)->u3 = (x1 - 1) & 0xFF;
            SPR(D_8007FF98 - 1)->v1 = y1 & 0xFF;
            SPR(D_8007FF98 - 1)->v0 = y1 & 0xFF;
            SPR(D_8007FF98 - 1)->u1 = (x1 - 1) & 0xFF;
            SPR(D_8007FF98 - 1)->u2 = x1 & 0xFF;
            SPR(D_8007FF98 - 1)->v2 = (y1 + 0xF) & 0xFF;
        }
    }
    D_80079F08 = 0;
}

/* pad handler for the main card list */
void mc_handle_pad_file_list(pad)
    int pad;
{
    int unused[2];
    if (D_80079F08 != 0)
        return;
    if (pad & 0xF000F0) {
        D_80066BF0 = obj_get_selected_id() % 10;
        if (obj_pop_selection() < 0) {
            obj_push_selection();
            if (obj_select(0x1E) != -1) {
                mc_select_entry(0x1E);
                ptr_set_bounds_card1_list();
            } else if (obj_select(0x3C) != -1) {
                mc_select_entry(0x3C);
                ptr_set_bounds_card2_list();
            } else {
                while (obj_pop_selection() != -1)
                    ;
            }
        } else {
            mc_refresh_cursor(0);
            ptr_set_bounds_center_panel();
            while (obj_pop_selection() != -1)
                ;
        }
    } else if (pad & 0x50005000) {
        obj_navigate_keys();
    } else if ((pad & 0x80008) && (pad & 0x20002) && (pad & 0x40004)) {
        if (pad & 0x10001) {
            if (func_8005AAB0(D_8007A178, D_80066B00, 5) == 0 || func_8005AAB0(D_8007A178, D_80066B08, 5) == 0) {
                if (func_8005AAC0(D_8007A178) == 0)
                    return;
                mc_close_card_events();
                menu_setup_screen(1);
            }
        }
    }
}

/* initialise the card screen (full init when mode == 0) */
void mc_init_screen(mode)
    int mode;
{
    
    D_80079E64 = 0;
    if (mode == 0) {
        D_8007A1C0 = 0;
        D_80079F08 = 1;
        D_80079F10 = -1;
        D_80079F0C = -1;
        D_80079F14 = -1;
        D_8007A174 = 0;
        D_8007FF98 = 0;
        D_8007A8E8 = 0;
        D_80083BA8 = 0;
        D_8007A16C = 0;
        D_8007A170 = 0;
        util_clear_bytes(D_800EDBE0, 0xB80);
        util_clear_bytes(D_8007A178, 0x40);
        {
        int i;
        for (i = 0; i < 2; i++) {
            D_800F0EC0[i].f00 = 0;
            D_800F0EC0[i].f04 = 1;
            D_800F0EC0[i].f08 = 0;
            D_800F0EC0[i].f0C = 0;
            D_800F0EC0[i].f10 = 1;
            D_8007A1B8[i] = 0;
            D_8007A208[i] = 0;
        }
        }
        cdp_noop();
        func_8005AAD0();
        D_80083BAC = func_8005AA10(0xF4000001, 4, 0x2000, 0);
        D_8007A160 = func_8005AA10(0xF4000001, 0x8000, 0x2000, 0);
        D_8007A164 = func_8005AA10(0xF4000001, 0x100, 0x2000, 0);
        D_8007A168 = func_8005AA10(0xF4000001, 0x200, 0x2000, 0);
        func_8005AA20(D_80083BAC);
        func_8005AA20(D_8007A160);
        func_8005AA20(D_8007A164);
        func_8005AA20(D_8007A168);
        func_8005AA50();
    }
    if (mode != 0)
        D_80066BF0 = 7;
    else
        D_80066BF0 = 0;
    D_80066BE8 = 3;
    if (vram_alloc_rects(0x40, 0x100, 0x10, 1, &D_800F0EE8[mode], &D_800F0EF8[mode]) != 0) {
        vram_mark_pixel_rect(&D_800F0EE8[mode]);
        vram_mark_clut_rect(&D_800F0EF8[mode]);
    }
    if (D_800F0EF8 != &D_800F0EF8[mode]) {
        func_8005AAE0(D_80066B10);
        return;
    }
    func_8005AAE0(D_80066B20);
}

/* pad handler for the file selection cursor */
void mc_handle_pad_cursor(pad)
    int pad;
{
    int sel;
    int i;
    int base;
    int n;

    sel = obj_get_selected_id();
    if (pad & 0x40004000) {
        do {
            sel--;
            if (sel == 0x1D) {
                sel++;
                break;
            } else if (sel == 0x3B) {
                sel++;
                break;
            }
        } while (obj_select(sel) < 0);
        mc_refresh_cursor(1);
        mc_select_entry(sel);
    } else if (pad & 0x10001000) {
        sel++;
        if (obj_select(sel) < 0)
            sel--;
        mc_refresh_cursor(1);
        mc_select_entry(sel);
    } else if (pad & 0x09000900) {
        n = obj_pop_selection(pad);
        if (n < 0)
            n = 4;
        obj_select(n % 10);
        while (obj_pop_selection() != -1)
            ;
        D_80066BF0 = 0;
        mc_refresh_cursor(0);
        ptr_set_bounds_center_panel();
    } else if (pad & 0xF000F0) {
        D_80066BEC = obj_get_selected_id(pad);
        sel = obj_pop_selection();
        if (sel < 0) {
            obj_push_selection();
            obj_select(D_80066BE8);
        } else {
            if (sel == 5) {
                for (i = 0; i != 0xF; i++) {
                    base = D_80066BEC < 0x3C ? 0x1E : 0x3C;
                    obj_select(base + i);
                    obj_push_selection();
                }
            }
            D_8007A1C0 = 1;
            ptr_set_bounds_confirm_dialog();
        }
    } else if (pad & 0x80008000) {
        if (sel >= 0x3C && obj_select(0x1E) >= 0) {
            mc_refresh_cursor(1);
            mc_select_entry(0x1E);
            ptr_set_bounds_card1_list();
        }
    } else if (pad & 0x20002000) {
        if (sel < 0x3C && obj_select(0x3C) >= 0) {
            mc_refresh_cursor(1);
            mc_select_entry(0x3C);
            ptr_set_bounds_card2_list();
        }
    }
}

/* read the first sector of a file ("bu00:..." path) */
int mc_read_file_header(path, buf)
    char *path;
    void *buf;
{
    int fd;

    fd = func_8005AAF0(path, 3);
    if (fd == -1)
        return -1;
    if (func_8005AB00(fd, buf, 0x200) != 0x200) {
        func_8005AB10(fd);
        return -1;
    }
    func_8005AB10(fd);
    return 0;
}

/* NON_MATCHING: same code shape and size as the ROM (spr computed before the icons test, as in the ROM), but our frame is 16 bytes bigger (ROM 160: two fewer local slots; removing any one local gives 160 or 168 but they are all needed) and cs/spr/k land in $s4/$s5/$s6 where the ROM has spr $s4, cs $s5, k $s6 (spr outranks cs here) */
/* open the icon animation sprites of a file in the list */
void mc_create_icon_sprites(slot, x0, blkno)
    int slot, x0, blkno;
{
    struct {
        int a, b, c;
        int d, e, f, g;
        int h, i, j, k;
        int mode;
        int z;
        void (*cb)();
        int color;
    } menu;
    CardSlot *cs;
    CardBlock *blk;
    Spr *spr;
    Pt *pos;
    int win, n, k, w;

    menu.a = slot + 3;
    menu.b = x0 + blkno;
    menu.c = 0;
    menu.d = 0x140;
    menu.e = 0x140;
    menu.f = 0x32;
    menu.g = 0x32;
    menu.h = 0;
    menu.i = 0;
    menu.j = 0;
    menu.k = 0;
    menu.mode = 2;
    menu.z = 0;
    menu.cb = mc_handle_pad_cursor;
    menu.color = 0xF9F0F9F0;
    blk = (CardBlock *)(D_8007FFA8 + slot * 0x1E00 + (blkno << 9));
    cs = &D_800F0EC0[slot];
    k = 0;
    w = blk->nblk - 0x10;
    spr = &D_800EE760[slot][cs->f08];
    if (blk->icons > 0) {
        do {
            pos = &D_80066BF4[slot][cs->f00];
            n = 1;
            spr_set_position(spr, pos->x + 0x19, pos->y + 0x19);
            win = obj_create_from_sprite(&menu, spr);
            if (w >= 2) {
                Spr *s = spr + 1;
                do {
                    obj_add_anim_frame(win, s);
                    n++;
                    s++;
                } while (n != w);
            }
            k++;
            cs->f00++;
        } while (k < blk->icons);
    }
}

void mc_stub_a(void)
{
}

void mc_remove_card_entry_objects(base)
    int base;
{
    int i;

    i = 0;
    do {
        obj_remove_by_id(base + i);
        i++;
    } while (i != 0xF);
}

void mc_remove_entry_objects_from(card, start)
    int card, start;
{
    int end;
    int i;

    if (card == 0)
        end = 0x2D;
    else
        end = 0x4B;
    for (i = start; i < end; i++)
        obj_remove_by_id(i);
}

/* remove the entry of the file matching D_8007A1C8 from card `card`'s list */
void mc_remove_file_from_list(card)
    int card;
{
    int i, j;

    for (i = 1; i != 0x10; i++) {
        if (func_8005A940(D_8007A1C8, D_800EDBE0[card][i].name) == 0) {
            for (j = i; j < 0xF; j++)
                util_copy_bytes(&D_800EDBE0[card][j + 1], &D_800EDBE0[card][j], 0x5C);
            util_clear_bytes(D_800EE144 + card * 0x5C0, 0x5C);
            return;
        }
    }
}

int mc_check_name_free(name, card)
    char *name;
    int card;
{
    int i;

    for (i = 1; i != 0x10; i++) {
        if (func_8005A940(name, D_800EDBE0[card][i].name) == 0)
            return -1;
    }
    return 0;
}

/* render a text label into a texture and create its sprite; returns the sprite index */
#define CUR_SPR (D_8007A568 + D_80079E64 * 0x1C0 + D_8007A8E8 * 0x70)

int mc_render_label_sprite(tex, text, x)
    char *tex, *text;
    int x;
{
    util_clear_bytes(tex, 0x8040);
    font_render_string(text, tex, 0, 0, 0, 0, 0xFFFF, 0, 1);
    if (D_8007A8E8 < 2) {
        D_8007A8E8 = D_8007A8E8;
        vram_free_pixel_rect(&D_800F0EE8[D_8007A8E8]);
        vram_free_pixel_rect(&D_800F0EF8[D_8007A8E8]);
        spr_init_from_tim(CUR_SPR, tex, 1);
        spr_set_position(CUR_SPR, (x << 8) - 0x540, 0x19B);
        spr_set_size(CUR_SPR, 0x100, 0x20);
        spr_set_shade_tex(CUR_SPR, 1);
        spr_set_depth(CUR_SPR, 2);
    }
    return D_8007A8E8++;
}

void mc_refresh_cursor(mode)
    int mode;
{
    if (mode == 0)
        mc_select_entry();
}


/* NON_MATCHING: 517/518 instructions but registers differ: first/second are spilled instead of
 * living in s1/s2 (we CSE first*0x70 into a temp that outranks `first`). Typing the template
 * sprites as `extern Spr D_8007A568[][4]` with TPL(n) = &D_8007A568[D_80079E64][n] and dropping
 * the `v` local puts first/second in $s1/$s2 as in the ROM (E64 $s3, cur $s4) but the function
 * grows to ~525 instructions and the frame is 128 vs 160 (ROM has ~8 more local words: card at
 * 0x98, rect at 0x70, list at 0x40), so it is not applied */
/* move the cursor to entry `sel` of the file list and update the highlighted sprites */
void mc_select_entry(sel)
    int sel;
{
    short rect[4];
    int card, cardi;
    int first, second;
    int idx;
    SaveEnt *list, *cur;
    int i;
    int v;
    int x, y, u, w;

    if (sel == 0) {
        card = 1;
        cardi = 0;
        idx = 0;
        first = 0;
        second = 1;
        list = D_800EDBE0[0];
        cur = D_800EDBE0[0];
    } else if (sel == 1) {
        card = 0;
        cardi = 1;
        idx = 0;
        first = 2;
        second = 3;
        list = D_800EDBE0[1];
        cur = D_800EDBE0[1];
    } else {
        cardi = 1;
        if (sel < 0x3C) {
            cardi = 0;
            card = 1;
            idx = sel - 0x1D;
        } else {
            card = 0;
            idx = sel - 0x3B;
        }
        list = D_800EDBE0[cardi];
        cur = &list[idx];
        v = cur->f10;
        first = (v >> 8) & 0xFF;
        second = v & 0xFF;
        if (first == 0 && second == 0) {
            first = 0;
            second = 1;
        }
    }
    if (D_80083BA8 != cur->id) {
        rect[0] = SPR(D_8007FF98 - 2)->r1.x;
        rect[1] = SPR(D_8007FF98 - 2)->r1.y;
        rect[2] = SPR(D_8007FF98 - 2)->r1.w;
        rect[3] = SPR(D_8007FF98 - 2)->r1.h;
        vram_free_pixel_rect(rect);
        rect[0] = SPR(D_8007FF98 - 2)->r0.x;
        rect[1] = SPR(D_8007FF98 - 2)->r0.y;
        rect[2] = SPR(D_8007FF98 - 2)->r0.w;
        rect[3] = SPR(D_8007FF98 - 2)->r0.h;
        vram_free_clut_rect(rect);
        spr_init_from_tim(TPL(first), first * 0x8040 + 0x80166000, 1);
        spr_set_position(TPL(first), 0xC0, 0x19B);
        spr_set_size(TPL(first), 0x100, 0x20);
        spr_set_shade_tex(TPL(first), 1);
        rect[0] = SPR(D_8007FF98 - 1)->r1.x;
        rect[1] = SPR(D_8007FF98 - 1)->r1.y;
        rect[2] = SPR(D_8007FF98 - 1)->r1.w;
        rect[3] = SPR(D_8007FF98 - 1)->r1.h;
        vram_free_pixel_rect(rect);
        rect[0] = SPR(D_8007FF98 - 1)->r0.x;
        rect[1] = SPR(D_8007FF98 - 1)->r0.y;
        rect[2] = SPR(D_8007FF98 - 1)->r0.w;
        rect[3] = SPR(D_8007FF98 - 1)->r0.h;
        vram_free_clut_rect(rect);
        spr_init_from_tim(TPL(second), second * 0x8040 + 0x80166000, 1);
        spr_set_position(TPL(second), 0x1C0, 0x19B);
        spr_set_size(TPL(second), 0x100, 0x20);
        spr_set_shade_tex(TPL(second), 1);
        if (D_80083BA8 == list->id) {
            x = list->f08;
            y = list->f0C;
        } else {
            x = D_800EDBE0[card][0].f08;
            y = D_800EDBE0[card][0].f0C;
        }
        for (i = 0; i < 16; i++) {
            if (D_80083BA8 != D_800EDBE0[cardi][i].id) {
                D_800EDBE0[cardi][i].f00 = TPL(first)->u0;
                D_800EDBE0[cardi][i].f04 = TPL(second)->u0;
                D_800EDBE0[cardi][i].f08 = TPL(first)->v0 + (D_800EDBE0[cardi][i].f08 - x);
                D_800EDBE0[cardi][i].f0C = TPL(second)->v0 + (D_800EDBE0[cardi][i].f0C - y);
            }
        }
        D_80083BA8 = cur->id;
    }
    util_copy_bytes_b(TPL(first), D_8007A818 + D_80079E64 * 0x2B50 + D_8007FF98 * 0x70, 0x70);
    util_copy_bytes_b(TPL(second), D_8007A888 + D_80079E64 * 0x2B50 + D_8007FF98 * 0x70, 0x70);
    SPR(D_8007FF98 - 2)->u0 = SPR(D_8007FF98 - 2)->u2 = cur->f00;
    SPR(D_8007FF98 - 1)->u0 = SPR(D_8007FF98 - 1)->u2 = cur->f04;
    SPR(D_8007FF98 - 2)->u1 = SPR(D_8007FF98 - 2)->u3 = cur->f00 + 0xFF;
    SPR(D_8007FF98 - 2)->v0 = SPR(D_8007FF98 - 2)->v1 = cur->f08;
    SPR(D_8007FF98 - 2)->v2 = SPR(D_8007FF98 - 2)->v3 = cur->f08 + 0xF;
    SPR(D_8007FF98 - 1)->v0 = SPR(D_8007FF98 - 1)->v1 = cur->f0C;
    SPR(D_8007FF98 - 1)->v2 = SPR(D_8007FF98 - 1)->v3 = cur->f0C + 0xF;
    SPR(D_8007FF98 - 1)->u1 = SPR(D_8007FF98 - 1)->u3 = cur->f04 + 0xFF;
}

/* NON_MATCHING: same logic and frame as the ROM, but uopt allocates $s1 (name, -1, &D_8007A558) where the ROM keeps name/nblk in memory and uses only $s0 (364 vs 339 instructions). The ROM also routes every `D_80066B30 = 0` / `D_80066B34 = 0` through the promoted global's temp ($v1/$a3: `addu $v1,$zero; sw $v1`), ours stores $zero; for(;;){ if (f() != -1) break; ... } loops drop the $s1 -1 but give a different loop shape */
/* copy a file between the cards: name != NULL opens source and creates the destination and reads the first
   0x80-byte header; later calls (name == NULL) copy one 0x80-byte sector per call, alternating read and write */
int mc_copy_file_step(slot, name, nblk)
    int slot;
    char *name;
    int nblk;
{
    char dst[0x40];
    char tmp[0x40];
    char path[8];
    int retry;
    int fd;

    retry = 0;
    if (name != NULL) {
        if (slot == 0) {
            func_8005AA60(path, D_80066B38);
            func_8005AA60(D_8007A558, D_80066B40);
        } else {
            func_8005AA60(path, D_80066B48);
            func_8005AA60(D_8007A558, D_80066B50);
        }
        func_8005AA60(dst, path);
        func_8005AA60(D_8007A518, D_8007A558);
        func_8005AA60(tmp, D_8007A558);
        func_8005AA90(dst, name);
        func_8005AA90(D_8007A518, name);
        func_8005AA90(tmp, D_80066B58);
        func_8005AA60(D_8007A1C8, name);
        fd = func_8005AAF0(dst, 1);
        if (fd == -1) {
            D_80066B30 = 0;
            return -1;
        }
        D_80066B30 = fd;
        while (func_8005AB00(D_80066B30, D_8007A210, 0x80) == -1) {
            retry++;
            if (retry >= 10) {
                func_8005AB10(D_80066B30);
                D_80066B30 = 0;
                return -1;
            }
        }
        retry = 0;
        D_8007A213 = nblk;
        func_8005AAE0(tmp);
        fd = func_8005AAF0(tmp, (D_8007A213 << 16) | 0x200);
        if (fd == -1) {
            D_80066B34 = fd;
            func_8005AB10(D_80066B30);
            D_80066B30 = 0;
            return -1;
        }
        D_80066B34 = fd;
        func_8005AB10(fd);
        fd = func_8005AAF0(tmp, 2);
        if (fd == -1) {
            D_80066B34 = fd;
            func_8005AB10(D_80066B30);
            D_80066B30 = 0;
            func_8005AAE0(tmp);
            return -1;
        }
        D_80066B34 = fd;
        while (func_8005AB20(D_80066B34, D_8007A210, 0x80, D_80066B34) == -1) {
            retry++;
            if (retry >= 10) {
                func_8005AB10(D_80066B30);
                func_8005AB10(D_80066B34);
                D_80066B30 = 0;
                D_80066B34 = 0;
                func_8005AAE0(tmp);
                return -1;
            }
        }
        D_8007A490 = 0;
        D_8007A494 = 0x80;
        return 0x80;
    }
    if (D_80066B30 != 0) {
        if (D_8007A490 == 0) {
            while (func_8005AB00(D_80066B30, D_8007A498, 0x80) != 0x80) {
                retry++;
                if (retry >= 10) {
                    func_8005AB10(D_80066B34);
                    func_8005AB10(D_80066B30);
                    D_80066B30 = 0;
                    D_80066B34 = 0;
                    func_8005AA60(tmp, D_8007A558);
                    func_8005AA90(tmp, D_80066B64);
                    func_8005AAE0(tmp);
                    return -1;
                }
            }
            D_8007A490 = 1;
            return 0;
        }
        while (func_8005AB20(D_80066B34, D_8007A498, 0x80, D_80066B34) != 0x80) {
            retry++;
            if (retry >= 10) {
                func_8005AB10(D_80066B34);
                func_8005AB10(D_80066B30);
                D_80066B30 = 0;
                D_80066B34 = 0;
                func_8005AA60(tmp, D_8007A558);
                func_8005AA90(tmp, D_80066B70);
                func_8005AAE0(tmp);
                return -1;
            }
        }
        D_8007A490 = 0;
        D_8007A494 += 0x80;
        if (D_8007A494 >= (D_8007A213 << 13)) {
            func_8005AB10(D_80066B34);
            func_8005AB10(D_80066B30);
            D_80066B30 = 0;
            D_80066B34 = 0;
            func_8005AA60(tmp, D_8007A558);
            func_8005AA90(tmp, D_80066B7C);
            func_8005AB30(tmp, D_8007A518);
            return D_8007A213;
        }
        if (D_8007A494 % 8192 == 0)
            D_80079F14 = -1;
        return 0;
    }
    return 0;
}

/* continue a pending copy */
void mc_continue_copy(void)
{
    int r;
    int card;

    if (D_80079F10 != -1) {
        if (D_80079F14 != -1) {
            r = mc_copy_file_step(0, NULL, 0);
            if (D_80079F10 < 0x3C)
                card = 0;
            else
                card = 1;
            if (r == -1) {
                mc_remove_entry_objects_from(card, D_80079F10);
                mc_remove_file_from_list(card);
                D_80079F0C = -1;
                D_80079F08 = 0;
                D_80079F14 = -1;
                D_80079F10 = -1;
                mc_refresh_cursor(0);
            } else if (r > 0) {
                D_8007A1B8[card] += r;
                D_8007FFA0[card] += 1;
                D_80079F14 = -1;
                D_80079F10 = -1;
                if (D_80079F0C == -1) {
                    D_80079F08 = 0;
                    mc_refresh_cursor(0);
                }
            }
        }
    }
}

/* delete the selected file */
void mc_delete_selected_file(void)
{
    int idx, card, i;
    char path[0x40];

    if (D_80066BEC < 0x3C) {
        card = 0;
        idx = D_80066BEC - 0x1E;
        func_8005AA60(path, D_80066B88);
        func_8005AA90(path, D_800EDBE0[0][idx + 1].name);
    } else {
        card = 1;
        idx = D_80066BEC - 0x3C;
        func_8005AA60(path, D_80066B90);
        func_8005AA90(path, D_800EDBE0[1][idx + 1].name);
    }
    if (func_8005AAE0(path) != -1) {
        func_8005AA60(D_8007A178, path);
        D_8007A1B8[card] -= D_800EDBE0[card][idx + 1].blocks;
        for (i = idx; i < 0xE; i++)
            util_copy_bytes(&D_800EDBE0[card][i + 2], &D_800EDBE0[card][i + 1], 0x5C);
        util_clear_bytes(D_800EE144 + card * 0x5C0, 0x5C);
        obj_set_flags(D_80066BEC, 0x10);
        D_80066BEC = 0;
        mc_refresh_cursor(0);
        D_8007FFA0[card] -= 1;
        D_80079F08 = 1;
    }
}

typedef struct {
    int sx, sy;     /* start */
    int dx, dy;     /* destination */
    int vx, vy;     /* step per frame */
} IconAnim;

extern IconAnim D_800ED2E0[];

/* copy: look for a free slot on the other card */
void mc_start_copy_file(void)
{
    int src, dst;
    int idx, base;
    int i, off;
    int file;
    int a;
    char path[0x40];
    int v;
    int k;
    Pt *p;

    util_clear_bytes(D_8007A178, 0x40);
    if (D_80066BEC < 0x3C) {
        src = 0;
        dst = 1;
        idx = D_80066BEC - 0x1E;
        if (mc_check_name_free(D_800EDBE0[0][idx + 1].name, 1) == -1)
            return;
        func_8005AA60(path, D_800EDBE0[0][idx + 1].name);
        base = 0x3C;
    } else {
        src = 1;
        dst = 0;
        idx = D_80066BEC - 0x3C;
        if (mc_check_name_free(D_800EDBE0[1][idx + 1].name, 0) == -1)
            return;
        func_8005AA60(path, D_800EDBE0[1][idx + 1].name);
        base = 0x1E;
    }
    if (D_8007A1B8[dst] + D_800EDBE0[src][idx + 1].blocks >= 0x10)
        return;
    for (i = 0, off = 0; i != 0xF; i++) {
        v = obj_count_by_id(base + i);
        if (v == 0)
            break;
        off += v;
    }
    if (i == 0xF)
        return;
    util_copy_bytes(&D_800EDBE0[src][idx + 1], &D_800EDBE0[dst][i + 1], 0x5C);
    file = obj_duplicate_group(D_80066BEC, i);
    for (k = 0; k < obj_count_by_id_alt(file); k++) {
        a = obj_find_nth_slot_by_id(file, k);
        p = &D_80066BF4[dst][off + k];
        D_800ED2E0[a].dx = p->x + 0x19;
        D_800ED2E0[a].dy = p->y + 0x19;
        v = (func_8005A9F0(D_800ED2E0[a].dx - D_800ED2E0[a].sx) +
             func_8005A9F0(D_800ED2E0[a].dy - D_800ED2E0[a].sy)) / 128 + 1;
        if (D_800ED2E0[a].dx > D_800ED2E0[a].sx)
            D_800ED2E0[a].vx = v;
        else
            D_800ED2E0[a].vx = -v;
        if (D_800ED2E0[a].dy > D_800ED2E0[a].sy)
            D_800ED2E0[a].vy = v;
        else
            D_800ED2E0[a].vy = -v;
    }
    obj_set_flags(file, 0x20);
    D_80079F08 = 1;
    D_80066BEC = 0;
}

/* copy every file that fits on the other card */
void mc_start_copy_all(void)
{
    /* the original frame has 4 dead words between these (and 0x2C bytes below):
       unused locals of the compiled-out code, kept to reproduce the frame/slot layout */
    int idx;
    int unused1[2];
    int src;
    int dst;
    int unused2;
    int base_src;
    int size;
    int base_dst;
    int i, off;
    int file;
    int a, v, k;
    Pt *p;
    int unused3[11];

    size = 0;
    util_clear_bytes(D_8007A178, 0x40);
    if (D_80066BEC < 0x3C) {
        src = 0;
        dst = 1;
        base_dst = 0x3C;
        base_src = 0x1E;
    } else {
        dst = 0;
        src = 1;
        base_src = 0x3C;
        base_dst = 0x1E;
    }
    for (idx = 0; idx < 0xF; idx++) {
        if (obj_find_slot_by_id(base_src + idx) == -1)
            continue;
        if (mc_check_name_free(D_800EDBE0[src][idx + 1].name, dst) == -1)
            continue;
        for (i = 0, off = 0; i != 0xF; i++) {
            int n = obj_count_by_id(base_dst + i);
            if (n == 0)
                break;
            off += n;
        }
        if (i == 0xF)
            break;
        size += D_800EDBE0[src][idx + 1].blocks;
    }
    if (D_8007A1B8[dst] + size < 0x10) {
        for (idx = 0; idx < 0xF; idx++) {
            if (obj_find_slot_by_id(base_src + idx) == -1)
                continue;
            if (mc_check_name_free(D_800EDBE0[src][idx + 1].name, dst) == -1)
                continue;
            for (i = 0, off = 0; i != 0xF; i++) {
                int n = obj_count_by_id(base_dst + i);
                if (n == 0)
                    break;
                off += n;
            }
            if (i == 0xF)
                break;
            util_copy_bytes(&D_800EDBE0[src][idx + 1], &D_800EDBE0[dst][i + 1], 0x5C);
            file = obj_duplicate_group(base_src + idx, i);
            if (file == -1)
                continue;
            for (k = 0; k < obj_count_by_id_alt(file); k++) {
                a = obj_find_nth_slot_by_id(file, k);
                p = &D_80066BF4[dst][off + k];
                D_800ED2E0[a].dx = p->x + 0x19;
                D_800ED2E0[a].dy = p->y + 0x19;
                v = (func_8005A9F0(D_800ED2E0[a].dx - D_800ED2E0[a].sx) +
                     func_8005A9F0(D_800ED2E0[a].dy - D_800ED2E0[a].sy)) / 128 + 1;
                if (D_800ED2E0[a].dx > D_800ED2E0[a].sx)
                    D_800ED2E0[a].vx = v;
                else
                    D_800ED2E0[a].vx = -v;
                if (D_800ED2E0[a].dy > D_800ED2E0[a].sy)
                    D_800ED2E0[a].vy = v;
                else
                    D_800ED2E0[a].vy = -v;
            }
            obj_set_flags(file, 0x20);
            D_80079F08 = 1;
        }
        D_80066BEC = 0;
    }
}

/* poll the card event state; returns -1 (no card), 1 (new card), -2 (swapped), 0 (ok) */
int mc_poll_card_event(slot)
    int slot;
{
    int r;
    int period;
    int ev;
    int unused[3];

    if (slot == 0) {
        ev = 0;
        period = 0x1E;
    } else {
        ev = 0x10;
        period = 0x3C;
    }
    r = mc_get_card_status(ev);
    if (r == 0 && D_8007A208[slot] == -1) {
        r = 1;
        D_8007A208[slot] = 0;
    } else {
        D_8007A208[slot] = r;
    }
    if (r == -1) {
        if (D_8007FFA0[slot] != 0) {
            spr_set_depth(obj_get_sprite(0xA, slot), 0x3FE);
            spr_set_depth(obj_get_sprite(0xB), 0x3FE);
            spr_set_depth(obj_get_sprite(0x6E), 0x3FE);
            spr_set_depth(obj_get_sprite(0x6F), 0x3FE);
            spr_set_depth(obj_get_sprite(0xC), 0x3FE);
            spr_set_depth(obj_get_sprite(0xD), 0x3FE);
            spr_set_depth(obj_get_sprite(0x11), 0x3FE);
            spr_set_depth(obj_get_sprite(0x12), 0x3FE);
            spr_set_depth(obj_get_sprite(0x13), 0x3FE);
            spr_set_depth(D_800E86E8 + D_80079E64 * 0x1C00, 0x3FE);
            spr_set_depth(obj_get_sprite(4), 4);
            spr_set_depth(obj_get_sprite(5), 5);
            mc_remove_card_entry_objects(period);
            while (obj_pop_selection() != -1)
                ;
            obj_select(D_80066BE8);
            ptr_set_bounds_center_panel();
            D_80066BEC = 0;
            mc_refresh_cursor(0);
            D_8007FFA0[slot] = 0;
            D_8007A1B8[slot] = 0;
            D_80079F08 = 0;
        }
        return -1;
    }
    if (r == 1) {
        D_80066BEC = 0;
        mc_close_card_events(r, slot);
        func_8004F364(D_8005AE5C + 0x70, 0x400);
        menu_setup_screen(1);
        D_8007A8EC = 1;
        return -2;
    }
    return 0;
}

int mc_get_card_status(ev)
    int ev;
{
    func_8005AB40();
    if (func_8005AB50(ev) == 0)
        return -1;
    return D_80066B98[mc_wait_card_event()];
}

/* wait for one of the four card events (ready / error / no card / new card) */
int mc_wait_card_event(void)
{
    while (1) {
        if (func_8005AA40(D_80083BAC) == 1) {
            mc_clear_card_events();
            return 0;
        }
        if (func_8005AA40(D_8007A160) == 1) {
            mc_clear_card_events();
            return 1;
        }
        if (func_8005AA40(D_8007A164) == 1) {
            mc_clear_card_events();
            return 2;
        }
        if (func_8005AA40(D_8007A168) == 1) {
            mc_clear_card_events();
            return 3;
        }
    }
}

void mc_clear_card_events(void)
{
    func_8005AB60(0xF4000001, 4);
    func_8005AB60(0xF4000001, 0x8000);
    func_8005AB60(0xF4000001, 0x100);
    func_8005AB60(0xF4000001, 0x200);
}

void mc_stub_b(void)
{
}

void mc_close_card_events(void)
{
    func_8005AAD0();
    func_8005AB70(D_80083BAC);
    func_8005AB70(D_8007A160);
    func_8005AB70(D_8007A164);
    func_8005AB70(D_8007A168);
    func_8005AA50();
}
