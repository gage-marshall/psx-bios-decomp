/*
 * obj_duplicate_group: NON_MATCHING in src/shell/object.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	obj_duplicate_group 2
obj_duplicate_group:
	.frame	$sp, 0, $31
	.word	0x27BDFFA8	# addiu       $sp, $sp, -0x58
	.word	0xAFB40024	# sw          $s4, 0x24($sp)
	.word	0xAFBF002C	# sw          $ra, 0x2C($sp)
	.word	0xAFB50028	# sw          $s5, 0x28($sp)
	.word	0x0080A021	# addu        $s4, $a0, $zero
	.word	0xAFB30020	# sw          $s3, 0x20($sp)
	.word	0xAFB2001C	# sw          $s2, 0x1C($sp)
	.word	0x00A0A821	# addu        $s5, $a1, $zero
	.word	0xAFB10018	# sw          $s1, 0x18($sp)
	jal	obj_count_by_id_alt
	.word	0x02802021	# addu        $a0, $s4, $zero
	.word	0xAFA20048	# sw          $v0, 0x48($sp)
	.word	0x1C400005	# bgtz        $v0, . + 4 + (0x5 << 2)
	.word	0x00008821	# addu        $s1, $zero, $zero
	.word	0x3C138011	# lui         $s3, 0x8011
	.word	0x8FB20054	# lw          $s2, 0x54($sp)
	.word	0x10000040	# b           . + 4 + (0x40 << 2)
	.word	0x26730F08	# addiu       $s3, $s3, 0xF08
	.word	0xAFB70038	# sw          $s7, 0x38($sp)
	.word	0xAFB6003C	# sw          $s6, 0x3C($sp)
	.word	0x3C17800F	# lui         $s7, 0x800F
	.word	0xAFBE0034	# sw          $fp, 0x34($sp)
	.word	0x3C138011	# lui         $s3, 0x8011
	.word	0x26730F08	# addiu       $s3, $s3, 0xF08
	.word	0x241E0003	# addiu       $fp, $zero, 0x3
	.word	0x26F7D2E0	# addiu       $s7, $s7, -0x2D20
	.word	0x24160004	# addiu       $s6, $zero, 0x4
	.word	0xAFB00040	# sw          $s0, 0x40($sp)
	jal	obj_find_slot_by_id
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x00409021	# addu        $s2, $v0, $zero
	.word	0x02802021	# addu        $a0, $s4, $zero
	jal	obj_find_nth_slot_by_id
	.word	0x02202821	# addu        $a1, $s1, $zero
	.word	0x00127880	# sll         $t7, $s2, 2
	.word	0x01F27823	# subu        $t7, $t7, $s2
	.word	0x00027080	# sll         $t6, $v0, 2
	.word	0x01C27023	# subu        $t6, $t6, $v0
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01F27821	# addu        $t7, $t7, $s2
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01C27021	# addu        $t6, $t6, $v0
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x01F27821	# addu        $t7, $t7, $s2
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x01C27021	# addu        $t6, $t6, $v0
	.word	0x000F78C0	# sll         $t7, $t7, 3
	.word	0x026F8021	# addu        $s0, $s3, $t7
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0x026E2021	# addu        $a0, $s3, $t6
	.word	0x02002821	# addu        $a1, $s0, $zero
	jal	obj_copy_bytes
	.word	0x24060688	# addiu       $a2, $zero, 0x688
	.word	0x2A81003C	# slti        $at, $s4, 0x3C
	.word	0x10200006	# beqz        $at, . + 4 + (0x6 << 2)
	.word	0x26B9001E	# addiu       $t9, $s5, 0x1E
	.word	0x26B8003C	# addiu       $t8, $s5, 0x3C
	.word	0xAE160000	# sw          $s6, 0x0($s0)
	.word	0x10000004	# b           . + 4 + (0x4 << 2)
	.word	0xAE180004	# sw          $t8, 0x4($s0)
	.word	0x26B9001E	# addiu       $t9, $s5, 0x1E
	.word	0xAE1E0000	# sw          $fp, 0x0($s0)
	.word	0xAE190004	# sw          $t9, 0x4($s0)
	.word	0x00124080	# sll         $t0, $s2, 2
	.word	0x01124023	# subu        $t0, $t0, $s2
	.word	0x000840C0	# sll         $t0, $t0, 3
	.word	0x8E09000C	# lw          $t1, 0xC($s0)
	.word	0x8E0A0010	# lw          $t2, 0x10($s0)
	.word	0x02E81021	# addu        $v0, $s7, $t0
	.word	0xAC490000	# sw          $t1, 0x0($v0)
	.word	0xAC4A0004	# sw          $t2, 0x4($v0)
	.word	0x8FAB0048	# lw          $t3, 0x48($sp)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x022B082A	# slt         $at, $s1, $t3
	.word	0x1420FFD1	# bnez        $at, . + 4 + (-0x2F << 2)
	.word	0x00000000	# nop
	.word	0x8FB00040	# lw          $s0, 0x40($sp)
	.word	0x8FB6003C	# lw          $s6, 0x3C($sp)
	.word	0x8FB70038	# lw          $s7, 0x38($sp)
	.word	0x8FBE0034	# lw          $fp, 0x34($sp)
	.word	0x00000000	# nop
	.word	0x00126080	# sll         $t4, $s2, 2
	.word	0x01926023	# subu        $t4, $t4, $s2
	.word	0x000C6080	# sll         $t4, $t4, 2
	.word	0x01926021	# addu        $t4, $t4, $s2
	.word	0x000C6100	# sll         $t4, $t4, 4
	.word	0x01926021	# addu        $t4, $t4, $s2
	.word	0x000C60C0	# sll         $t4, $t4, 3
	.word	0x026C6821	# addu        $t5, $s3, $t4
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x8DA20004	# lw          $v0, 0x4($t5)
	.word	0x8FB30020	# lw          $s3, 0x20($sp)
	.word	0x8FB2001C	# lw          $s2, 0x1C($sp)
	.word	0x8FB10018	# lw          $s1, 0x18($sp)
	.word	0x8FB40024	# lw          $s4, 0x24($sp)
	.word	0x8FB50028	# lw          $s5, 0x28($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0058	# addiu       $sp, $sp, 0x58
	.end	obj_duplicate_group
	.set	reorder
