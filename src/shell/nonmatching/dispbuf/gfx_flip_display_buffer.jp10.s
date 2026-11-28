/*
 * gfx_flip_display_buffer: NON_MATCHING in src/shell/dispbuf.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	gfx_flip_display_buffer 2
gfx_flip_display_buffer:
	.frame	$sp, 0, $31
	.word	0x27BDFFE0	# addiu       $sp, $sp, -0x20
	.word	0xAFB10018	# sw          $s1, 0x18($sp)
	.word	0x00A08821	# addu        $s1, $a1, $zero
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0xAFB00014	# sw          $s0, 0x14($sp)
	.word	0xAFA60028	# sw          $a2, 0x28($sp)
	.word	0x8E2E0000	# lw          $t6, 0x0($s1)
	.word	0x00000000	# nop
	.word	0x148E0006	# bne         $a0, $t6, . + 4 + (0x6 << 2)
	.word	0x340196A8	# ori         $at, $zero, 0x96A8
	.word	0x00817821	# addu        $t7, $a0, $at
	.word	0xAE2F0000	# sw          $t7, 0x0($s1)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000004	# b           . + 4 + (0x4 << 2)
	.word	0xAC20CC2C	# sw          $zero, -0x33D4($at)
	.word	0xAE240000	# sw          $a0, 0x0($s1)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC2C	# sw          $zero, -0x33D4($at)
	.word	0x8E240000	# lw          $a0, 0x0($s1)
	.word	0x24050400	# addiu       $a1, $zero, 0x400
	jal	ClearOTagR
	.word	0x24840070	# addiu       $a0, $a0, 0x70
	.word	0x8E300000	# lw          $s0, 0x0($s1)
	.word	0x00000000	# nop
	.word	0x2604106C	# addiu       $a0, $s0, 0x106C
	jal	AddPrim
	.word	0x26051070	# addiu       $a1, $s0, 0x1070
	.word	0x8E300000	# lw          $s0, 0x0($s1)
	.word	0x34018F10	# ori         $at, $zero, 0x8F10
	.word	0x02012021	# addu        $a0, $s0, $at
	jal	ring_add_to_ot
	.word	0x26051064	# addiu       $a1, $s0, 0x1064
	.word	0x3C188011	# lui         $t8, 0x8011
	.word	0x8F188140	# lw          $t8, -0x7EC0($t8)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x17010034	# bne         $t8, $at, . + 4 + (0x34 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C198010	# lui         $t9, 0x8010
	.word	0x8F394928	# lw          $t9, 0x4928($t9)
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x1B200024	# blez        $t9, . + 4 + (0x24 << 2)
	.word	0x00000000	# nop
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D08CC2C	# lw          $t0, -0x33D4($t0)
	.word	0x001050C0	# sll         $t2, $s0, 3
	.word	0x000848C0	# sll         $t1, $t0, 3
	.word	0x01505023	# subu        $t2, $t2, $s0
	.word	0x01284823	# subu        $t1, $t1, $t0
	.word	0x00094A80	# sll         $t1, $t1, 10
	.word	0x000A5100	# sll         $t2, $t2, 4
	.word	0x012A5821	# addu        $t3, $t1, $t2
	.word	0x3C0C8010	# lui         $t4, 0x8010
	.word	0x018B6021	# addu        $t4, $t4, $t3
	.word	0x8D8C4998	# lw          $t4, 0x4998($t4)
	.word	0x240103FE	# addiu       $at, $zero, 0x3FE
	.word	0x1181000F	# beq         $t4, $at, . + 4 + (0xF << 2)
	.word	0x00000000	# nop
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DADCC2C	# lw          $t5, -0x33D4($t5)
	.word	0x001078C0	# sll         $t7, $s0, 3
	.word	0x000D70C0	# sll         $t6, $t5, 3
	.word	0x01F07823	# subu        $t7, $t7, $s0
	.word	0x01CD7023	# subu        $t6, $t6, $t5
	.word	0x000E7280	# sll         $t6, $t6, 10
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x3C198010	# lui         $t9, 0x8010
	.word	0x2739492C	# addiu       $t9, $t9, 0x492C
	.word	0x01CFC021	# addu        $t8, $t6, $t7
	.word	0x8E240000	# lw          $a0, 0x0($s1)
	jal	spr_add_to_ot_by_depth
	.word	0x03192821	# addu        $a1, $t8, $t9
	.word	0x3C088010	# lui         $t0, 0x8010
	.word	0x8D084928	# lw          $t0, 0x4928($t0)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x0208082A	# slt         $at, $s0, $t0
	.word	0x1420FFDE	# bnez        $at, . + 4 + (-0x22 << 2)
	.word	0x00000000	# nop
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D29CC2C	# lw          $t1, -0x33D4($t1)
	.word	0x3C0B8011	# lui         $t3, 0x8011
	.word	0x000950C0	# sll         $t2, $t1, 3
	.word	0x01495023	# subu        $t2, $t2, $t1
	.word	0x000A5100	# sll         $t2, $t2, 4
	.word	0x256B8148	# addiu       $t3, $t3, -0x7EB8
	.word	0x8E240000	# lw          $a0, 0x0($s1)
	jal	menu_draw_pointer_sprite
	.word	0x014B2821	# addu        $a1, $t2, $t3
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x8FB00014	# lw          $s0, 0x14($sp)
	.word	0x8FB10018	# lw          $s1, 0x18($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0020	# addiu       $sp, $sp, 0x20
	.end	gfx_flip_display_buffer
	.set	reorder
