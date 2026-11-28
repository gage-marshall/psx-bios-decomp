/*
 * menu_setup_screen: NON_MATCHING in src/shell/cdplayer.c; its words as the ROM has them (eu20).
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
	.word	0x00127080	# sll         $t6, $s2, 2
	.word	0x0012C080	# sll         $t8, $s2, 2
	.word	0x0312C021	# addu        $t8, $t8, $s2
	.word	0x01D27021	# addu        $t6, $t6, $s2
	.word	0x3C0F8006	# lui         $t7, 0x8006
	.word	0x3C198006	# lui         $t9, 0x8006
	.word	0x2739C754	# addiu       $t9, $t9, -0x38AC
	.word	0x25EFC74C	# addiu       $t7, $t7, -0x38B4
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0x0018C0C0	# sll         $t8, $t8, 3
	.word	0x03192821	# addu        $a1, $t8, $t9
	jal	vram_init
	.word	0x01CF2021	# addu        $a0, $t6, $t7
	jal	obj_reset_all
	.word	0x00000000	# nop
	.word	0x24070003	# addiu       $a3, $zero, 0x3
	.word	0x16470008	# bne         $s2, $a3, . + 4 + (0x8 << 2)
	.word	0x00124080	# sll         $t0, $s2, 2
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A5F08C	# addiu       $a1, $a1, -0xF74
	.word	0x27A40060	# addiu       $a0, $sp, 0x60
	jal	obj_init_from_packed_image
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x24070003	# addiu       $a3, $zero, 0x3
	.word	0x00124080	# sll         $t0, $s2, 2
	.word	0x01124021	# addu        $t0, $t0, $s2
	.word	0x3C098006	# lui         $t1, 0x8006
	.word	0x2529C738	# addiu       $t1, $t1, -0x38C8
	.word	0x000840C0	# sll         $t0, $t0, 3
	.word	0x01098821	# addu        $s1, $t0, $t1
	.word	0x8E220000	# lw          $v0, 0x0($s1)
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x8C4A0004	# lw          $t2, 0x4($v0)
	.word	0x00000000	# nop
	.word	0x11400099	# beqz        $t2, . + 4 + (0x99 << 2)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x1647002A	# bne         $s2, $a3, . + 4 + (0x2A << 2)
	.word	0x00000000	# nop
	.word	0xAFA00044	# sw          $zero, 0x44($sp)
	.word	0x00106080	# sll         $t4, $s0, 2
	.word	0x8E2B0024	# lw          $t3, 0x24($s1)
	.word	0x01906023	# subu        $t4, $t4, $s0
	.word	0x000C6080	# sll         $t4, $t4, 2
	.word	0x016C1021	# addu        $v0, $t3, $t4
	.word	0x844D0000	# lh          $t5, 0x0($v0)
	.word	0x87A800AA	# lh          $t0, 0xAA($sp)
	.word	0xA7AD0048	# sh          $t5, 0x48($sp)
	.word	0x844E0002	# lh          $t6, 0x2($v0)
	.word	0x87A900AC	# lh          $t1, 0xAC($sp)
	.word	0xA7AE004A	# sh          $t6, 0x4A($sp)
	.word	0x844F0004	# lh          $t7, 0x4($v0)
	.word	0x87AA00AE	# lh          $t2, 0xAE($sp)
	.word	0x87AB00B0	# lh          $t3, 0xB0($sp)
	.word	0x87AC00A0	# lh          $t4, 0xA0($sp)
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x27A50044	# addiu       $a1, $sp, 0x44
	.word	0x27A6003C	# addiu       $a2, $sp, 0x3C
	.word	0x00000000	# nop
	.word	0x05E10002	# bgez        $t7, . + 4 + (0x2 << 2)
	.word	0x01E00821	# addu        $at, $t7, $zero
	.word	0x24210003	# addiu       $at, $at, 0x3
	.word	0x0001C083	# sra         $t8, $at, 2
	.word	0xA7B8004C	# sh          $t8, 0x4C($sp)
	.word	0x84590006	# lh          $t9, 0x6($v0)
	.word	0xA7A80054	# sh          $t0, 0x54($sp)
	.word	0xA7A90056	# sh          $t1, 0x56($sp)
	.word	0xA7AA0058	# sh          $t2, 0x58($sp)
	.word	0xA7AB005A	# sh          $t3, 0x5A($sp)
	.word	0xA7AC003C	# sh          $t4, 0x3C($sp)
	.word	0xA7B9004E	# sh          $t9, 0x4E($sp)
	.word	0x844D0008	# lh          $t5, 0x8($v0)
	.word	0x00000000	# nop
	.word	0x000D7080	# sll         $t6, $t5, 2
	.word	0xA7AE003E	# sh          $t6, 0x3E($sp)
	.word	0x844F000A	# lh          $t7, 0xA($v0)
	jal	obj_create_from_image
	.word	0xA7AF0040	# sh          $t7, 0x40($sp)
	.word	0x1000003C	# b           . + 4 + (0x3C << 2)
	.word	0x00105900	# sll         $t3, $s0, 4
	.word	0x8C650008	# lw          $a1, 0x8($v1)
	.word	0x27A40060	# addiu       $a0, $sp, 0x60
	jal	obj_init_from_packed_image
	.word	0x00003021	# addu        $a2, $zero, $zero
	.word	0x10400009	# beqz        $v0, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x0010C900	# sll         $t9, $s0, 4
	.word	0x8E380000	# lw          $t8, 0x0($s1)
	.word	0x0330C823	# subu        $t9, $t9, $s0
	.word	0x0019C880	# sll         $t9, $t9, 2
	jal	obj_create_from_tim
	.word	0x03192021	# addu        $a0, $t8, $t9
	.word	0x1000002E	# b           . + 4 + (0x2E << 2)
	.word	0x00105900	# sll         $t3, $s0, 4
	.word	0xAFA00044	# sw          $zero, 0x44($sp)
	.word	0x87A200B2	# lh          $v0, 0xB2($sp)
	.word	0x87A300B4	# lh          $v1, 0xB4($sp)
	.word	0xA7A20048	# sh          $v0, 0x48($sp)
	.word	0xA7A3004A	# sh          $v1, 0x4A($sp)
	.word	0x87A800B6	# lh          $t0, 0xB6($sp)
	.word	0x87AA00B8	# lh          $t2, 0xB8($sp)
	.word	0x87AB00AA	# lh          $t3, 0xAA($sp)
	.word	0xA7AA004E	# sh          $t2, 0x4E($sp)
	.word	0xA7AB0054	# sh          $t3, 0x54($sp)
	.word	0x87AC00AC	# lh          $t4, 0xAC($sp)
	.word	0x87AD00AE	# lh          $t5, 0xAE($sp)
	.word	0xA7AC0056	# sh          $t4, 0x56($sp)
	.word	0x87AE00B0	# lh          $t6, 0xB0($sp)
	.word	0x87AF00A0	# lh          $t7, 0xA0($sp)
	.word	0xA7AD0058	# sh          $t5, 0x58($sp)
	.word	0xA7AE005A	# sh          $t6, 0x5A($sp)
	.word	0xA7AF003C	# sh          $t7, 0x3C($sp)
	.word	0x27A50044	# addiu       $a1, $sp, 0x44
	.word	0x27A6003C	# addiu       $a2, $sp, 0x3C
	.word	0x00000000	# nop
	.word	0x05010002	# bgez        $t0, . + 4 + (0x2 << 2)
	.word	0x01000821	# addu        $at, $t0, $zero
	.word	0x24210003	# addiu       $at, $at, 0x3
	.word	0x00014883	# sra         $t1, $at, 2
	.word	0xA7A9004C	# sh          $t1, 0x4C($sp)
	.word	0x04410004	# bgez        $v0, . + 4 + (0x4 << 2)
	.word	0x3058003F	# andi        $t8, $v0, 0x3F
	.word	0x13000002	# beqz        $t8, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x2718FFC0	# addiu       $t8, $t8, -0x40
	.word	0xA7B8003E	# sh          $t8, 0x3E($sp)
	.word	0x04610004	# bgez        $v1, . + 4 + (0x4 << 2)
	.word	0x307900FF	# andi        $t9, $v1, 0xFF
	.word	0x13200002	# beqz        $t9, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x2739FF00	# addiu       $t9, $t9, -0x100
	.word	0xA7B90040	# sh          $t9, 0x40($sp)
	.word	0x00104900	# sll         $t1, $s0, 4
	.word	0x8E280000	# lw          $t0, 0x0($s1)
	.word	0x01304823	# subu        $t1, $t1, $s0
	.word	0x00094880	# sll         $t1, $t1, 2
	jal	obj_create_from_image
	.word	0x01092021	# addu        $a0, $t0, $t1
	.word	0x00105900	# sll         $t3, $s0, 4
	.word	0x8E2A0000	# lw          $t2, 0x0($s1)
	.word	0x01705823	# subu        $t3, $t3, $s0
	.word	0x000B5880	# sll         $t3, $t3, 2
	.word	0x014B1821	# addu        $v1, $t2, $t3
	.word	0x8C620000	# lw          $v0, 0x0($v1)
	.word	0x24010064	# addiu       $at, $zero, 0x64
	.word	0x10410003	# beq         $v0, $at, . + 4 + (0x3 << 2)
	.word	0x284101F4	# slti        $at, $v0, 0x1F4
	.word	0x14200021	# bnez        $at, . + 4 + (0x21 << 2)
	.word	0x00000000	# nop
	.word	0x3C0C8007	# lui         $t4, 0x8007
	.word	0x8D8C74BC	# lw          $t4, 0x74BC($t4)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x2D8D0001	# sltiu       $t5, $t4, 0x1
	.word	0xAC2D74BC	# sw          $t5, 0x74BC($at)
	.word	0x8C640004	# lw          $a0, 0x4($v1)
	jal	obj_get_sprite
	.word	0x00000000	# nop
	.word	0x00402021	# addu        $a0, $v0, $zero
	jal	spr_set_depth
	.word	0x240503FE	# addiu       $a1, $zero, 0x3FE
	.word	0x3C0E8007	# lui         $t6, 0x8007
	.word	0x8DCE74BC	# lw          $t6, 0x74BC($t6)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x2DCF0001	# sltiu       $t7, $t6, 0x1
	.word	0xAC2F74BC	# sw          $t7, 0x74BC($at)
	.word	0x0010C900	# sll         $t9, $s0, 4
	.word	0x8E380000	# lw          $t8, 0x0($s1)
	.word	0x0330C823	# subu        $t9, $t9, $s0
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x03194021	# addu        $t0, $t8, $t9
	.word	0x8D040004	# lw          $a0, 0x4($t0)
	jal	obj_get_sprite
	.word	0x00000000	# nop
	.word	0x00402021	# addu        $a0, $v0, $zero
	jal	spr_set_depth
	.word	0x240503FE	# addiu       $a1, $zero, 0x3FE
	.word	0x00105100	# sll         $t2, $s0, 4
	.word	0x8E290000	# lw          $t1, 0x0($s1)
	.word	0x01505023	# subu        $t2, $t2, $s0
	.word	0x000A5080	# sll         $t2, $t2, 2
	.word	0x012A1821	# addu        $v1, $t1, $t2
	.word	0x8C6B0040	# lw          $t3, 0x40($v1)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x11600003	# beqz        $t3, . + 4 + (0x3 << 2)
	.word	0x2463003C	# addiu       $v1, $v1, 0x3C
	.word	0x1000FF6B	# b           . + 4 + (-0x95 << 2)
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
	.word	0x3C0C8006	# lui         $t4, 0x8006
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x258CC7B0	# addiu       $t4, $t4, -0x3850
	.word	0x162C0003	# bne         $s1, $t4, . + 4 + (0x3 << 2)
	.word	0xAC3274C4	# sw          $s2, 0x74C4($at)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC207510	# sw          $zero, 0x7510($at)
	.word	0x8E240004	# lw          $a0, 0x4($s1)
	.word	0x3C05800A	# lui         $a1, 0x800A
	.word	0x3C06800A	# lui         $a2, 0x800A
	.word	0x24C62308	# addiu       $a2, $a2, 0x2308
	jal	menu_build_buttons
	.word	0x24A50708	# addiu       $a1, $a1, 0x708
	.word	0x3C01800A	# lui         $at, 0x800A
	.word	0xAC220704	# sw          $v0, 0x704($at)
	.word	0x8E240008	# lw          $a0, 0x8($s1)
	.word	0x3C05800A	# lui         $a1, 0x800A
	.word	0x3C06800A	# lui         $a2, 0x800A
	.word	0x24C6CF04	# addiu       $a2, $a2, -0x30FC
	jal	menu_build_buttons
	.word	0x24A59704	# addiu       $a1, $a1, -0x68FC
	.word	0x3C01800A	# lui         $at, 0x800A
	.word	0xAC229700	# sw          $v0, -0x6900($at)
	.word	0x3C10800A	# lui         $s0, 0x800A
	.word	0x3C12800A	# lui         $s2, 0x800A
	.word	0x26523F84	# addiu       $s2, $s2, 0x3F84
	.word	0x26103F14	# addiu       $s0, $s0, 0x3F14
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
