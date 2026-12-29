#line 2 "memcard.c"
/*
 * shell: memory card manager screen. Reads the directory of both cards ("bu00:" / "bu10:"),
 * builds the file list with icons and names, handles the pad (select / copy / delete),
 * and loads save-file headers from the cards.
 */
/* (the compiler tells statements apart by line number only in the file it takes to be the main
 * one, and mc_select_entry needs that: so this file and mcselect.c give the same #line name) */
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
    u8 u3, v3; u8 p3E[2];
    short tpage;
    u8 p42[0x4A - 0x42];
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

/* an icon's centre in its slot */
#if defined(SHELL_EU) || defined(SHELL_PSONE)
#define MC_ICON_OFS     0x18
#else
#define MC_ICON_OFS     0x19
#endif
#ifdef SHELL_PSONE
#define MC_ICON_OFS_OPEN 0x19           /* (PS one: mc_create_icon_sprites keeps the old centre) */
#else
#define MC_ICON_OFS_OPEN MC_ICON_OFS
#endif
#ifdef SHELL_PSONE
#define MC_ICON_OFS_PAL MC_ICON_OFS     /* (PS one: the same grid on PAL) */
#else
#define MC_ICON_OFS_PAL (MC_ICON_OFS * 512 / 440)   /* (v4.1: stretched to the PAL screen) */
#endif

/* block header `n` read from card `slot` (0x1E00 bytes per card, 0x200 per header) */
#define HDR(slot, n) ((CardBlock *)(mc_header_buf + (slot) * 0x1E00 + ((n) << 9)))

extern int disp_cur_buffer;
typedef struct { s16 x, y; } Pt;
#if defined(SHELL_V40) || defined(SHELL_V1X)
/* (declared first: v1.x's and v4.0J's data start with them) */
extern int mc_last_button;
extern int mc_selected_entry;
extern int mc_state;
extern Pt mc_icon_positions[2][15];
extern int mc_unused_6c6c[3];
#endif
char mc_card0_dir_pattern[] = "bu00:";
char mc_card1_dir_pattern[] = "bu10:";
char mc_card0_path_prefix[] = "bu00:";
char mc_card1_path_prefix[] = "bu10:";
char mc_empty_name_read_error[] = "";
char mc_empty_name_bad_blocks[] = "";
char mc_empty_name_bad_icons[] = "";
char mc_card0_blank_line1[36] = { 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40 };   /* SJIS spaces */
char mc_card0_blank_line2[36] = { 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40 };   /* SJIS spaces */
#ifdef SHELL_JP
/* SJIS "tadaima kopii shite imasu. shibaraku" / "omachi kudasai." (copying now, please wait) */
char mc_card1_blank_line1[36] = { 0x82, 0xBD, 0x82, 0xBE, 0x8D, 0xA1, 0x83, 0x52, 0x83, 0x73, 0x81, 0x5B, 0x82, 0xB5, 0x82, 0xC4, 0x82, 0xA2, 0x82, 0xDC, 0x82, 0xB7, 0x81, 0x42, 0x82, 0xB5, 0x82, 0xCE, 0x82, 0xE7, 0x82, 0xAD };
char mc_card1_blank_line2[36] = { 0x82, 0xA8, 0x91, 0xD2, 0x82, 0xBF, 0x82, 0xAD, 0x82, 0xBE, 0x82, 0xB3, 0x82, 0xA2, 0x81, 0x42, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40 };
#else
char mc_card1_blank_line1[36] = { 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40 };   /* SJIS spaces */
char mc_card1_blank_line2[36] = { 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40, 0x81, 0x40 };   /* SJIS spaces */
#endif
char mc_label_nl_a[] = "\n";
char mc_label_nl_b[] = "\n";
char mc_label_nl_c[] = "\n";
char mc_label_nl_d[] = "\n";
char mc_label_nl_e[] = "\n";
char mc_card0_name_prefix[] = "bu00:";
char mc_card1_name_prefix[] = "bu10:";
#ifdef SHELL_V40
char mc_icon_area_err[] = "InitCardIcons; FindFreeArea err\n";
#endif
char mc_card1_tmp_path[] = "bu10:__tmp_file";
char mc_card0_tmp_path[] = "bu00:__tmp_file";
int mc_src_fd = 0;
int mc_dst_fd = 0;
char mc_copy_src_card0[] = "bu00:";
char mc_copy_dst_card1[] = "bu10:";
char mc_copy_src_card1[] = "bu10:";
char mc_copy_dst_card0[] = "bu00:";
char mc_tmp_name_create[] = "__tmp_file";
char mc_tmp_name_read_err[] = "__tmp_file";
char mc_tmp_name_write_err[] = "__tmp_file";
char mc_tmp_name_done[] = "__tmp_file";
char mc_delete_card0_prefix[] = "bu00:";
char mc_delete_card1_prefix[] = "bu10:";
#ifdef SHELL_V41ON
int mc_card_status_table[2] = { 0, -2 };
int mc_unused_6ba0[2] = { -1, -2 };
#elif !defined(SHELL_V1X)   /* (v1.x: after mc_unused_6c6c; the button names are in cdctrl.c) */
int mc_card_status_table[2] = { 0, -2 };
int mc_unused_6ba0[5] = { -1, -2, 0, 0, 0 };
char *mc_button_labels[4] = { "EXIT", "COPY", "COPY ALL", "DELETE" };    /* (not read) */
#endif
int mc_last_button = 0;
int mc_selected_entry = 0;
int mc_state = 0;
Pt mc_icon_positions[2][15] = {      /* icon slots of each card: 3 columns x 5 rows */
#if defined(SHELL_EU) || defined(SHELL_PSONE)
    {
        { 0x03A, 0x11E }, { 0x06A, 0x11E }, { 0x09A, 0x11E }, { 0x09A, 0x0EE }, { 0x06A, 0x0EE },
        { 0x03A, 0x0EE }, { 0x03A, 0x0BE }, { 0x06A, 0x0BE }, { 0x09A, 0x0BE }, { 0x09A, 0x08E },
        { 0x06A, 0x08E }, { 0x03A, 0x08E }, { 0x03A, 0x05E }, { 0x06A, 0x05E }, { 0x09A, 0x05E },
    },
    {
        { 0x1BA, 0x11E }, { 0x1EA, 0x11E }, { 0x21A, 0x11E }, { 0x21A, 0x0EE }, { 0x1EA, 0x0EE },
        { 0x1BA, 0x0EE }, { 0x1BA, 0x0BE }, { 0x1EA, 0x0BE }, { 0x21A, 0x0BE }, { 0x21A, 0x08E },
        { 0x1EA, 0x08E }, { 0x1BA, 0x08E }, { 0x1BA, 0x05E }, { 0x1EA, 0x05E }, { 0x21A, 0x05E },
    },
#else
    {
        { 0x020, 0x145 }, { 0x052, 0x145 }, { 0x084, 0x145 }, { 0x084, 0x113 }, { 0x052, 0x113 },
        { 0x020, 0x113 }, { 0x020, 0x0E1 }, { 0x052, 0x0E1 }, { 0x084, 0x0E1 }, { 0x084, 0x0AF },
        { 0x052, 0x0AF }, { 0x020, 0x0AF }, { 0x020, 0x07D }, { 0x052, 0x07D }, { 0x084, 0x07D },
    },
    {
        { 0x1CA, 0x145 }, { 0x1FC, 0x145 }, { 0x22E, 0x145 }, { 0x22E, 0x113 }, { 0x1FC, 0x113 },
        { 0x1CA, 0x113 }, { 0x1CA, 0x0E1 }, { 0x1FC, 0x0E1 }, { 0x22E, 0x0E1 }, { 0x22E, 0x0AF },
        { 0x1FC, 0x0AF }, { 0x1CA, 0x0AF }, { 0x1CA, 0x07D }, { 0x1FC, 0x07D }, { 0x22E, 0x07D },
    },
#endif
};
#ifdef SHELL_PSONE
Pt mc_icon_positions_pal[2][15] = {  /* (PS one: the same as on NTSC) */
    {
        { 0x03A, 0x11E }, { 0x06A, 0x11E }, { 0x09A, 0x11E }, { 0x09A, 0x0EE }, { 0x06A, 0x0EE },
        { 0x03A, 0x0EE }, { 0x03A, 0x0BE }, { 0x06A, 0x0BE }, { 0x09A, 0x0BE }, { 0x09A, 0x08E },
        { 0x06A, 0x08E }, { 0x03A, 0x08E }, { 0x03A, 0x05E }, { 0x06A, 0x05E }, { 0x09A, 0x05E },
    },
    {
        { 0x1BA, 0x11E }, { 0x1EA, 0x11E }, { 0x21A, 0x11E }, { 0x21A, 0x0EE }, { 0x1EA, 0x0EE },
        { 0x1BA, 0x0EE }, { 0x1BA, 0x0BE }, { 0x1EA, 0x0BE }, { 0x21A, 0x0BE }, { 0x21A, 0x08E },
        { 0x1EA, 0x08E }, { 0x1BA, 0x08E }, { 0x1BA, 0x05E }, { 0x1EA, 0x05E }, { 0x21A, 0x05E },
    },
};
#elif defined(SHELL_V41ON)
Pt mc_icon_positions_pal[2][15] = {  /* the same on the PAL screen (rows 0x3A apart) */
    {
        { 0x020, 0x161 }, { 0x052, 0x161 }, { 0x084, 0x161 }, { 0x084, 0x127 }, { 0x052, 0x127 },
        { 0x020, 0x127 }, { 0x020, 0x0ED }, { 0x052, 0x0ED }, { 0x084, 0x0ED }, { 0x084, 0x0B3 },
        { 0x052, 0x0B3 }, { 0x020, 0x0B3 }, { 0x020, 0x079 }, { 0x052, 0x079 }, { 0x084, 0x079 },
    },
    {
        { 0x1CA, 0x161 }, { 0x1FC, 0x161 }, { 0x22E, 0x161 }, { 0x22E, 0x127 }, { 0x1FC, 0x127 },
        { 0x1CA, 0x127 }, { 0x1CA, 0x0ED }, { 0x1FC, 0x0ED }, { 0x22E, 0x0ED }, { 0x22E, 0x0B3 },
        { 0x1FC, 0x0B3 }, { 0x1CA, 0x0B3 }, { 0x1CA, 0x079 }, { 0x1FC, 0x079 }, { 0x22E, 0x079 },
    },
};
#else
int mc_unused_6c6c[3] = { 0, 30, 60 };
#endif
#ifdef SHELL_V1X
int mc_card_status_table[2] = { 0, -2 };
int mc_unused_6ba0[4] = { -1, -2, 0, 0 };
#endif
extern int mc_card_icon_count[];
extern int disp_buffer_index;
extern int mc_input_lock, mc_fly_slot, mc_copy_group_id, mc_copy_slot;
#ifdef SHELL_MC_COPY_WAIT
extern int shell_strict_license_check;
extern int mc_copy_wait;                /* (v2.2) alternates: wait a frame on every other copy step */
extern int VSync();
#endif
extern int mc_event_error, mc_event_timeout, mc_event_0200, mc_init_done, mc_init_frame, mc_poll_timer;
extern char mc_target_path[];
extern int mc_card_blocks_used[];
extern int mc_confirm_request;
extern char mc_copy_name[];
extern int mc_card_last_event[];
extern int mc_copy_header_buf[];
extern s8 mc_copy_block_count;
extern int mc_copy_phase, mc_copy_offset;
extern char mc_copy_block_buf[];
extern char mc_copy_src_path[], mc_copy_dst_prefix[];
extern char mc_template_sprites[];
extern char mc_template_sprite1[];      /* mc_template_sprites + 0x70 */
extern char mc_sprites_minus2[], mc_sprites_minus1[];   /* mc_sprites - 2 and - 1 sprites: + count * 0x70 = SPR(count - 2/1) */
extern s8 mc_label_count;
extern int mc_refresh_flag;
extern Spr mc_sprites[][99];
/* one of the 4 template sprites of the current buffer */
#define TPL(n) ((Spr *)(mc_template_sprites + disp_buffer_index * 0x1C0 + (n) * 0x70))
/* sprite of the current display buffer (0x2B50 bytes per buffer, 0x70 per sprite) */
#define SPR(n) (&mc_sprites[disp_buffer_index][n])
#if defined(SHELL_JP10) || defined(SHELL_EU21) || defined(SHELL_EU30)
/* v1.0: a file static (mc_build_card_labels keeps it in a register across calls), the third
   word of the file's .bss; nothing uses the two words in front of it.
   Europe: a file static again (in mc_select_entry a store through a sprite pointer makes the
   compiler read disp_buffer_index again, but not this) */
static int mc_bss_unused[2];
static int mc_sprite_count;
#elif defined(SHELL_EU20)
static int mc_sprite_count;     /* (European v2.0: the first word of the file's .bss) */
#else
extern int mc_sprite_count;
#endif
extern int mc_card_file_count[];
extern char mc_header_buf[];
extern int mc_cursor_entry_id, mc_event_ioe;
extern char menu_btn_a_sprite53[];
extern SaveEnt mc_dir_entries[2][16];
extern CardSlot mc_card_state[];
extern int mc_card0_load_index, mc_card1_load_index;    /* mc_card_state[0/1].f10 */
typedef struct { int a, b; } E8;
extern E8 mc_pixel_rects[], mc_clut_rects[];
extern Spr mc_icon_sprites[][45];
extern char mc_dir_entries_last[];      /* mc_dir_entries[0][15] (+0x5C0: card 1's) */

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
#ifdef SHELL_JP10
/* (v1.0: this file has its own copies of font.c's byte helpers, at its end) */
#define util_copy_bytes mc_copy_bytes
#define util_clear_bytes mc_clear_bytes
extern void mc_copy_bytes();
extern void mc_clear_bytes();
#endif
extern int spr_init_from_tim();
#ifdef SHELL_EU30
extern void LoadImage(), spr_init_from_image();
#endif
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
extern int ClearOTagR();
extern int strcmp();
extern int strlen();
extern int abs();
extern int B_OpenEvent();
extern int B_EnableEvent();
extern int B_TestEvent();
extern int SYS_ExitCriticalSection();
extern int A_strcpy();
extern int firstfile2();
extern int nextfile();
extern int strcat();
extern int strncat();
extern int strncmp();
extern int undelete();
extern int SYS_EnterCriticalSection();
extern int B_erase();
extern int B_open();
extern int B_read();
extern int B_close();
extern int B_write();
extern int rename();
extern int B__new_card();
extern int _card_info();
extern int B_UnDeliverEvent();
extern int B_CloseEvent();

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
#ifdef SHELL_V4X
extern int printf();
#endif
#ifdef SHELL_V41ON
extern void mc_upload_icons();
extern int shell_is_pal;
/* v4.1 on: positions stretched to the PAL screen's 512 lines (from NTSC's 440 visible) */
#ifdef SHELL_PSONE
/* (the PS one shells: the scale is 1, as in cdplayer.c. The compiler folds the choice away, but
   mc_select_entry's register allocation still shows it was there) */
#define PAL_Y(y)        (shell_is_pal ? (y) * 1 : (y))
#else
#define PAL_Y(y)        (shell_is_pal ? (y) * 512 / 440 - 28 : (y))
#endif
extern Pt mc_icon_positions_pal[2][15];
#endif
#ifdef SHELL_EU
extern void ptr_debug_stub_12(), ptr_debug_stub_13(), ptr_debug_stub_14();
/* (no mc_refresh_cursor here: the cursors of both cards are redrawn) */
#define mc_refresh_cursor(mode) (mc_select_entry(1), mc_select_entry(0))
#endif
#ifdef SHELL_V1X
/* (v1.x: no mc_refresh_cursor function yet: the cursor is redrawn directly) */
#define mc_refresh_cursor(mode) ((mode) == 0 ? mc_select_entry(0) : (void)0)
#endif

/* per-frame update of the memory card screen */
void mc_update_screen(pad)
    int pad;
{
    int i;

    if (mc_copy_group_id == -1) {
        mc_poll_timer++;
        if (mc_poll_timer >= 0x3D) {
            mc_poll_timer = 0;
            mc_poll_card_event(0);
            mc_poll_card_event(1);
        }
    }
    if (mc_init_done == 0) {
        if (mc_init_frame == 0) {
            mc_read_directory(0);
            mc_read_directory(1);
#ifndef SHELL_V1X
            mc_refresh_flag = 1;
#endif
#ifndef SHELL_JP
            ptr_set_bounds_center_panel();
#endif
        }
        mc_init_frame++;
        if (mc_init_frame >= 3)
            mc_init_done = 1;
        else
            return;
    }
    for (i = 0; i < mc_sprite_count; i++) {
        if (mc_sprites[disp_buffer_index][i].tag != 0x3FE)
            spr_add_to_ot_by_depth(disp_cur_buffer, &mc_sprites[disp_buffer_index][i]);
    }
    if (mc_state == 3)
        mc_handle_pad_no_card(pad);
    if (mc_state == 7) {
        if (mc_load_file_headers_step(0) != -1)
            mc_load_file_headers_step(1);
    } else if (mc_state != 0 && mc_selected_entry != 0) {
        if (mc_confirm_request != 0) {
#ifndef SHELL_JP
            ptr_set_bounds_confirm_dialog();
#endif
#if defined(SHELL_EU) || defined(SHELL_PSONE)
#ifdef SHELL_EU
            spr_set_depth(obj_get_sprite(0xA), 5);
            spr_set_depth(obj_get_sprite(0xB), 5);
            spr_set_depth(obj_get_sprite(0x6E), 6);
            spr_set_depth(obj_get_sprite(0x6F), 6);
#endif
            switch (mc_state) {
            case 4:
                obj_select(0xA);
                break;
            case 5:
                obj_select(0xA);
                break;
            case 6:
                obj_select(0xB);
                break;
            }
#else
#ifdef SHELL_V1X
            spr_set_depth(obj_get_sprite(0xA), 1);
            spr_set_depth(obj_get_sprite(0xB), 1);
            spr_set_depth(obj_get_sprite(0x10), 2);
            spr_set_depth(obj_get_sprite(0x6E), 2);
            spr_set_depth(obj_get_sprite(0x6F), 2);
            spr_set_depth(menu_btn_a_sprite53 + disp_buffer_index * 0x1C00, 3);
#else
            spr_set_depth(obj_get_sprite(0xA), 2);
            spr_set_depth(obj_get_sprite(0xB), 2);
            spr_set_depth(obj_get_sprite(0x11), 3);
            spr_set_depth(obj_get_sprite(0x6E), 3);
            spr_set_depth(obj_get_sprite(0x6F), 3);
            spr_set_depth(menu_btn_a_sprite53 + disp_buffer_index * 0x1C00, 4);
#endif
            spr_set_depth(obj_get_sprite(4), 0x3FE);
            spr_set_depth(obj_get_sprite(5), 0x3FE);
            obj_push_selection();
#ifdef SHELL_V1X
#define MC_BTN_DEPTH 1
#else
#define MC_BTN_DEPTH 3
#endif
            switch (mc_state) {
            case 4:
                spr_set_depth(obj_get_sprite(0xC), MC_BTN_DEPTH);
#if !defined(SHELL_JP) && !defined(SHELL_V40)
                spr_set_depth(obj_get_sprite(0x12), 3);
#endif
                obj_select(0xA);
                break;
            case 5:
                spr_set_depth(obj_get_sprite(0xC), MC_BTN_DEPTH);
#if !defined(SHELL_JP) && !defined(SHELL_V40)
                spr_set_depth(obj_get_sprite(0x13), 3);
#endif
                obj_select(0xA);
                break;
            case 6:
                spr_set_depth(obj_get_sprite(0xD), MC_BTN_DEPTH);
#if !defined(SHELL_JP) && !defined(SHELL_V40)
                spr_set_depth(obj_get_sprite(0x12), 3);
#endif
                obj_select(0xB);
                break;
            }
#endif
            mc_last_button = mc_state;
            mc_confirm_request = 0;
            mc_state = 0;
        } else {
#ifndef SHELL_EU
            obj_clear_selection_stack();
#endif
            obj_select(mc_state);
            mc_last_button = mc_state;
            mc_selected_entry = 0;
            mc_state = 0;
        }
    }
}

/* pad handler for the "no card" state */
void mc_handle_pad_no_card(pad)
    int pad;
{
    if (mc_input_lock == 0) {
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
        A_strcpy(pattern, mc_card0_dir_pattern);
    else
        A_strcpy(pattern, mc_card1_dir_pattern);
    if (firstfile2(pattern, d) == (int)d) {
        do {
            A_strcpy(mc_dir_entries[slot][n + 1].name, d);
#ifndef SHELL_V1X   /* (v1.x: the block counts are not kept) */
            mc_dir_entries[slot][n + 1].blocks = *(int *)(d + 0x18) / 0x2000;
#endif
            n++;
        } while (nextfile(d) == (int)d);
    }
    mc_card_file_count[slot] = n;
}

/* a block header with its icon: the CLUT and up to three 16x16 frames (0x200 bytes) */
typedef struct {
    u8 id[2];
    s8 nblk;    /* 0x02: 0x10 + number of icon frames */
    s8 icons;   /* 0x03: number of blocks in the file */
    u8 pad[0x5C];
    char data[0x20];
    char frames[3][0x80];
} CardIconBlock;
/* block header `n` of card `slot`, the buffer indexed as two rows of 15 */
#define ICONHDR(slot, n) (&((CardIconBlock (*)[15])mc_header_buf)[slot][n])
/* where the TIM of one icon frame is built (v4.0J: a buffer of its own) */
#ifdef SHELL_V40
extern char mc_icon_tim_work[];
#define MC_TIM_WORK mc_icon_tim_work
#else
#define MC_TIM_WORK 0x80020000
#endif

/* per-frame handler while loading the file headers of card `slot` */
int mc_load_file_headers_step(slot)
    int slot;
{
    int unused[12];
    char path[0x10];
    int period;
    int last;
    int nspr;
    int i;
#ifndef SHELL_V41ON
    int first;
#endif

    if (mc_state == 0)
        return;
    if (mc_card_state[slot].f0C <= 0) {
        mc_card_state[slot].f0C++;
        return;
    }
    if (mc_poll_card_event(slot) == -2)
        return -1;
    mc_card_state[slot].f0C = 0;
    if (mc_card0_load_index == -1 && mc_card1_load_index == -1) {
        mc_build_card_labels(0);
        mc_build_card_labels(1);
        mc_state = 0;
        return;
    }
    if (mc_card_state[slot].f10 == -1)
        return;
    if (mc_card_file_count[slot] >= mc_card_state[slot].f10) {
#ifdef SHELL_EU30
        struct { short tpage, u, v; } info;
        struct {
            int mode;
            struct { short x, y; unsigned short w, h; } pixels;
            unsigned int *paddr;
            struct { short x, y; unsigned short w, h; } clut;
            unsigned int *caddr;
        } img;
        SRect r;
#endif
        if (slot == 0) {
            A_strcpy(path, mc_card0_path_prefix);
            period = 0x1E;
        } else {
            A_strcpy(path, mc_card1_path_prefix);
            period = 0x3C;
        }
        last = mc_card_state[slot].f04 - 1;
        strcat(path, mc_dir_entries[slot][mc_card_state[slot].f10].name);
        if (mc_read_file_header(path, ICONHDR(slot, last)) != 0) {
            for (i = mc_card_state[slot].f10; i < mc_card_file_count[slot]; i++)
                A_strcpy(mc_dir_entries[slot][i].name, mc_dir_entries[slot][i + 1].name);
            A_strcpy(mc_dir_entries[slot][i].name, mc_empty_name_read_error);
            mc_card_file_count[slot] -= 1;
            return;
        }
        if (ICONHDR(slot, last)->nblk < 0x11 || ICONHDR(slot, last)->nblk >= 0x14) {
            for (i = mc_card_state[slot].f10; i < mc_card_file_count[slot]; i++)
                A_strcpy(mc_dir_entries[slot][i].name, mc_dir_entries[slot][i + 1].name);
            A_strcpy(mc_dir_entries[slot][i].name, mc_empty_name_bad_blocks);
            mc_card_file_count[slot] -= 1;
            return;
        }
#ifndef SHELL_V1X
        ICONHDR(slot, last)->icons = mc_dir_entries[slot][mc_card_state[slot].f10].blocks;
#endif
        if (ICONHDR(slot, last)->icons <= 0 || ICONHDR(slot, last)->icons >= 0x10) {
            for (i = mc_card_state[slot].f10; i < mc_card_file_count[slot]; i++)
                A_strcpy(mc_dir_entries[slot][i].name, mc_dir_entries[slot][i + 1].name);
            A_strcpy(mc_dir_entries[slot][i].name, mc_empty_name_bad_icons);
            mc_card_file_count[slot] -= 1;
            return;
        }
        mc_dir_entries[slot][mc_card_state[slot].f10].blocks = ICONHDR(slot, last)->icons;
        mc_card_blocks_used[slot] += ICONHDR(slot, last)->icons;
        nspr = ICONHDR(slot, last)->nblk - 0x10;
#ifdef SHELL_V41ON
        mc_upload_icons(slot, last, nspr, mc_card_state[slot].f08);
#else
        first = mc_card_state[slot].f08;
#ifdef SHELL_EU30
        /* The first TIM reserves VRAM. The following frames share its CLUT
         * and occupy adjacent four-word strips on the texture page. (No sprite
         * pointer local: the table is indexed at each use, as in the other builds.) */
        tim_build_image_packet(MC_TIM_WORK, 4, 0x10, 0, ICONHDR(slot, last)->frames[0], ICONHDR(slot, last)->data);
        spr_init_from_tim(&mc_icon_sprites[slot][first], MC_TIM_WORK, 1);
        spr_set_size(&mc_icon_sprites[slot][first], 0x20, 0x20);
        spr_set_depth(&mc_icon_sprites[slot][first], 0x203);
        img.mode = 0;
        img.pixels.x = mc_icon_sprites[slot][first].r1.x;
        img.pixels.y = mc_icon_sprites[slot][first].r1.y;
        img.pixels.w = mc_icon_sprites[slot][first].r1.w / 4;
        img.pixels.h = mc_icon_sprites[slot][first].r1.h;
        img.paddr = 0;
        img.clut.x = mc_icon_sprites[slot][first].r0.x;
        img.clut.y = mc_icon_sprites[slot][first].r0.y;
        img.clut.w = mc_icon_sprites[slot][first].r0.w;
        img.clut.h = mc_icon_sprites[slot][first].r0.h;
        img.caddr = 0;
        info.tpage = mc_icon_sprites[slot][first].tpage;
        info.u = mc_icon_sprites[slot][first].u0;
        info.v = mc_icon_sprites[slot][first].v0;
        first++;
        for (i = 1; i < nspr; i++) {
            img.pixels.x += 4;
            info.u += 16;
            r.x = img.pixels.x;
            r.y = img.pixels.y;
            r.w = img.pixels.w;
            r.h = img.pixels.h;
            LoadImage(&r, ICONHDR(slot, last)->frames[i]);
            spr_init_from_image(&mc_icon_sprites[slot][first], &img, &info, 1);
            spr_set_size(&mc_icon_sprites[slot][first], 0x20, 0x20);
            spr_set_depth(&mc_icon_sprites[slot][first], 0x203);
            first++;
        }
#else
        for (i = 0; i < nspr; i++) {
            tim_build_image_packet(MC_TIM_WORK, 4, 0x10, 0, ICONHDR(slot, last)->frames[i], ICONHDR(slot, last)->data);
            spr_init_from_tim(&mc_icon_sprites[slot][first], MC_TIM_WORK, 1);
            spr_set_size(&mc_icon_sprites[slot][first], 0x20, 0x20);
            spr_set_depth(&mc_icon_sprites[slot][first], 0x203);
            first++;
        }
#endif
#endif
        mc_create_icon_sprites(slot, period, last);
        mc_card_state[slot].f08 += nspr;
        mc_card_state[slot].f04++;
        mc_card_state[slot].f10++;
    } else {
        mc_card_icon_count[slot] = mc_card_state[slot].f08;
        mc_card_state[slot].f10 = -1;
    }
}

#ifdef SHELL_V41ON
typedef struct { short x, y, w, h; } RECT;

/* the sprite as sprite.c builds it (0x70 bytes) */
typedef struct {
    short type;
    short pad;
    char sprt[0x14];
    struct {
        unsigned long tag;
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
    } poly;                     /* 0x18 */
    short tpage;                /* 0x40 */
    short x, y;                 /* 0x42 */
    short w, h;                 /* 0x46 */
    short cx, cy, cw, ch;       /* 0x4A clut rect */
    short ix, iy, iw, ih;       /* 0x52 image rect */
    char rest[0x70 - 0x5A];
} IconSpr;

#define setXYWH(p, _x0, _y0, _w, _h) ((p)->x0 = (_x0), (p)->y0 = (_y0), (p)->x1 = (_x0) + (_w), (p)->y1 = (_y0), (p)->x2 = (_x0), (p)->y2 = (_y0) + (_h), (p)->x3 = (_x0) + (_w), (p)->y3 = (_y0) + (_h))
#define setUVWH(p, _u0, _v0, _w, _h) ((p)->u0 = (_u0), (p)->v0 = (_v0), (p)->u1 = (_u0) + (_w) - 1, (p)->v1 = (_v0), (p)->u2 = (_u0), (p)->v2 = (_v0) + (_h) - 1, (p)->u3 = (_u0) + (_w) - 1, (p)->v3 = (_v0) + (_h) - 1)
extern int GetTPage(), GetClut(), gfx_get_hires_flag();
extern void LoadImage(), SetPolyFT4(), spr_set_color();

/* upload the n icon frames of block header `blk` of card `slot` (16x16, 4 bits per pixel, one
   CLUT) side by side to VRAM, and make them sprites mc_icon_sprites[slot][first..] (v4.1 on:
   instead of building a TIM for each frame) */
void mc_upload_icons(slot, blk, n, first)
    int slot, blk, n, first;
{
    IconSpr *spr;
    int tpage, hires;
    int px, py, cx, cy;
    RECT prect, crect, r;
    int i, u, v;

    if (vram_alloc_rects(n * 4, 16, 16, 1, &prect, &crect) == 0)
        return;
    vram_mark_pixel_rect(&prect);
    px = prect.x;
    py = prect.y;
    vram_mark_clut_rect(&crect);
    cx = crect.x;
    cy = crect.y;
    tpage = GetTPage(0, 0, px, py);
    hires = gfx_get_hires_flag();
    if (hires) {    /* (both arms are empty in this build) */
    } else {
    }
    r.x = px;
    r.y = py;
    r.w = 4;
    r.h = 16;
    for (i = 0; i < n; i++) {
        u = px % 64;    /* (u, v and tpage are never read; the macro below spells them out again) */
        v = py % 256;
        LoadImage(&r, ICONHDR(slot, blk)->frames[i]);
        spr = (IconSpr *)&mc_icon_sprites[slot][first + i];
        spr->type = 1;
        SetPolyFT4(&spr->poly);
        spr->x = 0;
        spr->y = 0;
        spr_set_size(spr, 32, 32);
        spr->tpage = GetTPage(0, 0, px, py);
        spr->poly.tpage = spr->tpage;
        setXYWH(&spr->poly, 0, 0, spr->w, spr->h);
        setUVWH(&spr->poly, px % 64 + i * 16, py % 256, 16, 16);
        spr->poly.clut = GetClut(cx, cy);
        spr->ix = px;
        spr->iy = py;
        spr->iw = 4;
        spr->ih = 16;
        spr->cx = cx;
        spr->cy = cy;
        spr->cw = 16;
        spr->ch = 1;
        spr_set_color(spr, 0x80, 0x80, 0x80);
        spr_set_depth(spr, 0x203);
        r.x += 4;
    }
    r.x = cx;
    r.y = cy;
    r.w = 16;
    r.h = 1;
    LoadImage(&r, ICONHDR(slot, blk)->data);
}
#endif

/* a block header seen as text: the save title starts at byte 4 */
typedef struct {
    char magic[4];
    char title[0x1FC];
} CardHdrText;
#define TITLE(slot, n) (((CardHdrText (*)[15])mc_header_buf)[slot][n].title)

#ifndef setUVWH
#define setUVWH(p, _u0, _v0, _w, _h) ((p)->u0 = (_u0), (p)->v0 = (_v0), (p)->u1 = (_u0) + (_w) - 1, (p)->v1 = (_v0), (p)->u2 = (_u0), (p)->v2 = (_v0) + (_h) - 1, (p)->u3 = (_u0) + (_w) - 1, (p)->v3 = (_v0) + (_h) - 1)
#endif

/* the label images (TIMs) rendered from the titles: two per card, 0x8040 bytes each */
#if defined(SHELL_V1X)
#define MC_LABEL_TIMS 0x80186000
#elif defined(SHELL_V4X)
#define MC_LABEL_TIMS 0x80167000
#else
#define MC_LABEL_TIMS 0x80166000
#endif

/* build the two title-line strings for card `slot` and fill its 16 save-icon entries (ent[0..15]; ent[k] is offset k*16 in y),
   then (first card only, outside Europe) put the two label sprites on the list with their texture corners */
void mc_build_card_labels(slot)
    int slot;
{
    char line1[0x201];
    char line2[0x201];
    char *q;
    int i, len;
    int a;

    util_clear_bytes(line1, 0x201);
    util_clear_bytes(line2, 0x201);
    if (slot == 0) {
        A_strcpy(line1, mc_card0_blank_line1);
        A_strcpy(line2, mc_card0_blank_line2);
    } else {
        A_strcpy(line1, mc_card1_blank_line1);
        A_strcpy(line2, mc_card1_blank_line2);
    }
    for (i = 0; i < mc_card_state[slot].f04 - 1; i++) {
        len = strlen(TITLE(slot, i));
        if (len < 0x20) {
            strncat(line1, TITLE(slot, i), len);
            strcat(line1, mc_label_nl_a);
            strcat(line2, mc_label_nl_b);
        } else {
            q = &mc_header_buf[slot * 0x1E00 + i * 0x200 + 0x24];
            strncat(line1, TITLE(slot, i), 0x20);
#ifdef SHELL_JP10
            strncat(line2, q, len - 0x20);
            if (len - 0x20 != 0x20)
                strcat(line2, mc_label_nl_c);
#else
            strncat(line2, q, len >= 0x41 ? 0x20 : len - 0x20);
            if (len < 0x40)
                strcat(line2, mc_label_nl_c);
#endif
        }
    }
    for (; i < 0xF; i++) {
        strcat(line1, mc_label_nl_d);
        strcat(line2, mc_label_nl_e);
    }
    a = mc_render_label_sprite((char *)MC_LABEL_TIMS + slot * 0x10080, line1, 6);
    len = mc_render_label_sprite(slot * 0x10080 + (MC_LABEL_TIMS + 0x8040), line2, 7);
    for (i = 0; i < 16; i++) {
        mc_dir_entries[slot][i].f10 = (a << 8) | len;
        mc_dir_entries[slot][i].id = a * 0x8040 + MC_LABEL_TIMS;
        mc_dir_entries[slot][i].f00 = TPL(0)->u0;
        mc_dir_entries[slot][i].f04 = TPL(1)->u0;
        mc_dir_entries[slot][i].f08 = TPL(0)->v0 + i * 16;
        mc_dir_entries[slot][i].f0C = TPL(1)->v0 + i * 16;
    }
#ifdef SHELL_EU
    /* (both cards have their labels here, each with its own pair of templates; the condition
       is still a statement boundary for the compiler: without it the assembler orders the
       corner bytes differently) */
    if (1) {
        mc_sprite_count += 2;
        util_copy_bytes(TPL(slot * 2), SPR(mc_sprite_count - 2), 0x70);
        util_copy_bytes(TPL((slot << 1) + 1), SPR(mc_sprite_count - 1), 0x70);
#else
    if (slot == 0) {
        mc_sprite_count += 2;
        util_copy_bytes(TPL(0), SPR(mc_sprite_count - 2), 0x70);
        util_copy_bytes(TPL(1), SPR(mc_sprite_count - 1), 0x70);
#endif
        setUVWH(SPR(mc_sprite_count - 2), mc_dir_entries[slot][0].f00, mc_dir_entries[slot][0].f08, 0x100, 0x10);
        setUVWH(SPR(mc_sprite_count - 1), mc_dir_entries[slot][0].f04, mc_dir_entries[slot][0].f0C, 0x100, 0x10);
    }
    mc_input_lock = 0;
}

/* pad handler for the main card list */
void mc_handle_pad_file_list(pad)
    int pad;
{
#ifdef SHELL_JP
    if (mc_input_lock != 0)
        return;
    if (pad & 0xF000F0) {
        mc_state = obj_get_selected_id();
        if (obj_pop_selection() < 0) {
            obj_push_selection();
            if (obj_select(0x1E) != -1)
                mc_select_entry(0x1E);
            else if (obj_select(0x3C) != -1)
                mc_select_entry(0x3C);
        } else {
            mc_refresh_cursor(0);
        }
    }
#else
#ifdef SHELL_V41ON
    int unused;
#else
    int unused[2];
#endif
    if (mc_input_lock != 0)
        return;
    if (pad & 0xF000F0) {
        mc_state = obj_get_selected_id() % 10;
#ifdef SHELL_EU
        switch (mc_state) {             /* COPY, COPY ALL, DELETE: the button's toggle off */
        case 4:
            ptr_debug_stub_12(0, 0);
            break;
        case 5:
            ptr_debug_stub_12(1, 0);
            break;
        case 6:
            ptr_debug_stub_12(2, 0);
            break;
        }
#endif
        if (obj_pop_selection() < 0) {
#if defined(SHELL_EU) || defined(SHELL_PSONE)
            /* the button and its two shadow objects */
            obj_select(mc_state);
            obj_push_selection();
            obj_select(mc_state + 10);
            obj_push_selection();
            obj_select(mc_state + 20);
            obj_push_selection();
            obj_select(mc_state);
#else
            obj_push_selection();
#endif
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
    }
#endif
    else if (pad & 0x50005000) {
        obj_navigate_keys();
    } else if ((pad & 0x80008) && (pad & 0x20002) && (pad & 0x40004)) {
        if (pad & 0x10001) {
            if (strncmp(mc_target_path, mc_card0_name_prefix, 5) == 0 || strncmp(mc_target_path, mc_card1_name_prefix, 5) == 0) {
                if (undelete(mc_target_path) == 0)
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

    disp_buffer_index = 0;
    if (mode == 0) {
        mc_confirm_request = 0;
        mc_input_lock = 1;
        mc_copy_group_id = -1;
        mc_fly_slot = -1;
        mc_copy_slot = -1;
        mc_poll_timer = 0;
        mc_sprite_count = 0;
        mc_label_count = 0;
        mc_cursor_entry_id = 0;
        mc_init_done = 0;
        mc_init_frame = 0;
        util_clear_bytes(mc_dir_entries, 0xB80);
        util_clear_bytes(mc_target_path, 0x40);
        {
        int i;
        for (i = 0; i < 2; i++) {
            mc_card_state[i].f00 = 0;
            mc_card_state[i].f04 = 1;
            mc_card_state[i].f08 = 0;
            mc_card_state[i].f0C = 0;
            mc_card_state[i].f10 = 1;
            mc_card_blocks_used[i] = 0;
            mc_card_last_event[i] = 0;
        }
        }
        cdp_noop();
        SYS_EnterCriticalSection();
        mc_event_ioe = B_OpenEvent(0xF4000001, 4, 0x2000, 0);
        mc_event_error = B_OpenEvent(0xF4000001, 0x8000, 0x2000, 0);
        mc_event_timeout = B_OpenEvent(0xF4000001, 0x100, 0x2000, 0);
        mc_event_0200 = B_OpenEvent(0xF4000001, 0x200, 0x2000, 0);
        B_EnableEvent(mc_event_ioe);
        B_EnableEvent(mc_event_error);
        B_EnableEvent(mc_event_timeout);
        B_EnableEvent(mc_event_0200);
        SYS_ExitCriticalSection();
    }
    if (mode != 0)
        mc_state = 7;
    else
        mc_state = 0;
    mc_last_button = 3;
#ifdef SHELL_V41ON
    if (vram_alloc_rects(0x40, 0x100, 0x10, 1, &mc_pixel_rects[mode], &mc_clut_rects[mode])) {
#else
    if (vram_alloc_rects(0x40, 0x100, 0x10, 1, &mc_pixel_rects[mode], &mc_clut_rects[mode]) != 0) {
#endif
        vram_mark_pixel_rect(&mc_pixel_rects[mode]);
        vram_mark_clut_rect(&mc_clut_rects[mode]);
#ifdef SHELL_V40
    } else {
        printf(mc_icon_area_err);
#endif
    }
    if (mc_clut_rects != &mc_clut_rects[mode]) {
        B_erase(mc_card1_tmp_path);
        return;
    }
    B_erase(mc_card0_tmp_path);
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
#if defined(SHELL_EU) || defined(SHELL_PSONE)
        sel = obj_pop_selection(pad);
        if (sel < 0)
            sel = 4;
        obj_select(sel % 10);
        while (obj_pop_selection() != -1)
            ;
        mc_state = 0;
        mc_refresh_cursor(0);
        ptr_set_bounds_center_panel();
#ifdef SHELL_EU
        ptr_debug_stub_13(2);
#endif
#else
        n = obj_pop_selection(pad);
        if (n < 0)
            n = 4;
#ifdef SHELL_JP
        obj_select(n);
        mc_state = 0;
        mc_refresh_cursor(0);
#else
        obj_select(n % 10);
        while (obj_pop_selection() != -1)
            ;
        mc_state = 0;
        mc_refresh_cursor(0);
        ptr_set_bounds_center_panel();
#endif
#endif
    } else if (pad & 0xF000F0) {
        mc_selected_entry = obj_get_selected_id(pad);
        sel = obj_pop_selection();
#if defined(SHELL_EU) || defined(SHELL_PSONE)
        obj_select(sel);
        obj_push_selection();
#endif
        if (sel < 0) {
            obj_push_selection();
            obj_select(mc_last_button);
        } else {
#if defined(SHELL_EU) || defined(SHELL_PSONE)
            if (sel % 10 == 5) {        /* COPY ALL (or one of its shadows) */
#else
            if (sel == 5) {
#endif
                for (i = 0; i != 0xF; i++) {
                    base = mc_selected_entry < 0x3C ? 0x1E : 0x3C;
                    obj_select(base + i);
                    obj_push_selection();
                }
            }
            mc_confirm_request = 1;
#ifndef SHELL_JP
            ptr_set_bounds_confirm_dialog();
#endif
        }
    } else if (pad & 0x80008000) {
        if (sel >= 0x3C && obj_select(0x1E) >= 0) {
            mc_refresh_cursor(1);
            mc_select_entry(0x1E);
#ifndef SHELL_JP
            ptr_set_bounds_card1_list();
#endif
        }
    } else if (pad & 0x20002000) {
        if (sel < 0x3C && obj_select(0x3C) >= 0) {
            mc_refresh_cursor(1);
            mc_select_entry(0x3C);
#ifndef SHELL_JP
            ptr_set_bounds_card2_list();
#endif
        }
    }
}

/* read the first sector of a file ("bu00:..." path) */
int mc_read_file_header(path, buf)
    char *path;
    void *buf;
{
    int fd;

    fd = B_open(path, 3);
    if (fd == -1)
        return -1;
    if (B_read(fd, buf, 0x200) != 0x200) {
        B_close(fd);
        return -1;
    }
    B_close(fd);
    return 0;
}

/* open the icon animation sprites of a file in the list */
void mc_create_icon_sprites(slot, x0, blkno)
    int slot, x0, blkno;
{
    struct {
        int a, b, c;
        int d, e;
#ifndef SHELL_V1X
        int f, g;       /* (v1.x: the menu packet has no f/g yet) */
#endif
        int h, i, j, k;
        int mode;
        int z;
        void (*cb)();
        int color;
    } menu;
    int first;
    int win, n, k, w;

    menu.c = 0;
    menu.d = 0x140;
    menu.e = 0x140;
#ifndef SHELL_JP
    menu.f = 0x32;
    menu.g = 0x32;
#endif
    menu.h = 0;
    menu.i = 0;
    menu.j = 0;
    menu.k = 0;
    menu.mode = 2;
    menu.z = 0;
    menu.cb = mc_handle_pad_cursor;
    menu.color = 0xF9F0F9F0;
    menu.a = slot + 3;
    menu.b = x0 + blkno;
    w = HDR(slot, blkno)->nblk - 0x10;
    first = mc_card_state[slot].f08;
    for (k = 0; k < HDR(slot, blkno)->icons; k++) {
#ifdef SHELL_V41ON
        if (shell_is_pal) {
            spr_set_position(&mc_icon_sprites[slot][first],
                             mc_icon_positions_pal[slot][mc_card_state[slot].f00].x + MC_ICON_OFS_OPEN,
                             mc_icon_positions_pal[slot][mc_card_state[slot].f00].y + MC_ICON_OFS_OPEN);
        } else {
            spr_set_position(&mc_icon_sprites[slot][first],
                             mc_icon_positions[slot][mc_card_state[slot].f00].x + MC_ICON_OFS_OPEN,
                             mc_icon_positions[slot][mc_card_state[slot].f00].y + MC_ICON_OFS_OPEN);
        }
#else
        spr_set_position(&mc_icon_sprites[slot][first],
                         mc_icon_positions[slot][mc_card_state[slot].f00].x + MC_ICON_OFS_OPEN,
                         mc_icon_positions[slot][mc_card_state[slot].f00].y + MC_ICON_OFS_OPEN);
#endif
        win = obj_create_from_sprite(&menu, &mc_icon_sprites[slot][first]);
        for (n = 1; n < w; n++) {
            obj_add_anim_frame(win, &mc_icon_sprites[slot][first + n]);
        }
        mc_card_state[slot].f00++;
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

/* remove the entry of the file matching mc_copy_name from card `card`'s list */
void mc_remove_file_from_list(card)
    int card;
{
    int i, j;

    for (i = 1; i != 0x10; i++) {
        if (strcmp(mc_copy_name, mc_dir_entries[card][i].name) == 0) {
            for (j = i; j < 0xF; j++)
                util_copy_bytes(&mc_dir_entries[card][j + 1], &mc_dir_entries[card][j], 0x5C);
#ifdef SHELL_JP10
            util_clear_bytes(mc_dir_entries[card][15], 0x5C);  /* (v1.0: the entry is passed by value) */
#else
            util_clear_bytes(mc_dir_entries_last + card * 0x5C0, 0x5C);
#endif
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
        if (strcmp(name, mc_dir_entries[card][i].name) == 0)
            return -1;
    }
    return 0;
}

/* render a text label into a texture and create its sprite; returns the sprite index */
#define CUR_SPR (mc_template_sprites + disp_buffer_index * 0x1C0 + mc_label_count * 0x70)

int mc_render_label_sprite(tex, text, x)
    char *tex, *text;
    int x;
{
    util_clear_bytes(tex, 0x8040);
    font_render_string(text, tex, 0, 0, 0, 0, 0xFFFF, 0, 1);
#ifdef SHELL_EU
    if (mc_label_count < 4) {
#else
    if (mc_label_count < 2) {
#endif
        mc_label_count = mc_label_count;
        vram_free_pixel_rect(&mc_pixel_rects[mc_label_count]);
        vram_free_pixel_rect(&mc_clut_rects[mc_label_count]);
        spr_init_from_tim(CUR_SPR, tex, 1);
#if defined(SHELL_EU) || defined(SHELL_PSONE)
        spr_set_position(CUR_SPR, (x << 8) - 0x53E, 0x196);
#elif defined(SHELL_V41ON)
        spr_set_position(CUR_SPR, (x << 8) - 0x540, PAL_Y(0x19B));
#else
        spr_set_position(CUR_SPR, (x << 8) - 0x540, 0x19B);
#endif
        spr_set_size(CUR_SPR, 0x100, 0x20);
        spr_set_shade_tex(CUR_SPR, 1);
        spr_set_depth(CUR_SPR, 2);
    }
    return mc_label_count++;
}

#if !defined(SHELL_EU) && !defined(SHELL_V1X)
void mc_refresh_cursor(mode)
    int mode;
{
    if (mode == 0)
        mc_select_entry();
}
#endif


#ifdef SHELL_EU
/* NON_MATCHING: the European mc_select_entry (both cards' label pairs are rebuilt, once after
 * mc_refresh_flag is set, and the entries' label rectangles moved without the cursor check).
 * 624 instructions as in the ROM, 8 edits and 16 register differences in eu20/eu21/eu30.
 * The first 529 instructions match. At the end the two pairs of position loads and the
 * reload of the entry pointer are early. The ROM has lab/first/second in $t5/$s1/$ra,
 * the draft in $s1/$ra/$t5. The second label's right and bottom masks also trade places
 * (check the store offsets too, which shellmatch normalises).
 * What the ROM's end shows, and what gives it:
 * - mc_sprite_count is a file static in Europe: a store through a pointer makes the compiler
 *   read disp_buffer_index again but never the count.
 * - a label address comes in three forms. (1) As a value that is the only label address of its
 *   basic block (a call argument, or a pointer variable used in a later block) the -4 goes
 *   into the symbol: `mc_sprites - 0x1C0` as the base, the corner bytes at their own offsets
 *   0x24..0x3D; a store through such a variable is one the compiler cannot place, so it reads
 *   disp_buffer_index again afterwards. (2) Two such values assigned in one block share
 *   `mc_sprites + disp_buffer_index * 0x2B50` and each ends in its own `addiu -0x1C0`, which
 *   the ASSEMBLER then folds into the offsets of the stores that follow (below). (3) Written
 *   as LABEL(n) in a store, or via a pointer it can substitute, uopt folds
 *   the -4 into every offset (-0x19C..-0x183 from `mc_sprites`).
 *   The loop's four rectangle groups are form (1), with the -4 on the row pointer.
 *   In the tail the two form (2) pointers can also be assigned in the SAME block as the
 *   stores. Name the row first, take q from it, then advance the index by assigning
 *   first = second before taking spr. Changing first stops uopt substituting q's address
 *   into its first store. Using second directly instead loses both addiu instructions.
 * - the ROM's sixteen stores, in the order the source made them (the assembler keeps the order
 *   of stores through different base registers): label 1's first three corners through
 *   `lab + first` (form 1; `lab` stays in $t5 to the end); its fourth corner through $a0;
 *   label 2's first three corners through $v0; its fourth corner through `lab + second`.
 *   $a0 and $v0 are form (2), sharing $v1.
 * - label 2's odd mix (v0, u1, v1, v2 at folded offsets, then `addiu $v0, $v0, -0x1C0`, then
 *   u2 and u0 at their own offsets) is the assembler's doing and needs no source for itself:
 *   as1 sinks an `addiu r, r, K` below the stores through r, rewriting their offsets. When r
 *   is never set again it sinks to the end of the block (the dead `addiu $a0, $a0, -0x1C0`
 *   after the epilogue's loads); when r is set again (here $v0 becomes `lab + second`) it
 *   stops part of the way. So the source is one pointer for label 2 whose register is reused
 *   for the next address, and the open question is only the register allocation.
 * - the registers say the end is at least four basic blocks: `lab`'s assignment; the six
 *   stores through `lab + first`; the two form (2) pointers with label 2's positions; the last
 *   two stores. ($v0 holds three addresses, $v1 vpos1 and then the shared base, $a0 upos1 and
 *   then label 1's pointer, $a1 two masks: uopt's interference is per block, so these never
 *   share one.) uopt ends a block at a call, at a label, and after the statement in which its
 *   count of variable loads (LOD; a local assigned earlier in the block is not counted)
 *   reaches thirty. Dead assignments to force those cuts after the copy did not fix
 *   the registers. A cut between the two pointer assignments and their stores leaves
 *   too few simultaneous live values. Keep the two loads for label 2 BEFORE the block
 *   that forms q and spr, so upos2 and vpos2 live across the cut ($a2 and $t0).
 * - the comma expressions give the masks on all but u0 and u2, and the fourth corners
 *   reuse u1 and v2. The split after v1 of label 1 leaves room for row after rect.
 *   With this draft, splitting the second group and last corner onto separate source
 *   lines puts the addiu before all six stores instead of after four.
 * Tried for the end: setUVWH() on LABEL(n), on pointers assigned in place, behind `if (1)`
 * or by a do/while macro, on `&lab[n]`, with int and unsigned long positions, with and without
 * the four locals; the chained pairs of the other shells' version; `(&LABEL(0))[n]` and eight more
 * spellings of the address written out (in a store the compiler folds them all like LABEL(n));
 * one pointer variable for all three roles of $v0; a nested block with its own pointer (no
 * block boundary); a version macro with equal arms in the stored values; every order of the
 * drafted statements with every choice of the `0,` members.
 * Where the 8 edits and 16 register differences come from (each checked by editing this
 * draft's compiler output by hand, as an experiment):
 * - 13 register differences are one colouring permutation: the draft colours `second` and
 *   `first` before `lab`, the ROM `lab` first ($t5), then `second` ($ra) and `first` ($s1).
 * - all 8 edits are five CUR loads that the assembler schedules a few instructions early.
 *   One `.noalias $2,$12` in the compiler's output puts them in place. uopt writes that
 *   directive only while the address stored through $v0 is still an expression rooted at
 *   mc_sprites, not a variable.
 * - 3 register differences are the order of `upos2 + 0xFF` and `vpos2 + 0xF`.
 * The next thing to find is the source form that gives that .noalias: the label base has to
 * survive the stores that make the compiler reload disp_buffer_index (a variable does) and
 * still reach the last stores as an expression the optimizer can see through (a variable
 * does not). Also tried: both pointers assigned one block before their stores (no
 * `first = second` needed, 17 edits and 40 register differences); a form with the ROM's
 * colouring (13 and 3, the middle offsets folded); 64,762 combinations of statement forms
 * and block cuts, none at 8 edits or fewer.
 * Stand-ins in this draft, all in SET_LABEL_UVS(): the empty range check, the inner
 * do/while (0), and `first = second` (docs/matching.md lists them). */
#define LABEL(n) (&mc_sprites[disp_buffer_index][mc_sprite_count - 4 + (n)])
#define TPLS(n) (&((Spr (*)[4])mc_template_sprites)[disp_buffer_index][n])
#define CUR (mc_dir_entries[cardi][idx])
/* (the same address with the -4 on the row pointer: assigned to a pointer, the compiler then keeps
   `mc_sprites - 0x1C0` as the base and the fields at their own offsets, as the ROM's loop has
   them, instead of folding the -4 into every load) */
#define LABELP(n) (&(mc_sprites[disp_buffer_index] - 4)[mc_sprite_count + (n)])
/* Keep the stores on one source line for as1. The two STAND-INS are the empty range
   check (enough blocks for the ROM's saved registers) and the inner do/while (keeps the
   two addresses in spr in separate blocks so both get $v0). The check is a guess. */
#define SET_LABEL_UVS() \
    do { \
        lab = LABEL(0); \
        if (first >= 4 || second >= 4) {} \
        upos1 = CUR.f00; \
        vpos1 = CUR.f08; \
        (lab[first].u0 = upos1, lab[first].v0 = vpos1, \
         lab[first].u1 = upos1 + 0xFF, lab[first].v1 = vpos1); \
        (lab[first].u2 = upos1, lab[first].v2 = vpos1 + 0xF); \
        upos2 = CUR.f04; \
        vpos2 = CUR.f0C; \
        do { \
            row = mc_sprites[disp_buffer_index]; \
            q = &row[mc_sprite_count - 4 + first]; \
            first = second; \
            (spr = &row[mc_sprite_count - 4 + first], \
             q->u3 = upos1 + 0xFF, q->v3 = vpos1 + 0xF); \
            (spr->u0 = upos2, spr->v2 = vpos2 + 0xF, spr->v0 = vpos2, \
             spr->u1 = upos2 + 0xFF, spr->v1 = vpos2); \
            spr->u2 = upos2; \
        } while (0); \
        (spr = &lab[first], spr->v3 = vpos2 + 0xF, spr->u3 = upos2 + 0xFF); \
    } while (0)

void mc_select_entry(sel)
    int sel;
{
    int cardi;
    int card;
    int i;
    int first, second;
    Spr *lab;                   /* the first of the four label sprites */
    Spr *q, *spr;
    int upos1, upos2;
    short rect[4];
    int idx;
    int slot;
    int base1, base2;
    int vpos1, vpos2;
    Spr *row;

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
    if (mc_refresh_flag != 0) {
        mc_refresh_flag = 0;
        for (slot = 0; slot < 2; slot++) {
            spr = LABELP(slot * 2);
            rect[0] = spr->r1.x;
            rect[1] = spr->r1.y;
            rect[2] = spr->r1.w;
            rect[3] = spr->r1.h;
            vram_free_pixel_rect(rect);
            spr = LABELP(slot * 2);
            rect[0] = spr->r0.x;
            rect[1] = spr->r0.y;
            rect[2] = spr->r0.w;
            rect[3] = spr->r0.h;
            vram_free_clut_rect(rect);
            spr_init_from_tim(TPLS(slot * 2), slot * 0x10080 + 0x80166000, 1);
            spr_set_position(TPLS(slot * 2), 0xC2, 0x196);
            spr_set_size(TPLS(slot * 2), 0x100, 0x20);
            spr_set_shade_tex(TPLS(slot * 2), 1);
            spr = LABELP(slot * 2);
            rect[0] = spr[1].r1.x;
            rect[1] = spr[1].r1.y;
            rect[2] = spr[1].r1.w;
            rect[3] = spr[1].r1.h;
            vram_free_pixel_rect(rect);
            spr = LABELP(slot * 2);
            rect[0] = spr[1].r0.x;
            rect[1] = spr[1].r0.y;
            rect[2] = spr[1].r0.w;
            rect[3] = spr[1].r0.h;
            vram_free_clut_rect(rect);
            spr_init_from_tim(TPLS(slot * 2 + 1), slot * 0x10080 + 0x8016E040, 1);
            spr_set_position(TPLS(slot * 2 + 1), 0x1C2, 0x196);
            spr_set_size(TPLS(slot * 2 + 1), 0x100, 0x20);
            spr_set_shade_tex(TPLS(slot * 2 + 1), 1);
            if (mc_cursor_entry_id == mc_dir_entries[cardi][0].id) {
                base1 = mc_dir_entries[cardi][0].f08;
                base2 = mc_dir_entries[cardi][0].f0C;
            } else {
                base1 = mc_dir_entries[card][0].f08;
                base2 = mc_dir_entries[card][0].f0C;
            }
            for (i = 0; i < 16; i++) {
                vpos1 = mc_dir_entries[cardi][i].f08 - base1;
                vpos2 = mc_dir_entries[cardi][i].f0C - base2;
                mc_dir_entries[cardi][i].f00 = TPLS(slot * 2)->u0;
                mc_dir_entries[cardi][i].f04 = TPLS(slot * 2 + 1)->u0;
                mc_dir_entries[cardi][i].f08 = TPLS(slot * 2)->v0 + vpos1;
                mc_dir_entries[cardi][i].f0C = TPLS(slot * 2 + 1)->v0 + vpos2;
            }
        }
        mc_cursor_entry_id = CUR.id;
    }
    util_copy_bytes_b(TPLS(first), LABEL(first), 0x70);
    util_copy_bytes_b(TPLS(second), LABEL(second), 0x70);
    SET_LABEL_UVS();
    mc_cursor_entry_id = CUR.id;
}
#undef CUR
#undef TPLS
#undef SET_LABEL_UVS
#undef LABELP
#undef LABEL
#elif !defined(SHELL_V4X)
#include "mcselect.c"
#line 1471 "memcard.c"
#endif

#ifdef SHELL_JP10
/* (the header step ends in a bare `return;`: the 0x80 its caller gets is mc_copy_offset's value, left
   in $v0 by the store; `return 0x80;` keeps the two apart in $v1/$v0) */
/* (v1.0: no retries, so no retry counter) */
int mc_copy_file_step(slot, name)
    int slot;
    char *name;
{
    char dst[0x40];
    char tmp[0x40];
    char path[8];

    if (name != NULL) {
        if (slot == 0) {
            A_strcpy(path, mc_copy_src_card0);
            A_strcpy(mc_copy_dst_prefix, mc_copy_dst_card1);
        } else {
            A_strcpy(path, mc_copy_src_card1);
            A_strcpy(mc_copy_dst_prefix, mc_copy_dst_card0);
        }
        A_strcpy(dst, path);
        A_strcpy(mc_copy_src_path, mc_copy_dst_prefix);
        A_strcpy(tmp, mc_copy_dst_prefix);
        strcat(dst, name);
        strcat(mc_copy_src_path, name);
        strcat(tmp, mc_tmp_name_create);
        A_strcpy(mc_copy_name, name);
        mc_src_fd = B_open(dst, 1);
        if (mc_src_fd == -1) {
            mc_src_fd = 0;
            return -1;
        }
        if (B_read(mc_src_fd, mc_copy_header_buf, 0x80) == -1) {
            B_close(mc_src_fd);
            mc_src_fd = 0;
            return -1;
        }
        B_erase(tmp);
        mc_dst_fd = B_open(tmp, (mc_copy_block_count << 16) | 0x200);
        if (mc_dst_fd == -1) {
            B_close(mc_src_fd);
            mc_src_fd = 0;
            return -1;
        }
        B_close(mc_dst_fd);
        mc_dst_fd = B_open(tmp, 2);
        if (mc_dst_fd == -1) {
            B_close(mc_src_fd);
            mc_src_fd = 0;
            B_erase(tmp);
            return -1;
        }
        if (B_write(mc_dst_fd, mc_copy_header_buf, 0x80) == -1) {
            B_close(mc_src_fd);
            B_close(mc_dst_fd);
            mc_src_fd = 0;
            mc_dst_fd = 0;
            B_erase(tmp);
            return -1;
        }
        mc_copy_phase = 0;
        mc_copy_offset = 0x80;
        return;     /* (no value) */
    }
    if (mc_src_fd != 0) {
        if (mc_copy_phase == 0) {
            if (B_read(mc_src_fd, mc_copy_block_buf, 0x80) != 0x80) {
                B_close(mc_dst_fd);
                B_close(mc_src_fd);
                mc_src_fd = 0;
                mc_dst_fd = 0;
                A_strcpy(tmp, mc_copy_dst_prefix);
                strcat(tmp, mc_tmp_name_read_err);
                B_erase(tmp);
                return -1;
            }
            mc_copy_phase = 1;
        } else {
            if (B_write(mc_dst_fd, mc_copy_block_buf, 0x80) != 0x80) {
                B_close(mc_dst_fd);
                B_close(mc_src_fd);
                mc_src_fd = 0;
                mc_dst_fd = 0;
                A_strcpy(tmp, mc_copy_dst_prefix);
                strcat(tmp, mc_tmp_name_write_err);
                B_erase(tmp);
                return -1;
            }
            mc_copy_phase = 0;
            mc_copy_offset += 0x80;
            if (mc_copy_offset >= (mc_copy_block_count << 13)) {
                B_close(mc_dst_fd);
                B_close(mc_src_fd);
                mc_src_fd = 0;
                mc_dst_fd = 0;
                A_strcpy(tmp, mc_copy_dst_prefix);
                strcat(tmp, mc_tmp_name_done);
                rename(tmp, mc_copy_src_path);
                return mc_copy_block_count;
            }
            if (mc_copy_offset % 8192 == 0)
                mc_copy_slot = -1;
        }
    } else
        return 0;
    return 0;
}
#else
/* The fds are the globals themselves (no `fd` local), the retry loops are goto loops, and the second
 * half is if/else with an `else return 0;`. The read/write results go through an `unsigned n`: with
 * the calls compared directly (or an `int n`) uopt shares the two loops' -1 in $s1, and gives $s1 to
 * `name` before that; the ROM loads -1 at each compare and leaves name in its home. The header step
 * ends in a bare `return;` (see the v1.0 variant above). */
/* copy a file between the cards: name != NULL opens source and creates the destination and reads the first
   0x80-byte header; later calls (name == NULL) copy one 0x80-byte sector per call, alternating read and write */
#if defined(SHELL_V20) || defined(SHELL_V1X)
/* (v2.0 and older: no block count argument; the count comes from the file's header) */
int mc_copy_file_step(slot, name)
    int slot;
    char *name;
{
#else
int mc_copy_file_step(slot, name, nblk)
    int slot;
    char *name;
    int nblk;
{
#endif
    char dst[0x40];
    char tmp[0x40];
    char path[8];
    unsigned n;
    int retry;

    retry = 0;
    if (name != NULL) {
        if (slot == 0) {
            A_strcpy(path, mc_copy_src_card0);
            A_strcpy(mc_copy_dst_prefix, mc_copy_dst_card1);
        } else {
            A_strcpy(path, mc_copy_src_card1);
            A_strcpy(mc_copy_dst_prefix, mc_copy_dst_card0);
        }
        A_strcpy(dst, path);
        A_strcpy(mc_copy_src_path, mc_copy_dst_prefix);
        A_strcpy(tmp, mc_copy_dst_prefix);
        strcat(dst, name);
        strcat(mc_copy_src_path, name);
        strcat(tmp, mc_tmp_name_create);
        A_strcpy(mc_copy_name, name);
        mc_src_fd = B_open(dst, 1);
        if (mc_src_fd == -1) {
            mc_src_fd = 0;
            return -1;
        }
    read_header:
        n = B_read(mc_src_fd, mc_copy_header_buf, 0x80);
        if (n == -1) {
            retry++;
            if (retry < 10)
                goto read_header;
            B_close(mc_src_fd);
            mc_src_fd = 0;
            return -1;
        }
#if !defined(SHELL_V20) && !defined(SHELL_V1X)
        mc_copy_block_count = nblk;
#endif
        retry = 0;
        B_erase(tmp);
        mc_dst_fd = B_open(tmp, (mc_copy_block_count << 16) | 0x200);
        if (mc_dst_fd == -1) {
            B_close(mc_src_fd);
            mc_src_fd = 0;
            return -1;
        }
        B_close(mc_dst_fd);
        mc_dst_fd = B_open(tmp, 2);
        if (mc_dst_fd == -1) {
            B_close(mc_src_fd);
            mc_src_fd = 0;
            B_erase(tmp);
            return -1;
        }
    write_header:
        n = B_write(mc_dst_fd, mc_copy_header_buf, 0x80);
        if (n == -1) {
            retry++;
            if (retry < 10)
                goto write_header;
            B_close(mc_src_fd);
            B_close(mc_dst_fd);
            mc_src_fd = 0;
            mc_dst_fd = 0;
            B_erase(tmp);
            return -1;
        }
        mc_copy_phase = 0;
        mc_copy_offset = 0x80;
        return;     /* (no value) */
    }
    if (mc_src_fd != 0) {
        if (mc_copy_phase == 0) {
        read_block:
            n = B_read(mc_src_fd, mc_copy_block_buf, 0x80);
            if (n != 0x80) {
                retry++;
                if (retry < 10)
                    goto read_block;
                B_close(mc_dst_fd);
                B_close(mc_src_fd);
                mc_src_fd = 0;
                mc_dst_fd = 0;
                A_strcpy(tmp, mc_copy_dst_prefix);
                strcat(tmp, mc_tmp_name_read_err);
                B_erase(tmp);
                return -1;
            }
            mc_copy_phase = 1;
        } else {
        write_block:
            n = B_write(mc_dst_fd, mc_copy_block_buf, 0x80);
            if (n != 0x80) {
                retry++;
                if (retry < 10)
                    goto write_block;
                B_close(mc_dst_fd);
                B_close(mc_src_fd);
                mc_src_fd = 0;
                mc_dst_fd = 0;
                A_strcpy(tmp, mc_copy_dst_prefix);
                strcat(tmp, mc_tmp_name_write_err);
                B_erase(tmp);
                return -1;
            }
            mc_copy_phase = 0;
            mc_copy_offset += 0x80;
            if (mc_copy_offset >= (mc_copy_block_count << 13)) {
                B_close(mc_dst_fd);
                B_close(mc_src_fd);
                mc_src_fd = 0;
                mc_dst_fd = 0;
                A_strcpy(tmp, mc_copy_dst_prefix);
                strcat(tmp, mc_tmp_name_done);
                rename(tmp, mc_copy_src_path);
                return mc_copy_block_count;
            }
            if (mc_copy_offset % 8192 == 0)
                mc_copy_slot = -1;
        }
    } else
        return 0;
    return 0;
}

#endif

/* continue a pending copy */
void mc_continue_copy(void)
{
    int r;
    int card;

    if (mc_copy_group_id != -1) {
        if (mc_copy_slot != -1) {
#ifdef SHELL_MC_COPY_WAIT
            if (shell_strict_license_check) {   /* slow the copy down */
                /* (on one line: as1 then fills the branch delay slot as the ROM has it) */
                if (mc_copy_wait != 0) { VSync(0); mc_copy_wait = 0; } else mc_copy_wait++;
            }
#endif
#if defined(SHELL_V20) || defined(SHELL_V1X)
            r = mc_copy_file_step(0, NULL);  /* (v2.0 and older: no block count passed) */
#else
            r = mc_copy_file_step(0, NULL, 0);
#endif
            if (mc_copy_group_id < 0x3C)
                card = 0;
            else
                card = 1;
            if (r == -1) {
                mc_remove_entry_objects_from(card, mc_copy_group_id);
                mc_remove_file_from_list(card);
                mc_fly_slot = -1;
                mc_input_lock = 0;
                mc_copy_slot = -1;
                mc_copy_group_id = -1;
                mc_refresh_cursor(0);
            } else if (r > 0) {
                mc_card_blocks_used[card] += r;
                mc_card_file_count[card] += 1;
                mc_copy_slot = -1;
                mc_copy_group_id = -1;
                if (mc_fly_slot == -1) {
                    mc_input_lock = 0;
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

    if (mc_selected_entry < 0x3C) {
        card = 0;
        idx = mc_selected_entry - 0x1E;
        A_strcpy(path, mc_delete_card0_prefix);
        strcat(path, mc_dir_entries[0][idx + 1].name);
    } else {
        card = 1;
        idx = mc_selected_entry - 0x3C;
        A_strcpy(path, mc_delete_card1_prefix);
        strcat(path, mc_dir_entries[1][idx + 1].name);
    }
    if (B_erase(path) != -1) {
        A_strcpy(mc_target_path, path);
        mc_card_blocks_used[card] -= mc_dir_entries[card][idx + 1].blocks;
        for (i = idx; i < 0xE; i++)
            util_copy_bytes(&mc_dir_entries[card][i + 2], &mc_dir_entries[card][i + 1], 0x5C);
#ifdef SHELL_JP10
        util_clear_bytes(mc_dir_entries[card][15], 0x5C);      /* (v1.0: the entry is passed by value) */
#else
        util_clear_bytes(mc_dir_entries_last + card * 0x5C0, 0x5C);
#endif
        obj_set_flags(mc_selected_entry, 0x10);
        mc_selected_entry = 0;
        mc_refresh_cursor(0);
        mc_card_file_count[card] -= 1;
        mc_input_lock = 1;
    }
}

typedef struct {
    int sx, sy;     /* start */
    int dx, dy;     /* destination */
    int vx, vy;     /* step per frame */
} IconAnim;

extern IconAnim obj_move_state[];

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

    util_clear_bytes(mc_target_path, 0x40);
    if (mc_selected_entry < 0x3C) {
        src = 0;
        dst = 1;
        idx = mc_selected_entry - 0x1E;
        if (mc_check_name_free(mc_dir_entries[0][idx + 1].name, 1) == -1)
            return;
        A_strcpy(path, mc_dir_entries[0][idx + 1].name);
        base = 0x3C;
    } else {
        src = 1;
        dst = 0;
        idx = mc_selected_entry - 0x3C;
        if (mc_check_name_free(mc_dir_entries[1][idx + 1].name, 0) == -1)
            return;
        A_strcpy(path, mc_dir_entries[1][idx + 1].name);
        base = 0x1E;
    }
    if (mc_card_blocks_used[dst] + mc_dir_entries[src][idx + 1].blocks >= 0x10)
        return;
    for (i = 0, off = 0; i != 0xF; i++) {
        v = obj_count_by_id(base + i);
        if (v == 0)
            break;
        off += v;
    }
    if (i == 0xF)
        return;
    util_copy_bytes(&mc_dir_entries[src][idx + 1], &mc_dir_entries[dst][i + 1], 0x5C);
    file = obj_duplicate_group(mc_selected_entry, i);
    for (k = 0; k < obj_count_by_id_alt(file); k++) {
        a = obj_find_nth_slot_by_id(file, k);
#ifdef SHELL_V41ON
        if (shell_is_pal) {
            p = &mc_icon_positions_pal[dst][off + k];
            obj_move_state[a].dx = p->x + MC_ICON_OFS;
            obj_move_state[a].dy = p->y + MC_ICON_OFS_PAL;
        } else {
            p = &mc_icon_positions[dst][off + k];
            obj_move_state[a].dx = p->x + MC_ICON_OFS;
            obj_move_state[a].dy = p->y + MC_ICON_OFS;
        }
#else
        p = &mc_icon_positions[dst][off + k];
        obj_move_state[a].dx = p->x + MC_ICON_OFS;
        obj_move_state[a].dy = p->y + MC_ICON_OFS;
#endif
        v = (abs(obj_move_state[a].dx - obj_move_state[a].sx) +
             abs(obj_move_state[a].dy - obj_move_state[a].sy)) / 128 + 1;
        if (obj_move_state[a].dx > obj_move_state[a].sx)
            obj_move_state[a].vx = v;
        else
            obj_move_state[a].vx = -v;
        if (obj_move_state[a].dy > obj_move_state[a].sy)
            obj_move_state[a].vy = v;
        else
            obj_move_state[a].vy = -v;
    }
    obj_set_flags(file, 0x20);
    mc_input_lock = 1;
    mc_selected_entry = 0;
}

/* copy every file that fits on the other card */
void mc_start_copy_all(void)
{
#ifdef SHELL_V41ON
    /* (every local has a frame slot, in this order; idx, src and base_src live there) */
    int idx;
    int a, k;
    int src;
    int dst;
    int file;
    int base_src;
    int size, base_dst, i, off, v;
#else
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
#endif

    size = 0;
    util_clear_bytes(mc_target_path, 0x40);
    if (mc_selected_entry < 0x3C) {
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
        if (mc_check_name_free(mc_dir_entries[src][idx + 1].name, dst) == -1)
            continue;
        for (i = 0, off = 0; i != 0xF; i++) {
#ifdef SHELL_V41ON
            v = obj_count_by_id(base_dst + i);
            if (v == 0)
                break;
            off += v;
#else
            int n = obj_count_by_id(base_dst + i);
            if (n == 0)
                break;
            off += n;
#endif
        }
        if (i == 0xF)
            break;
        size += mc_dir_entries[src][idx + 1].blocks;
    }
    if (mc_card_blocks_used[dst] + size < 0x10) {
        for (idx = 0; idx < 0xF; idx++) {
            if (obj_find_slot_by_id(base_src + idx) == -1)
                continue;
            if (mc_check_name_free(mc_dir_entries[src][idx + 1].name, dst) == -1)
                continue;
            for (i = 0, off = 0; i != 0xF; i++) {
#ifdef SHELL_V41ON
                v = obj_count_by_id(base_dst + i);
                if (v == 0)
                    break;
                off += v;
#else
                int n = obj_count_by_id(base_dst + i);
                if (n == 0)
                    break;
                off += n;
#endif
            }
            if (i == 0xF)
                break;
            util_copy_bytes(&mc_dir_entries[src][idx + 1], &mc_dir_entries[dst][i + 1], 0x5C);
            file = obj_duplicate_group(base_src + idx, i);
            if (file == -1)
                continue;
            for (k = 0; k < obj_count_by_id_alt(file); k++) {
                a = obj_find_nth_slot_by_id(file, k);
#ifdef SHELL_V41ON
                if (shell_is_pal) {
                    obj_move_state[a].dx = mc_icon_positions_pal[dst][off + k].x + MC_ICON_OFS;
                    obj_move_state[a].dy = mc_icon_positions_pal[dst][off + k].y + MC_ICON_OFS_PAL;
                } else {
                    obj_move_state[a].dx = mc_icon_positions[dst][off + k].x + MC_ICON_OFS;
                    obj_move_state[a].dy = mc_icon_positions[dst][off + k].y + MC_ICON_OFS;
                }
#else
                p = &mc_icon_positions[dst][off + k];
                obj_move_state[a].dx = p->x + MC_ICON_OFS;
                obj_move_state[a].dy = p->y + MC_ICON_OFS;
#endif
                v = (abs(obj_move_state[a].dx - obj_move_state[a].sx) +
                     abs(obj_move_state[a].dy - obj_move_state[a].sy)) / 128 + 1;
                if (obj_move_state[a].dx > obj_move_state[a].sx)
                    obj_move_state[a].vx = v;
                else
                    obj_move_state[a].vx = -v;
                if (obj_move_state[a].dy > obj_move_state[a].sy)
                    obj_move_state[a].vy = v;
                else
                    obj_move_state[a].vy = -v;
            }
            obj_set_flags(file, 0x20);
            mc_input_lock = 1;
        }
        mc_selected_entry = 0;
    }
}

/* poll the card event state; returns -1 (no card), 1 (new card), -2 (swapped), 0 (ok) */
int mc_poll_card_event(slot)
    int slot;
{
    int r;
    int period;
    int ev;
#ifndef SHELL_V41ON
    int unused[3];
#endif

    if (slot == 0) {
        ev = 0;
        period = 0x1E;
    } else {
        ev = 0x10;
        period = 0x3C;
    }
    r = mc_get_card_status(ev);
    if (r == 0 && mc_card_last_event[slot] == -1) {
        r = 1;
        mc_card_last_event[slot] = 0;
    } else {
        mc_card_last_event[slot] = r;
    }
    if (r == -1) {
        if (mc_card_file_count[slot] != 0) {
#ifndef SHELL_PSONE                     /* (PS one: the buttons stay as they are) */
            spr_set_depth(obj_get_sprite(0xA, slot), 0x3FE);
            spr_set_depth(obj_get_sprite(0xB), 0x3FE);
#ifdef SHELL_V1X
            spr_set_depth(obj_get_sprite(0xC), 0x3FE);
            spr_set_depth(obj_get_sprite(0xD), 0x3FE);
            spr_set_depth(obj_get_sprite(0x10), 0x3FE);
            spr_set_depth(obj_get_sprite(0x6E), 0x3FE);
            spr_set_depth(obj_get_sprite(0x6F), 0x3FE);
            spr_set_depth(menu_btn_a_sprite53 + disp_buffer_index * 0x1C00, 0x3FE);
            spr_set_depth(obj_get_sprite(4), 4);
            spr_set_depth(obj_get_sprite(5), 5);
#else
            spr_set_depth(obj_get_sprite(0x6E), 0x3FE);
            spr_set_depth(obj_get_sprite(0x6F), 0x3FE);
#ifndef SHELL_EU
            spr_set_depth(obj_get_sprite(0xC), 0x3FE);
            spr_set_depth(obj_get_sprite(0xD), 0x3FE);
            spr_set_depth(obj_get_sprite(0x11), 0x3FE);
#if !defined(SHELL_JP) && !defined(SHELL_V40)
            spr_set_depth(obj_get_sprite(0x12), 0x3FE);
            spr_set_depth(obj_get_sprite(0x13), 0x3FE);
#endif
            spr_set_depth(menu_btn_a_sprite53 + disp_buffer_index * 0x1C00, 0x3FE);
            spr_set_depth(obj_get_sprite(4), 4);
            spr_set_depth(obj_get_sprite(5), 5);
#endif
#endif
#endif /* SHELL_PSONE */
            mc_remove_card_entry_objects(period);
            while (obj_pop_selection() != -1)
                ;
            obj_select(mc_last_button);
#ifndef SHELL_JP
            ptr_set_bounds_center_panel();
#endif
            mc_selected_entry = 0;
            mc_refresh_cursor(0);
            mc_card_file_count[slot] = 0;
            mc_card_blocks_used[slot] = 0;
            mc_input_lock = 0;
        }
        return -1;
    }
    if (r == 1) {
        mc_selected_entry = 0;
#ifdef SHELL_PSONE
        mc_close_card_events();
#else
        mc_close_card_events(r, slot);
#endif
        ClearOTagR(disp_cur_buffer + 0x70, 0x400);
        menu_setup_screen(1);
#ifndef SHELL_V1X
        mc_refresh_flag = 1;
#endif
        return -2;
    }
    return 0;
}

int mc_get_card_status(ev)
    int ev;
{
    B__new_card();
    if (_card_info(ev) == 0)
        return -1;
    return mc_card_status_table[mc_wait_card_event()];
}

/* wait for one of the four card events (ready / error / no card / new card) */
int mc_wait_card_event(void)
{
    while (1) {
        if (B_TestEvent(mc_event_ioe) == 1) {
            mc_clear_card_events();
            return 0;
        }
        if (B_TestEvent(mc_event_error) == 1) {
            mc_clear_card_events();
            return 1;
        }
        if (B_TestEvent(mc_event_timeout) == 1) {
            mc_clear_card_events();
            return 2;
        }
        if (B_TestEvent(mc_event_0200) == 1) {
            mc_clear_card_events();
            return 3;
        }
    }
}

void mc_clear_card_events(void)
{
    B_UnDeliverEvent(0xF4000001, 4);
    B_UnDeliverEvent(0xF4000001, 0x8000);
    B_UnDeliverEvent(0xF4000001, 0x100);
    B_UnDeliverEvent(0xF4000001, 0x200);
}

void mc_stub_b(void)
{
}

void mc_close_card_events(void)
{
    SYS_EnterCriticalSection();
    B_CloseEvent(mc_event_ioe);
    B_CloseEvent(mc_event_error);
    B_CloseEvent(mc_event_timeout);
    B_CloseEvent(mc_event_0200);
    SYS_ExitCriticalSection();
}

#ifdef SHELL_V4X
#include "mcselect.c"     /* (v4.x: the last function) */
#endif

#ifdef SHELL_JP10
void mc_copy_bytes(src, dst, n)
    char *src, *dst;
    int n;
{
    while (n--) {
        *dst = *src;
        src++;
        dst++;
    }
}

void mc_clear_bytes(dst, n)
    char *dst;
    int n;
{
    while (n--) {
        *dst = 0;
        dst++;
    }
}
#endif
