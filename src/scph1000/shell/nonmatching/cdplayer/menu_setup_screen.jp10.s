/*
 * menu_setup_screen: NON_MATCHING in src/scph1000/shell/cdplayer.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	menu_setup_screen 2
menu_setup_screen:
	.frame	$sp, 0, $31
	.word	0x00801821	# addu        $v1, $a0, $zero
	.word	0x27BDFF30	# addiu       $sp, $sp, -0xD0
	.word	0x00037080	# sll         $t6, $v1, 2
	.word	0x0003C080	# sll         $t8, $v1, 2
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0x0303C021	# addu        $t8, $t8, $v1
	.word	0x01C37021	# addu        $t6, $t6, $v1
	.word	0x3C0F8006	# lui         $t7, 0x8006
	.word	0x3C198006	# lui         $t9, 0x8006
	.word	0xAFB20020	# sw          $s2, 0x20($sp)
	.word	0x273970CC	# addiu       $t9, $t9, 0x70CC
	.word	0x25EF70C4	# addiu       $t7, $t7, 0x70C4
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0x0018C0C0	# sll         $t8, $t8, 3
	.word	0xAFB00018	# sw          $s0, 0x18($sp)
	.word	0xAFB1001C	# sw          $s1, 0x1C($sp)
	.word	0x03192821	# addu        $a1, $t8, $t9
	.word	0x01CF2021	# addu        $a0, $t6, $t7
	jal	vram_init
	.word	0xAFA300D0	# sw          $v1, 0xD0($sp)
	jal	obj_reset_all
	.word	0x00000000	# nop
	.word	0x8FA800D0	# lw          $t0, 0xD0($sp)
	.word	0x00000000	# nop
	.word	0x15000009	# bnez        $t0, . + 4 + (0x9 << 2)
	.word	0x8FA900D0	# lw          $t1, 0xD0($sp)
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A5BD14	# addiu       $a1, $a1, -0x42EC
	.word	0x27A4005C	# addiu       $a0, $sp, 0x5C
	jal	obj_init_from_packed_image
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x10000021	# b           . + 4 + (0x21 << 2)
	.word	0x8FAC00D0	# lw          $t4, 0xD0($sp)
	.word	0x8FA900D0	# lw          $t1, 0xD0($sp)
	.word	0x24010003	# addiu       $at, $zero, 0x3
	.word	0x15210009	# bne         $t1, $at, . + 4 + (0x9 << 2)
	.word	0x8FAA00D0	# lw          $t2, 0xD0($sp)
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A5F88C	# addiu       $a1, $a1, -0x774
	.word	0x27A4005C	# addiu       $a0, $sp, 0x5C
	jal	obj_init_from_packed_image
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x10000016	# b           . + 4 + (0x16 << 2)
	.word	0x8FAC00D0	# lw          $t4, 0xD0($sp)
	.word	0x8FAA00D0	# lw          $t2, 0xD0($sp)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x15410009	# bne         $t2, $at, . + 4 + (0x9 << 2)
	.word	0x8FAB00D0	# lw          $t3, 0xD0($sp)
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A5CEB4	# addiu       $a1, $a1, -0x314C
	.word	0x27A4005C	# addiu       $a0, $sp, 0x5C
	jal	obj_init_from_packed_image
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0x8FAC00D0	# lw          $t4, 0xD0($sp)
	.word	0x8FAB00D0	# lw          $t3, 0xD0($sp)
	.word	0x24010004	# addiu       $at, $zero, 0x4
	.word	0x15610007	# bne         $t3, $at, . + 4 + (0x7 << 2)
	.word	0x8FAC00D0	# lw          $t4, 0xD0($sp)
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A513CC	# addiu       $a1, $a1, 0x13CC
	.word	0x27A4005C	# addiu       $a0, $sp, 0x5C
	jal	obj_init_from_packed_image
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x8FAC00D0	# lw          $t4, 0xD0($sp)
	.word	0x3C0E8006	# lui         $t6, 0x8006
	.word	0x000C6880	# sll         $t5, $t4, 2
	.word	0x01AC6821	# addu        $t5, $t5, $t4
	.word	0x000D68C0	# sll         $t5, $t5, 3
	.word	0x25CE70B0	# addiu       $t6, $t6, 0x70B0
	.word	0x01AE9021	# addu        $s2, $t5, $t6
	.word	0x8E420000	# lw          $v0, 0x0($s2)
	.word	0x00008821	# addu        $s1, $zero, $zero
	.word	0x8C4F0004	# lw          $t7, 0x4($v0)
	.word	0x00000000	# nop
	.word	0x11E0005D	# beqz        $t7, . + 4 + (0x5D << 2)
	.word	0x8FAE00D0	# lw          $t6, 0xD0($sp)
	.word	0x00408021	# addu        $s0, $v0, $zero
	.word	0xAFA00040	# sw          $zero, 0x40($sp)
	.word	0x0011C880	# sll         $t9, $s1, 2
	.word	0x8E580024	# lw          $t8, 0x24($s2)
	.word	0x0331C823	# subu        $t9, $t9, $s1
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x03191021	# addu        $v0, $t8, $t9
	.word	0x84480000	# lh          $t0, 0x0($v0)
	.word	0x87AD00A6	# lh          $t5, 0xA6($sp)
	.word	0xA7A80044	# sh          $t0, 0x44($sp)
	.word	0x84490002	# lh          $t1, 0x2($v0)
	.word	0x87AE00A8	# lh          $t6, 0xA8($sp)
	.word	0xA7A90046	# sh          $t1, 0x46($sp)
	.word	0x844A0004	# lh          $t2, 0x4($v0)
	.word	0x87AF00AA	# lh          $t7, 0xAA($sp)
	.word	0x87B800AC	# lh          $t8, 0xAC($sp)
	.word	0x87B9009C	# lh          $t9, 0x9C($sp)
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x27A50040	# addiu       $a1, $sp, 0x40
	.word	0x27A60038	# addiu       $a2, $sp, 0x38
	.word	0x00000000	# nop
	.word	0x05410002	# bgez        $t2, . + 4 + (0x2 << 2)
	.word	0x01400821	# addu        $at, $t2, $zero
	.word	0x24210003	# addiu       $at, $at, 0x3
	.word	0x00015883	# sra         $t3, $at, 2
	.word	0xA7AB0048	# sh          $t3, 0x48($sp)
	.word	0x844C0006	# lh          $t4, 0x6($v0)
	.word	0xA7AD0050	# sh          $t5, 0x50($sp)
	.word	0xA7AE0052	# sh          $t6, 0x52($sp)
	.word	0xA7AF0054	# sh          $t7, 0x54($sp)
	.word	0xA7B80056	# sh          $t8, 0x56($sp)
	.word	0xA7B90038	# sh          $t9, 0x38($sp)
	.word	0xA7AC004A	# sh          $t4, 0x4A($sp)
	.word	0x84480008	# lh          $t0, 0x8($v0)
	.word	0x00000000	# nop
	.word	0x00084880	# sll         $t1, $t0, 2
	.word	0xA7A9003A	# sh          $t1, 0x3A($sp)
	.word	0x844A000A	# lh          $t2, 0xA($v0)
	jal	obj_create_from_image
	.word	0xA7AA003C	# sh          $t2, 0x3C($sp)
	.word	0x00116080	# sll         $t4, $s1, 2
	.word	0x01916023	# subu        $t4, $t4, $s1
	.word	0x000C6080	# sll         $t4, $t4, 2
	.word	0x8E4B0000	# lw          $t3, 0x0($s2)
	.word	0x01916021	# addu        $t4, $t4, $s1
	.word	0x000C6080	# sll         $t4, $t4, 2
	.word	0x016C8021	# addu        $s0, $t3, $t4
	.word	0x8E0D0000	# lw          $t5, 0x0($s0)
	.word	0x24010064	# addiu       $at, $zero, 0x64
	.word	0x15A10025	# bne         $t5, $at, . + 4 + (0x25 << 2)
	.word	0x00000000	# nop
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCECC2C	# lw          $t6, -0x33D4($t6)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x2DCF0001	# sltiu       $t7, $t6, 0x1
	.word	0xAC2FCC2C	# sw          $t7, -0x33D4($at)
	.word	0x8E040004	# lw          $a0, 0x4($s0)
	jal	obj_get_sprite
	.word	0x00000000	# nop
	.word	0x00402021	# addu        $a0, $v0, $zero
	jal	spr_set_depth
	.word	0x240503FE	# addiu       $a1, $zero, 0x3FE
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18CC2C	# lw          $t8, -0x33D4($t8)
	.word	0x00114880	# sll         $t1, $s1, 2
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x01314823	# subu        $t1, $t1, $s1
	.word	0x2F190001	# sltiu       $t9, $t8, 0x1
	.word	0xAC39CC2C	# sw          $t9, -0x33D4($at)
	.word	0x00094880	# sll         $t1, $t1, 2
	.word	0x8E480000	# lw          $t0, 0x0($s2)
	.word	0x01314821	# addu        $t1, $t1, $s1
	.word	0x00094880	# sll         $t1, $t1, 2
	.word	0x01095021	# addu        $t2, $t0, $t1
	.word	0x8D440004	# lw          $a0, 0x4($t2)
	jal	obj_get_sprite
	.word	0x00000000	# nop
	.word	0x00402021	# addu        $a0, $v0, $zero
	jal	spr_set_depth
	.word	0x240503FE	# addiu       $a1, $zero, 0x3FE
	.word	0x00116080	# sll         $t4, $s1, 2
	.word	0x01916023	# subu        $t4, $t4, $s1
	.word	0x000C6080	# sll         $t4, $t4, 2
	.word	0x8E4B0000	# lw          $t3, 0x0($s2)
	.word	0x01916021	# addu        $t4, $t4, $s1
	.word	0x000C6080	# sll         $t4, $t4, 2
	.word	0x016C8021	# addu        $s0, $t3, $t4
	.word	0x8E0D0038	# lw          $t5, 0x38($s0)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x15A0FFA7	# bnez        $t5, . + 4 + (-0x59 << 2)
	.word	0x26100034	# addiu       $s0, $s0, 0x34
	.word	0x8FAE00D0	# lw          $t6, 0xD0($sp)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x15C10005	# bne         $t6, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	mc_init_screen
	.word	0x00002021	# addu        $a0, $zero, $zero
	jal	mc_init_screen
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x8E440010	# lw          $a0, 0x10($s2)
	jal	obj_select
	.word	0x00000000	# nop
	jal	obj_get_selected_id
	.word	0x00000000	# nop
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x8FAF00D0	# lw          $t7, 0xD0($sp)
	.word	0xAC22CDB8	# sw          $v0, -0x3248($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2FCC3C	# sw          $t7, -0x33C4($at)
	.word	0x24010003	# addiu       $at, $zero, 0x3
	.word	0x11E10002	# beq         $t7, $at, . + 4 + (0x2 << 2)
	.word	0x24010002	# addiu       $at, $zero, 0x2
	.word	0x15E10002	# bne         $t7, $at, . + 4 + (0x2 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC8C	# sw          $zero, -0x3374($at)
	.word	0x8E440004	# lw          $a0, 0x4($s2)
	.word	0x3C058010	# lui         $a1, 0x8010
	.word	0x3C068010	# lui         $a2, 0x8010
	.word	0x24C6652C	# addiu       $a2, $a2, 0x652C
	jal	menu_build_buttons
	.word	0x24A5492C	# addiu       $a1, $a1, 0x492C
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xAC224928	# sw          $v0, 0x4928($at)
	.word	0x8E440008	# lw          $a0, 0x8($s2)
	.word	0x3C058010	# lui         $a1, 0x8010
	.word	0x3C068010	# lui         $a2, 0x8010
	.word	0x24C61128	# addiu       $a2, $a2, 0x1128
	jal	menu_build_buttons
	.word	0x24A5D928	# addiu       $a1, $a1, -0x26D8
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xAC22D924	# sw          $v0, -0x26DC($at)
	.word	0x3C108011	# lui         $s0, 0x8011
	.word	0x3C118011	# lui         $s1, 0x8011
	.word	0x263181B8	# addiu       $s1, $s1, -0x7E48
	.word	0x26108148	# addiu       $s0, $s0, -0x7EB8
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
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x8FB00018	# lw          $s0, 0x18($sp)
	.word	0x8FB1001C	# lw          $s1, 0x1C($sp)
	.word	0x8FB20020	# lw          $s2, 0x20($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD00D0	# addiu       $sp, $sp, 0xD0
	.end	menu_setup_screen
	.set	reorder
