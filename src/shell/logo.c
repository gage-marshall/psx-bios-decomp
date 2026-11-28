/*
 * shell: boot logo animation (the Sony Computer Entertainment screen shown before the
 * main menu). logo_run_sequence runs the whole sequence: it builds the three logo sprites
 * (logo_build_sprites) and the animated mesh objects (logo_build_mesh_objects), then loops drawing frames
 * while logo_step_mesh_slide moves the mesh and logo_fade_palettes fades the logo palettes (3 CLUTs of
 * 16 colours, 5-bit channels) between frames.
 */
#include "common.h"

typedef struct {
    short x, y, w, h;
} RECT;

typedef struct {
    char pad[0x4A];
    short x, y;     /* CLUT position in VRAM */
    char pad2[0x70 - 0x4E];
} SPR;     /* sprite, 0x70 bytes */

typedef struct {
    char b[0x150];
} SET;      /* three 0x70-byte sprites / 0x54-byte mesh objects per display buffer */

typedef struct {
    unsigned short r : 5, g : 5, b : 5, a : 1;
} PIX;

#define SCREEN_H (shell_is_pal ? 0xC8 : 0xF0)

extern void jingle_step_script1(), gfx_reset_vram_pages(), spr_init_from_tim(), spr_set_position();
extern void spr_set_color(), spr_add_to_ot(), disp_set_video_mode(), disp_swap_buffer();
extern void disp_end_frame(), disp_apply_fade_color(), disp_flush_frames(), disp_fade_in();
extern void disp_set_fade_color(), shape_init_quad(), shape_init_tri(), shape_set_vertex_color();
extern void shape_set_vertex_pos(), shape_set_scale(), shape_set_position();
extern void SetDispMask(), DrawSync(), LoadImage(), StoreImage();
extern void AddPrim();
extern int logo_run_sequence();
extern void logo_build_sprites(), logo_build_mesh_objects();
extern int logo_step_mesh_slide(), logo_fade_palettes();

extern char *disp_cur_buffer;
extern int shell_is_pal, disp_buffer_index;
extern RECT logo_clut_rects[3];
extern short logo_clut_src[3][16], logo_clut_cur[3][16];
extern short logo_slide_step, logo_slide_dx, logo_slide_dy, logo_slide_left_x, logo_slide_left_y, logo_slide_right_x, logo_slide_right_y;
extern int logo_slide_scale_start, logo_slide_scale_delta, logo_slide_length, logo_fade_step, logo_fade_total;
#ifndef SHELL_V41ON
extern SET shell_sprite_pool[], logo_tim1_sprites[], logo_tim2_sprites[];
extern SET logo_mesh_quad[], logo_mesh_quad_prim[], logo_mesh_tri_left[], logo_mesh_tri_left_prim[], logo_mesh_tri_right[], logo_mesh_tri_right_prim[];
#endif

/* the images were compiled in as C arrays; initializers in src/shell/assets/ */
#ifdef SHELL_V41ON
long logo_tim_0[] = {                   /* (v4.0J's grey logos) */
#include "assets/logo_tim_0_scph7000.h"
    0                                   /* (each image followed by a zero word) */
};
long logo_tim_1[] = {
#include "assets/logo_tim_1_scph7000.h"
    0
};
long logo_tim_0_pal[] = {               /* the PAL screen's: wider and taller */
#include "assets/logo_tim_0_scph7001.h"
};
long logo_tim_1_pal[] = {
#ifdef SHELL_PSONE
#include "assets/logo_tim_1_psone.h"
#else
#include "assets/logo_tim_1_scph7001.h"
#endif
};
long logo_tim_2[] = {
#ifdef SHELL_PSONE
#include "assets/logo_tim_2_psone.h"
#else
#include "assets/logo_tim_2_scph7000.h"
    0
#endif
};
short logo_mesh_width = 0;
short logo_mesh_height = 0;             /* (v4.1 on: stretched on PAL) */
short logo_mesh_brightness = 0;
#elif defined(SHELL_V40)
long logo_tim_0[] = {                   /* drawn at (0x140, 0x50) (v4.0J: smaller, grey) */
#include "assets/logo_tim_0_scph7000.h"
    0                                   /* (each image followed by a zero word) */
};
long logo_tim_1[] = {                   /* drawn at (0x140, 0x19C) */
#include "assets/logo_tim_1_scph7000.h"
    0                                   /* (each image followed by a zero word) */
};
long logo_tim_2[] = {                   /* drawn at (0x160, 0x16D) */
#include "assets/logo_tim_2_scph7000.h"
    0                                   /* (each image followed by a zero word) */
};
#define LOGO_TIM_MODE 0
#define LOGO_Y0 0x54                    /* positions (y in frame lines, halved for the 240-line mode) */
#define LOGO_Y1 0x190
#define LOGO_X2 0x1B4
#define LOGO_Y2 0x1A1
#else
long logo_tim_0[] = {                   /* drawn at (0x140, 0x50) */
#include "assets/logo_tim_0.h"
};
long logo_tim_1[] = {                   /* drawn at (0x140, 0x19C) */
#include "assets/logo_tim_1.h"
};
long logo_tim_2[] = {                   /* drawn at (0x160, 0x16D) */
#include "assets/logo_tim_2.h"
};
#define LOGO_TIM_MODE 1                 /* spr_init_from_tim's mode */
#define LOGO_Y0 0x50                    /* positions (y in frame lines, halved for the 240-line mode) */
#define LOGO_Y1 0x19C
#define LOGO_X2 0x160
#define LOGO_Y2 0x16D
#endif
#ifndef SHELL_V41ON
short logo_mesh_width = 0;              /* (initialised shorts take a word each) */
short logo_mesh_brightness = 0;
short logo_video_mode = 1;
short logo_fade_from_white = 1;
#endif

#ifdef SHELL_V41ON
/*
 * v4.1 on: one set of sprites and meshes for both buffers, the menus' buffer helpers (dbuf.c,
 * display.c) instead of the display layer's, the PAL logos and a taller mesh on PAL
 */
extern void ResetGraph(), dbuf_init_env(), dbuf_init_bg_poly(), dbuf_set_bg_color(), dbuf_draw_background();
extern void gfx_reset_frame_queue(), disp_fade_bg_in(), dbuf_flip(), dbuf_add_prim(), disp_present();
extern char disp_buffers[], disp_buffer1[];
extern char shell_sprite_pool[][0x70];
extern short logo_mesh_quad[], logo_mesh_quad_prim[], logo_mesh_tri_left[], logo_mesh_tri_left_prim[], logo_mesh_tri_right[], logo_mesh_tri_right_prim[];

int logo_run_until_done(arg0)
    short arg0;
{
    logo_run_sequence();
    while (arg0 == 1)
        ;
    return 0;
}

int logo_run_sequence()
{
    int n;

    ResetGraph(0);
    dbuf_init_env(disp_buffers);
    dbuf_init_bg_poly(disp_buffers);
    dbuf_init_bg_poly(disp_buffer1);
    dbuf_set_bg_color(disp_buffers, 0, 0, 0);
    dbuf_set_bg_color(disp_buffer1, 0, 0, 0);
    dbuf_draw_background(disp_buffers);
    SetDispMask(1);
    logo_mesh_brightness = 0x46;
    if (shell_is_pal == 1) {
        logo_mesh_width = 0x100;
        logo_mesh_height = 0x133;
    } else {
        logo_mesh_height = 0x100;
        logo_mesh_width = 0x100;
    }
    logo_build_sprites();
    logo_build_mesh_objects();
    gfx_reset_frame_queue();
    disp_fade_bg_in(disp_buffers, &disp_cur_buffer, 0xB4, 0xB4, 0xB4, SCREEN_H / 4);
    logo_step_mesh_slide(1, SCREEN_H / 4);
    logo_fade_palettes(0x11);
    n = 0;
    while (n < SCREEN_H / 2) {
        n += logo_step_mesh_slide(0, 0);
        dbuf_flip(disp_buffers, &disp_cur_buffer);
        if (n >= 0x2329) {
            n = 1;
        }
        AddPrim(disp_cur_buffer + 0x80, logo_mesh_tri_left_prim);
        AddPrim(disp_cur_buffer + 0x80, logo_mesh_tri_right_prim);
        AddPrim(disp_cur_buffer + 0x84, logo_mesh_quad_prim);
        if (n != 0) {
            logo_fade_palettes(0);
            spr_add_to_ot(disp_cur_buffer + 0x74, shell_sprite_pool[0]);
            spr_add_to_ot(disp_cur_buffer + 0x78, shell_sprite_pool[1]);
            if (shell_is_pal != 1)
                spr_add_to_ot(disp_cur_buffer + 0x7C, shell_sprite_pool[2]);
        }
        dbuf_set_bg_color(disp_cur_buffer, 0xB4, 0xB4, 0xB4);
        dbuf_add_prim(disp_cur_buffer, 2);
        disp_present(disp_cur_buffer);
        jingle_step_script1();
    }
    return 0;
}

void logo_build_sprites()
{
    int x;

    gfx_reset_vram_pages();
    if (shell_is_pal) {
        spr_init_from_tim(shell_sprite_pool[0], logo_tim_0_pal, 0);
        spr_init_from_tim(shell_sprite_pool[1], logo_tim_1_pal, 0);
    } else {
        spr_init_from_tim(shell_sprite_pool[0], logo_tim_0, 0);
        spr_init_from_tim(shell_sprite_pool[1], logo_tim_1, 0);
    }
    spr_init_from_tim(shell_sprite_pool[2], logo_tim_2, 0);
    spr_set_color(shell_sprite_pool[0], 0x80, 0x80, 0x80);
    spr_set_color(shell_sprite_pool[1], 0x80, 0x80, 0x80);
    spr_set_color(shell_sprite_pool[2], 0x80, 0x80, 0x80);
    x = shell_is_pal ? 0x12 : 0;
    spr_set_position(shell_sprite_pool[0], x + 0x140, shell_is_pal ? 0x45 : 0x54);
    spr_set_position(shell_sprite_pool[1], x + 0x140, shell_is_pal ? 0x1C0 : 0x190);
    spr_set_position(shell_sprite_pool[2], x + 0x1B4, 0x1A1);
}

void logo_build_mesh_objects()
{
    int hw, h;
    short r, g, b;              /* (no blue in the mesh: b is not set) */

    hw = logo_mesh_width / 2;
    h = logo_mesh_height / 2;
    r = logo_mesh_brightness * 0xFF / 100;
    g = logo_mesh_brightness * 0xC8 / 100;
    shape_init_quad(logo_mesh_quad);
    shape_set_vertex_color(logo_mesh_quad, 0, r, 0, 0);
    shape_set_vertex_color(logo_mesh_quad, 1, r, g, 0);
    shape_set_vertex_color(logo_mesh_quad, 2, r, g, 0);
    shape_set_vertex_color(logo_mesh_quad, 3, r, 0, 0);
    shape_set_vertex_pos(logo_mesh_quad, 0, -hw, 0);
    shape_set_vertex_pos(logo_mesh_quad, 1, 0, -h);
    shape_set_vertex_pos(logo_mesh_quad, 2, 0, h);
    shape_set_vertex_pos(logo_mesh_quad, 3, hw, 0);
    shape_set_position(logo_mesh_quad, 0, 0);
    shape_init_tri(logo_mesh_tri_left);
    shape_set_vertex_color(logo_mesh_tri_left, 0, r, 0, 0);
    shape_set_vertex_color(logo_mesh_tri_left, 1, r, g, 0);
    shape_set_vertex_color(logo_mesh_tri_left, 2, r, g, 0);
    shape_set_vertex_pos(logo_mesh_tri_left, 0, 0, 0);
    shape_set_vertex_pos(logo_mesh_tri_left, 1, hw, -h);
    shape_set_vertex_pos(logo_mesh_tri_left, 2, hw, h);
    shape_set_position(logo_mesh_tri_left, -hw, 0);
    shape_init_tri(logo_mesh_tri_right);
    shape_set_vertex_color(logo_mesh_tri_right, 0, r, 0, 0);
    shape_set_vertex_color(logo_mesh_tri_right, 1, r, g, 0);
    shape_set_vertex_color(logo_mesh_tri_right, 2, r, g, 0);
    shape_set_vertex_pos(logo_mesh_tri_right, 0, 0, 0);
    shape_set_vertex_pos(logo_mesh_tri_right, 1, -hw, -h);
    shape_set_vertex_pos(logo_mesh_tri_right, 2, -hw, h);
    shape_set_position(logo_mesh_tri_right, hw, 0);
}

int logo_step_mesh_slide(arg0, arg1)
    short arg0, arg1;
{
    if (arg0 != 0) {
        logo_slide_scale_start = 0x1000;
        logo_slide_scale_delta = 0x8D2;
        logo_slide_dx = (logo_mesh_width / 4 + logo_mesh_width / 16) * 100;
        logo_slide_dy = (logo_mesh_height / 4 - logo_mesh_height / 16) * 100;
        logo_slide_left_x = (-logo_mesh_width / 2) * 100;
        logo_slide_right_x = (logo_mesh_width / 2) * 100;
        logo_slide_right_y = 0;
        logo_slide_left_y = 0;
        logo_slide_length = arg1;
        logo_slide_step = 0;
        return 0;
    }
    if (logo_slide_step < 0x1000) {
        logo_slide_step++;
    }
    if (logo_slide_length < logo_slide_step) {
        shape_set_position(logo_mesh_tri_left, (logo_slide_left_x + logo_slide_dx) / 100,
                      (logo_slide_left_y - logo_slide_dy) / 100);
        shape_set_position(logo_mesh_tri_right, (logo_slide_right_x - logo_slide_dx) / 100,
                      (logo_slide_right_y + logo_slide_dy) / 100);
        return 1;
    }
    shape_set_scale(logo_mesh_tri_left, logo_slide_scale_start - logo_slide_scale_delta * logo_slide_step / logo_slide_length);
    shape_set_position(logo_mesh_tri_left,
                  (logo_slide_left_x + logo_slide_dx * logo_slide_step / logo_slide_length) / 100,
                  (logo_slide_left_y - logo_slide_dy * logo_slide_step / logo_slide_length) / 100);
    shape_set_scale(logo_mesh_tri_right, logo_slide_scale_start - logo_slide_scale_delta * logo_slide_step / logo_slide_length);
    shape_set_position(logo_mesh_tri_right,
                  (logo_slide_right_x - logo_slide_dx * logo_slide_step / logo_slide_length) / 100,
                  (logo_slide_right_y + logo_slide_dy * logo_slide_step / logo_slide_length) / 100);
    return 0;
}

/* as before, but colours with a channel at the fade's base level (22) are left alone */
int logo_fade_palettes(arg0)
    short arg0;
{
    int i, j;
    PIX px;

    if (arg0 != 0) {
        for (i = 0; i < 3; i++) {
            logo_clut_rects[i].x = ((SPR *)shell_sprite_pool)[i].x;
            logo_clut_rects[i].y = ((SPR *)shell_sprite_pool)[i].y;
            logo_clut_rects[i].w = 0x10;
            logo_clut_rects[i].h = 1;
            StoreImage(&logo_clut_rects[i], logo_clut_src[i]);
            DrawSync(0);
        }
        logo_fade_total = arg0;
        logo_fade_step = 0;
    }
    if (logo_fade_step < 0x1000) {
        logo_fade_step++;
    }
    if (logo_fade_total < logo_fade_step) {
        return -1;
    }
    for (i = 0; i < 3; i++) {
        for (j = 0; j < 16; j++) {
            *(short *)&px = logo_clut_src[i][j];
            if (*(short *)&px != 0 && px.r != 22 && px.g != 22 && px.b != 22) {
                px.r = (int)px.r * logo_fade_step / logo_fade_total +
                       (logo_fade_total - logo_fade_step) * 22 / logo_fade_total;
                px.g = (int)px.g * logo_fade_step / logo_fade_total +
                       (logo_fade_total - logo_fade_step) * 22 / logo_fade_total;
                px.b = (int)px.b * logo_fade_step / logo_fade_total +
                       (logo_fade_total - logo_fade_step) * 22 / logo_fade_total;
            }
            logo_clut_cur[i][j] = *(short *)&px;
        }
        LoadImage(&logo_clut_rects[i], logo_clut_cur[i]);
    }
    return 0;
}
#else
int logo_run_until_done(arg0)
    short arg0;
{
    while (logo_run_sequence() == 0 && arg0 == 1) {
    }
    return 0;
}

/* returns nothing useful; logo_run_until_done tests the leftover $v0 */
#ifdef SHELL_V1X
int logo_run_sequence()
{
    int n;

    disp_set_video_mode(logo_video_mode);
    disp_set_fade_color(0, 0, 0);
    disp_flush_frames();
    logo_mesh_brightness = 0x46;
    logo_mesh_width = 0x100;
    logo_build_sprites(logo_video_mode);
    logo_build_mesh_objects(logo_video_mode);
    SetDispMask(1);
    if (logo_fade_from_white != 0) {
        disp_set_fade_color(0xB4, 0xB4, 0xB4);
        disp_fade_in(0xF0 / 4);
    }
    logo_step_mesh_slide(1, logo_video_mode, 0xF0 / 4);
    logo_fade_palettes(0x11);
    n = 0;
    disp_buffer_index = 0;
    while (n < 0xF0 / 2) {
        n += logo_step_mesh_slide(0, logo_video_mode, 0);
        disp_swap_buffer();
        if (n >= 0x2329) {
            n = 1;
        }
        AddPrim(disp_cur_buffer + 0x80, &logo_mesh_tri_left_prim[disp_buffer_index]);
        AddPrim(disp_cur_buffer + 0x84, &logo_mesh_tri_right_prim[disp_buffer_index]);
        AddPrim(disp_cur_buffer + 0x88, &logo_mesh_quad_prim[disp_buffer_index]);
        if (n != 0) {
            logo_fade_palettes(0);
            spr_add_to_ot(disp_cur_buffer + 0x74, &shell_sprite_pool[1]);
            spr_add_to_ot(disp_cur_buffer + 0x78, &logo_tim1_sprites[1]);
            spr_add_to_ot(disp_cur_buffer + 0x7C, &logo_tim2_sprites[1]);
        }
        disp_set_fade_color(0xB4, 0xB4, 0xB4);
        disp_apply_fade_color();
        disp_end_frame();
        jingle_step_script1();
    }
}
#else
int logo_run_sequence()
{
    int n;

    disp_set_video_mode(0);
    disp_set_fade_color(0, 0, 0);
    disp_flush_frames();
    disp_set_video_mode(logo_video_mode);
    disp_set_fade_color(0, 0, 0);
    disp_flush_frames();
    logo_mesh_brightness = 0x46;
    logo_mesh_width = 0x100;
    logo_build_sprites(logo_video_mode);
    logo_build_mesh_objects(logo_video_mode);
    SetDispMask(1);
    if (logo_fade_from_white != 0) {
        disp_set_fade_color(0xB4, 0xB4, 0xB4);
        disp_fade_in(SCREEN_H / 4);
    }
    logo_step_mesh_slide(1, logo_video_mode, SCREEN_H / 4);
    logo_fade_palettes(0x11);
    n = 0;
    while (n < SCREEN_H / 2) {
        n += logo_step_mesh_slide(0, logo_video_mode, 0);
        disp_swap_buffer();
        if (n >= 0x2329) {
            n = 1;
        }
        AddPrim(disp_cur_buffer + 0x80, &logo_mesh_tri_left_prim[disp_buffer_index]);
        AddPrim(disp_cur_buffer + 0x80, &logo_mesh_tri_right_prim[disp_buffer_index]);
        AddPrim(disp_cur_buffer + 0x84, &logo_mesh_quad_prim[disp_buffer_index]);
        if (n != 0) {
            disp_buffer_index = 1;
            logo_fade_palettes(0);
            spr_add_to_ot(disp_cur_buffer + 0x74, &shell_sprite_pool[disp_buffer_index]);
            spr_add_to_ot(disp_cur_buffer + 0x78, &logo_tim1_sprites[disp_buffer_index]);
            spr_add_to_ot(disp_cur_buffer + 0x7C, &logo_tim2_sprites[disp_buffer_index]);
        }
        disp_set_fade_color(0xB4, 0xB4, 0xB4);
        disp_apply_fade_color();
        disp_end_frame();
        jingle_step_script1();
    }
}
#endif

void logo_build_sprites(arg0)
    short arg0;
{
    gfx_reset_vram_pages();
    for (disp_buffer_index = 0; disp_buffer_index < 2; disp_buffer_index++) {
        spr_init_from_tim(&shell_sprite_pool[disp_buffer_index], logo_tim_0, LOGO_TIM_MODE);
        spr_init_from_tim(&logo_tim1_sprites[disp_buffer_index], logo_tim_1, LOGO_TIM_MODE);
        spr_init_from_tim(&logo_tim2_sprites[disp_buffer_index], logo_tim_2, LOGO_TIM_MODE);
        spr_set_color(&shell_sprite_pool[disp_buffer_index], 0x80, 0x80, 0x80);
        spr_set_color(&logo_tim1_sprites[disp_buffer_index], 0x80, 0x80, 0x80);
        spr_set_color(&logo_tim2_sprites[disp_buffer_index], 0x80, 0x80, 0x80);
        spr_set_position(&shell_sprite_pool[disp_buffer_index], 0x140, LOGO_Y0 / (arg0 ? 1 : 2));
        spr_set_position(&logo_tim1_sprites[disp_buffer_index], 0x140, LOGO_Y1 / (arg0 ? 1 : 2));
        spr_set_position(&logo_tim2_sprites[disp_buffer_index], LOGO_X2, LOGO_Y2 / (arg0 ? 1 : 2));
    }
#ifdef SHELL_V1X
    disp_buffer_index = 0;
#endif
}

/* Builds the three animated mesh objects per display buffer: a fan of quads coloured
 * (r, g) from the brightness logo_mesh_brightness, sized by half/quarter of the screen scale. */
void logo_build_mesh_objects(arg0)
    short arg0;
{
    short r, g;
    int hw, h;

    hw = logo_mesh_width / 2;
    h = logo_mesh_width / (arg0 ? 2 : 4);
    r = logo_mesh_brightness * 0xFF / 100;
    g = logo_mesh_brightness * 0xC8 / 100;
    for (disp_buffer_index = 0; disp_buffer_index < 2; disp_buffer_index++) {
        shape_init_quad(&logo_mesh_quad[disp_buffer_index], disp_buffer_index);
        shape_set_vertex_color(&logo_mesh_quad[disp_buffer_index], 0, r, 0, 0);
        shape_set_vertex_color(&logo_mesh_quad[disp_buffer_index], 1, r, g, 0);
        shape_set_vertex_color(&logo_mesh_quad[disp_buffer_index], 2, r, g, 0);
        shape_set_vertex_color(&logo_mesh_quad[disp_buffer_index], 3, r, 0, 0);
        shape_set_vertex_pos(&logo_mesh_quad[disp_buffer_index], 0, -hw, 0);
        shape_set_vertex_pos(&logo_mesh_quad[disp_buffer_index], 1, 0, -h);
        shape_set_vertex_pos(&logo_mesh_quad[disp_buffer_index], 2, 0, h);
        shape_set_vertex_pos(&logo_mesh_quad[disp_buffer_index], 3, hw, 0);
        shape_set_position(&logo_mesh_quad[disp_buffer_index], 0, 0);
        shape_init_tri(&logo_mesh_tri_left[disp_buffer_index]);
        shape_set_vertex_color(&logo_mesh_tri_left[disp_buffer_index], 0, r, 0, 0);
        shape_set_vertex_color(&logo_mesh_tri_left[disp_buffer_index], 1, r, g, 0);
        shape_set_vertex_color(&logo_mesh_tri_left[disp_buffer_index], 2, r, g, 0);
        shape_set_vertex_pos(&logo_mesh_tri_left[disp_buffer_index], 0, 0, 0);
        shape_set_vertex_pos(&logo_mesh_tri_left[disp_buffer_index], 1, hw, -h);
        shape_set_vertex_pos(&logo_mesh_tri_left[disp_buffer_index], 2, hw, h);
        shape_set_position(&logo_mesh_tri_left[disp_buffer_index], -hw, 0);
        shape_init_tri(&logo_mesh_tri_right[disp_buffer_index]);
        shape_set_vertex_color(&logo_mesh_tri_right[disp_buffer_index], 0, r, 0, 0);
        shape_set_vertex_color(&logo_mesh_tri_right[disp_buffer_index], 1, r, g, 0);
        shape_set_vertex_color(&logo_mesh_tri_right[disp_buffer_index], 2, r, g, 0);
        shape_set_vertex_pos(&logo_mesh_tri_right[disp_buffer_index], 0, 0, 0);
        shape_set_vertex_pos(&logo_mesh_tri_right[disp_buffer_index], 1, -hw, -h);
        shape_set_vertex_pos(&logo_mesh_tri_right[disp_buffer_index], 2, -hw, h);
        shape_set_position(&logo_mesh_tri_right[disp_buffer_index], hw, 0);
    }
#ifdef SHELL_V1X
    disp_buffer_index = 0;
#endif
}

/* Mesh slide: arg0 != 0 sets up the motion (arg1 = low resolution, arg2 = length in steps);
 * arg0 == 0 advances the step counter logo_slide_step and moves the two mesh halves, returning 1
 * once the length is exceeded. */
int logo_step_mesh_slide(arg0, arg1, arg2)
    short arg0, arg1, arg2;
{
    int a, b;

    if (arg0 != 0) {
        logo_slide_scale_start = 0x1000;
        logo_slide_scale_delta = 0x8D2;
        a = logo_mesh_width / 4;
        b = logo_mesh_width / 16;
        logo_slide_dx = (a + b) * 100;
        logo_slide_dy = (a - b) * 100 / (arg1 ? 1 : 2);
        logo_slide_left_x = (-logo_mesh_width / 2) * 100;
        logo_slide_right_x = (logo_mesh_width / 2) * 100;
        logo_slide_right_y = 0;
        logo_slide_left_y = 0;
        logo_slide_length = arg2;
        logo_slide_step = 0;
        return 0;
    }
    if (logo_slide_step < 0x1000) {
        logo_slide_step++;
    }
    if (logo_slide_length < logo_slide_step) {
#ifndef SHELL_JP10  /* (v1.0: the halves stay where the last step left them) */
        shape_set_position(&logo_mesh_tri_left[disp_buffer_index], (logo_slide_left_x + logo_slide_dx) / 100,
                      (logo_slide_left_y - logo_slide_dy) / 100);
        shape_set_position(&logo_mesh_tri_right[disp_buffer_index], (logo_slide_right_x - logo_slide_dx) / 100,
                      (logo_slide_right_y + logo_slide_dy) / 100);
#endif
        return 1;
    }
    shape_set_scale(&logo_mesh_tri_left[disp_buffer_index], logo_slide_scale_start - logo_slide_scale_delta * logo_slide_step / logo_slide_length);
    shape_set_position(&logo_mesh_tri_left[disp_buffer_index],
                  (logo_slide_left_x + logo_slide_dx * logo_slide_step / logo_slide_length) / 100,
                  (logo_slide_left_y - logo_slide_dy * logo_slide_step / logo_slide_length) / 100);
    shape_set_scale(&logo_mesh_tri_right[disp_buffer_index], logo_slide_scale_start - logo_slide_scale_delta * logo_slide_step / logo_slide_length);
    shape_set_position(&logo_mesh_tri_right[disp_buffer_index],
                  (logo_slide_right_x - logo_slide_dx * logo_slide_step / logo_slide_length) / 100,
                  (logo_slide_right_y + logo_slide_dy * logo_slide_step / logo_slide_length) / 100);
    return 0;
}

/*
 * Fades the three logo CLUTs towards their source palettes, one step per call. The step
 * counter and the total (logo_fade_step, logo_fade_total) are globals the compiler keeps in
 * registers around LoadImage; arg0 != 0 starts a fade of arg0 steps (and re-uploads
 * the source palettes), arg0 == 0 continues it. Returns -1 once the fade is finished.
 * Each colour channel becomes c * step / total + (total - step) * 22 / total.
 */
int logo_fade_palettes(arg0)
    short arg0;
{
    int i, j;
    PIX px;

    if (arg0 != 0) {
        for (i = 0; i < 3; i++) {
            logo_clut_rects[i].x = ((SPR *)&shell_sprite_pool[disp_buffer_index])[i].x;
            logo_clut_rects[i].y = ((SPR *)&shell_sprite_pool[disp_buffer_index])[i].y;
            logo_clut_rects[i].w = 0x10;
            logo_clut_rects[i].h = 1;
            StoreImage(&logo_clut_rects[i], logo_clut_src[i]);
            DrawSync(0);
        }
        logo_fade_total = arg0;
        logo_fade_step = 0;
    }
    if (logo_fade_step < 0x1000) {
        logo_fade_step++;
    }
    if (logo_fade_total < logo_fade_step) {
        return -1;
    }
    for (i = 0; i < 3; i++) {
        for (j = 0; j < 16; j++) {
            *(short *)&px = logo_clut_src[i][j];
            if (*(short *)&px != 0) {
                px.r = (int)px.r * logo_fade_step / logo_fade_total +
                       (logo_fade_total - logo_fade_step) * 22 / logo_fade_total;
                px.g = (int)px.g * logo_fade_step / logo_fade_total +
                       (logo_fade_total - logo_fade_step) * 22 / logo_fade_total;
                px.b = (int)px.b * logo_fade_step / logo_fade_total +
                       (logo_fade_total - logo_fade_step) * 22 / logo_fade_total;
            }
            logo_clut_cur[i][j] = *(short *)&px;
        }
        LoadImage(&logo_clut_rects[i], logo_clut_cur[i]);
    }
    return 0;
}
#endif /* SHELL_V41ON */
