/*
 * shell (v1.x): the menu screens' data, a data-only object, the v1.x shells' own revision of
 * menudata.c (see src/shell/menudata.c). v1.0 (linked between anim.c and cdplayer.c): the CD
 * player's status-line messages (two 32-byte Shift-JIS rows each, written by cdp_show_message,
 * which is empty in v1.0) interleaved with the button sheets and packed screen images, the
 * debugging format cdp_recheck_disc prints, the Item (0x34 bytes in v1.x), Btn and Rect tables of
 * each screen (main menu, memory card manager, CD player, no disc; screen 2 is empty),
 * menu_screens, and the strings and object header template cdplayer.c uses. v1.1 (linked between
 * menuinit.c and cdctrl.c) dropped the messages, the format and the two unused game strings, and
 * has new main menu and CD player button sheets (176 pixels wide) and the card manager's slot
 * buttons and file rows moved a few pixels; the tables are otherwise v1.0's. Images: initializers
 * in src/shell/assets/ (in v1.0 the main menu button sheet and the card manager image are stored
 * two bytes short: the next message starts there; v1.1's card manager image, an asset of its own
 * because the bytes the 2bpp decoder over-reads differ, stores the same words).
 */
#include "common.h"

#define MENU_IMAGES 0x801A0000  /* where the menu images are built at boot (menuinit.c) */

/* the card manager's slot buttons (x) and file list rows (y): moved a little in v1.1 */
#ifdef SHELL_JP10
#define CARD_SLOT_X1    0x6A
#define CARD_SLOT_X2    0x20C
#define CARD_FILE_Y1    0xD6
#define CARD_FILE_Y2    0x114
#define CARD_FILE_Y3    0x160
#else
#define CARD_SLOT_X1    0x6B
#define CARD_SLOT_X2    0x215
#define CARD_FILE_Y1    0xD1
#define CARD_FILE_Y2    0x118
#define CARD_FILE_Y3    0x15F
#endif

typedef struct {                /* a screen item (cdplayer.c's Item; v1.0: 0x34 bytes) */
    int type;
    int id;
    int w[9];                   /* position, size, links */
    int (*handler)();           /* called when the item is chosen */
    short f30, f32;
} MenuItem;

typedef struct {                /* a button (cdplayer.c's Btn) */
    char *data;                 /* its image (or where it is decoded to) */
    int x, y, f0C, src, mode, sw, sh, order;
} MenuBtn;

typedef struct {
    short a, b, c, d, e, f;
} MenuRect;

typedef struct {
    MenuItem *items;
    MenuBtn *btnA, *btnB, *btnC;
    int arg;
    int f14[2];
    int f1C[2];
    MenuRect *rects;
} MenuScreen;

extern int cdp_exit_to_main_menu(), cdp_handle_mode_button(), cdp_handle_number_key();
extern int cdp_handle_transport_button(), mc_handle_confirm_dialog(), mc_handle_pad_file_list();
extern int mc_handle_pad_no_card(), menu_enter_card_manager(), menu_enter_cd_player();

#ifdef SHELL_JP10
char cdp_msg_blank_top[36] = "\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@";
char cdp_msg_blank_bottom[36] = "\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@";
char cdp_msg_track_entry_top[36] = "\201@\213\310\224\324\202\360\202Q\214\205\202\314\220\224\216\232\202\305\216w\222\350\202\265\202\334\202\267\201B";
char cdp_msg_track_entry_bottom[36] = "\201i\202R\202Q\202\315\202R\201C\202Q\201@\202S\202O\202\315\202S\201C\202O\201j\201@";
char cdp_msg_cd_changed_top[36] = "\201@\202b\202c\202\252\214\360\212\267\202\263\202\352\202\334\202\265\202\275\201B\201@\201@\201@\201@";
char cdp_msg_cd_changed_bottom[36] = "\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@";
char cdp_msg_show_mode_top[36] = "\201@\214\273\215\335\202\314\221\200\215\354\203\202\201[\203h\202\360\225\\\216\246\202\265\202\304\201@\201@";
char cdp_msg_show_mode_bottom[36] = "\201@\202\242\202\334\202\267\201B\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@";
char cdp_msg_show_mode_alt_top[36] = "\201@\214\273\215\335\202\314\221\200\215\354\203\202\201[\203h\202\360\225\\\216\246\202\265\202\304\201@\201@";
char cdp_msg_show_mode_alt_bottom[36] = "\201@\202\242\202\334\202\267\201B\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@";
char cdp_msg_normal_order_top[36] = "\201@\225\201\222\312\202\314\213\310\217\207\202\305\211\211\221t\202\265\202\334\202\267\201B\201@\201@\201@";
char cdp_msg_normal_order_bottom[36] = "\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@";
char cdp_msg_shuffle_top[36] = "\201@\213\310\217\207\202\252\223\374\202\352\221\326\202\355\202\350\202\334\202\267\201B\201@\201@\201@\201@";
char cdp_msg_shuffle_bottom[36] = "\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@";
char cdp_msg_stop_track_time_top[36] = "\201@\215\241\202\314\213\310\202\314\214o\211\337\216\236\212\324\202\360\225\\\216\246\201@\201@\201@\201@";
char cdp_msg_stop_track_time_bottom[36] = "\201@\202\265\202\304\202\242\202\334\202\267\201B\201@\201@\201@\201@\201@\201@\201@\201@\201@";
char cdp_msg_stop_disc_time_top[36] = "\201@\202b\202c\202\314\221\215\211\211\221t\216\236\212\324\202\360\225\\\216\246\201@\201@\201@\201@";
char cdp_msg_stop_disc_time_bottom[36] = "\201@\202\265\202\304\202\242\202\334\202\267\201B\201@\201@\201@\201@\201@\201@\201@\201@\201@";
char cdp_msg_track_remaining_top[36] = "\201@\215\241\202\314\213\310\202\314\216c\202\350\216\236\212\324\202\360\225\\\216\246\201@\201@\201@\201@";
char cdp_msg_track_remaining_bottom[36] = "\201@\202\265\202\304\202\242\202\334\202\267\201B\201@\201@\201@\201@\201@\201@\201@\201@\201@";
char cdp_msg_shuffle_elapsed_top[36] = "\201@\215\241\202\314\213\310\202\314\214o\211\337\216\236\212\324\202\360\225\\\216\246\201@\201@\201@\201@";
char cdp_msg_shuffle_elapsed_bottom[36] = "\201@\202\265\202\304\202\242\202\334\202\267\201B\201@\201@\201@\201@\201@\201@\201@\201@\201@";
char cdp_msg_disc_remaining_top[36] = "\201@\215\305\214\343\202\334\202\305\202\314\216c\202\350\216\236\212\324\202\360\225\\\216\246\201@\201@\201@";
char cdp_msg_disc_remaining_bottom[36] = "\201@\202\265\202\304\202\242\202\334\202\267\201B\201@\201@\201@\201@\201@\201@\201@\201@\201@";
char cdp_msg_track_elapsed_top[36] = "\201@\215\241\202\314\213\310\202\314\214o\211\337\216\236\212\324\202\360\225\\\216\246\201@\201@\201@\201@";
char cdp_msg_track_elapsed_bottom[36] = "\201@\202\265\202\304\202\242\202\334\202\267\201B\201@\201@\201@\201@\201@\201@\201@\201@\201@";
char cdp_msg_program_edit_top[36] = "\201@\213\310\217\207\202\360\225\322\217W\202\265\202\304\202\255\202\276\202\263\202\242\201B\201@\201@\201@";
char cdp_msg_program_edit_bottom[36] = "\201@\215\304\220\266\203{\203^\203\223\202\305\211\211\221t\202\360\212J\216n\202\265\202\334\202\267\201B";
char cdp_msg_prog_track_label[12] = "\201@\223o\230^\213\310\224\324";
char cdp_msg_prog_count_label[12] = "\201@\223o\230^\220\224";
char cdp_msg_prog_top_newline[4] = "\n";
char cdp_msg_step_track_label[12] = "\201@\214\273\213\310\224\324\201@";
char cdp_msg_step_index_label[12] = "\201@\213\310\220\224\201@";
char cdp_msg_prog_bottom_newline[4] = "\n";
char cdp_msg_repeat_all_alt_top[36] = "\201@\221S\202\304\202\314\213\310\202\360\214J\202\350\225\324\202\265\202\334\202\267\201B\201@\201@\201@";
char cdp_msg_repeat_all_alt_bottom[36] = "\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@";
char cdp_msg_repeat_one_top[36] = "\201@\202P\213\310\202\276\202\257\214J\202\350\225\324\202\265\202\334\202\267\201B\201@\201@\201@\201@";
#endif
unsigned long menu_cursor_tim[] = {
#include "../../shell/assets/menu_cursor_tim_v1.h"
};
#ifdef SHELL_JP10
char cdp_msg_repeat_one_bottom[36] = "\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@";
#endif
unsigned long menu_main_btn_tim[] = {
#ifdef SHELL_JP10
#include "../../shell/assets/menu_main_btn_tim_ja_v1.h"
#else
#include "../../shell/assets/menu_main_btn_tim_ja.h"
#endif
};
#ifdef SHELL_JP10
char cdp_msg_repeat_all_top[36] = "\201@\221S\202\304\202\314\213\310\202\360\214J\202\350\225\324\202\265\202\334\202\267\201B\201@\201@\201@";
#endif
unsigned long menu_main_image[] = {
#include "../../shell/assets/menu_main_image_ja.h"
};
#ifdef SHELL_JP10
char cdp_msg_repeat_all_bottom[36] = "\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@";
#endif
unsigned long menu_card_btn_tim[] = {
#include "../../shell/assets/menu_card_btn_tim_ja.h"
};
#ifdef SHELL_JP10
char cdp_msg_repeat_off_top[36] = "\201@\214J\202\350\225\324\202\265\202\360\211\360\217\234\202\265\202\334\202\265\202\275\201B\201@\201@\201@";
#endif
unsigned long menu_card_image[] = {
#ifdef SHELL_JP10
#include "../../shell/assets/menu_card_image_ja_v1.h"
#else
#include "../../shell/assets/menu_card_image_ja_v11.h"
#endif
};
#ifdef SHELL_JP10
char cdp_msg_repeat_off_bottom[36] = "\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@\201@";
#endif
unsigned long menu_cdp_btn_tim[] = {
#ifdef SHELL_JP10
#include "../../shell/assets/menu_cdp_btn_tim_ja_v1.h"
#else
#include "../../shell/assets/menu_cdp_btn_tim_ja.h"
#endif
};
unsigned long menu_cdp_image[] = {
#include "../../shell/assets/menu_cdp_image_v1.h"
};
unsigned long menu_nodisc_image[] = {
#include "../../shell/assets/menu_nodisc_image_ja.h"
};
#ifdef SHELL_JP10
char menu_shell_open_fmt[68] = "CheckShellOpen() : ShellOpen=%d, NoDisk=%d, PSDisk=%d, DADisk=%d\n";
#endif
MenuItem menu_items_main[3] = {
    { 0, 2, { 0, 0x80, 0xE8, 0, 0, 1, 3, 1, 0 }, menu_enter_card_manager, 0xF0, 0xF0 },
    { 0, 3, { 0, 0x80, 0x14C, 0, 0, 2, 1, 1, 0 }, menu_enter_cd_player, 0xF0, 0xF0 },
    { 0, 0, { 0, 0, 0, 0, 0, 0, 0, 0, 0 }, 0, 0xF0, 0xF0 },
};
MenuItem menu_items_card[14] = {
    { 0, 1, { 0, CARD_SLOT_X1, 0x55, 0, 2, 0, 0, 1, 0 }, 0, 0x0, 0x0 },
    { 0, 2, { 0, CARD_SLOT_X2, 0x55, 1, 0, 0, 0, 1, 0 }, 0, 0x0, 0x0 },
    { 2, 3, { 0, 0x140, 0x8A, 0, 0, 6, 4, 1, 0 }, mc_handle_pad_no_card, 0x50F0, 0x50F0 },
    { 2, 4, { 0, 0x140, CARD_FILE_Y1, 0x1E, 0x3C, 3, 5, 1, 0 }, mc_handle_pad_file_list, 0xF9FF, 0xF9FF },
    { 2, 5, { 0, 0x140, CARD_FILE_Y2, 0x1E, 0x3C, 4, 6, 1, 0 }, mc_handle_pad_file_list, 0xF9FF, 0xF9FF },
    { 2, 6, { 0, 0x140, CARD_FILE_Y3, 0x1E, 0x3C, 5, 3, 1, 0 }, mc_handle_pad_file_list, 0xF9FF, 0xF9FF },
    { 0x64, 0xA, { 0, 0x111, 0x10A, 0, 0xB, 0, 0, 1, 0 }, mc_handle_confirm_dialog, 0xF0, 0xF0 },
    { 0x64, 0xB, { 0, 0x16F, 0x10A, 0xA, 0, 0, 0, 1, 0 }, mc_handle_confirm_dialog, 0xF0, 0xF0 },
    { 0x64, 0xC, { 0, 0x153, 0xC3, 0, 0, 0, 0, 0, 0 }, 0, 0xF0, 0xF0 },
    { 0x64, 0xD, { 0, 0x153, 0xC3, 0, 0, 0, 0, 0, 0 }, 0, 0xF0, 0xF0 },
    { 0, 0xE, { 0, 0xB0, 0x19B, 0, 0, 0, 0, 0, 0 }, 0, 0xF0, 0xF0 },
    { 0, 0xF, { 0, 0x1D0, 0x19B, 0, 0, 0, 0, 0, 0 }, 0, 0xF0, 0xF0 },
    { 0x64, 0x10, { 0, 0x140, 0xD0, 0, 0, 0, 0, 0, 0 }, 0, 0xF0, 0xF0 },
    { 0, 0, { 0, 0, 0, 0, 0, 0, 0, 1, 0 }, 0, 0xF0, 0xF0 },
};
MenuItem menu_items_cdp[49] = {
    { 0, 1, { 0, 0x192, 0x88, 0xCA, 2, 0, 6, 0, 0 }, cdp_handle_number_key, 0x9FF, 0x9FF },
    { 0, 2, { 0, 0x1C2, 0x88, 1, 3, 0, 7, 0, 0 }, cdp_handle_number_key, 0x9FF, 0x9FF },
    { 0, 3, { 0, 0x1F2, 0x88, 2, 4, 0, 8, 0, 0 }, cdp_handle_number_key, 0x9FF, 0x9FF },
    { 0, 4, { 0, 0x222, 0x88, 3, 5, 0, 9, 0, 0 }, cdp_handle_number_key, 0x9FF, 0x9FF },
    { 0, 5, { 0, 0x252, 0x88, 4, 0xCA, 0, 0xA, 0, 0 }, cdp_handle_number_key, 0x9FF, 0x9FF },
    { 0, 6, { 0, 0x192, 0xB8, 0xCB, 7, 1, 0xB, 0, 0 }, cdp_handle_number_key, 0x9FF, 0x9FF },
    { 0, 7, { 0, 0x1C2, 0xB8, 6, 8, 2, 0xC, 0, 0 }, cdp_handle_number_key, 0x9FF, 0x9FF },
    { 0, 8, { 0, 0x1F2, 0xB8, 7, 9, 3, 0xD, 0, 0 }, cdp_handle_number_key, 0x9FF, 0x9FF },
    { 0, 9, { 0, 0x222, 0xB8, 8, 0xA, 4, 0xE, 0, 0 }, cdp_handle_number_key, 0x9FF, 0x9FF },
    { 0, 0xA, { 0, 0x252, 0xB8, 9, 0xCB, 5, 0xF, 0, 0 }, cdp_handle_number_key, 0x9FF, 0x9FF },
    { 0, 0xB, { 0, 0x190, 0xE8, 0xCC, 0xC, 6, 0x10, 0, 0 }, cdp_handle_number_key, 0x9FF, 0x9FF },
    { 0, 0xC, { 0, 0x1C0, 0xE8, 0xB, 0xD, 7, 0x11, 0, 0 }, cdp_handle_number_key, 0x9FF, 0x9FF },
    { 0, 0xD, { 0, 0x1F2, 0xE8, 0xC, 0xE, 8, 0x12, 0, 0 }, cdp_handle_number_key, 0x9FF, 0x9FF },
    { 0, 0xE, { 0, 0x221, 0xE8, 0xD, 0xF, 9, 0x13, 0, 0 }, cdp_handle_number_key, 0x9FF, 0x9FF },
    { 0, 0xF, { 0, 0x252, 0xE8, 0xE, 0xCC, 0xA, 0x14, 0, 0 }, cdp_handle_number_key, 0x9FF, 0x9FF },
    { 0, 0x10, { 0, 0x192, 0x118, 0xCD, 0x11, 0xB, 0x21, 0, 0 }, cdp_handle_number_key, 0x9FF, 0x9FF },
    { 0, 0x11, { 0, 0x1C2, 0x118, 0x10, 0x12, 0xC, 0x21, 0, 0 }, cdp_handle_number_key, 0x9FF, 0x9FF },
    { 0, 0x12, { 0, 0x1F2, 0x118, 0x11, 0x13, 0xD, 0x26, 0, 0 }, cdp_handle_number_key, 0x9FF, 0x9FF },
    { 0, 0x13, { 0, 0x222, 0x118, 0x12, 0x14, 0xE, 0x26, 0, 0 }, cdp_handle_number_key, 0x9FF, 0x9FF },
    { 0, 0x14, { 0, 0x252, 0x118, 0x13, 0xCD, 0xF, 0x15, 0, 0 }, cdp_handle_number_key, 0x9FF, 0x9FF },
    { 0, 0x15, { 0, 0x252, 0x14C, 0x21, 0xCE, 0x14, 0x26, 0, 0 }, cdp_handle_number_key, 0x9FF, 0x9FF },
    { 0x64, 0x16, { 0, 0x252, 0xB8, 0, 0, 0, 0, 0, 0 }, 0, 0x0, 0x0 },
    { 0, 0x1F, { 0, 0x9C, 0x156, 0xCE, 0x20, 0, 0x22, 0, 0 }, cdp_handle_mode_button, 0x9FF, 0x9FF },
    { 0, 0x20, { 0, 0x110, 0x156, 0x1F, 0x21, 0x10, 0x23, 0, 0 }, cdp_handle_mode_button, 0x9FF, 0x9FF },
    { 0, 0x21, { 0, 0x184, 0x156, 0x20, 0x15, 0x10, 0x26, 0, 0 }, cdp_handle_mode_button, 0x9FF, 0x9FF },
    { 0, 0x22, { 0, 0x9C, 0x192, 0xCF, 0x23, 0x1F, 0, 0, 0 }, cdp_handle_mode_button, 0x9FF, 0x9FF },
    { 0, 0x23, { 0, 0x110, 0x192, 0x22, 0x26, 0x20, 0, 0, 0 }, cdp_handle_mode_button, 0x9FF, 0x9FF },
    { 0, 0x26, { 0, 0x1E0, 0x19A, 0x23, 0xCF, 0x12, 0, 0, 0 }, cdp_exit_to_main_menu, 0x9FF, 0x9FF },
    { 0, 0x32, { 0, 0, 0, 0, 0, 0, 0, 0, 0 }, 0, 0x0, 0x0 },
    { 0, 0x33, { 0, 0xA4, 0x114, 0, 0, 0, 0, 0, 0 }, 0, 0x0, 0x0 },
    { 0, 0x34, { 0, 0x122, 0x114, 0, 0, 0, 0, 0, 0 }, 0, 0x0, 0x0 },
    { 0x64, 0x35, { 0, 0x21C, 0x43, 0, 0, 0, 0, 0, 0 }, 0, 0x0, 0x0 },
    { 0x64, 0x36, { 0, 0x21C, 0x43, 0, 0, 0, 0, 0, 0 }, 0, 0x0, 0x0 },
    { 0, 0x29, { 0, 0x78, 0x5E, 0, 0, 0, 0, 0, 0 }, 0, 0x0, 0x0 },
    { 0, 0x2A, { 0, 0x88, 0x5E, 0, 0, 0, 0, 0, 0 }, 0, 0x0, 0x0 },
    { 0, 0x2B, { 0, 0xD9, 0x5E, 0, 0, 0, 0, 0, 0 }, 0, 0x0, 0x0 },
    { 0, 0x2C, { 0, 0xE9, 0x5E, 0, 0, 0, 0, 0, 0 }, 0, 0x0, 0x0 },
    { 0, 0x2D, { 0, 0x124, 0x5E, 0, 0, 0, 0, 0, 0 }, 0, 0x0, 0x0 },
    { 0, 0x2E, { 0, 0x134, 0x5E, 0, 0, 0, 0, 0, 0 }, 0, 0x0, 0x0 },
    { 0, 0xC9, { 0, 0x3A, 0x42, 5, 1, 0xCF, 0xCA, 0, 0 }, cdp_handle_transport_button, 0x9FF, 0x9FF },
    { 0, 0xCA, { 0, 0x3A, 0x7B, 5, 1, 0xC9, 0xCB, 0, 0 }, cdp_handle_transport_button, 0x9FF, 0x9FF },
    { 0, 0xCB, { 0, 0x3A, 0xB4, 0xA, 6, 0xCA, 0xCC, 0, 0 }, cdp_handle_transport_button, 0x9FF, 0x9FF },
    { 0, 0xCC, { 0, 0x3A, 0xED, 0xF, 0xB, 0xCB, 0xCD, 0, 0 }, cdp_handle_transport_button, 0x9FF, 0x9FF },
    { 0, 0xCD, { 0, 0x3A, 0x126, 0x14, 0x10, 0xCC, 0xCE, 0, 0 }, cdp_handle_transport_button, 0x9FF, 0x9FF },
    { 0, 0xCE, { 0, 0x3A, 0x15F, 0x15, 0x1F, 0xCD, 0xCF, 0, 0 }, cdp_handle_transport_button, 0x9FF, 0x9FF },
    { 0, 0xCF, { 0, 0x3A, 0x198, 0x26, 0x22, 0xCE, 0xC9, 0, 0 }, cdp_handle_transport_button, 0x9FF, 0x9FF },
    { 0, 0xFC, { 0, 0xC4, 0x79, 0, 0, 0, 0, 0, 0 }, 0, 0x0, 0x0 },
    { 0, 0xFD, { 0, 0x148, 0x79, 0, 0, 0, 0, 0, 0 }, 0, 0x0, 0x0 },
    { 0, 0, { 0, 0, 0, 0, 0, 0, 0, 0, 0 }, 0, 0xF0, 0xF0 },
};
MenuItem menu_items_nodisc[4] = {
    { 0, 1, { 0, 0xB0, 0xD7, 0, 0, 0, 0, 0, 0 }, 0, 0x0, 0x0 },
    { 0, 2, { 0, 0x1B0, 0xD7, 0, 0, 0, 0, 0, 0 }, 0, 0x0, 0x0 },
    { 0, 3, { 0, 0x23E, 0x102, 0, 0, 0, 0, 0, 0 }, 0, 0x0, 0x0 },
    { 0, 0, { 0, 0, 0, 0, 0, 0, 0, 0, 0 }, 0, 0xF0, 0xF0 },
};
MenuBtn menu_btnB_main[4] = {
    { (char *)menu_main_btn_tim, 0x21C, 0x43, 5, -0x1, 0, 0, 0, -0x1 },
    { (char *)(MENU_IMAGES + 0xA800), 0x80, 0xE7, 5, -0x1, 1, 0xD8, 0x46, -0x1 },
    { (char *)(MENU_IMAGES + 0xC800), 0x80, 0x14B, 5, -0x1, 1, 0xD8, 0x46, -0x1 },
    { 0, 0, 0, 0, 0, 0, 0, 0, 0 },
};
MenuBtn menu_btnB_card[10] = {
    { (char *)menu_card_btn_tim, 0x140, 0x55, 5, -0x1, 0, 0, 0, -0x1 },
    { (char *)(MENU_IMAGES + 0x8800), CARD_SLOT_X1, 0x55, 5, -0x1, 1, 0xAC, 0x32, -0x1 },
    { (char *)(MENU_IMAGES + 0xA800), CARD_SLOT_X2, 0x55, 5, -0x1, 1, 0xAC, 0x32, -0x1 },
    { (char *)(MENU_IMAGES + 0xC800), 0x140, 0x8A, 5, -0x1, 1, 0xAC, 0x32, -0x1 },
    { (char *)(MENU_IMAGES + 0xE800), 0x140, CARD_FILE_Y1, 5, -0x1, 1, 0xAC, 0x32, -0x1 },
    { (char *)(MENU_IMAGES + 0x10800), 0x140, CARD_FILE_Y2, 5, -0x1, 1, 0xAC, 0x32, -0x1 },
    { (char *)(MENU_IMAGES + 0x12800), 0x140, CARD_FILE_Y3, 5, -0x1, 1, 0xAC, 0x32, -0x1 },
    { (char *)(MENU_IMAGES + 0x20800), 0x111, 0x10A, 0x3FE, -0x1, 1, 0x28, 0x28, 0x6E },
    { (char *)0xFFFFFFFF, 0x16F, 0x10A, 0x3FE, 7, 1, 0x28, 0x28, 0x6F },
    { 0, 0, 0, 0, 0, 0, 0, 0, 0 },
};
MenuBtn menu_btnB_cdp[32] = {
    { (char *)menu_cdp_btn_tim, 0x21C, 0x43, 3, -0x1, 0, 0, 0, -0x1 },
    { (char *)(MENU_IMAGES + 0x12800), 0x1E0, 0x19A, 5, -0x1, 1, 0xDC, 0x3C, -0x1 },
    { (char *)(MENU_IMAGES + 0x24800), 0xDA, 0x5E, 6, -0x1, 1, 0x1C, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x192, 0x88, 5, 2, 0, 0x20, 0x20, 0x65 },
    { (char *)0xFFFFFFFF, 0x1C2, 0x88, 5, 2, 0, 0x20, 0x20, 0x66 },
    { (char *)(MENU_IMAGES + 0x26800), 0x1F2, 0x88, 5, -0x1, 1, 0x20, 0x20, 0x67 },
    { (char *)0xFFFFFFFF, 0x222, 0x88, 5, 5, 0, 0x20, 0x20, 0x68 },
    { (char *)(MENU_IMAGES + 0x1E800), 0x252, 0x88, 5, -0x1, 1, 0x20, 0x20, 0x69 },
    { (char *)0xFFFFFFFF, 0x192, 0xB8, 5, 2, 0, 0x20, 0x20, 0x6A },
    { (char *)0xFFFFFFFF, 0x1C2, 0xB8, 5, 2, 0, 0x20, 0x20, 0x6B },
    { (char *)0xFFFFFFFF, 0x1F2, 0xB8, 5, 5, 0, 0x20, 0x20, 0x6C },
    { (char *)0xFFFFFFFF, 0x222, 0xB8, 5, 7, 0, 0x20, 0x20, 0x6D },
    { (char *)0xFFFFFFFF, 0x252, 0xB8, 5, 7, 0, 0x20, 0x20, 0x6E },
    { (char *)(MENU_IMAGES + 0x22800), 0x192, 0xE8, 5, -0x1, 1, 0x20, 0x20, 0x6F },
    { (char *)0xFFFFFFFF, 0x1C2, 0xE8, 5, 0xD, 0, 0x20, 0x20, 0x70 },
    { (char *)0xFFFFFFFF, 0x1F2, 0xE8, 5, 5, 0, 0x20, 0x20, 0x71 },
    { (char *)0xFFFFFFFF, 0x222, 0xE8, 5, 7, 0, 0x20, 0x20, 0x72 },
    { (char *)(MENU_IMAGES + 0x20800), 0x252, 0xE8, 5, -0x1, 1, 0x20, 0x20, 0x73 },
    { (char *)(MENU_IMAGES + 0x28800), 0x192, 0x118, 5, -0x1, 1, 0x20, 0x20, 0x74 },
    { (char *)0xFFFFFFFF, 0x1C2, 0x118, 5, 0x12, 0, 0x20, 0x20, 0x75 },
    { (char *)0xFFFFFFFF, 0x1F2, 0x118, 5, 0x11, 0, 0x20, 0x20, 0x76 },
    { (char *)0xFFFFFFFF, 0x222, 0x118, 5, 0x11, 0, 0x20, 0x20, 0x77 },
    { (char *)0xFFFFFFFF, 0x252, 0x118, 5, 0x11, 0, 0x20, 0x20, 0x78 },
    { (char *)0xFFFFFFFF, 0x252, 0x14C, 5, 0x11, 0, 0x36, 0x36, 0x79 },
    { (char *)(MENU_IMAGES + 0x1E800), 0x3A, 0x42, 0xA, 7, 0, 0x32, 0x32, 0x12D },
    { (char *)0xFFFFFFFF, 0x3A, 0x7B, 0xA, 7, 0, 0x32, 0x32, 0x12E },
    { (char *)0xFFFFFFFF, 0x3A, 0xB4, 0xA, 0x11, 0, 0x32, 0x32, 0x12F },
    { (char *)0xFFFFFFFF, 0x3A, 0xED, 0xA, 0xD, 0, 0x32, 0x32, 0x130 },
    { (char *)0xFFFFFFFF, 0x3A, 0x126, 0xA, 2, 0, 0x32, 0x32, 0x131 },
    { (char *)0xFFFFFFFF, 0x3A, 0x15F, 0xA, 5, 0, 0x32, 0x32, 0x132 },
    { (char *)0xFFFFFFFF, 0x3A, 0x198, 0xA, 5, 0, 0x32, 0x32, 0x133 },
    { 0, 0, 0, 0, 0, 0, 0, 0, 0 },
};
MenuBtn menu_btnB_nodisc[2] = {
    { (char *)(MENU_IMAGES + 0x12800), 0x21C, 0x168, 0x3FC, -0x1, 1, 0x60, 0x46, -0x1 },
    { 0, 0, 0, 0, 0, 0, 0, 0, 0 },
};
MenuBtn menu_btnA_main[5] = {
    { (char *)(MENU_IMAGES + 0x16800), 0x12B, 0x17B, 0x3FC, -0x1, 1, 0x78, 0x78, -0x1 },
    { (char *)0xFFFFFFFF, 0xEC, 0x164, 0x3FB, 0, 0, 0x3B, 0x3B, -0x1 },
    { (char *)0xFFFFFFFF, 0xD5, 0x69, 0x3FB, 0, 0, 0x4F, 0x4F, -0x1 },
    { (char *)0xFFFFFFFF, 0x95, 0x43, 0x3FC, 0, 0, 0x68, 0x68, -0x1 },
    { 0, 0, 0, 0, 0, 0, 0, 0, 0 },
};
MenuBtn menu_btnA_card[55] = {
    { (char *)(MENU_IMAGES + 0x20800), 0x20, 0x7D, 5, -0x1, 1, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x52, 0x7D, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x84, 0x7D, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0xB6, 0x7D, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x20, 0xAF, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x52, 0xAF, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x84, 0xAF, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0xB6, 0xAF, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x20, 0xE1, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x52, 0xE1, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x84, 0xE1, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0xB6, 0xE1, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x20, 0x113, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x52, 0x113, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x84, 0x113, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0xB6, 0x113, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x20, 0x145, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x52, 0x145, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x84, 0x145, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0xB6, 0x145, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x20, 0x177, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x52, 0x177, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x84, 0x177, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0xB6, 0x177, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x1CA, 0x7D, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x1FC, 0x7D, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x22E, 0x7D, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x260, 0x7D, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x1CA, 0xAF, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x1FC, 0xAF, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x22E, 0xAF, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x260, 0xAF, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x1CA, 0xE1, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x1FC, 0xE1, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x22E, 0xE1, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x260, 0xE1, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x1CA, 0x113, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x1FC, 0x113, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x22E, 0x113, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x260, 0x113, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x1CA, 0x145, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x1FC, 0x145, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x22E, 0x145, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x260, 0x145, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x1CA, 0x177, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x1FC, 0x177, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x22E, 0x177, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x260, 0x177, 5, 0, 0, 8, 8, -0x1 },
    { (char *)0xFFFFFFFF, 0x20, 0x18B, 5, 0, 0, 0x10, 0x10, -0x1 },
    { (char *)0xFFFFFFFF, 0x260, 0x18B, 5, 0, 0, 0x10, 0x10, -0x1 },
    { (char *)0xFFFFFFFF, 0x20, 0x1AB, 5, 0, 0, 0x10, 0x10, -0x1 },
    { (char *)0xFFFFFFFF, 0x260, 0x1AB, 5, 0, 0, 0x10, 0x10, -0x1 },
    { (char *)(MENU_IMAGES + 0x2CA00), 0x140, 0x19B, 6, -0x1, 2, 0x240, 0x20, -0x1 },
    { (char *)0xFFFFFFFF, 0x140, 0xF0, 0x3FE, 0x34, 1, 0x104, 0x78, -0x1 },
    { 0, 0, 0, 0, 0, 0, 0, 0, 0 },
};
MenuBtn menu_btnA_cdp[16] = {
    { (char *)(MENU_IMAGES + 0x20800), 0x80, 0x5E, 6, -0x1, 1, 0x38, 0x38, -0x1 },
    { (char *)0xFFFFFFFF, 0xE1, 0x5E, 6, 0, 0, 0x38, 0x38, -0x1 },
    { (char *)0xFFFFFFFF, 0x12C, 0x5E, 6, 0, 0, 0x38, 0x38, -0x1 },
    { (char *)0xFFFFFFFF, 0xC4, 0x79, 5, 0, 0, 0x24, 0x24, -0x1 },
    { (char *)0xFFFFFFFF, 0x148, 0x79, 5, 0, 0, 0x24, 0x24, -0x1 },
    { (char *)(MENU_IMAGES + 0x24800), 0x107, 0x74, 6, -0x1, 1, 0xE, 0xE, -0x1 },
    { (char *)(MENU_IMAGES + 0x2CA00), 0x6E, 0xE0, 5, -0x1, 1, 2, 0x83, -0x1 },
    { (char *)0xFFFFFFFF, 0xE6, 0xA0, 5, 6, 1, 0xF0, 2, -0x1 },
    { (char *)0xFFFFFFFF, 0x15E, 0xE0, 5, 6, 1, 2, 0x83, -0x1 },
    { (char *)0xFFFFFFFF, 0xE6, 0x120, 5, 6, 1, 0xF0, 2, -0x1 },
    { (char *)0xFFFFFFFF, 0x9C, 0x156, 5, 6, 0, 0x5C, 0x18, -0x1 },
    { (char *)0xFFFFFFFF, 0x110, 0x156, 5, 6, 0, 0x5C, 0x18, -0x1 },
    { (char *)0xFFFFFFFF, 0x184, 0x156, 5, 6, 0, 0x5C, 0x18, -0x1 },
    { (char *)0xFFFFFFFF, 0x9C, 0x192, 5, 6, 0, 0x5C, 0x18, -0x1 },
    { (char *)0xFFFFFFFF, 0x110, 0x192, 5, 6, 0, 0x5C, 0x18, -0x1 },
    { 0, 0, 0, 0, 0, 0, 0, 0, 0 },
};
MenuBtn menu_btnA_nodisc[6] = {
    { (char *)(MENU_IMAGES + 0x16800), 0x190, 0x8E, 0x3FC, -0x1, 1, 0x3A, 0x3A, -0x1 },
    { (char *)0xFFFFFFFF, 0x16E, 0x87, 0x3FB, 0, 0, 0x1E, 0x1E, -0x1 },
    { (char *)0xFFFFFFFF, 0x1DB, 0x151, 0x3FB, 0, 0, 0x84, 0x84, -0x1 },
    { (char *)0xFFFFFFFF, 0x23E, 0x14C, 0x3FB, 0, 0, 0x2C, 0x2C, -0x1 },
    { (char *)0xFFFFFFFF, 0x1FC, 0x1AE, 0x3FB, 0, 0, 0x2C, 0x2C, -0x1 },
    { 0, 0, 0, 0, 0, 0, 0, 0, 0 },
};
MenuBtn menu_btn_common[2] = {
    { (char *)menu_cursor_tim, 0x64, 0x64, 1, -0x1, 1, 0x2A, 0x20, -0x1 },
    { 0, 0, 0, 0, 0, 0, 0, 0, 0 },
};
MenuRect menu_rects_main[2] = {
    { 0, 0, 160, 24, 0, 0 },
    { 0, 24, 160, 25, 0, 24 },
};
MenuRect menu_rects_card[13] = {
    { 0, 0, 88, 24, 0, 0 },
    { 88, 0, 88, 24, 22, 0 },
    { 0, 24, 58, 19, 0, 24 },
    { 60, 24, 70, 19, 15, 24 },
    { 128, 24, 120, 19, 32, 24 },
    { 0, 43, 88, 19, 0, 43 },
    { 88, 43, 40, 16, 22, 43 },
    { 128, 43, 40, 16, 32, 43 },
    { 56, 24, 72, 19, 14, 24 },
    { 0, 43, 88, 19, 0, 43 },
    { 168, 43, 80, 13, 42, 43 },
    { 168, 43, 80, 13, 42, 43 },
    { 0, 62, 236, 42, 0, 62 },
};
MenuRect menu_rects_cdp[48] = {
    { 16, 0, 16, 18, 4, 0 },
    { 32, 0, 16, 18, 8, 0 },
    { 48, 0, 16, 18, 12, 0 },
    { 64, 0, 16, 18, 16, 0 },
    { 80, 0, 16, 18, 20, 0 },
    { 96, 0, 16, 18, 24, 0 },
    { 112, 0, 16, 18, 28, 0 },
    { 128, 0, 16, 18, 32, 0 },
    { 144, 0, 16, 18, 36, 0 },
    { 160, 0, 32, 18, 40, 0 },
    { 192, 0, 24, 18, 48, 0 },
    { 216, 0, 32, 18, 54, 0 },
    { 0, 18, 32, 18, 0, 18 },
    { 32, 18, 32, 18, 8, 18 },
    { 64, 18, 32, 18, 16, 18 },
    { 96, 18, 32, 18, 24, 18 },
    { 128, 18, 32, 18, 32, 18 },
    { 160, 18, 32, 18, 40, 18 },
    { 192, 18, 32, 18, 48, 18 },
    { 224, 18, 32, 18, 56, 18 },
    { 0, 36, 48, 18, 0, 36 },
    { 0, 0, 16, 18, 0, 0 },
    { 0, 69, 88, 13, 0, 69 },
    { 88, 69, 72, 13, 22, 69 },
    { 160, 69, 88, 13, 40, 69 },
    { 0, 82, 64, 13, 0, 82 },
    { 0, 95, 40, 13, 0, 95 },
    { 192, 36, 64, 22, 48, 36 },
    { 104, 95, 88, 13, 26, 95 },
    { 104, 95, 88, 13, 26, 95 },
    { 104, 95, 88, 13, 26, 95 },
    { 64, 82, 96, 13, 16, 82 },
    { 160, 82, 96, 13, 40, 82 },
    { 0, 0, 16, 18, 0, 0 },
    { 0, 0, 16, 18, 0, 0 },
    { 0, 0, 16, 18, 0, 0 },
    { 0, 0, 16, 18, 0, 0 },
    { 0, 0, 16, 18, 0, 0 },
    { 0, 0, 16, 18, 0, 0 },
    { 0, 54, 32, 15, 0, 54 },
    { 32, 54, 32, 15, 8, 54 },
    { 64, 54, 24, 15, 16, 54 },
    { 88, 54, 16, 15, 22, 54 },
    { 104, 54, 16, 15, 26, 54 },
    { 120, 54, 32, 15, 30, 54 },
    { 152, 54, 32, 15, 38, 54 },
    { 40, 95, 32, 13, 10, 95 },
    { 72, 95, 32, 13, 18, 95 },
};
MenuRect menu_rects_nodisc[3] = {
    { 0, 0, 256, 104, 0, 0 },
    { 0, 104, 256, 104, 0, 104 },
    { 0, 208, 28, 18, 0, 208 },
};
MenuScreen menu_screens[5] = {
    { menu_items_main, menu_btnA_main, menu_btnB_main, menu_btn_common, 2, { 0, 0x1E00280 }, { 0x1E00000, 0x200280 }, menu_rects_main },
    { menu_items_card, menu_btnA_card, menu_btnB_card, menu_btn_common, 3, { 0, 0x1E00280 }, { 0x1E00000, 0x200280 }, menu_rects_card },
    { 0, 0, 0, 0, 0, { 0, 0x1E00280 }, { 0x1E00000, 0x200340 }, 0 },
    { menu_items_cdp, menu_btnA_cdp, menu_btnB_cdp, menu_btn_common, 0xCB, { 0, 0x1E00280 }, { 0x1E00000, 0x200340 }, menu_rects_cdp },
    { menu_items_nodisc, menu_btnA_nodisc, menu_btnB_nodisc, menu_btn_common, 5, { 0, 0x1E00280 }, { 0x1E00000, 0x200280 }, menu_rects_nodisc },
};
char obj_malloc_fail_hdr_fmt[24] = "Can't Malloc Size [%d]\n";
char obj_malloc_fail_pixels_fmt[24] = "Can't Malloc Size [%d]\n";
int menu_button_obj_header[13] = { 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0 };    /* object header template */
#ifdef SHELL_JP10
char menu_go_game_fmt[24] = "Let's Go Game !![%d]\n";
char menu_func_game_msg[24] = "funcGame[MESSAGE_VIEW]\n";
#endif
int menu_card_lib_ready = 0;
