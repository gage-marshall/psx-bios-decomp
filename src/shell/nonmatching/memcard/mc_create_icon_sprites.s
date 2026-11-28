/*
 * mc_create_icon_sprites: NON_MATCHING in src/shell/memcard.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	mc_create_icon_sprites 2
mc_create_icon_sprites:
	.frame	$sp, 0, $31
	.word	0x27BDFF60	# addiu       $sp, $sp, -0xA0
	.word	0xAFB70020	# sw          $s7, 0x20($sp)
	.word	0xAFB50018	# sw          $s5, 0x18($sp)
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0xAFB6001C	# sw          $s6, 0x1C($sp)
	.word	0xAFB30014	# sw          $s3, 0x14($sp)
	.word	0xAFA0006C	# sw          $zero, 0x6C($sp)
	.word	0xAFA00080	# sw          $zero, 0x80($sp)
	.word	0xAFA00084	# sw          $zero, 0x84($sp)
	.word	0xAFA00088	# sw          $zero, 0x88($sp)
	.word	0xAFA0008C	# sw          $zero, 0x8C($sp)
	.word	0xAFA00094	# sw          $zero, 0x94($sp)
	.word	0x240E0140	# addiu       $t6, $zero, 0x140
	.word	0xAFAE0070	# sw          $t6, 0x70($sp)
	.word	0x24180032	# addiu       $t8, $zero, 0x32
	.word	0xAFB80078	# sw          $t8, 0x78($sp)
	.word	0x00046900	# sll         $t5, $a0, 4
	.word	0x240F0140	# addiu       $t7, $zero, 0x140
	.word	0x24190032	# addiu       $t9, $zero, 0x32
	.word	0x01A46823	# subu        $t5, $t5, $a0
	.word	0xAFAF0074	# sw          $t7, 0x74($sp)
	.word	0xAFB9007C	# sw          $t9, 0x7C($sp)
	.word	0x24080002	# addiu       $t0, $zero, 0x2
	.word	0x3C098004	# lui         $t1, 0x8004
	.word	0x3C0AF9F0	# lui         $t2, 0xF9F0
	.word	0x000D6A40	# sll         $t5, $t5, 9
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x00067240	# sll         $t6, $a2, 9
	.word	0xAFA80090	# sw          $t0, 0x90($sp)
	.word	0x2529ABE0	# addiu       $t1, $t1, -0x5420
	.word	0x354AF9F0	# ori         $t2, $t2, 0xF9F0
	.word	0x248B0003	# addiu       $t3, $a0, 0x3
	.word	0x00A66021	# addu        $t4, $a1, $a2
	.word	0x01AE7821	# addu        $t7, $t5, $t6
	.word	0x2718FFA8	# addiu       $t8, $t8, -0x58
	.word	0x0004C880	# sll         $t9, $a0, 2
	.word	0xAFA90098	# sw          $t1, 0x98($sp)
	.word	0xAFAA009C	# sw          $t2, 0x9C($sp)
	.word	0xAFAB0064	# sw          $t3, 0x64($sp)
	.word	0xAFAC0068	# sw          $t4, 0x68($sp)
	.word	0x01F8B821	# addu        $s7, $t7, $t8
	.word	0x0324C821	# addu        $t9, $t9, $a0
	.word	0x3C08800F	# lui         $t0, 0x800F
	.word	0x25080EC0	# addiu       $t0, $t0, 0xEC0
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x82F30002	# lb          $s3, 0x2($s7)
	.word	0x82E90003	# lb          $t1, 0x3($s7)
	.word	0x0328A821	# addu        $s5, $t9, $t0
	.word	0x8EA20008	# lw          $v0, 0x8($s5)
	.word	0x0000B021	# addu        $s6, $zero, $zero
	.word	0x1920003E	# blez        $t1, . + 4 + (0x3E << 2)
	.word	0x2673FFF0	# addiu       $s3, $s3, -0x10
	.word	0x00045080	# sll         $t2, $a0, 2
	.word	0x01445021	# addu        $t2, $t2, $a0
	.word	0x000A5100	# sll         $t2, $t2, 4
	.word	0x01445023	# subu        $t2, $t2, $a0
	.word	0x000A5080	# sll         $t2, $t2, 2
	.word	0x000258C0	# sll         $t3, $v0, 3
	.word	0xAFB4002C	# sw          $s4, 0x2C($sp)
	.word	0x01625823	# subu        $t3, $t3, $v0
	.word	0x01445023	# subu        $t2, $t2, $a0
	.word	0x00047100	# sll         $t6, $a0, 4
	.word	0xAFBE0028	# sw          $fp, 0x28($sp)
	.word	0x01C47023	# subu        $t6, $t6, $a0
	.word	0x000A5100	# sll         $t2, $t2, 4
	.word	0x000B5900	# sll         $t3, $t3, 4
	.word	0x3C0D800F	# lui         $t5, 0x800F
	.word	0x3C0F8006	# lui         $t7, 0x8006
	.word	0xAFB00038	# sw          $s0, 0x38($sp)
	.word	0x25EF6BF4	# addiu       $t7, $t7, 0x6BF4
	.word	0x25ADE760	# addiu       $t5, $t5, -0x18A0
	.word	0x014B6021	# addu        $t4, $t2, $t3
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0xAFB10034	# sw          $s1, 0x34($sp)
	.word	0x01CFF021	# addu        $fp, $t6, $t7
	.word	0x018DA021	# addu        $s4, $t4, $t5
	.word	0xAFB20030	# sw          $s2, 0x30($sp)
	.word	0x8EB80000	# lw          $t8, 0x0($s5)
	.word	0x02802021	# addu        $a0, $s4, $zero
	.word	0x0018C880	# sll         $t9, $t8, 2
	.word	0x03D91021	# addu        $v0, $fp, $t9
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
	.word	0x8EA80000	# lw          $t0, 0x0($s5)
	.word	0x82EA0003	# lb          $t2, 0x3($s7)
	.word	0x26D60001	# addiu       $s6, $s6, 0x1
	.word	0x25090001	# addiu       $t1, $t0, 0x1
	.word	0x02CA082A	# slt         $at, $s6, $t2
	.word	0x1420FFE3	# bnez        $at, . + 4 + (-0x1D << 2)
	.word	0xAEA90000	# sw          $t1, 0x0($s5)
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
	.word	0x27BD00A0	# addiu       $sp, $sp, 0xA0
	.end	mc_create_icon_sprites
	.set	reorder
