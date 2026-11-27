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

#define SCREEN_H (D_80079E20 ? 0xC8 : 0xF0)

extern void jingle_step_script1(), gfx_reset_vram_pages(), spr_init_from_tim(), spr_set_position();
extern void spr_set_color(), spr_add_to_ot(), disp_set_video_mode(), disp_swap_buffer();
extern void disp_end_frame(), disp_apply_fade_color(), disp_flush_frames(), disp_fade_in();
extern void disp_set_fade_color(), shape_init_quad(), shape_init_tri(), shape_set_vertex_color();
extern void shape_set_vertex_pos(), shape_set_scale(), shape_set_position();
extern void func_8004F058(), func_8004F0A0(), func_8004F124(), func_8004F160();
extern void func_80051834();
extern int logo_run_sequence();
extern void logo_build_sprites(), logo_build_mesh_objects();
extern int logo_step_mesh_slide(), logo_fade_palettes();

extern char *D_8005AE5C;
extern char D_80074C70[], D_80076330[], D_80077F90[];
extern short D_80078060, D_80078064, D_80078068, D_8007806C;
extern int D_80079E20, D_80079E64;
extern RECT D_80083ED0[3];
extern short D_80083EE8[3][16], D_80083F48[3][16];
extern short D_80083FA8, D_80083FAA, D_80083FAC, D_80083FAE, D_80083FB0, D_80083FB2, D_80083FB4;
extern int D_80083FB8, D_80083FBC, D_80083FC0, D_80083FC4, D_80083FC8;
extern SET D_80138208[], D_80138278[], D_801382E8[];
extern SET D_80138C88[], D_80138C94[], D_80138CDC[], D_80138CE8[], D_80138D30[], D_80138D3C[];

int logo_run_until_done(arg0)
    short arg0;
{
    while (logo_run_sequence() == 0 && arg0 == 1) {
    }
    return 0;
}

/* returns nothing useful; logo_run_until_done tests the leftover $v0 */
int logo_run_sequence()
{
    int n;

    disp_set_video_mode(0);
    disp_set_fade_color(0, 0, 0);
    disp_flush_frames();
    disp_set_video_mode(D_80078068);
    disp_set_fade_color(0, 0, 0);
    disp_flush_frames();
    D_80078064 = 0x46;
    D_80078060 = 0x100;
    logo_build_sprites(D_80078068);
    logo_build_mesh_objects(D_80078068);
    func_8004F058(1);
    if (D_8007806C != 0) {
        disp_set_fade_color(0xB4, 0xB4, 0xB4);
        disp_fade_in(SCREEN_H / 4);
    }
    logo_step_mesh_slide(1, D_80078068, SCREEN_H / 4);
    logo_fade_palettes(0x11);
    n = 0;
    while (n < SCREEN_H / 2) {
        n += logo_step_mesh_slide(0, D_80078068, 0);
        disp_swap_buffer();
        if (n >= 0x2329) {
            n = 1;
        }
        func_80051834(D_8005AE5C + 0x80, &D_80138CE8[D_80079E64]);
        func_80051834(D_8005AE5C + 0x80, &D_80138D3C[D_80079E64]);
        func_80051834(D_8005AE5C + 0x84, &D_80138C94[D_80079E64]);
        if (n != 0) {
            D_80079E64 = 1;
            logo_fade_palettes(0);
            spr_add_to_ot(D_8005AE5C + 0x74, &D_80138208[D_80079E64]);
            spr_add_to_ot(D_8005AE5C + 0x78, &D_80138278[D_80079E64]);
            spr_add_to_ot(D_8005AE5C + 0x7C, &D_801382E8[D_80079E64]);
        }
        disp_set_fade_color(0xB4, 0xB4, 0xB4);
        disp_apply_fade_color();
        disp_end_frame();
        jingle_step_script1();
    }
}

void logo_build_sprites(arg0)
    short arg0;
{
    gfx_reset_vram_pages();
    for (D_80079E64 = 0; D_80079E64 < 2; D_80079E64++) {
        spr_init_from_tim(&D_80138208[D_80079E64], D_80074C70, 1);
        spr_init_from_tim(&D_80138278[D_80079E64], D_80076330, 1);
        spr_init_from_tim(&D_801382E8[D_80079E64], D_80077F90, 1);
        spr_set_color(&D_80138208[D_80079E64], 0x80, 0x80, 0x80);
        spr_set_color(&D_80138278[D_80079E64], 0x80, 0x80, 0x80);
        spr_set_color(&D_801382E8[D_80079E64], 0x80, 0x80, 0x80);
        spr_set_position(&D_80138208[D_80079E64], 0x140, 0x50 / (arg0 ? 1 : 2));
        spr_set_position(&D_80138278[D_80079E64], 0x140, 0x19C / (arg0 ? 1 : 2));
        spr_set_position(&D_801382E8[D_80079E64], 0x160, 0x16D / (arg0 ? 1 : 2));
    }
}

/* Builds the three animated mesh objects per display buffer: a fan of quads coloured
 * (r, g) from the brightness D_80078064, sized by half/quarter of the screen scale. */
void logo_build_mesh_objects(arg0)
    short arg0;
{
    short r, g;
    int hw, h;

    hw = D_80078060 / 2;
    h = D_80078060 / (arg0 ? 2 : 4);
    r = D_80078064 * 0xFF / 100;
    g = D_80078064 * 0xC8 / 100;
    for (D_80079E64 = 0; D_80079E64 < 2; D_80079E64++) {
        shape_init_quad(&D_80138C88[D_80079E64], D_80079E64);
        shape_set_vertex_color(&D_80138C88[D_80079E64], 0, r, 0, 0);
        shape_set_vertex_color(&D_80138C88[D_80079E64], 1, r, g, 0);
        shape_set_vertex_color(&D_80138C88[D_80079E64], 2, r, g, 0);
        shape_set_vertex_color(&D_80138C88[D_80079E64], 3, r, 0, 0);
        shape_set_vertex_pos(&D_80138C88[D_80079E64], 0, -hw, 0);
        shape_set_vertex_pos(&D_80138C88[D_80079E64], 1, 0, -h);
        shape_set_vertex_pos(&D_80138C88[D_80079E64], 2, 0, h);
        shape_set_vertex_pos(&D_80138C88[D_80079E64], 3, hw, 0);
        shape_set_position(&D_80138C88[D_80079E64], 0, 0);
        shape_init_tri(&D_80138CDC[D_80079E64]);
        shape_set_vertex_color(&D_80138CDC[D_80079E64], 0, r, 0, 0);
        shape_set_vertex_color(&D_80138CDC[D_80079E64], 1, r, g, 0);
        shape_set_vertex_color(&D_80138CDC[D_80079E64], 2, r, g, 0);
        shape_set_vertex_pos(&D_80138CDC[D_80079E64], 0, 0, 0);
        shape_set_vertex_pos(&D_80138CDC[D_80079E64], 1, hw, -h);
        shape_set_vertex_pos(&D_80138CDC[D_80079E64], 2, hw, h);
        shape_set_position(&D_80138CDC[D_80079E64], -hw, 0);
        shape_init_tri(&D_80138D30[D_80079E64]);
        shape_set_vertex_color(&D_80138D30[D_80079E64], 0, r, 0, 0);
        shape_set_vertex_color(&D_80138D30[D_80079E64], 1, r, g, 0);
        shape_set_vertex_color(&D_80138D30[D_80079E64], 2, r, g, 0);
        shape_set_vertex_pos(&D_80138D30[D_80079E64], 0, 0, 0);
        shape_set_vertex_pos(&D_80138D30[D_80079E64], 1, -hw, -h);
        shape_set_vertex_pos(&D_80138D30[D_80079E64], 2, -hw, h);
        shape_set_position(&D_80138D30[D_80079E64], hw, 0);
    }
}

/* Mesh slide: arg0 != 0 sets up the motion (arg1 = low resolution, arg2 = length in steps);
 * arg0 == 0 advances the step counter D_80083FA8 and moves the two mesh halves, returning 1
 * once the length is exceeded. */
int logo_step_mesh_slide(arg0, arg1, arg2)
    short arg0, arg1, arg2;
{
    int a, b;

    if (arg0 != 0) {
        D_80083FB8 = 0x1000;
        D_80083FBC = 0x8D2;
        a = D_80078060 / 4;
        b = D_80078060 / 16;
        D_80083FAA = (a + b) * 100;
        D_80083FAC = (a - b) * 100 / (arg1 ? 1 : 2);
        D_80083FAE = (-D_80078060 / 2) * 100;
        D_80083FB2 = (D_80078060 / 2) * 100;
        D_80083FB4 = 0;
        D_80083FB0 = 0;
        D_80083FC0 = arg2;
        D_80083FA8 = 0;
        return 0;
    }
    if (D_80083FA8 < 0x1000) {
        D_80083FA8++;
    }
    if (D_80083FC0 < D_80083FA8) {
        shape_set_position(&D_80138CDC[D_80079E64], (D_80083FAE + D_80083FAA) / 100,
                      (D_80083FB0 - D_80083FAC) / 100);
        shape_set_position(&D_80138D30[D_80079E64], (D_80083FB2 - D_80083FAA) / 100,
                      (D_80083FB4 + D_80083FAC) / 100);
        return 1;
    }
    shape_set_scale(&D_80138CDC[D_80079E64], D_80083FB8 - D_80083FBC * D_80083FA8 / D_80083FC0);
    shape_set_position(&D_80138CDC[D_80079E64],
                  (D_80083FAE + D_80083FAA * D_80083FA8 / D_80083FC0) / 100,
                  (D_80083FB0 - D_80083FAC * D_80083FA8 / D_80083FC0) / 100);
    shape_set_scale(&D_80138D30[D_80079E64], D_80083FB8 - D_80083FBC * D_80083FA8 / D_80083FC0);
    shape_set_position(&D_80138D30[D_80079E64],
                  (D_80083FB2 - D_80083FAA * D_80083FA8 / D_80083FC0) / 100,
                  (D_80083FB4 + D_80083FAC * D_80083FA8 / D_80083FC0) / 100);
    return 0;
}

/*
 * Fades the three logo CLUTs towards their source palettes, one step per call. The step
 * counter and the total (D_80083FC4, D_80083FC8) are globals the compiler keeps in
 * registers around func_8004F124; arg0 != 0 starts a fade of arg0 steps (and re-uploads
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
            D_80083ED0[i].x = ((SPR *)&D_80138208[D_80079E64])[i].x;
            D_80083ED0[i].y = ((SPR *)&D_80138208[D_80079E64])[i].y;
            D_80083ED0[i].w = 0x10;
            D_80083ED0[i].h = 1;
            func_8004F160(&D_80083ED0[i], D_80083EE8[i]);
            func_8004F0A0(0);
        }
        D_80083FC8 = arg0;
        D_80083FC4 = 0;
    }
    if (D_80083FC4 < 0x1000) {
        D_80083FC4++;
    }
    if (D_80083FC8 < D_80083FC4) {
        return -1;
    }
    for (i = 0; i < 3; i++) {
        for (j = 0; j < 16; j++) {
            *(short *)&px = D_80083EE8[i][j];
            if (*(short *)&px != 0) {
                px.r = (int)px.r * D_80083FC4 / D_80083FC8 +
                       (D_80083FC8 - D_80083FC4) * 22 / D_80083FC8;
                px.g = (int)px.g * D_80083FC4 / D_80083FC8 +
                       (D_80083FC8 - D_80083FC4) * 22 / D_80083FC8;
                px.b = (int)px.b * D_80083FC4 / D_80083FC8 +
                       (D_80083FC8 - D_80083FC4) * 22 / D_80083FC8;
            }
            D_80083F48[i][j] = *(short *)&px;
        }
        func_8004F124(&D_80083ED0[i], D_80083F48[i]);
    }
    return 0;
}
