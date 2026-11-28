/*
 * menu_setup_screen: NON_MATCHING in src/shell/cdplayer.c; its words as the ROM has them (v44).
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
	.word	0x00809021	# addu        $s2, $a0, $zero
	jal	ptr_reset_bounds_full_screen
	.word	0xAFB1001C	# sw          $s1, 0x1C($sp)
	.word	0x24010003	# addiu       $at, $zero, 0x3
	.word	0x16410004	# bne         $s2, $at, . + 4 + (0x4 << 2)
	.word	0x00127080	# sll         $t6, $s2, 2
	jal	scope_build_sprites
	.word	0x00000000	# nop
	.word	0x00127080	# sll         $t6, $s2, 2
	.word	0x0012C080	# sll         $t8, $s2, 2
	.word	0x0312C021	# addu        $t8, $t8, $s2
	.word	0x01D27021	# addu        $t6, $t6, $s2
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x2739A0C0	# addiu       $t9, $t9, -0x5F40
	.word	0x25EFA0B8	# addiu       $t7, $t7, -0x5F48
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0x0018C0C0	# sll         $t8, $t8, 3
	.word	0x03192821	# addu        $a1, $t8, $t9
	jal	vram_init
	.word	0x01CF2021	# addu        $a0, $t6, $t7
	jal	obj_reset_all
	.word	0x00000000	# nop
	.word	0x24070003	# addiu       $a3, $zero, 0x3
	.word	0x16470009	# bne         $s2, $a3, . + 4 + (0x9 << 2)
	.word	0x24010004	# addiu       $at, $zero, 0x4
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x24A52DE4	# addiu       $a1, $a1, 0x2DE4
	.word	0x27A40060	# addiu       $a0, $sp, 0x60
	jal	obj_init_from_packed_image
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x10000016	# b           . + 4 + (0x16 << 2)
	.word	0x24070003	# addiu       $a3, $zero, 0x3
	.word	0x24010004	# addiu       $at, $zero, 0x4
	.word	0x16410014	# bne         $s2, $at, . + 4 + (0x14 << 2)
	.word	0x00124880	# sll         $t1, $s2, 2
	.word	0x3C088009	# lui         $t0, 0x8009
	.word	0x8D080980	# lw          $t0, 0x980($t0)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x15010008	# bne         $t0, $at, . + 4 + (0x8 << 2)
	.word	0x00000000	# nop
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x24A55E80	# addiu       $a1, $a1, 0x5E80
	.word	0x27A40060	# addiu       $a0, $sp, 0x60
	jal	obj_init_from_packed_image
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x10000007	# b           . + 4 + (0x7 << 2)
	.word	0x24070003	# addiu       $a3, $zero, 0x3
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x24A54540	# addiu       $a1, $a1, 0x4540
	.word	0x27A40060	# addiu       $a0, $sp, 0x60
	jal	obj_init_from_packed_image
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x24070003	# addiu       $a3, $zero, 0x3
	.word	0x00124880	# sll         $t1, $s2, 2
	.word	0x01324821	# addu        $t1, $t1, $s2
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x254AA0A4	# addiu       $t2, $t2, -0x5F5C
	.word	0x000948C0	# sll         $t1, $t1, 3
	.word	0x012A8821	# addu        $s1, $t1, $t2
	.word	0x8E220000	# lw          $v0, 0x0($s1)
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x8C4B0004	# lw          $t3, 0x4($v0)
	.word	0x00000000	# nop
	.word	0x1160009D	# beqz        $t3, . + 4 + (0x9D << 2)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x12470003	# beq         $s2, $a3, . + 4 + (0x3 << 2)
	.word	0x24010004	# addiu       $at, $zero, 0x4
	.word	0x1641002A	# bne         $s2, $at, . + 4 + (0x2A << 2)
	.word	0x00000000	# nop
	.word	0xAFA00044	# sw          $zero, 0x44($sp)
	.word	0x00106880	# sll         $t5, $s0, 2
	.word	0x8E2C0024	# lw          $t4, 0x24($s1)
	.word	0x01B06823	# subu        $t5, $t5, $s0
	.word	0x000D6880	# sll         $t5, $t5, 2
	.word	0x018D1021	# addu        $v0, $t4, $t5
	.word	0x844E0000	# lh          $t6, 0x0($v0)
	.word	0x87A900AA	# lh          $t1, 0xAA($sp)
	.word	0xA7AE0048	# sh          $t6, 0x48($sp)
	.word	0x844F0002	# lh          $t7, 0x2($v0)
	.word	0x87AA00AC	# lh          $t2, 0xAC($sp)
	.word	0xA7AF004A	# sh          $t7, 0x4A($sp)
	.word	0x84580004	# lh          $t8, 0x4($v0)
	.word	0x87AB00AE	# lh          $t3, 0xAE($sp)
	.word	0x87AC00B0	# lh          $t4, 0xB0($sp)
	.word	0x87AD00A0	# lh          $t5, 0xA0($sp)
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x27A50044	# addiu       $a1, $sp, 0x44
	.word	0x27A6003C	# addiu       $a2, $sp, 0x3C
	.word	0x00000000	# nop
	.word	0x07010002	# bgez        $t8, . + 4 + (0x2 << 2)
	.word	0x03000821	# addu        $at, $t8, $zero
	.word	0x24210003	# addiu       $at, $at, 0x3
	.word	0x0001C883	# sra         $t9, $at, 2
	.word	0xA7B9004C	# sh          $t9, 0x4C($sp)
	.word	0x84480006	# lh          $t0, 0x6($v0)
	.word	0xA7A90054	# sh          $t1, 0x54($sp)
	.word	0xA7AA0056	# sh          $t2, 0x56($sp)
	.word	0xA7AB0058	# sh          $t3, 0x58($sp)
	.word	0xA7AC005A	# sh          $t4, 0x5A($sp)
	.word	0xA7AD003C	# sh          $t5, 0x3C($sp)
	.word	0xA7A8004E	# sh          $t0, 0x4E($sp)
	.word	0x844E0008	# lh          $t6, 0x8($v0)
	.word	0x00000000	# nop
	.word	0x000E7880	# sll         $t7, $t6, 2
	.word	0xA7AF003E	# sh          $t7, 0x3E($sp)
	.word	0x8458000A	# lh          $t8, 0xA($v0)
	jal	obj_create_from_image
	.word	0xA7B80040	# sh          $t8, 0x40($sp)
	.word	0x1000003E	# b           . + 4 + (0x3E << 2)
	.word	0x00106100	# sll         $t4, $s0, 4
	.word	0x8C650008	# lw          $a1, 0x8($v1)
	.word	0x27A40060	# addiu       $a0, $sp, 0x60
	jal	obj_init_from_packed_image
	.word	0x00003021	# addu        $a2, $zero, $zero
	.word	0x10400009	# beqz        $v0, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x00104100	# sll         $t0, $s0, 4
	.word	0x8E390000	# lw          $t9, 0x0($s1)
	.word	0x01104023	# subu        $t0, $t0, $s0
	.word	0x00084080	# sll         $t0, $t0, 2
	jal	obj_create_from_tim
	.word	0x03282021	# addu        $a0, $t9, $t0
	.word	0x10000030	# b           . + 4 + (0x30 << 2)
	.word	0x00106100	# sll         $t4, $s0, 4
	.word	0xAFA00044	# sw          $zero, 0x44($sp)
	.word	0x87A200B2	# lh          $v0, 0xB2($sp)
	.word	0x87A300B4	# lh          $v1, 0xB4($sp)
	.word	0xA7A20048	# sh          $v0, 0x48($sp)
	.word	0xA7A3004A	# sh          $v1, 0x4A($sp)
	.word	0x87A900B6	# lh          $t1, 0xB6($sp)
	.word	0x87AB00B8	# lh          $t3, 0xB8($sp)
	.word	0x87AC00AA	# lh          $t4, 0xAA($sp)
	.word	0xA7AB004E	# sh          $t3, 0x4E($sp)
	.word	0xA7AC0054	# sh          $t4, 0x54($sp)
	.word	0x87AD00AC	# lh          $t5, 0xAC($sp)
	.word	0x87AE00AE	# lh          $t6, 0xAE($sp)
	.word	0xA7AD0056	# sh          $t5, 0x56($sp)
	.word	0x87AF00B0	# lh          $t7, 0xB0($sp)
	.word	0x87B800A0	# lh          $t8, 0xA0($sp)
	.word	0xA7AE0058	# sh          $t6, 0x58($sp)
	.word	0xA7AF005A	# sh          $t7, 0x5A($sp)
	.word	0xA7B8003C	# sh          $t8, 0x3C($sp)
	.word	0x27A50044	# addiu       $a1, $sp, 0x44
	.word	0x27A6003C	# addiu       $a2, $sp, 0x3C
	.word	0x00000000	# nop
	.word	0x05210002	# bgez        $t1, . + 4 + (0x2 << 2)
	.word	0x01200821	# addu        $at, $t1, $zero
	.word	0x24210003	# addiu       $at, $at, 0x3
	.word	0x00015083	# sra         $t2, $at, 2
	.word	0xA7AA004C	# sh          $t2, 0x4C($sp)
	.word	0x04410004	# bgez        $v0, . + 4 + (0x4 << 2)
	.word	0x3059003F	# andi        $t9, $v0, 0x3F
	.word	0x13200002	# beqz        $t9, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x2739FFC0	# addiu       $t9, $t9, -0x40
	.word	0xA7B9003E	# sh          $t9, 0x3E($sp)
	.word	0x04610004	# bgez        $v1, . + 4 + (0x4 << 2)
	.word	0x306800FF	# andi        $t0, $v1, 0xFF
	.word	0x11000002	# beqz        $t0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x2508FF00	# addiu       $t0, $t0, -0x100
	.word	0xA7A80040	# sh          $t0, 0x40($sp)
	.word	0x00105100	# sll         $t2, $s0, 4
	.word	0x8E290000	# lw          $t1, 0x0($s1)
	.word	0x01505023	# subu        $t2, $t2, $s0
	.word	0x000A5080	# sll         $t2, $t2, 2
	jal	obj_create_from_image
	.word	0x012A2021	# addu        $a0, $t1, $t2
	jal	DrawSync
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x00106100	# sll         $t4, $s0, 4
	.word	0x8E2B0000	# lw          $t3, 0x0($s1)
	.word	0x01906023	# subu        $t4, $t4, $s0
	.word	0x000C6080	# sll         $t4, $t4, 2
	.word	0x016C1821	# addu        $v1, $t3, $t4
	.word	0x8C620000	# lw          $v0, 0x0($v1)
	.word	0x24010064	# addiu       $at, $zero, 0x64
	.word	0x10410003	# beq         $v0, $at, . + 4 + (0x3 << 2)
	.word	0x284101F4	# slti        $at, $v0, 0x1F4
	.word	0x14200021	# bnez        $at, . + 4 + (0x21 << 2)
	.word	0x00000000	# nop
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x8DAD09C4	# lw          $t5, 0x9C4($t5)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x2DAE0001	# sltiu       $t6, $t5, 0x1
	.word	0xAC2E09C4	# sw          $t6, 0x9C4($at)
	.word	0x8C640004	# lw          $a0, 0x4($v1)
	jal	obj_get_sprite
	.word	0x00000000	# nop
	.word	0x00402021	# addu        $a0, $v0, $zero
	jal	spr_set_depth
	.word	0x240503FE	# addiu       $a1, $zero, 0x3FE
	.word	0x3C0F8009	# lui         $t7, 0x8009
	.word	0x8DEF09C4	# lw          $t7, 0x9C4($t7)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x2DF80001	# sltiu       $t8, $t7, 0x1
	.word	0xAC3809C4	# sw          $t8, 0x9C4($at)
	.word	0x00104100	# sll         $t0, $s0, 4
	.word	0x8E390000	# lw          $t9, 0x0($s1)
	.word	0x01104023	# subu        $t0, $t0, $s0
	.word	0x00084080	# sll         $t0, $t0, 2
	.word	0x03284821	# addu        $t1, $t9, $t0
	.word	0x8D240004	# lw          $a0, 0x4($t1)
	jal	obj_get_sprite
	.word	0x00000000	# nop
	.word	0x00402021	# addu        $a0, $v0, $zero
	jal	spr_set_depth
	.word	0x240503FE	# addiu       $a1, $zero, 0x3FE
	.word	0x00105900	# sll         $t3, $s0, 4
	.word	0x8E2A0000	# lw          $t2, 0x0($s1)
	.word	0x01705823	# subu        $t3, $t3, $s0
	.word	0x000B5880	# sll         $t3, $t3, 2
	.word	0x014B1821	# addu        $v1, $t2, $t3
	.word	0x8C6C0040	# lw          $t4, 0x40($v1)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x11800003	# beqz        $t4, . + 4 + (0x3 << 2)
	.word	0x2463003C	# addiu       $v1, $v1, 0x3C
	.word	0x1000FF67	# b           . + 4 + (-0x99 << 2)
	.word	0x24070003	# addiu       $a3, $zero, 0x3
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x16410007	# bne         $s2, $at, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	jal	mc_init_screen
	.word	0x00002021	# addu        $a0, $zero, $zero
	jal	mc_init_screen
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	jal	ptr_set_bounds_center_panel
	.word	0x00000000	# nop
	.word	0x8E240010	# lw          $a0, 0x10($s1)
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
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x25ADA11C	# addiu       $t5, $t5, -0x5EE4
	.word	0x162D0005	# bne         $s1, $t5, . + 4 + (0x5 << 2)
	.word	0xAC3209CC	# sw          $s2, 0x9CC($at)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC200A1C	# sw          $zero, 0xA1C($at)
	jal	scope_enable
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x8E240004	# lw          $a0, 0x4($s1)
	.word	0x3C058012	# lui         $a1, 0x8012
	.word	0x3C068012	# lui         $a2, 0x8012
	.word	0x24C62B28	# addiu       $a2, $a2, 0x2B28
	jal	menu_build_buttons
	.word	0x24A50F28	# addiu       $a1, $a1, 0xF28
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0xAC220F24	# sw          $v0, 0xF24($at)
	.word	0x8E240008	# lw          $a0, 0x8($s1)
	.word	0x3C058012	# lui         $a1, 0x8012
	.word	0x3C068012	# lui         $a2, 0x8012
	.word	0x24C6D724	# addiu       $a2, $a2, -0x28DC
	jal	menu_build_buttons
	.word	0x24A59F24	# addiu       $a1, $a1, -0x60DC
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0xAC229F20	# sw          $v0, -0x60E0($at)
	.word	0x3C108012	# lui         $s0, 0x8012
	.word	0x3C128012	# lui         $s2, 0x8012
	.word	0x26526654	# addiu       $s2, $s2, 0x6654
	.word	0x261065E4	# addiu       $s0, $s0, 0x65E4
	.word	0x8E24000C	# lw          $a0, 0xC($s1)
	.word	0x02002821	# addu        $a1, $s0, $zero
	jal	menu_build_buttons
	.word	0x02403021	# addu        $a2, $s2, $zero
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	spr_set_semi_trans
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	.word	0x02402021	# addu        $a0, $s2, $zero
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
