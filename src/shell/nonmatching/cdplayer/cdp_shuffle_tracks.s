/*
 * cdp_shuffle_tracks: NON_MATCHING in src/shell/cdplayer.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cdp_shuffle_tracks 2
cdp_shuffle_tracks:
	.frame	$sp, 0, $31
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x91299EB0	# lbu         $t1, -0x6150($t1)
	.word	0x27BDFC88	# addiu       $sp, $sp, -0x378
	.word	0xAFB00018	# sw          $s0, 0x18($sp)
	.word	0x2D210002	# sltiu       $at, $t1, 0x2
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0xAFA40378	# sw          $a0, 0x378($sp)
	.word	0x14200015	# bnez        $at, . + 4 + (0x15 << 2)
	.word	0x24100001	# addiu       $s0, $zero, 0x1
	.word	0xAFB10024	# sw          $s1, 0x24($sp)
	.word	0x3C11800F	# lui         $s1, 0x800F
	.word	0x2631D134	# addiu       $s1, $s1, -0x2ECC
	.word	0xAE200000	# sw          $zero, 0x0($s1)
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	cdp_set_track_button_scale
	.word	0x24050008	# addiu       $a1, $zero, 0x8
	jal	obj_get_sprite
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x00402021	# addu        $a0, $v0, $zero
	jal	spr_set_depth
	.word	0x240503FE	# addiu       $a1, $zero, 0x3FE
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x91299EB0	# lbu         $t1, -0x6150($t1)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x0209082B	# sltu        $at, $s0, $t1
	.word	0x1420FFF2	# bnez        $at, . + 4 + (-0xE << 2)
	.word	0x26310004	# addiu       $s1, $s1, 0x4
	.word	0x8FB10024	# lw          $s1, 0x24($sp)
	.word	0x00000000	# nop
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x91089EB1	# lbu         $t0, -0x614F($t0)
	.word	0x01205021	# addu        $t2, $t1, $zero
	.word	0x010A082B	# sltu        $at, $t0, $t2
	.word	0x1420001A	# bnez        $at, . + 4 + (0x1A << 2)
	.word	0x01408021	# addu        $s0, $t2, $zero
	.word	0x3C0F800F	# lui         $t7, 0x800F
	.word	0x25EFD130	# addiu       $t7, $t7, -0x2ED0
	.word	0xAFB10024	# sw          $s1, 0x24($sp)
	.word	0x00107080	# sll         $t6, $s0, 2
	.word	0x01CF8821	# addu        $s1, $t6, $t7
	.word	0x2A010015	# slti        $at, $s0, 0x15
	.word	0x1020000C	# beqz        $at, . + 4 + (0xC << 2)
	.word	0xAE300000	# sw          $s0, 0x0($s1)
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	cdp_set_track_button_scale
	.word	0x24050028	# addiu       $a1, $zero, 0x28
	jal	obj_get_sprite
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x00402021	# addu        $a0, $v0, $zero
	jal	spr_set_depth
	.word	0x24050003	# addiu       $a1, $zero, 0x3
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x91089EB1	# lbu         $t0, -0x614F($t0)
	.word	0x00000000	# nop
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x0110082B	# sltu        $at, $t0, $s0
	.word	0x1020FFEF	# beqz        $at, . + 4 + (-0x11 << 2)
	.word	0x26310004	# addiu       $s1, $s1, 0x4
	.word	0x8FB10024	# lw          $s1, 0x24($sp)
	.word	0x00000000	# nop
	jal	obj_get_sprite
	.word	0x24040016	# addiu       $a0, $zero, 0x16
	.word	0x00402021	# addu        $a0, $v0, $zero
	jal	spr_set_depth
	.word	0x240503FE	# addiu       $a1, $zero, 0x3FE
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x91299EB0	# lbu         $t1, -0x6150($t1)
	.word	0x91089EB1	# lbu         $t0, -0x614F($t0)
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x01092023	# subu        $a0, $t0, $t1
	.word	0x24840001	# addiu       $a0, $a0, 0x1
	.word	0x10800011	# beqz        $a0, . + 4 + (0x11 << 2)
	.word	0x01205021	# addu        $t2, $t1, $zero
	.word	0x27A30378	# addiu       $v1, $sp, 0x378
	jal	func_8005A930
	.word	0xAFA30030	# sw          $v1, 0x30($sp)
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x91299EB0	# lbu         $t1, -0x6150($t1)
	.word	0x91089EB1	# lbu         $t0, -0x614F($t0)
	.word	0x8FA30030	# lw          $v1, 0x30($sp)
	.word	0x01092023	# subu        $a0, $t0, $t1
	.word	0x24840001	# addiu       $a0, $a0, 0x1
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x0204082B	# sltu        $at, $s0, $a0
	.word	0xAC62FE64	# sw          $v0, -0x19C($v1)
	.word	0x1420FFF3	# bnez        $at, . + 4 + (-0xD << 2)
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0x01205021	# addu        $t2, $t1, $zero
	.word	0x01405821	# addu        $t3, $t2, $zero
	.word	0x010B082B	# sltu        $at, $t0, $t3
	.word	0x14200026	# bnez        $at, . + 4 + (0x26 << 2)
	.word	0x01401021	# addu        $v0, $t2, $zero
	.word	0x27B90378	# addiu       $t9, $sp, 0x378
	.word	0x0002C080	# sll         $t8, $v0, 2
	.word	0x00086080	# sll         $t4, $t0, 2
	.word	0x3C06800F	# lui         $a2, 0x800F
	.word	0x24C6D130	# addiu       $a2, $a2, -0x2ED0
	.word	0x01993821	# addu        $a3, $t4, $t9
	.word	0x03192821	# addu        $a1, $t8, $t9
	.word	0x2C810002	# sltiu       $at, $a0, 0x2
	.word	0x24100001	# addiu       $s0, $zero, 0x1
	.word	0x1420000F	# bnez        $at, . + 4 + (0xF << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x27A3037C	# addiu       $v1, $sp, 0x37C
	.word	0x00027080	# sll         $t6, $v0, 2
	.word	0x03AE7821	# addu        $t7, $sp, $t6
	.word	0x8DEF01DC	# lw          $t7, 0x1DC($t7)
	.word	0x8C6DFE64	# lw          $t5, -0x19C($v1)
	.word	0x00000000	# nop
	.word	0x01AFC023	# subu        $t8, $t5, $t7
	.word	0x1B000002	# blez        $t8, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x02001021	# addu        $v0, $s0, $zero
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x0204082B	# sltu        $at, $s0, $a0
	.word	0x1420FFF4	# bnez        $at, . + 4 + (-0xC << 2)
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0x00026080	# sll         $t4, $v0, 2
	.word	0x00CCC821	# addu        $t9, $a2, $t4
	.word	0x00097080	# sll         $t6, $t1, 2
	.word	0x032E6821	# addu        $t5, $t9, $t6
	.word	0x8DAF0000	# lw          $t7, 0x0($t5)
	.word	0x0002C080	# sll         $t8, $v0, 2
	.word	0x24A50004	# addiu       $a1, $a1, 0x4
	.word	0x03B86021	# addu        $t4, $sp, $t8
	.word	0x00E5082B	# sltu        $at, $a3, $a1
	.word	0xACAFFCD0	# sw          $t7, -0x330($a1)
	.word	0x1020FFE3	# beqz        $at, . + 4 + (-0x1D << 2)
	.word	0xAD8001DC	# sw          $zero, 0x1DC($t4)
	.word	0x8FB90378	# lw          $t9, 0x378($sp)
	.word	0x00000000	# nop
	.word	0x17200023	# bnez        $t9, . + 4 + (0x23 << 2)
	.word	0x00000000	# nop
	.word	0x3C028006	# lui         $v0, 0x8006
	.word	0x8C426978	# lw          $v0, 0x6978($v0)
	.word	0x24010033	# addiu       $at, $zero, 0x33
	.word	0x10410002	# beq         $v0, $at, . + 4 + (0x2 << 2)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x1441001C	# bne         $v0, $at, . + 4 + (0x1C << 2)
	.word	0x010B082B	# sltu        $at, $t0, $t3
	.word	0x14200017	# bnez        $at, . + 4 + (0x17 << 2)
	.word	0x01408021	# addu        $s0, $t2, $zero
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x00107080	# sll         $t6, $s0, 2
	.word	0x27AD0378	# addiu       $t5, $sp, 0x378
	.word	0x8C429E90	# lw          $v0, -0x6170($v0)
	.word	0x01CD1821	# addu        $v1, $t6, $t5
	.word	0x8C6FFCD4	# lw          $t7, -0x32C($v1)
	.word	0x00000000	# nop
	.word	0x144F000A	# bne         $v0, $t7, . + 4 + (0xA << 2)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x0009C080	# sll         $t8, $t1, 2
	.word	0x27AC0378	# addiu       $t4, $sp, 0x378
	.word	0x030C2021	# addu        $a0, $t8, $t4
	.word	0x8C99FCD4	# lw          $t9, -0x32C($a0)
	.word	0x01408021	# addu        $s0, $t2, $zero
	.word	0xAC79FCD4	# sw          $t9, -0x32C($v1)
	.word	0x10000006	# b           . + 4 + (0x6 << 2)
	.word	0xAC82FCD4	# sw          $v0, -0x32C($a0)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x0110082B	# sltu        $at, $t0, $s0
	.word	0x1020FFF1	# beqz        $at, . + 4 + (-0xF << 2)
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0x01408021	# addu        $s0, $t2, $zero
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000004	# b           . + 4 + (0x4 << 2)
	.word	0xAC2A9E9C	# sw          $t2, -0x6164($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC209E9C	# sw          $zero, -0x6164($at)
	.word	0x01408021	# addu        $s0, $t2, $zero
	.word	0x010B082B	# sltu        $at, $t0, $t3
	.word	0x14200013	# bnez        $at, . + 4 + (0x13 << 2)
	.word	0x00000000	# nop
	.word	0x3C0D800F	# lui         $t5, 0x800F
	.word	0x27B80378	# addiu       $t8, $sp, 0x378
	.word	0x25ADD130	# addiu       $t5, $t5, -0x2ED0
	.word	0xAFB10024	# sw          $s1, 0x24($sp)
	.word	0x00107080	# sll         $t6, $s0, 2
	.word	0x00107880	# sll         $t7, $s0, 2
	.word	0x00086080	# sll         $t4, $t0, 2
	.word	0x01981021	# addu        $v0, $t4, $t8
	.word	0x01F81821	# addu        $v1, $t7, $t8
	.word	0x01CD8821	# addu        $s1, $t6, $t5
	.word	0x8C79FCD4	# lw          $t9, -0x32C($v1)
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0x0043082B	# sltu        $at, $v0, $v1
	.word	0x26310004	# addiu       $s1, $s1, 0x4
	.word	0x1020FFFB	# beqz        $at, . + 4 + (-0x5 << 2)
	.word	0xAE39FFFC	# sw          $t9, -0x4($s1)
	.word	0x8FB10024	# lw          $s1, 0x24($sp)
	.word	0x00000000	# nop
	jal	cdp_update_time_display
	.word	0x00000000	# nop
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x8FB00018	# lw          $s0, 0x18($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0378	# addiu       $sp, $sp, 0x378
	.end	cdp_shuffle_tracks
	.set	reorder
