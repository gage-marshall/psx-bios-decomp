/*
 * shell: mc_select_entry, memcard.c's cursor function (all shells but the European ones). Its own
 * file so memcard.c can include it where each shell defines it: v4.0J moved it to the end of the
 * file.
 */
/* NON_MATCHING: 517/518 instructions but registers differ: first/second are spilled instead of
 * living in s1/s2 (we CSE first*0x70 into a temp that outranks `first`). Typing the template
 * sprites as `extern Spr mc_template_sprites[][4]` with TPL(n) = &mc_template_sprites[disp_buffer_index][n] and dropping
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
        list = mc_dir_entries[0];
        cur = mc_dir_entries[0];
    } else if (sel == 1) {
        card = 0;
        cardi = 1;
        idx = 0;
        first = 2;
        second = 3;
        list = mc_dir_entries[1];
        cur = mc_dir_entries[1];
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
        list = mc_dir_entries[cardi];
        cur = &list[idx];
        v = cur->f10;
        first = (v >> 8) & 0xFF;
        second = v & 0xFF;
        if (first == 0 && second == 0) {
            first = 0;
            second = 1;
        }
    }
    if (mc_cursor_entry_id != cur->id) {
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
        spr_init_from_tim(TPL(first), first * 0x8040 + 0x80166000, 1);
#if defined(SHELL_V41ON) && !defined(SHELL_PSONE)
        spr_set_position(TPL(first), 0xC0, PAL_Y(0x19B));
#else
        spr_set_position(TPL(first), 0xC0, 0x19B);
#endif
        spr_set_size(TPL(first), 0x100, 0x20);
        spr_set_shade_tex(TPL(first), 1);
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
        spr_init_from_tim(TPL(second), second * 0x8040 + 0x80166000, 1);
#if defined(SHELL_V41ON) && !defined(SHELL_PSONE)
        spr_set_position(TPL(second), 0x1C0, PAL_Y(0x19B));
#else
        spr_set_position(TPL(second), 0x1C0, 0x19B);
#endif
        spr_set_size(TPL(second), 0x100, 0x20);
        spr_set_shade_tex(TPL(second), 1);
        if (mc_cursor_entry_id == list->id) {
            x = list->f08;
            y = list->f0C;
        } else {
            x = mc_dir_entries[card][0].f08;
            y = mc_dir_entries[card][0].f0C;
        }
        for (i = 0; i < 16; i++) {
            if (mc_cursor_entry_id != mc_dir_entries[cardi][i].id) {
                mc_dir_entries[cardi][i].f00 = TPL(first)->u0;
                mc_dir_entries[cardi][i].f04 = TPL(second)->u0;
                mc_dir_entries[cardi][i].f08 = TPL(first)->v0 + (mc_dir_entries[cardi][i].f08 - x);
                mc_dir_entries[cardi][i].f0C = TPL(second)->v0 + (mc_dir_entries[cardi][i].f0C - y);
            }
        }
        mc_cursor_entry_id = cur->id;
    }
    util_copy_bytes_b(TPL(first), mc_sprites_minus2 + disp_buffer_index * 0x2B50 + mc_sprite_count * 0x70, 0x70);
    util_copy_bytes_b(TPL(second), mc_sprites_minus1 + disp_buffer_index * 0x2B50 + mc_sprite_count * 0x70, 0x70);
    SPR(mc_sprite_count - 2)->u0 = SPR(mc_sprite_count - 2)->u2 = cur->f00;
    SPR(mc_sprite_count - 1)->u0 = SPR(mc_sprite_count - 1)->u2 = cur->f04;
    SPR(mc_sprite_count - 2)->u1 = SPR(mc_sprite_count - 2)->u3 = cur->f00 + 0xFF;
    SPR(mc_sprite_count - 2)->v0 = SPR(mc_sprite_count - 2)->v1 = cur->f08;
    SPR(mc_sprite_count - 2)->v2 = SPR(mc_sprite_count - 2)->v3 = cur->f08 + 0xF;
    SPR(mc_sprite_count - 1)->v0 = SPR(mc_sprite_count - 1)->v1 = cur->f0C;
    SPR(mc_sprite_count - 1)->v2 = SPR(mc_sprite_count - 1)->v3 = cur->f0C + 0xF;
    SPR(mc_sprite_count - 1)->u1 = SPR(mc_sprite_count - 1)->u3 = cur->f04 + 0xFF;
}
