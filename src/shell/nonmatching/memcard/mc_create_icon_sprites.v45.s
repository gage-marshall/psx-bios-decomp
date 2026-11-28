/*
 * mc_create_icon_sprites: NON_MATCHING in src/shell/memcard.c; its words as the ROM has them (v45).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	mc_create_icon_sprites 2
mc_create_icon_sprites:
	.frame	$sp, 0, $31
	.word	0x27BDFF60	# addiu       $sp, $sp, -0xA0
	.word	0xAFB70024	# sw          $s7, 0x24($sp)
	.word	0xAFBE0028	# sw          $fp, 0x28($sp)
	.word	0xAFB5001C	# sw          $s5, 0x1C($sp)
	.word	0xAFBF002C	# sw          $ra, 0x2C($sp)
	.word	0xAFB60020	# sw          $s6, 0x20($sp)
	.word	0xAFB30018	# sw          $s3, 0x18($sp)
	.word	0xAFA0006C	# sw          $zero, 0x6C($sp)
	.word	0xAFA00080	# sw          $zero, 0x80($sp)
	.word	0xAFA00084	# sw          $zero, 0x84($sp)
	.word	0xAFA00088	# sw          $zero, 0x88($sp)
	.word	0xAFA0008C	# sw          $zero, 0x8C($sp)
	.word	0xAFA00094	# sw          $zero, 0x94($sp)
	.word	0x0080B821	# addu        $s7, $a0, $zero
	.word	0x240E0140	# addiu       $t6, $zero, 0x140
	.word	0xAFAE0070	# sw          $t6, 0x70($sp)
	.word	0x24180032	# addiu       $t8, $zero, 0x32
	.word	0xAFB80078	# sw          $t8, 0x78($sp)
	.word	0x00176900	# sll         $t5, $s7, 4
	.word	0x240F0140	# addiu       $t7, $zero, 0x140
	.word	0x24190032	# addiu       $t9, $zero, 0x32
	.word	0x01B76823	# subu        $t5, $t5, $s7
	.word	0xAFAF0074	# sw          $t7, 0x74($sp)
	.word	0xAFB9007C	# sw          $t9, 0x7C($sp)
	.word	0x24080002	# addiu       $t0, $zero, 0x2
	.word	0x3C098004	# lui         $t1, 0x8004
	.word	0x3C0AF9F0	# lui         $t2, 0xF9F0
	.word	0x000D6A40	# sll         $t5, $t5, 9
	.word	0x3C188009	# lui         $t8, 0x8009
	.word	0x00067240	# sll         $t6, $a2, 9
	.word	0xAFA80090	# sw          $t0, 0x90($sp)
	.word	0x2529B2F0	# addiu       $t1, $t1, -0x4D10
	.word	0x354AF9F0	# ori         $t2, $t2, 0xF9F0
	.word	0x26EB0003	# addiu       $t3, $s7, 0x3
	.word	0x00A66021	# addu        $t4, $a1, $a2
	.word	0x01AE7821	# addu        $t7, $t5, $t6
	.word	0x27186A90	# addiu       $t8, $t8, 0x6A90
	.word	0x0017C880	# sll         $t9, $s7, 2
	.word	0xAFA90098	# sw          $t1, 0x98($sp)
	.word	0xAFAA009C	# sw          $t2, 0x9C($sp)
	.word	0xAFAB0064	# sw          $t3, 0x64($sp)
	.word	0xAFAC0068	# sw          $t4, 0x68($sp)
	.word	0x01F8F021	# addu        $fp, $t7, $t8
	.word	0x0337C821	# addu        $t9, $t9, $s7
	.word	0x3C08800A	# lui         $t0, 0x800A
	.word	0x2508A6A8	# addiu       $t0, $t0, -0x5958
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x83D30002	# lb          $s3, 0x2($fp)
	.word	0x83C90003	# lb          $t1, 0x3($fp)
	.word	0x0328A821	# addu        $s5, $t9, $t0
	.word	0x8EA20008	# lw          $v0, 0x8($s5)
	.word	0x0000B021	# addu        $s6, $zero, $zero
	.word	0x19200051	# blez        $t1, . + 4 + (0x51 << 2)
	.word	0x2673FFF0	# addiu       $s3, $s3, -0x10
	.word	0x00175080	# sll         $t2, $s7, 2
	.word	0x01575021	# addu        $t2, $t2, $s7
	.word	0x000A5100	# sll         $t2, $t2, 4
	.word	0x01575023	# subu        $t2, $t2, $s7
	.word	0x000A5080	# sll         $t2, $t2, 2
	.word	0x000258C0	# sll         $t3, $v0, 3
	.word	0x01625823	# subu        $t3, $t3, $v0
	.word	0x01575023	# subu        $t2, $t2, $s7
	.word	0xAFB40030	# sw          $s4, 0x30($sp)
	.word	0x000A5100	# sll         $t2, $t2, 4
	.word	0x000B5900	# sll         $t3, $t3, 4
	.word	0x3C0D8013	# lui         $t5, 0x8013
	.word	0xAFB0003C	# sw          $s0, 0x3C($sp)
	.word	0x25ADBF30	# addiu       $t5, $t5, -0x40D0
	.word	0x014B6021	# addu        $t4, $t2, $t3
	.word	0xAFB10038	# sw          $s1, 0x38($sp)
	.word	0x018DA021	# addu        $s4, $t4, $t5
	.word	0xAFB20034	# sw          $s2, 0x34($sp)
	.word	0x3C0E8009	# lui         $t6, 0x8009
	.word	0x8DCE0990	# lw          $t6, 0x990($t6)
	.word	0x24110001	# addiu       $s1, $zero, 0x1
	.word	0x11C00012	# beqz        $t6, . + 4 + (0x12 << 2)
	.word	0x00000000	# nop
	.word	0x8EB80000	# lw          $t8, 0x0($s5)
	.word	0x00177900	# sll         $t7, $s7, 4
	.word	0x01F77823	# subu        $t7, $t7, $s7
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x0018C880	# sll         $t9, $t8, 2
	.word	0x01F94021	# addu        $t0, $t7, $t9
	.word	0x2529A47C	# addiu       $t1, $t1, -0x5B84
	.word	0x01091021	# addu        $v0, $t0, $t1
	.word	0x84450000	# lh          $a1, 0x0($v0)
	.word	0x84460002	# lh          $a2, 0x2($v0)
	.word	0x02802021	# addu        $a0, $s4, $zero
	.word	0x24A50019	# addiu       $a1, $a1, 0x19
	jal	spr_set_position
	.word	0x24C60019	# addiu       $a2, $a2, 0x19
	.word	0x10000011	# b           . + 4 + (0x11 << 2)
	.word	0x27A40064	# addiu       $a0, $sp, 0x64
	.word	0x8EAB0000	# lw          $t3, 0x0($s5)
	.word	0x00175100	# sll         $t2, $s7, 4
	.word	0x01575023	# subu        $t2, $t2, $s7
	.word	0x000A5080	# sll         $t2, $t2, 2
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x000B6080	# sll         $t4, $t3, 2
	.word	0x014C6821	# addu        $t5, $t2, $t4
	.word	0x25CEA404	# addiu       $t6, $t6, -0x5BFC
	.word	0x01AE1021	# addu        $v0, $t5, $t6
	.word	0x84450000	# lh          $a1, 0x0($v0)
	.word	0x84460002	# lh          $a2, 0x2($v0)
	.word	0x02802021	# addu        $a0, $s4, $zero
	.word	0x24A50019	# addiu       $a1, $a1, 0x19
	jal	spr_set_position
	.word	0x24C60019	# addiu       $a2, $a2, 0x19
	.word	0x27A40064	# addiu       $a0, $sp, 0x64
	jal	obj_create_from_sprite
	.word	0x02802821	# addu        $a1, $s4, $zero
	.word	0x2A610002	# slti        $at, $s3, 0x2
	.word	0x14200008	# bnez        $at, . + 4 + (0x8 << 2)
	.word	0x00409021	# addu        $s2, $v0, $zero
	.word	0x26900070	# addiu       $s0, $s4, 0x70
	.word	0x02402021	# addu        $a0, $s2, $zero
	jal	obj_add_anim_frame
	.word	0x02002821	# addu        $a1, $s0, $zero
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x1633FFFB	# bne         $s1, $s3, . + 4 + (-0x5 << 2)
	.word	0x26100070	# addiu       $s0, $s0, 0x70
	.word	0x8EB80000	# lw          $t8, 0x0($s5)
	.word	0x83D90003	# lb          $t9, 0x3($fp)
	.word	0x26D60001	# addiu       $s6, $s6, 0x1
	.word	0x270F0001	# addiu       $t7, $t8, 0x1
	.word	0x02D9082A	# slt         $at, $s6, $t9
	.word	0x1420FFC8	# bnez        $at, . + 4 + (-0x38 << 2)
	.word	0xAEAF0000	# sw          $t7, 0x0($s5)
	.word	0x8FB0003C	# lw          $s0, 0x3C($sp)
	.word	0x8FB10038	# lw          $s1, 0x38($sp)
	.word	0x8FB20034	# lw          $s2, 0x34($sp)
	.word	0x8FB40030	# lw          $s4, 0x30($sp)
	.word	0x00000000	# nop
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x8FB30018	# lw          $s3, 0x18($sp)
	.word	0x8FB5001C	# lw          $s5, 0x1C($sp)
	.word	0x8FB60020	# lw          $s6, 0x20($sp)
	.word	0x8FB70024	# lw          $s7, 0x24($sp)
	.word	0x8FBE0028	# lw          $fp, 0x28($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD00A0	# addiu       $sp, $sp, 0xA0
	.end	mc_create_icon_sprites
	.set	reorder
