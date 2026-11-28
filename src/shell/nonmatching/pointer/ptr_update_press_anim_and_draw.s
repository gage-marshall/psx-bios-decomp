/*
 * ptr_update_press_anim_and_draw: NON_MATCHING in src/shell/pointer.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	ptr_update_press_anim_and_draw 2
ptr_update_press_anim_and_draw:
	.frame	$sp, 0, $31
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCE9E6C	# lw          $t6, -0x6194($t6)
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0x24010004	# addiu       $at, $zero, 0x4
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x11C10079	# beq         $t6, $at, . + 4 + (0x79 << 2)
	.word	0x00805821	# addu        $t3, $a0, $zero
	.word	0x3C028006	# lui         $v0, 0x8006
	.word	0x8C426CA8	# lw          $v0, 0x6CA8($v0)
	.word	0x00000000	# nop
	.word	0x18400038	# blez        $v0, . + 4 + (0x38 << 2)
	.word	0x00000000	# nop
	.word	0x2442FFFF	# addiu       $v0, $v0, -0x1
	.word	0x14400007	# bnez        $v0, . + 4 + (0x7 << 2)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC226CA8	# sw          $v0, 0x6CA8($at)
	.word	0x3C0F00F0	# lui         $t7, 0xF0
	.word	0x35EF00F0	# ori         $t7, $t7, 0xF0
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x1000006B	# b           . + 4 + (0x6B << 2)
	.word	0xAC2F9E5C	# sw          $t7, -0x61A4($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC226CA8	# sw          $v0, 0x6CA8($at)
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	.word	0x0041001A	# div         $zero, $v0, $at
	.word	0x0000C010	# mfhi        $t8
	.word	0x17000024	# bnez        $t8, . + 4 + (0x24 << 2)
	.word	0x00000000	# nop
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C423D80	# lw          $v0, 0x3D80($v0)
	.word	0x01602021	# addu        $a0, $t3, $zero
	.word	0x844A003A	# lh          $t2, 0x3A($v0)
	.word	0x84490038	# lh          $t1, 0x38($v0)
	.word	0x8446002A	# lh          $a2, 0x2A($v0)
	.word	0x84450028	# lh          $a1, 0x28($v0)
	.word	0x254AFFFF	# addiu       $t2, $t2, -0x1
	.word	0x2529FFFF	# addiu       $t1, $t1, -0x1
	.word	0x24C60001	# addiu       $a2, $a2, 0x1
	.word	0x24A5FFFF	# addiu       $a1, $a1, -0x1
	.word	0x84480032	# lh          $t0, 0x32($v0)
	.word	0x84470030	# lh          $a3, 0x30($v0)
	.word	0xA4480032	# sh          $t0, 0x32($v0)
	.word	0xA4470030	# sh          $a3, 0x30($v0)
	.word	0x84430022	# lh          $v1, 0x22($v0)
	.word	0x84590020	# lh          $t9, 0x20($v0)
	.word	0xA4430022	# sh          $v1, 0x22($v0)
	.word	0xA4590020	# sh          $t9, 0x20($v0)
	.word	0x00052C00	# sll         $a1, $a1, 16
	.word	0x00063400	# sll         $a2, $a2, 16
	.word	0x00094C00	# sll         $t1, $t1, 16
	.word	0x000A5400	# sll         $t2, $t2, 16
	.word	0x000A5403	# sra         $t2, $t2, 16
	.word	0xA44A003A	# sh          $t2, 0x3A($v0)
	.word	0x00094C03	# sra         $t1, $t1, 16
	.word	0x00063403	# sra         $a2, $a2, 16
	.word	0x00052C03	# sra         $a1, $a1, 16
	.word	0xA4450028	# sh          $a1, 0x28($v0)
	.word	0xA446002A	# sh          $a2, 0x2A($v0)
	.word	0xA4490038	# sh          $t1, 0x38($v0)
	jal	ptr_debug_stub_10
	.word	0x24420018	# addiu       $v0, $v0, 0x18
	.word	0x10000042	# b           . + 4 + (0x42 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	jal	ptr_debug_stub_10
	.word	0x01602021	# addu        $a0, $t3, $zero
	.word	0x1000003E	# b           . + 4 + (0x3E << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C028006	# lui         $v0, 0x8006
	.word	0x8C426CAC	# lw          $v0, 0x6CAC($v0)
	.word	0x00000000	# nop
	.word	0x1040001E	# beqz        $v0, . + 4 + (0x1E << 2)
	.word	0x01602021	# addu        $a0, $t3, $zero
	.word	0x2442FFFE	# addiu       $v0, $v0, -0x2
	.word	0x00022840	# sll         $a1, $v0, 1
	.word	0x24A5FFF8	# addiu       $a1, $a1, -0x8
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C843D84	# lw          $a0, 0x3D84($a0)
	.word	0x30A5007F	# andi        $a1, $a1, 0x7F
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC226CAC	# sw          $v0, 0x6CAC($at)
	.word	0x00A03021	# addu        $a2, $a1, $zero
	jal	spr_set_color
	.word	0x00A03821	# addu        $a3, $a1, $zero
	.word	0x3C028006	# lui         $v0, 0x8006
	.word	0x8C426CAC	# lw          $v0, 0x6CAC($v0)
	.word	0x00000000	# nop
	.word	0x1C400029	# bgtz        $v0, . + 4 + (0x29 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C0C00F0	# lui         $t4, 0xF0
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x358C00F0	# ori         $t4, $t4, 0xF0
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x8C843D84	# lw          $a0, 0x3D84($a0)
	.word	0xAC2C9E5C	# sw          $t4, -0x61A4($at)
	.word	0x24050080	# addiu       $a1, $zero, 0x80
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	jal	spr_set_color
	.word	0x24070080	# addiu       $a3, $zero, 0x80
	.word	0x1000001D	# b           . + 4 + (0x1D << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x01602021	# addu        $a0, $t3, $zero
	jal	ptr_debug_stub_10
	.word	0xAFAB0018	# sw          $t3, 0x18($sp)
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C423D88	# lw          $v0, 0x3D88($v0)
	.word	0x8FAB0018	# lw          $t3, 0x18($sp)
	.word	0x24010010	# addiu       $at, $zero, 0x10
	.word	0x14410007	# bne         $v0, $at, . + 4 + (0x7 << 2)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x00002021	# addu        $a0, $zero, $zero
	jal	ptr_draw_cursor
	.word	0x01602821	# addu        $a1, $t3, $zero
	.word	0x1000000F	# b           . + 4 + (0xF << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x1041000C	# beq         $v0, $at, . + 4 + (0xC << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DAD9E64	# lw          $t5, -0x619C($t5)
	.word	0x3C0F800F	# lui         $t7, 0x800F
	.word	0x000D70C0	# sll         $t6, $t5, 3
	.word	0x01CD7023	# subu        $t6, $t6, $t5
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x25EFA7C4	# addiu       $t7, $t7, -0x583C
	.word	0x01CF2821	# addu        $a1, $t6, $t7
	jal	menu_draw_pointer_sprite
	.word	0x01602021	# addu        $a0, $t3, $zero
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	ptr_update_press_anim_and_draw
	.set	reorder
