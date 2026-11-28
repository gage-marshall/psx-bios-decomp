/*
 * menu_build_buttons: NON_MATCHING in src/shell/cdplayer.c; its words as the ROM has them (v41).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	menu_build_buttons 2
menu_build_buttons:
	.frame	$sp, 0, $31
	.word	0x27BDFFA0	# addiu       $sp, $sp, -0x60
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0xAFB60020	# sw          $s6, 0x20($sp)
	.word	0xAFB40018	# sw          $s4, 0x18($sp)
	.word	0xAFB5001C	# sw          $s5, 0x1C($sp)
	.word	0xAFB30014	# sw          $s3, 0x14($sp)
	.word	0x8C8E0000	# lw          $t6, 0x0($a0)
	.word	0x00A0B021	# addu        $s6, $a1, $zero
	.word	0x00009821	# addu        $s3, $zero, $zero
	.word	0x2415FFFF	# addiu       $s5, $zero, -0x1
	.word	0x11C00075	# beqz        $t6, . + 4 + (0x75 << 2)
	.word	0x0000A021	# addu        $s4, $zero, $zero
	.word	0xAFB0003C	# sw          $s0, 0x3C($sp)
	.word	0xAFB10038	# sw          $s1, 0x38($sp)
	.word	0xAFB20034	# sw          $s2, 0x34($sp)
	.word	0xAFB70030	# sw          $s7, 0x30($sp)
	.word	0xAFBE002C	# sw          $fp, 0x2C($sp)
	.word	0x241E0002	# addiu       $fp, $zero, 0x2
	.word	0x2417FFFF	# addiu       $s7, $zero, -0x1
	.word	0x00C09021	# addu        $s2, $a2, $zero
	.word	0x02C08821	# addu        $s1, $s6, $zero
	.word	0x00808021	# addu        $s0, $a0, $zero
	.word	0x8E020010	# lw          $v0, 0x10($s0)
	.word	0x00000000	# nop
	.word	0x16E20008	# bne         $s7, $v0, . + 4 + (0x8 << 2)
	.word	0x000278C0	# sll         $t7, $v0, 3
	.word	0x8E050000	# lw          $a1, 0x0($s0)
	.word	0x8E060014	# lw          $a2, 0x14($s0)
	jal	spr_init_from_tim
	.word	0x02202021	# addu        $a0, $s1, $zero
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x00000000	# nop
	.word	0x000278C0	# sll         $t7, $v0, 3
	.word	0x01E27823	# subu        $t7, $t7, $v0
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x02CF2821	# addu        $a1, $s6, $t7
	.word	0x02202021	# addu        $a0, $s1, $zero
	jal	func_8005A990
	.word	0x24060070	# addiu       $a2, $zero, 0x70
	.word	0x3C188009	# lui         $t8, 0x8009
	.word	0x8F18AD40	# lw          $t8, -0x52C0($t8)
	.word	0x00000000	# nop
	.word	0x13000009	# beqz        $t8, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x8E060008	# lw          $a2, 0x8($s0)
	.word	0x240101B8	# addiu       $at, $zero, 0x1B8
	.word	0x00063240	# sll         $a2, $a2, 9
	.word	0x00C1001A	# div         $zero, $a2, $at
	.word	0x00003012	# mflo        $a2
	.word	0x24C6FFE4	# addiu       $a2, $a2, -0x1C
	.word	0x10000004	# b           . + 4 + (0x4 << 2)
	.word	0x8E050004	# lw          $a1, 0x4($s0)
	.word	0x8E060008	# lw          $a2, 0x8($s0)
	.word	0x00000000	# nop
	.word	0x8E050004	# lw          $a1, 0x4($s0)
	jal	spr_set_position
	.word	0x02202021	# addu        $a0, $s1, $zero
	.word	0x02202021	# addu        $a0, $s1, $zero
	jal	spr_set_semi_trans
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x02202021	# addu        $a0, $s1, $zero
	jal	spr_set_shade_tex
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	.word	0x8E020014	# lw          $v0, 0x14($s0)
	.word	0x00000000	# nop
	.word	0x17C20006	# bne         $fp, $v0, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x02202021	# addu        $a0, $s1, $zero
	jal	spr_set_semi_trans
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	.word	0x8E020014	# lw          $v0, 0x14($s0)
	.word	0x00000000	# nop
	.word	0x14400005	# bnez        $v0, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x8E190018	# lw          $t9, 0x18($s0)
	.word	0x00000000	# nop
	.word	0x13200011	# beqz        $t9, . + 4 + (0x11 << 2)
	.word	0x00000000	# nop
	.word	0x3C088009	# lui         $t0, 0x8009
	.word	0x8D08AD40	# lw          $t0, -0x52C0($t0)
	.word	0x8E050018	# lw          $a1, 0x18($s0)
	.word	0x11000008	# beqz        $t0, . + 4 + (0x8 << 2)
	.word	0x00000000	# nop
	.word	0x8E06001C	# lw          $a2, 0x1C($s0)
	.word	0x240101B8	# addiu       $at, $zero, 0x1B8
	.word	0x00063240	# sll         $a2, $a2, 9
	.word	0x00C1001A	# div         $zero, $a2, $at
	.word	0x00003012	# mflo        $a2
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x8E06001C	# lw          $a2, 0x1C($s0)
	.word	0x00000000	# nop
	jal	spr_set_size
	.word	0x02202021	# addu        $a0, $s1, $zero
	.word	0x8E09000C	# lw          $t1, 0xC($s0)
	.word	0x16600007	# bnez        $s3, . + 4 + (0x7 << 2)
	.word	0xAE29006C	# sw          $t1, 0x6C($s1)
	.word	0x8E0A0020	# lw          $t2, 0x20($s0)
	.word	0x00000000	# nop
	.word	0x05400003	# bltz        $t2, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x0280A821	# addu        $s5, $s4, $zero
	.word	0x24130001	# addiu       $s3, $zero, 0x1
	.word	0x12600009	# beqz        $s3, . + 4 + (0x9 << 2)
	.word	0x02202021	# addu        $a0, $s1, $zero
	.word	0x8E0B0020	# lw          $t3, 0x20($s0)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x3C048007	# lui         $a0, 0x8007
	.word	0x24844540	# addiu       $a0, $a0, 0x4540
	.word	0x02202821	# addu        $a1, $s1, $zero
	jal	obj_create_from_sprite
	.word	0xAC2B4544	# sw          $t3, 0x4544($at)
	.word	0x02202021	# addu        $a0, $s1, $zero
	.word	0x02402821	# addu        $a1, $s2, $zero
	jal	util_copy_bytes
	.word	0x24060070	# addiu       $a2, $zero, 0x70
	.word	0x8E0C0024	# lw          $t4, 0x24($s0)
	.word	0x26940001	# addiu       $s4, $s4, 0x1
	.word	0x26100024	# addiu       $s0, $s0, 0x24
	.word	0x26310070	# addiu       $s1, $s1, 0x70
	.word	0x1580FF9D	# bnez        $t4, . + 4 + (-0x63 << 2)
	.word	0x26520070	# addiu       $s2, $s2, 0x70
	.word	0x8FB0003C	# lw          $s0, 0x3C($sp)
	.word	0x8FB10038	# lw          $s1, 0x38($sp)
	.word	0x8FB20034	# lw          $s2, 0x34($sp)
	.word	0x8FB70030	# lw          $s7, 0x30($sp)
	.word	0x8FBE002C	# lw          $fp, 0x2C($sp)
	.word	0x00000000	# nop
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0xAC35E9F8	# sw          $s5, -0x1608($at)
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x02956823	# subu        $t5, $s4, $s5
	.word	0x06A00003	# bltz        $s5, . + 4 + (0x3 << 2)
	.word	0xAC2DE9FC	# sw          $t5, -0x1604($at)
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x02A03021	# addu        $a2, $s5, $zero
	.word	0x02803021	# addu        $a2, $s4, $zero
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x8FB30014	# lw          $s3, 0x14($sp)
	.word	0x8FB40018	# lw          $s4, 0x18($sp)
	.word	0x8FB5001C	# lw          $s5, 0x1C($sp)
	.word	0x8FB60020	# lw          $s6, 0x20($sp)
	.word	0x27BD0060	# addiu       $sp, $sp, 0x60
	.word	0x03E00008	# jr          $ra
	.word	0x00C01021	# addu        $v0, $a2, $zero
	.end	menu_build_buttons
	.set	reorder
