/*
 * shell: mc_select_entry, memcard.c's cursor function (all shells but the European ones). Its own
 * file so memcard.c can include it where each shell defines it: v4.0J moved it to the end of the
 * file.
 */
/* NON_MATCHING: 516 instructions for 518 (18 edits, 24 register differences on 5501).
 * What got it here (from 408/246): the template sprites typed as a 2D array (first/second stay
 * in $s1/$s2); no `list`/`cur` pointers, the entry is mc_dir_entries[cardi][idx] everywhere (uopt
 * keeps its address in $s4 and &mc_dir_entries[cardi] in the frame); the loop's two differences in
 * variables of their own; the last block's four fields read into variables before the stores (the
 * two u positions `unsigned`: that gives their $v1/$a3); the
 * unused arrays give the ROM's frame layout.
 * Left: in the two constant branches the &mc_dir_entries[cardi] temporary is stored before the
 * other assignments (the ROM: after `second`), the loop stores f00 one instruction early, and in
 * the last block the `u + 0xFF` values are stored without the ROM's `andi` (with `int` there
 * the andi appears but the registers and two loads differ) and in another order. Tried: explicit
 * list/cur assignments at the end of the branches (dead code, no change), reusing other variables
 * in the last block, line joins and chain direction there */
/* the template sprites of entry icon `n`, typed as the array they are */
#define TPLS(n) (&((Spr (*)[4])mc_template_sprites)[disp_buffer_index][n])
/* the entry the cursor is moving to */
#define CUR (mc_dir_entries[cardi][idx])

/* move the cursor to entry `sel` of the file list and update the highlighted sprites */
void mc_select_entry(sel)
    int sel;
{
    int cardi;
    int card;
    int spare[8];               /* (unused, but in the frame) */
    short rect[4];
    int first, second;
    int idx;
    int i;
    int base1, base2;           /* the first entry's two v positions */
    int vpos1, vpos2;
    unsigned upos1, upos2;

    if (sel == 0) {
        cardi = 0;
        first = 0;
        second = 1;
        card = 1;
        idx = 0;
    } else if (sel == 1) {
        cardi = 1;
        first = 2;
        second = 3;
        card = 0;
        idx = 0;
    } else {
        if (sel < 0x3C) {
            card = 1;
            cardi = 0;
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
        spr_init_from_tim(TPLS(first), first * 0x8040 + 0x80166000, 1);
#if defined(SHELL_V41ON) && !defined(SHELL_PSONE)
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
        spr_init_from_tim(TPLS(second), second * 0x8040 + 0x80166000, 1);
#if defined(SHELL_V41ON) && !defined(SHELL_PSONE)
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
    SPR(mc_sprite_count - 2)->u2 = SPR(mc_sprite_count - 2)->u0 = upos1;
    SPR(mc_sprite_count - 1)->u2 = SPR(mc_sprite_count - 1)->u0 = upos2;
    SPR(mc_sprite_count - 2)->u3 = SPR(mc_sprite_count - 2)->u1 = upos1 + 0xFF;
    SPR(mc_sprite_count - 2)->v1 = SPR(mc_sprite_count - 2)->v0 = vpos1;
    SPR(mc_sprite_count - 2)->v3 = SPR(mc_sprite_count - 2)->v2 = vpos1 + 0xF;
    SPR(mc_sprite_count - 1)->v1 = SPR(mc_sprite_count - 1)->v0 = vpos2;
    SPR(mc_sprite_count - 1)->v3 = SPR(mc_sprite_count - 1)->v2 = vpos2 + 0xF;
    SPR(mc_sprite_count - 1)->u3 = SPR(mc_sprite_count - 1)->u1 = upos2 + 0xFF;
}
#undef CUR
#undef TPLS
