/*
 * shell: "please insert a PlayStation disc" (NotPS) screen. Was asm/shell/text_271c0.s
 * (not linked yet). See docs/shell.md.
 *
 * notps_draw_text matches with NEWS-OS 2.11 (also IRIX 2.10 with -signed; IRIX's default
 * unsigned char gives lbu where the ROM has lb).
 * notps_build_text_sprites: the ROM divides constants at run time (li $v1,1; li $t7,0x122; div): the
 * divisor is a resolution scale `(hires ? 1 : 2)` with hires a constant local (text_284c0 has
 * the same scale with a real flag); uopt substitutes the constant but keeps the divide.
 * notps_fade_in: sets up the two draw/display environments and fades the screen in.
 */
#include "version.h"

extern void kanji_render_string();    /* render a string into a buffer (kanji) */
extern void spr_init_from_tim();    /* sprite from TIM */
#ifdef SHELL_V4X
#define NOTPS_TIM_MODE 0                /* spr_init_from_tim's mode */
#else
#define NOTPS_TIM_MODE 1
#endif
extern void spr_set_position();    /* sprite position */
extern void free();    /* free */

extern void notps_draw_text();
extern void spr_set_color();    /* sprite colour */
extern void spr_set_size();    /* sprite size/offset */
extern int strlen();     /* strlen */
extern int shell_strict_license_check;
extern char disc_license_text[];       /* message */
extern char disc_region_id[];
extern char shell_sprite_pool[2][12][0x70];    /* sprites, double-buffered */

extern void ResetGraph();
extern void gfx_set_hires_flag();
extern void SetDefDrawEnv();    /* SetDefDispEnv */
extern void SetDefDispEnv();    /* SetDefDrawEnv */
extern int disp_swap_buffer();     /* current buffer index */
extern void disp_end_frame();    /* end of frame */
extern void jingle_step_script2();
extern void spr_add_to_ot();    /* play SPU sound on sprite */
extern int shell_is_pal, disp_buffer_index;
extern int disp_cur_buffer;
extern char disp_buffers[], disp_buffer1[], disp_buffer0_disp[], disp_buffer1_disp[];
extern short disp_buffer0_screen_x, disp_buffer0_screen_y, disp_buffer0_screen_w, disp_buffer0_screen_h;
extern short disp_buffer1_screen_x, disp_buffer1_screen_y, disp_buffer1_screen_w, disp_buffer1_screen_h;
extern char disp_buffer0_pal, disp_buffer1_pal;
#ifdef SHELL_V41ON
extern int shell_screen_height;
extern void gfx_reset_frame_queue(), dbuf_flip(), disp_present();
#endif

/* the images were compiled in as C arrays; initializers in src/shell/assets/ */
long notps_logo_tim_a[] = {             /* top logo when shell_strict_license_check */
#include "assets/notps_logo_tim_a.h"
};
#ifndef SHELL_V1X                       /* (v1.x: one logo) */
long notps_logo_tim_b[] = {             /* top logo otherwise */
#include "assets/notps_logo_tim_b.h"
};
#endif
long notps_small_tim[] = {              /* the small image below (20x8) */
#include "assets/notps_small_tim.h"
};
#ifndef SHELL_V1X
char notps_blank_text[] = " ";
#endif
char notps_label_text[] = "NotPS";

#ifdef SHELL_V1X
/*
 * v1.x: one logo, the full screen height, no PAL setting; the four text sprites of the first
 * buffer are drawn whatever buffer is shown, and the licence text is cut up in place
 */
void notps_fade_in()
{
    int unused[4];
    int fade, frame, i, buf;

    ResetGraph(3);
    gfx_set_hires_flag(1);
    SetDefDrawEnv(disp_buffers, 0, 0, 0x280, 0x1E0);
    SetDefDrawEnv(disp_buffer1, 0, 0, 0x280, 0x1E0);
    SetDefDispEnv(disp_buffer0_disp, 0, 0, 0x280, 0x1E0);
    SetDefDispEnv(disp_buffer1_disp, 0, 0, 0x280, 0x1E0);
    for (fade = 0, frame = 0; frame < 0x1E; frame++) {
        buf = disp_swap_buffer();
        disp_buffer_index = buf;
        spr_set_color(shell_sprite_pool[buf][0], fade, fade, fade);
        for (i = 0; i < 3; i++)
            spr_add_to_ot(disp_cur_buffer + 0x84, shell_sprite_pool[disp_buffer_index][i]);
        for (i = 3; i < 7; i++)
            spr_add_to_ot(disp_cur_buffer + 0x84, shell_sprite_pool[0][i]);
        disp_end_frame();
        jingle_step_script2();
        fade += 5;
    }
}

/*
 * The same scale as later (hires). The dead lo-res block is a reconstruction: whatever stood
 * there left no code, but uopt's register allocation needs its branches (without them it keeps
 * the TIM, text and sprite 3-6 addresses in registers as well as sprites 0-2)
 */
void notps_build_text_sprites(show)
    int show;
{
    int hires = 1;              /* resolution scale flag (see above) */

    for (disp_buffer_index = 0; disp_buffer_index < 2; disp_buffer_index++) {
        spr_init_from_tim(shell_sprite_pool[disp_buffer_index][0], notps_logo_tim_a, NOTPS_TIM_MODE);
        spr_init_from_tim(shell_sprite_pool[disp_buffer_index][1], notps_small_tim, NOTPS_TIM_MODE);
        spr_set_color(shell_sprite_pool[disp_buffer_index][0], 0x80, 0x80, 0x80);
        spr_set_color(shell_sprite_pool[disp_buffer_index][1], 0x80, 0x80, 0x80);
        spr_set_position(shell_sprite_pool[disp_buffer_index][0], 0x148, 0x122 / (hires ? 1 : 2));
        spr_set_size(shell_sprite_pool[disp_buffer_index][0], 0xC8, 0x26 / (hires ? 1 : 2));
        spr_set_position(shell_sprite_pool[disp_buffer_index][1], 0x168, 0x193 / (hires ? 1 : 2));
        spr_set_size(shell_sprite_pool[disp_buffer_index][1], 0x14, 8 / (hires ? 1 : 2));
        if (!hires) {           /* (lo-res: end the lines; dead, see above) */
            if (disc_license_text[16] != '\0')
                disc_license_text[16] = '\0';
            if (disc_license_text[32] != '\0')
                disc_license_text[32] = '\0';
            if (disc_license_text[48] != '\0')
                disc_license_text[48] = '\0';
            if (disc_license_text[64] != '\0')
                disc_license_text[64] = '\0';
            if (disc_license_text[80] != '\0')
                disc_license_text[80] = '\0';
        }
        if (show) {
            disc_license_text[64] = '\0';
            notps_draw_text(shell_sprite_pool[disp_buffer_index][6], &disc_license_text[48], 0x1D6, 0x168, 0x10);
            disc_license_text[48] = '\0';
            notps_draw_text(shell_sprite_pool[disp_buffer_index][5], &disc_license_text[32], 0x118, 0x168, 0x10);
            disc_license_text[32] = '\0';
            notps_draw_text(shell_sprite_pool[disp_buffer_index][4], &disc_license_text[16], 0x1CD, 0x154, 0x10);
            disc_license_text[16] = '\0';
            notps_draw_text(shell_sprite_pool[disp_buffer_index][3], &disc_license_text[0], 0x15D, 0x154, 0x10);
            notps_draw_text(shell_sprite_pool[disp_buffer_index][2], disc_region_id, 0x140, 0x190, 4);
        } else
            notps_draw_text(shell_sprite_pool[disp_buffer_index][2], notps_label_text, 0x140, 0x190, 4);
    }
}
#elif defined(SHELL_V41ON)
/*
 * v4.1 on: the screen sized by shell_screen_height, the menus' buffer helpers (dbuf.c, display.c),
 * one set of sprites for both buffers
 */
void notps_fade_in()
{
    int fade, frame, i;

    ResetGraph(3);
    gfx_set_hires_flag(1);
    SetDefDrawEnv(disp_buffers, 0, 2, 0x280, shell_screen_height - 2);
    SetDefDrawEnv(disp_buffer1, 0, 2, 0x280, shell_screen_height - 2);
    SetDefDispEnv(disp_buffer0_disp, 0, 2, 0x280, shell_screen_height - 2);
    SetDefDispEnv(disp_buffer1_disp, 0, 2, 0x280, shell_screen_height - 2);
    if (shell_is_pal) {
        disp_buffer1_screen_x = 3;
        disp_buffer0_screen_x = 3;
        disp_buffer1_screen_y = 0x1B;
        disp_buffer0_screen_y = 0x1B;
        disp_buffer1_screen_w = 0;
        disp_buffer0_screen_w = 0;
        disp_buffer1_pal = 1;
        disp_buffer0_pal = 1;
    }
    disp_buffer0_screen_h = disp_buffer1_screen_h = (shell_screen_height - 2) / 2;
    gfx_reset_frame_queue();
    for (fade = 0, frame = 0; frame < 0x1E; frame++) {
        dbuf_flip(disp_buffers, &disp_cur_buffer);
        spr_set_color(shell_sprite_pool[0][0], fade, fade, fade);
        for (i = 0; i < 8; i++) {
            if ((i == 1 || i == 2) && *disc_region_id == 0x20)
                continue;
            spr_add_to_ot(disp_cur_buffer + 0x84, shell_sprite_pool[0][i]);
        }
        disp_present(disp_cur_buffer);
        jingle_step_script2();
        fade += 5;
    }
}

void notps_build_text_sprites(show)
    int show;
{
    int unused[16];             /* (dead: 64 bytes above the copy) */
    char str[80];
    int i, n;
    int hires = 1;              /* resolution scale flag (see above) */

#ifdef SHELL_PSONE
    spr_init_from_tim(shell_sprite_pool[0][0], notps_logo_tim_a, NOTPS_TIM_MODE);  /* (PS one: always) */
#else
    spr_init_from_tim(shell_sprite_pool[0][0], shell_strict_license_check ? notps_logo_tim_a : notps_logo_tim_b, NOTPS_TIM_MODE);
#endif
    spr_init_from_tim(shell_sprite_pool[0][1], notps_small_tim, NOTPS_TIM_MODE);
    spr_set_color(shell_sprite_pool[0][0], 0x80, 0x80, 0x80);
    spr_set_color(shell_sprite_pool[0][1], 0x80, 0x80, 0x80);
    spr_set_position(shell_sprite_pool[0][0], 0x148, 0x122 / (hires ? 1 : 2));
    spr_set_size(shell_sprite_pool[0][0], 0xC8, 0x26 / (hires ? 1 : 2));
    spr_set_position(shell_sprite_pool[0][1], 0x16C, 0x193 / (hires ? 1 : 2));
    spr_set_size(shell_sprite_pool[0][1], 0x14, 8 / (hires ? 1 : 2));
    for (i = 0; i < strlen(disc_license_text); i++)
        str[i] = disc_license_text[i];
    str[i] = '\0';
    if (show) {
        n = 0x16;
        if (strlen(&str[64]) == 3) {
            n = -4;
            notps_draw_text(shell_sprite_pool[0][7], &str[64], 0x214, 0x168, 0x10);
        } else if (strlen(&str[64]) == 6) {
            n = -0xE;
            notps_draw_text(shell_sprite_pool[0][7], &str[64], 0x212, 0x168, 0x10);
        } else
            notps_draw_text(shell_sprite_pool[0][7], notps_blank_text, 0x240, 0x168, 0x10);
        str[64] = '\0';
        notps_draw_text(shell_sprite_pool[0][6], &str[48], n + 0x1C0, 0x168, 0x10);
        str[48] = '\0';
        notps_draw_text(shell_sprite_pool[0][5], &str[32], n + 0x104, 0x168, 0x10);
        str[32] = '\0';
        notps_draw_text(shell_sprite_pool[0][4], &str[16], 0x1CD, 0x154, 0x10);
        str[16] = '\0';
        notps_draw_text(shell_sprite_pool[0][3], &str[0], 0x15D, 0x154, 0x10);
        notps_draw_text(shell_sprite_pool[0][2], disc_region_id, 0x140, 0x190, 4);
    } else
        notps_draw_text(shell_sprite_pool[0][2], notps_label_text, 0x140, 0x190, 4);
}
#else
void notps_fade_in()
{
    int fade, frame, i, buf;

    ResetGraph(3);
    gfx_set_hires_flag(1);
    SetDefDrawEnv(disp_buffers, 0, 2, 0x280, 0x1DE);
    SetDefDrawEnv(disp_buffer1, 0, 2, 0x280, 0x1DE);
    SetDefDispEnv(disp_buffer0_disp, 0, 2, 0x280, 0x1DE);
    SetDefDispEnv(disp_buffer1_disp, 0, 2, 0x280, 0x1DE);
#ifdef SHELL_V20
    if (shell_is_pal) {                 /* (v2.0: only PAL sets the screen) */
        disp_buffer0_screen_x = 2;
        disp_buffer0_screen_y = 0x1C;
        disp_buffer0_screen_w = 0;
        disp_buffer0_screen_h = 0xEF;
        disp_buffer1_screen_x = 2;
        disp_buffer1_screen_y = 0x1C;
        disp_buffer1_screen_w = 0;
        disp_buffer1_screen_h = 0xEF;
        disp_buffer1_pal = 1;
        disp_buffer0_pal = 1;
    }
#else
    if (shell_is_pal) {
        disp_buffer1_screen_x = 3;
        disp_buffer0_screen_x = 3;
        disp_buffer1_screen_y = 0x1B;
        disp_buffer0_screen_y = 0x1B;
        disp_buffer1_screen_w = 0;
        disp_buffer0_screen_w = 0;
        disp_buffer1_pal = 1;
        disp_buffer0_pal = 1;
    }
    disp_buffer1_screen_h = 0xEF;
    disp_buffer0_screen_h = 0xEF;
#endif
    for (fade = 0, frame = 0; frame < 0x1E; frame++) {
        buf = disp_swap_buffer();
        disp_buffer_index = buf;
        spr_set_color(shell_sprite_pool[buf][0], fade, fade, fade);
        for (i = 0; i < 8; i++) {
            if ((i == 1 || i == 2) && *disc_region_id == 0x20)
                continue;
            spr_add_to_ot(disp_cur_buffer + 0x84, shell_sprite_pool[disp_buffer_index][i]);
        }
        disp_end_frame();
        jingle_step_script2();
        fade += 5;
    }
}

/*
 * v2.0 to v4.0: the same text as in v4.1 (above), into a set of sprites per buffer. hires only
 * changes the vertical resolution, so the two arms of NOTPS_X are the same; the branches it
 * leaves in the flow graph are what keeps sprites 0-2 in registers and sprites 3-5 spilled
 */
#define NOTPS_X(x) (hires ? (x) : (x))  /* a text column, hi-res or not */

void notps_build_text_sprites(int show)
{
    int unused[16];             /* (dead: 64 bytes above the copy, as in the v4.1 version) */
    int i;
    char str[80];
    int n, k;
    int hires = 1;              /* resolution scale flag: always hi-res here (cf. text_284c0's arg0 ? 1 : 2) */

    for (k = 0; k < 2; k++) {
        spr_init_from_tim(shell_sprite_pool[k][0], shell_strict_license_check ? notps_logo_tim_a : notps_logo_tim_b, NOTPS_TIM_MODE);
        spr_init_from_tim(shell_sprite_pool[k][1], notps_small_tim, NOTPS_TIM_MODE);
        spr_set_color(shell_sprite_pool[k][0], 0x80, 0x80, 0x80);
        spr_set_color(shell_sprite_pool[k][1], 0x80, 0x80, 0x80);
        spr_set_position(shell_sprite_pool[k][0], 0x148, 0x122 / (hires ? 1 : 2));
        spr_set_size(shell_sprite_pool[k][0], 0xC8, 0x26 / (hires ? 1 : 2));
        spr_set_position(shell_sprite_pool[k][1], 0x16C, 0x193 / (hires ? 1 : 2));
        spr_set_size(shell_sprite_pool[k][1], 0x14, 8 / (hires ? 1 : 2));
        for (i = 0; i < strlen(disc_license_text); i++)
            str[i] = disc_license_text[i];
        str[i] = '\0';
        if (show) {
            n = 0x16;
            if (strlen(&str[64]) == 3) {
                n = -4;
                notps_draw_text(shell_sprite_pool[k][7], &str[64], NOTPS_X(0x214), 0x168, 0x10);
            } else if (strlen(&str[64]) == 6) {
                n = -0xE;
                notps_draw_text(shell_sprite_pool[k][7], &str[64], NOTPS_X(0x212), 0x168, 0x10);
            } else
                notps_draw_text(shell_sprite_pool[k][7], notps_blank_text, NOTPS_X(0x240), 0x168, 0x10);
            str[64] = '\0';
            notps_draw_text(shell_sprite_pool[k][6], &str[48], NOTPS_X(n + 0x1C0), 0x168, 0x10);
            str[48] = '\0';
            notps_draw_text(shell_sprite_pool[k][5], &str[32], NOTPS_X(n + 0x104), 0x168, 0x10);
            str[32] = '\0';
            notps_draw_text(shell_sprite_pool[k][4], &str[16], NOTPS_X(0x1CD), 0x154, 0x10);
            str[16] = '\0';
            notps_draw_text(shell_sprite_pool[k][3], &str[0], NOTPS_X(0x15D), 0x154, 0x10);
            notps_draw_text(shell_sprite_pool[k][2], disc_region_id, NOTPS_X(0x140), 0x190, 4);
        } else
            notps_draw_text(shell_sprite_pool[k][2], notps_label_text, NOTPS_X(0x140), 0x190, 4);
    }
}
#endif /* SHELL_V1X */

void notps_draw_text(sprite, str, x, y, size)
    char *sprite;
    char *str;
    int x, y, size;
{
#ifdef SHELL_V1X
    /* (v1.x: no check for an empty string; the sprite is sized to the text) */
    kanji_render_string(str, 0x801E0000, 0x280, 0, 0x280, 0x1E0, 0xDAD6, 0, 1);
    spr_init_from_tim(sprite, 0x801E0000, NOTPS_TIM_MODE);
    spr_set_position(sprite, x, y);
    spr_set_size(sprite, size * 16, 0x10);
    free(0x801E0000);
#else
    if (*str != '\0') {
        kanji_render_string(str, 0x801E0000, 0x280, 0, 0x280, 0x1E0, 0xDAD6, 0, 1);
        spr_init_from_tim(sprite, 0x801E0000, NOTPS_TIM_MODE);
        spr_set_position(sprite, x, y);
        free(0x801E0000);
    }
#endif
}
