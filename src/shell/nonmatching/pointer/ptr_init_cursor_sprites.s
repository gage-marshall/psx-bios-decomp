/*
 * ptr_init_cursor_sprites: NON_MATCHING in src/shell/pointer.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	ptr_init_cursor_sprites 2
ptr_init_cursor_sprites:
	.frame	$sp, 0, $31
	.word	0x27BDFFD8	# addiu       $sp, $sp, -0x28
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0xAFB30020	# sw          $s3, 0x20($sp)
	.word	0xAFB2001C	# sw          $s2, 0x1C($sp)
	.word	0xAFB10018	# sw          $s1, 0x18($sp)
	jal	ptr_debug_stub_9
	.word	0xAFB00014	# sw          $s0, 0x14($sp)
	jal	ptr_debug_stub_8
	.word	0x00000000	# nop
	jal	ptr_debug_stub_11
	.word	0x00000000	# nop
	jal	ptr_debug_stub_7
	.word	0x00000000	# nop
	.word	0x3C108008	# lui         $s0, 0x8008
	.word	0x3C118006	# lui         $s1, 0x8006
	.word	0x3C138006	# lui         $s3, 0x8006
	.word	0x26736F1C	# addiu       $s3, $s3, 0x6F1C
	.word	0x26316F18	# addiu       $s1, $s1, 0x6F18
	.word	0x26103E00	# addiu       $s0, $s0, 0x3E00
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x24120001	# addiu       $s2, $zero, 0x1
	.word	0x8E250000	# lw          $a1, 0x0($s1)
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	spr_init_from_tim
	.word	0x00003021	# addu        $a2, $zero, $zero
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x240500C8	# addiu       $a1, $zero, 0xC8
	jal	spr_set_position
	.word	0x24060064	# addiu       $a2, $zero, 0x64
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	spr_set_semi_trans
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	spr_set_shade_tex
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	.word	0x26310004	# addiu       $s1, $s1, 0x4
	.word	0xAE12006C	# sw          $s2, 0x6C($s0)
	.word	0x1633FFEF	# bne         $s1, $s3, . + 4 + (-0x11 << 2)
	.word	0x26100070	# addiu       $s0, $s0, 0x70
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCE9E6C	# lw          $t6, -0x6194($t6)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x11C10002	# beq         $t6, $at, . + 4 + (0x2 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC209F08	# sw          $zero, -0x60F8($at)
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x8FB00014	# lw          $s0, 0x14($sp)
	.word	0x8FB10018	# lw          $s1, 0x18($sp)
	.word	0x8FB2001C	# lw          $s2, 0x1C($sp)
	.word	0x8FB30020	# lw          $s3, 0x20($sp)
	.word	0x27BD0028	# addiu       $sp, $sp, 0x28
	.word	0x03E00008	# jr          $ra
	.word	0x00001021	# addu        $v0, $zero, $zero
	.end	ptr_init_cursor_sprites
	.set	reorder
