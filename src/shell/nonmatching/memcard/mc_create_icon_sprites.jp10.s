/*
 * mc_create_icon_sprites: NON_MATCHING in src/shell/memcard.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	mc_create_icon_sprites 2
mc_create_icon_sprites:
	.frame	$sp, 0, $31
	.word	0x27BDFF68	# addiu       $sp, $sp, -0x98
	.word	0xAFB70020	# sw          $s7, 0x20($sp)
	.word	0xAFB50018	# sw          $s5, 0x18($sp)
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0xAFB6001C	# sw          $s6, 0x1C($sp)
	.word	0xAFB30014	# sw          $s3, 0x14($sp)
	.word	0xAFA0006C	# sw          $zero, 0x6C($sp)
	.word	0xAFA00078	# sw          $zero, 0x78($sp)
	.word	0xAFA0007C	# sw          $zero, 0x7C($sp)
	.word	0xAFA00080	# sw          $zero, 0x80($sp)
	.word	0xAFA00084	# sw          $zero, 0x84($sp)
	.word	0xAFA0008C	# sw          $zero, 0x8C($sp)
	.word	0x240E0140	# addiu       $t6, $zero, 0x140
	.word	0x00045900	# sll         $t3, $a0, 4
	.word	0xAFAE0070	# sw          $t6, 0x70($sp)
	.word	0x240F0140	# addiu       $t7, $zero, 0x140
	.word	0x01645823	# subu        $t3, $t3, $a0
	.word	0xAFAF0074	# sw          $t7, 0x74($sp)
	.word	0x24180002	# addiu       $t8, $zero, 0x2
	.word	0x3C198004	# lui         $t9, 0x8004
	.word	0x3C08F9F0	# lui         $t0, 0xF9F0
	.word	0x000B5A40	# sll         $t3, $t3, 9
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x00066240	# sll         $t4, $a2, 9
	.word	0xAFB80088	# sw          $t8, 0x88($sp)
	.word	0x2739BDFC	# addiu       $t9, $t9, -0x4204
	.word	0x3508F9F0	# ori         $t0, $t0, 0xF9F0
	.word	0x24890003	# addiu       $t1, $a0, 0x3
	.word	0x00A65021	# addu        $t2, $a1, $a2
	.word	0x016C6821	# addu        $t5, $t3, $t4
	.word	0x25CE25E8	# addiu       $t6, $t6, 0x25E8
	.word	0x00047880	# sll         $t7, $a0, 2
	.word	0xAFB90090	# sw          $t9, 0x90($sp)
	.word	0xAFA80094	# sw          $t0, 0x94($sp)
	.word	0xAFA90064	# sw          $t1, 0x64($sp)
	.word	0xAFAA0068	# sw          $t2, 0x68($sp)
	.word	0x01AEB821	# addu        $s7, $t5, $t6
	.word	0x01E47821	# addu        $t7, $t7, $a0
	.word	0x3C188012	# lui         $t8, 0x8012
	.word	0x2718ED78	# addiu       $t8, $t8, -0x1288
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x82F30002	# lb          $s3, 0x2($s7)
	.word	0x82F90003	# lb          $t9, 0x3($s7)
	.word	0x01F8A821	# addu        $s5, $t7, $t8
	.word	0x8EA20008	# lw          $v0, 0x8($s5)
	.word	0x0000B021	# addu        $s6, $zero, $zero
	.word	0x1B20003E	# blez        $t9, . + 4 + (0x3E << 2)
	.word	0x2673FFF0	# addiu       $s3, $s3, -0x10
	.word	0x00044080	# sll         $t0, $a0, 2
	.word	0x01044021	# addu        $t0, $t0, $a0
	.word	0x00084100	# sll         $t0, $t0, 4
	.word	0x01044023	# subu        $t0, $t0, $a0
	.word	0x00084080	# sll         $t0, $t0, 2
	.word	0x000248C0	# sll         $t1, $v0, 3
	.word	0xAFB4002C	# sw          $s4, 0x2C($sp)
	.word	0x01224823	# subu        $t1, $t1, $v0
	.word	0x01044023	# subu        $t0, $t0, $a0
	.word	0x00046100	# sll         $t4, $a0, 4
	.word	0xAFBE0028	# sw          $fp, 0x28($sp)
	.word	0x01846023	# subu        $t4, $t4, $a0
	.word	0x00084100	# sll         $t0, $t0, 4
	.word	0x00094900	# sll         $t1, $t1, 4
	.word	0x3C0B8012	# lui         $t3, 0x8012
	.word	0x3C0D8006	# lui         $t5, 0x8006
	.word	0xAFB00038	# sw          $s0, 0x38($sp)
	.word	0x25AD72DC	# addiu       $t5, $t5, 0x72DC
	.word	0x256BC618	# addiu       $t3, $t3, -0x39E8
	.word	0x01095021	# addu        $t2, $t0, $t1
	.word	0x000C6080	# sll         $t4, $t4, 2
	.word	0xAFB10034	# sw          $s1, 0x34($sp)
	.word	0x018DF021	# addu        $fp, $t4, $t5
	.word	0x014BA021	# addu        $s4, $t2, $t3
	.word	0xAFB20030	# sw          $s2, 0x30($sp)
	.word	0x8EAE0000	# lw          $t6, 0x0($s5)
	.word	0x02802021	# addu        $a0, $s4, $zero
	.word	0x000E7880	# sll         $t7, $t6, 2
	.word	0x03CF1021	# addu        $v0, $fp, $t7
	.word	0x84450000	# lh          $a1, 0x0($v0)
	.word	0x84460002	# lh          $a2, 0x2($v0)
	.word	0x24110001	# addiu       $s1, $zero, 0x1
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
	.word	0x82E80003	# lb          $t0, 0x3($s7)
	.word	0x26D60001	# addiu       $s6, $s6, 0x1
	.word	0x27190001	# addiu       $t9, $t8, 0x1
	.word	0x02C8082A	# slt         $at, $s6, $t0
	.word	0x1420FFE3	# bnez        $at, . + 4 + (-0x1D << 2)
	.word	0xAEB90000	# sw          $t9, 0x0($s5)
	.word	0x8FB00038	# lw          $s0, 0x38($sp)
	.word	0x8FB10034	# lw          $s1, 0x34($sp)
	.word	0x8FB20030	# lw          $s2, 0x30($sp)
	.word	0x8FB4002C	# lw          $s4, 0x2C($sp)
	.word	0x8FBE0028	# lw          $fp, 0x28($sp)
	.word	0x00000000	# nop
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x8FB30014	# lw          $s3, 0x14($sp)
	.word	0x8FB50018	# lw          $s5, 0x18($sp)
	.word	0x8FB6001C	# lw          $s6, 0x1C($sp)
	.word	0x8FB70020	# lw          $s7, 0x20($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0098	# addiu       $sp, $sp, 0x98
	.end	mc_create_icon_sprites
	.set	reorder
