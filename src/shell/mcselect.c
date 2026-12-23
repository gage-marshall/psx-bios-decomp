/*
 * shell: mc_select_entry, memcard.c's cursor function (all shells but the European ones). Its own
 * file so memcard.c can include it where each shell defines it: v4.0J moved it to the end of the
 * file.
 */
/* What the match depends on: the template sprites typed as a 2D array (indexing them by bytes
 * makes uopt share n * 0x70 and spill first/second); no `list`/`cur` pointers, the entry is
 * mc_dir_entries[cardi][idx] everywhere; the last block reads the four fields before storing them,
 * in this order, with `unsigned` u positions; the unused locals give the ROM's frame. The `#line`
 * gives this included file line numbers the compiler counts (see the top of memcard.c): as1
 * schedules by them, so the two statements sharing the last line matter too. */
#ifdef SHELL_PSONE
/* NON_MATCHING: PS one builds (v4.3 to v4.5): 521 instructions as the ROM, 113 edits and 291
 * register differences. The ROM keeps only three values in s registers there (ours five): neither
 * disp_buffer_index nor &mc_dir_entries[cardi][idx] gets one. The other builds match. */
#endif
/* the template sprites of entry icon `n`, typed as the array they are */
#define TPLS(n) (&((Spr (*)[4])mc_template_sprites)[disp_buffer_index][n])
/* where the entry icons' TIMs were loaded */
#if defined(SHELL_V1X)
#define ICON_TIMS 0x80186000
#elif defined(SHELL_V4X)
#define ICON_TIMS 0x80167000
#else
#define ICON_TIMS 0x80166000
#endif
/* the entry the cursor is moving to */
#define CUR (mc_dir_entries[cardi][idx])

/* move the cursor to entry `sel` of the file list and update the highlighted sprites */
#line 3000 "memcard.c"
void mc_select_entry(sel)
    int sel;
{
    int cardi;
    int card;
    int i;
    int spare[7];               /* (unused, but in the frame) */
    short rect[4];
    int first, second;
    int idx;
#if !defined(SHELL_V1X) && !defined(SHELL_V41ON)
    int spare2;                 /* (v2.1 to v4.0: one more unused word) */
#endif
    int base1, base2;           /* the first entry's two v positions */
    int vpos1, vpos2;
    unsigned long upos1, upos2;

    if (sel == 0) {
        card = 1;
        cardi = 0;
        idx = 0;
        first = 0;
        second = 1;
    } else if (sel == 1) {
        card = 0;
        cardi = 1;
        idx = 0;
        first = 2;
        second = 3;
    } else {
        if (sel < 0x3C) {
            cardi = 0;
            card = 1;
            idx = sel - 0x1D;
        } else {
            cardi = 1;
            card = 0;
            idx = sel - 0x3B;
        }
        first = (CUR.f10 >> 8) & 0xFF;
        second = CUR.f10 & 0xFF;
        if (first == 0 && second == 0) {
            first = 0;
            second = 1;
        }
    }
    if (mc_cursor_entry_id != CUR.id) {
        rect[0] = SPR(mc_sprite_count - 2)->r1.x;
        rect[1] = SPR(mc_sprite_count - 2)->r1.y;
        rect[2] = SPR(mc_sprite_count - 2)->r1.w;
        rect[3] = SPR(mc_sprite_count - 2)->r1.h;
        vram_free_pixel_rect(rect);
        rect[0] = SPR(mc_sprite_count - 2)->r0.x;
        rect[1] = SPR(mc_sprite_count - 2)->r0.y;
        rect[2] = SPR(mc_sprite_count - 2)->r0.w;
        rect[3] = SPR(mc_sprite_count - 2)->r0.h;
        vram_free_clut_rect(rect);
        spr_init_from_tim(TPLS(first), first * 0x8040 + ICON_TIMS, 1);
#if defined(SHELL_PSONE)
        spr_set_position(TPLS(first), 0xC0 + 2, 0x196);
#elif defined(SHELL_V41ON)
        spr_set_position(TPLS(first), 0xC0, PAL_Y(0x19B));
#else
        spr_set_position(TPLS(first), 0xC0, 0x19B);
#endif
        spr_set_size(TPLS(first), 0x100, 0x20);
        spr_set_shade_tex(TPLS(first), 1);
        rect[0] = SPR(mc_sprite_count - 1)->r1.x;
        rect[1] = SPR(mc_sprite_count - 1)->r1.y;
        rect[2] = SPR(mc_sprite_count - 1)->r1.w;
        rect[3] = SPR(mc_sprite_count - 1)->r1.h;
        vram_free_pixel_rect(rect);
        rect[0] = SPR(mc_sprite_count - 1)->r0.x;
        rect[1] = SPR(mc_sprite_count - 1)->r0.y;
        rect[2] = SPR(mc_sprite_count - 1)->r0.w;
        rect[3] = SPR(mc_sprite_count - 1)->r0.h;
        vram_free_clut_rect(rect);
        spr_init_from_tim(TPLS(second), second * 0x8040 + ICON_TIMS, 1);
#if defined(SHELL_PSONE)
        spr_set_position(TPLS(second), 0x1C0 + 2, 0x196);
#elif defined(SHELL_V41ON)
        spr_set_position(TPLS(second), 0x1C0, PAL_Y(0x19B));
#else
        spr_set_position(TPLS(second), 0x1C0, 0x19B);
#endif
        spr_set_size(TPLS(second), 0x100, 0x20);
        spr_set_shade_tex(TPLS(second), 1);
        if (mc_cursor_entry_id == mc_dir_entries[cardi][0].id) {
            base1 = mc_dir_entries[cardi][0].f08;
            base2 = mc_dir_entries[cardi][0].f0C;
        } else {
            base1 = mc_dir_entries[card][0].f08;
            base2 = mc_dir_entries[card][0].f0C;
        }
        for (i = 0; i < 16; i++) {
            if (mc_cursor_entry_id != mc_dir_entries[cardi][i].id) {
                vpos1 = mc_dir_entries[cardi][i].f08 - base1;
                vpos2 = mc_dir_entries[cardi][i].f0C - base2;
                mc_dir_entries[cardi][i].f00 = TPLS(first)->u0;
                mc_dir_entries[cardi][i].f04 = TPLS(second)->u0;
                mc_dir_entries[cardi][i].f08 = TPLS(first)->v0 + vpos1;
                mc_dir_entries[cardi][i].f0C = TPLS(second)->v0 + vpos2;
            }
        }
        mc_cursor_entry_id = CUR.id;
    }
    util_copy_bytes_b(TPLS(first), mc_sprites_minus2 + disp_buffer_index * 0x2B50 + mc_sprite_count * 0x70, 0x70);
    util_copy_bytes_b(TPLS(second), mc_sprites_minus1 + disp_buffer_index * 0x2B50 + mc_sprite_count * 0x70, 0x70);
    upos1 = CUR.f00;
    upos2 = CUR.f04;
    vpos1 = CUR.f08;
    vpos2 = CUR.f0C;
    SPR(mc_sprite_count - 2)->v1 = SPR(mc_sprite_count - 2)->v0 = vpos1;
    SPR(mc_sprite_count - 1)->u2 = SPR(mc_sprite_count - 1)->u0 = upos2;
    SPR(mc_sprite_count - 2)->u3 = SPR(mc_sprite_count - 2)->u1 = (int)upos1 + 0xFF;
    SPR(mc_sprite_count - 2)->u2 = SPR(mc_sprite_count - 2)->u0 = upos1;
    SPR(mc_sprite_count - 2)->v3 = SPR(mc_sprite_count - 2)->v2 = vpos1 + 0xF;
    SPR(mc_sprite_count - 1)->v1 = SPR(mc_sprite_count - 1)->v0 = vpos2;
    SPR(mc_sprite_count - 1)->u3 = SPR(mc_sprite_count - 1)->u1 = (int)upos2 + 0xFF; SPR(mc_sprite_count - 1)->v3 = SPR(mc_sprite_count - 1)->v2 = vpos2 + 0xF;
}
#undef CUR
#undef TPLS
#undef ICON_TIMS
