/*
 * menu_setup_screen: NON_MATCHING in src/shell/cdplayer.c; its words as the ROM has them (v40).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	menu_setup_screen 2
menu_setup_screen:
	.frame	$sp, 0, $31
	.word	0x27BDFF28	# addiu       $sp, $sp, -0xD8
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0xAFB20020	# sw          $s2, 0x20($sp)
	.word	0xAFB00018	# sw          $s0, 0x18($sp)
	.word	0xAFB1001C	# sw          $s1, 0x1C($sp)
	jal	ptr_reset_bounds_full_screen
	.word	0xAFA400D8	# sw          $a0, 0xD8($sp)
	.word	0x8FA200D8	# lw          $v0, 0xD8($sp)
	.word	0x24100003	# addiu       $s0, $zero, 0x3
	.word	0x14500006	# bne         $v0, $s0, . + 4 + (0x6 << 2)
	.word	0x00027080	# sll         $t6, $v0, 2
	jal	scope_build_sprites
	.word	0x00000000	# nop
	.word	0x8FA200D8	# lw          $v0, 0xD8($sp)
	.word	0x00000000	# nop
	.word	0x00027080	# sll         $t6, $v0, 2
	.word	0x0002C080	# sll         $t8, $v0, 2
	.word	0x0302C021	# addu        $t8, $t8, $v0
	.word	0x01C27021	# addu        $t6, $t6, $v0
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x2739835C	# addiu       $t9, $t9, -0x7CA4
	.word	0x25EF8354	# addiu       $t7, $t7, -0x7CAC
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0x0018C0C0	# sll         $t8, $t8, 3
	.word	0x03192821	# addu        $a1, $t8, $t9
	jal	vram_init
	.word	0x01CF2021	# addu        $a0, $t6, $t7
	jal	obj_reset_all
	.word	0x00000000	# nop
	.word	0x8FA800D8	# lw          $t0, 0xD8($sp)
	.word	0x00000000	# nop
	.word	0x15000009	# bnez        $t0, . + 4 + (0x9 << 2)
	.word	0x8FA900D8	# lw          $t1, 0xD8($sp)
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x24A5CD7C	# addiu       $a1, $a1, -0x3284
	.word	0x27A40064	# addiu       $a0, $sp, 0x64
	jal	obj_init_from_packed_image
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x10000021	# b           . + 4 + (0x21 << 2)
	.word	0x8FAC00D8	# lw          $t4, 0xD8($sp)
	.word	0x8FA900D8	# lw          $t1, 0xD8($sp)
	.word	0x00000000	# nop
	.word	0x15300009	# bne         $t1, $s0, . + 4 + (0x9 << 2)
	.word	0x8FAA00D8	# lw          $t2, 0xD8($sp)
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x24A508E8	# addiu       $a1, $a1, 0x8E8
	.word	0x27A40064	# addiu       $a0, $sp, 0x64
	jal	obj_init_from_packed_image
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x10000016	# b           . + 4 + (0x16 << 2)
	.word	0x8FAC00D8	# lw          $t4, 0xD8($sp)
	.word	0x8FAA00D8	# lw          $t2, 0xD8($sp)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x15410009	# bne         $t2, $at, . + 4 + (0x9 << 2)
	.word	0x8FAB00D8	# lw          $t3, 0xD8($sp)
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x24A5DED4	# addiu       $a1, $a1, -0x212C
	.word	0x27A40064	# addiu       $a0, $sp, 0x64
	jal	obj_init_from_packed_image
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0x8FAC00D8	# lw          $t4, 0xD8($sp)
	.word	0x8FAB00D8	# lw          $t3, 0xD8($sp)
	.word	0x24010004	# addiu       $at, $zero, 0x4
	.word	0x15610007	# bne         $t3, $at, . + 4 + (0x7 << 2)
	.word	0x8FAC00D8	# lw          $t4, 0xD8($sp)
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x24A52428	# addiu       $a1, $a1, 0x2428
	.word	0x27A40064	# addiu       $a0, $sp, 0x64
	jal	obj_init_from_packed_image
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x8FAC00D8	# lw          $t4, 0xD8($sp)
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x000C6880	# sll         $t5, $t4, 2
	.word	0x01AC6821	# addu        $t5, $t5, $t4
	.word	0x000D68C0	# sll         $t5, $t5, 3
	.word	0x25CE8340	# addiu       $t6, $t6, -0x7CC0
	.word	0x01AE9021	# addu        $s2, $t5, $t6
	.word	0x8E420000	# lw          $v0, 0x0($s2)
	.word	0x00008821	# addu        $s1, $zero, $zero
	.word	0x8C4F0004	# lw          $t7, 0x4($v0)
	.word	0x00000000	# nop
	.word	0x11E00057	# beqz        $t7, . + 4 + (0x57 << 2)
	.word	0x8FAE00D8	# lw          $t6, 0xD8($sp)
	.word	0x00408021	# addu        $s0, $v0, $zero
	.word	0xAFA00048	# sw          $zero, 0x48($sp)
	.word	0x0011C880	# sll         $t9, $s1, 2
	.word	0x8E580024	# lw          $t8, 0x24($s2)
	.word	0x0331C823	# subu        $t9, $t9, $s1
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x03191021	# addu        $v0, $t8, $t9
	.word	0x84480000	# lh          $t0, 0x0($v0)
	.word	0x87AD00AE	# lh          $t5, 0xAE($sp)
	.word	0xA7A8004C	# sh          $t0, 0x4C($sp)
	.word	0x84490002	# lh          $t1, 0x2($v0)
	.word	0x87AE00B0	# lh          $t6, 0xB0($sp)
	.word	0xA7A9004E	# sh          $t1, 0x4E($sp)
	.word	0x844A0004	# lh          $t2, 0x4($v0)
	.word	0x87AF00B2	# lh          $t7, 0xB2($sp)
	.word	0x87B800B4	# lh          $t8, 0xB4($sp)
	.word	0x87B900A4	# lh          $t9, 0xA4($sp)
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x27A50048	# addiu       $a1, $sp, 0x48
	.word	0x27A60040	# addiu       $a2, $sp, 0x40
	.word	0x00000000	# nop
	.word	0x05410002	# bgez        $t2, . + 4 + (0x2 << 2)
	.word	0x01400821	# addu        $at, $t2, $zero
	.word	0x24210003	# addiu       $at, $at, 0x3
	.word	0x00015883	# sra         $t3, $at, 2
	.word	0xA7AB0050	# sh          $t3, 0x50($sp)
	.word	0x844C0006	# lh          $t4, 0x6($v0)
	.word	0xA7AD0058	# sh          $t5, 0x58($sp)
	.word	0xA7AE005A	# sh          $t6, 0x5A($sp)
	.word	0xA7AF005C	# sh          $t7, 0x5C($sp)
	.word	0xA7B8005E	# sh          $t8, 0x5E($sp)
	.word	0xA7B90040	# sh          $t9, 0x40($sp)
	.word	0xA7AC0052	# sh          $t4, 0x52($sp)
	.word	0x84480008	# lh          $t0, 0x8($v0)
	.word	0x00000000	# nop
	.word	0x00084880	# sll         $t1, $t0, 2
	.word	0xA7A90042	# sh          $t1, 0x42($sp)
	.word	0x844A000A	# lh          $t2, 0xA($v0)
	jal	obj_create_from_image
	.word	0xA7AA0044	# sh          $t2, 0x44($sp)
	.word	0x00116100	# sll         $t4, $s1, 4
	.word	0x8E4B0000	# lw          $t3, 0x0($s2)
	.word	0x01916023	# subu        $t4, $t4, $s1
	.word	0x000C6080	# sll         $t4, $t4, 2
	.word	0x016C8021	# addu        $s0, $t3, $t4
	.word	0x8E0D0000	# lw          $t5, 0x0($s0)
	.word	0x24010064	# addiu       $at, $zero, 0x64
	.word	0x15A10021	# bne         $t5, $at, . + 4 + (0x21 << 2)
	.word	0x00000000	# nop
	.word	0x3C0E8009	# lui         $t6, 0x8009
	.word	0x8DCEBDDC	# lw          $t6, -0x4224($t6)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x2DCF0001	# sltiu       $t7, $t6, 0x1
	.word	0xAC2FBDDC	# sw          $t7, -0x4224($at)
	.word	0x8E040004	# lw          $a0, 0x4($s0)
	jal	obj_get_sprite
	.word	0x00000000	# nop
	.word	0x00402021	# addu        $a0, $v0, $zero
	jal	spr_set_depth
	.word	0x240503FE	# addiu       $a1, $zero, 0x3FE
	.word	0x3C188009	# lui         $t8, 0x8009
	.word	0x8F18BDDC	# lw          $t8, -0x4224($t8)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x2F190001	# sltiu       $t9, $t8, 0x1
	.word	0xAC39BDDC	# sw          $t9, -0x4224($at)
	.word	0x00114900	# sll         $t1, $s1, 4
	.word	0x8E480000	# lw          $t0, 0x0($s2)
	.word	0x01314823	# subu        $t1, $t1, $s1
	.word	0x00094880	# sll         $t1, $t1, 2
	.word	0x01095021	# addu        $t2, $t0, $t1
	.word	0x8D440004	# lw          $a0, 0x4($t2)
	jal	obj_get_sprite
	.word	0x00000000	# nop
	.word	0x00402021	# addu        $a0, $v0, $zero
	jal	spr_set_depth
	.word	0x240503FE	# addiu       $a1, $zero, 0x3FE
	.word	0x00116100	# sll         $t4, $s1, 4
	.word	0x8E4B0000	# lw          $t3, 0x0($s2)
	.word	0x01916023	# subu        $t4, $t4, $s1
	.word	0x000C6080	# sll         $t4, $t4, 2
	.word	0x016C8021	# addu        $s0, $t3, $t4
	.word	0x8E0D0040	# lw          $t5, 0x40($s0)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x15A0FFAD	# bnez        $t5, . + 4 + (-0x53 << 2)
	.word	0x2610003C	# addiu       $s0, $s0, 0x3C
	.word	0x8FAE00D8	# lw          $t6, 0xD8($sp)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x15C10007	# bne         $t6, $at, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	jal	mc_init_screen
	.word	0x00002021	# addu        $a0, $zero, $zero
	jal	mc_init_screen
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	jal	ptr_set_bounds_center_panel
	.word	0x00000000	# nop
	.word	0x8E440010	# lw          $a0, 0x10($s2)
	jal	obj_select
	.word	0x00000000	# nop
	jal	obj_get_selected_id
	.word	0x00000000	# nop
	jal	obj_get_sprite
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x84440042	# lh          $a0, 0x42($v0)
	.word	0x84450044	# lh          $a1, 0x44($v0)
	.word	0x2484FFF4	# addiu       $a0, $a0, -0xC
	jal	ptr_set_position
	.word	0x24A5FFF4	# addiu       $a1, $a1, -0xC
	.word	0x8FAF00D8	# lw          $t7, 0xD8($sp)
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x271883B8	# addiu       $t8, $t8, -0x7C48
	.word	0x16580005	# bne         $s2, $t8, . + 4 + (0x5 << 2)
	.word	0xAC2FBDE4	# sw          $t7, -0x421C($at)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC20BE30	# sw          $zero, -0x41D0($at)
	jal	scope_enable
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x8E440004	# lw          $a0, 0x4($s2)
	.word	0x3C058012	# lui         $a1, 0x8012
	.word	0x3C068012	# lui         $a2, 0x8012
	.word	0x24C6DC28	# addiu       $a2, $a2, -0x23D8
	jal	menu_build_buttons
	.word	0x24A5C028	# addiu       $a1, $a1, -0x3FD8
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0xAC22C024	# sw          $v0, -0x3FDC($at)
	.word	0x8E440008	# lw          $a0, 0x8($s2)
	.word	0x3C058011	# lui         $a1, 0x8011
	.word	0x3C068012	# lui         $a2, 0x8012
	.word	0x24C68824	# addiu       $a2, $a2, -0x77DC
	jal	menu_build_buttons
	.word	0x24A55024	# addiu       $a1, $a1, 0x5024
	.word	0x3C018011	# lui         $at, 0x8011
	.word	0xAC225020	# sw          $v0, 0x5020($at)
	.word	0x3C108012	# lui         $s0, 0x8012
	.word	0x3C118012	# lui         $s1, 0x8012
	.word	0x26311754	# addiu       $s1, $s1, 0x1754
	.word	0x261016E4	# addiu       $s0, $s0, 0x16E4
	.word	0x8E44000C	# lw          $a0, 0xC($s2)
	.word	0x02002821	# addu        $a1, $s0, $zero
	jal	menu_build_buttons
	.word	0x02203021	# addu        $a2, $s1, $zero
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	spr_set_semi_trans
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	.word	0x02202021	# addu        $a0, $s1, $zero
	jal	spr_set_semi_trans
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	jal	ptr_init_cursor_sprites
	.word	0x00000000	# nop
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x8FB00018	# lw          $s0, 0x18($sp)
	.word	0x8FB1001C	# lw          $s1, 0x1C($sp)
	.word	0x8FB20020	# lw          $s2, 0x20($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD00D8	# addiu       $sp, $sp, 0xD8
	.end	menu_setup_screen
	.set	reorder
