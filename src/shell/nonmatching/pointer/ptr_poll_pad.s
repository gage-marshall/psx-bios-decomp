/*
 * ptr_poll_pad: NON_MATCHING in src/shell/pointer.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	ptr_poll_pad 2
ptr_poll_pad:
	.frame	$sp, 0, $31
	.word	0x3C0E8006	# lui         $t6, 0x8006
	.word	0x8DCE6CA8	# lw          $t6, 0x6CA8($t6)
	.word	0x27BDFFB8	# addiu       $sp, $sp, -0x48
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0x1DC00086	# bgtz        $t6, . + 4 + (0x86 << 2)
	.word	0xAFA40048	# sw          $a0, 0x48($sp)
	.word	0x3C0F8006	# lui         $t7, 0x8006
	.word	0x8DEF6CAC	# lw          $t7, 0x6CAC($t7)
	.word	0x00000000	# nop
	.word	0x15E00082	# bnez        $t7, . + 4 + (0x82 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27A40044	# addiu       $a0, $sp, 0x44
	.word	0x27A50040	# addiu       $a1, $sp, 0x40
	jal	ptr_poll_input
	.word	0x27A60038	# addiu       $a2, $sp, 0x38
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC223D88	# sw          $v0, 0x3D88($at)
	.word	0x8FA70038	# lw          $a3, 0x38($sp)
	.word	0x24010010	# addiu       $at, $zero, 0x10
	.word	0x14410049	# bne         $v0, $at, . + 4 + (0x49 << 2)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x8FA40044	# lw          $a0, 0x44($sp)
	.word	0x8FA50040	# lw          $a1, 0x40($sp)
	.word	0x3C068008	# lui         $a2, 0x8008
	.word	0x27B80034	# addiu       $t8, $sp, 0x34
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC279E5C	# sw          $a3, -0x61A4($at)
	.word	0xAFB80010	# sw          $t8, 0x10($sp)
	jal	ptr_hit_test_buttons
	.word	0x24C63D84	# addiu       $a2, $a2, 0x3D84
	.word	0x3C078008	# lui         $a3, 0x8008
	.word	0x8CE79E5C	# lw          $a3, -0x61A4($a3)
	.word	0x00000000	# nop
	.word	0x14E00004	# bnez        $a3, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x24190001	# addiu       $t9, $zero, 0x1
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC396F40	# sw          $t9, 0x6F40($at)
	.word	0x1440000A	# bnez        $v0, . + 4 + (0xA << 2)
	.word	0x3C010800	# lui         $at, 0x800
	.word	0x34210800	# ori         $at, $at, 0x800
	.word	0x00E14024	# and         $t0, $a3, $at
	.word	0x15000016	# bnez        $t0, . + 4 + (0x16 << 2)
	.word	0x00000000	# nop
	.word	0x10E00002	# beqz        $a3, . + 4 + (0x2 << 2)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC206F40	# sw          $zero, 0x6F40($at)
	.word	0x10000011	# b           . + 4 + (0x11 << 2)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x2401FFFE	# addiu       $at, $zero, -0x2
	.word	0x14410007	# bne         $v0, $at, . + 4 + (0x7 << 2)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC206CA8	# sw          $zero, 0x6CA8($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x24090040	# addiu       $t1, $zero, 0x40
	.word	0xAC296CAC	# sw          $t1, 0x6CAC($at)
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x14410005	# bne         $v0, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x14E00003	# bnez        $a3, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x8FA70034	# lw          $a3, 0x34($sp)
	.word	0x00000000	# nop
	.word	0x3C0A8006	# lui         $t2, 0x8006
	.word	0x8D4A6F40	# lw          $t2, 0x6F40($t2)
	.word	0x00000000	# nop
	.word	0x15400002	# bnez        $t2, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6B9E6C	# lw          $t3, -0x6194($t3)
	.word	0x00000000	# nop
	.word	0x11600003	# beqz        $t3, . + 4 + (0x3 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x1000003E	# b           . + 4 + (0x3E << 2)
	.word	0xAC279E5C	# sw          $a3, -0x61A4($at)
	.word	0x3C0100F0	# lui         $at, 0xF0
	.word	0x342100F0	# ori         $at, $at, 0xF0
	.word	0x00E16024	# and         $t4, $a3, $at
	.word	0x15800003	# bnez        $t4, . + 4 + (0x3 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000037	# b           . + 4 + (0x37 << 2)
	.word	0xAC279E5C	# sw          $a3, -0x61A4($at)
	.word	0x240D0040	# addiu       $t5, $zero, 0x40
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2D6CAC	# sw          $t5, 0x6CAC($at)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000030	# b           . + 4 + (0x30 << 2)
	.word	0xAC279E5C	# sw          $a3, -0x61A4($at)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14410003	# bne         $v0, $at, . + 4 + (0x3 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x1000002B	# b           . + 4 + (0x2B << 2)
	.word	0xAC279E5C	# sw          $a3, -0x61A4($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC279E5C	# sw          $a3, -0x61A4($at)
	jal	ptr_check_hot_buttons
	.word	0x00E02021	# addu        $a0, $a3, $zero
	.word	0x2401FFFE	# addiu       $at, $zero, -0x2
	.word	0x1441000D	# bne         $v0, $at, . + 4 + (0xD << 2)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC206CA8	# sw          $zero, 0x6CA8($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x240E0040	# addiu       $t6, $zero, 0x40
	.word	0xAC2E6CAC	# sw          $t6, 0x6CAC($at)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C018008	# lui         $at, 0x8008
	jal	obj_get_selected_id
	.word	0xAC279E5C	# sw          $a3, -0x61A4($at)
	jal	obj_get_sprite
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC223D84	# sw          $v0, 0x3D84($at)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEF9E6C	# lw          $t7, -0x6194($t7)
	.word	0x00000000	# nop
	.word	0x15E00014	# bnez        $t7, . + 4 + (0x14 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C078008	# lui         $a3, 0x8008
	.word	0x8CE79E5C	# lw          $a3, -0x61A4($a3)
	.word	0x3C0100F0	# lui         $at, 0xF0
	.word	0x342100F0	# ori         $at, $at, 0xF0
	.word	0x00E1C024	# and         $t8, $a3, $at
	.word	0x1300000D	# beqz        $t8, . + 4 + (0xD << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x24190040	# addiu       $t9, $zero, 0x40
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC396CAC	# sw          $t9, 0x6CAC($at)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C018008	# lui         $at, 0x8008
	jal	obj_get_selected_id
	.word	0xAC279E5C	# sw          $a3, -0x61A4($at)
	jal	obj_get_sprite
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC223D84	# sw          $v0, 0x3D84($at)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27BD0048	# addiu       $sp, $sp, 0x48
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	ptr_poll_pad
	.set	reorder
