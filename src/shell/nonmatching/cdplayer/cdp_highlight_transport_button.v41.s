/*
 * cdp_highlight_transport_button: NON_MATCHING in src/shell/cdplayer.c; its words as the ROM has them (v41).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cdp_highlight_transport_button 2
cdp_highlight_transport_button:
	.frame	$sp, 0, $31
	.word	0x27BDFFC0	# addiu       $sp, $sp, -0x40
	.word	0x3C0E8009	# lui         $t6, 0x8009
	.word	0x8DCEAEBC	# lw          $t6, -0x5144($t6)
	.word	0xAFB10020	# sw          $s1, 0x20($sp)
	.word	0x00808821	# addu        $s1, $a0, $zero
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0x162E0004	# bne         $s1, $t6, . + 4 + (0x4 << 2)
	.word	0xAFB0001C	# sw          $s0, 0x1C($sp)
	.word	0x240100CC	# addiu       $at, $zero, 0xCC
	.word	0x1621006A	# bne         $s1, $at, . + 4 + (0x6A << 2)
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x241000C9	# addiu       $s0, $zero, 0xC9
	.word	0x12110014	# beq         $s0, $s1, . + 4 + (0x14 << 2)
	.word	0x00000000	# nop
	jal	obj_get_sprite
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x2405000A	# addiu       $a1, $zero, 0xA
	.word	0x2406000A	# addiu       $a2, $zero, 0xA
	jal	spr_set_color
	.word	0x2407000A	# addiu       $a3, $zero, 0xA
	jal	obj_get_sprite
	.word	0x26040064	# addiu       $a0, $s0, 0x64
	.word	0x3C0F8009	# lui         $t7, 0x8009
	.word	0x8DEFAD40	# lw          $t7, -0x52C0($t7)
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x11E00004	# beqz        $t7, . + 4 + (0x4 << 2)
	.word	0x24060030	# addiu       $a2, $zero, 0x30
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x24060037	# addiu       $a2, $zero, 0x37
	.word	0x24060030	# addiu       $a2, $zero, 0x30
	jal	spr_set_size
	.word	0x24050030	# addiu       $a1, $zero, 0x30
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x2A0100D0	# slti        $at, $s0, 0xD0
	.word	0x1420FFE8	# bnez        $at, . + 4 + (-0x18 << 2)
	.word	0x00000000	# nop
	jal	obj_get_sprite
	.word	0x02202021	# addu        $a0, $s1, $zero
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x240500C8	# addiu       $a1, $zero, 0xC8
	.word	0x240600C8	# addiu       $a2, $zero, 0xC8
	jal	spr_set_color
	.word	0x240700C8	# addiu       $a3, $zero, 0xC8
	.word	0x26240064	# addiu       $a0, $s1, 0x64
	jal	obj_get_sprite
	.word	0xAFA4002C	# sw          $a0, 0x2C($sp)
	.word	0x3C188009	# lui         $t8, 0x8009
	.word	0x8F18AD40	# lw          $t8, -0x52C0($t8)
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x13000004	# beqz        $t8, . + 4 + (0x4 << 2)
	.word	0x2406003C	# addiu       $a2, $zero, 0x3C
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x24060045	# addiu       $a2, $zero, 0x45
	.word	0x2406003C	# addiu       $a2, $zero, 0x3C
	jal	spr_set_size
	.word	0x2405003C	# addiu       $a1, $zero, 0x3C
	.word	0x3C198009	# lui         $t9, 0x8009
	.word	0x8F39AD84	# lw          $t9, -0x527C($t9)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x2F280001	# sltiu       $t0, $t9, 0x1
	.word	0xAC28AD84	# sw          $t0, -0x527C($at)
	.word	0x241000C9	# addiu       $s0, $zero, 0xC9
	.word	0x12110014	# beq         $s0, $s1, . + 4 + (0x14 << 2)
	.word	0x00000000	# nop
	jal	obj_get_sprite
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x2405000A	# addiu       $a1, $zero, 0xA
	.word	0x2406000A	# addiu       $a2, $zero, 0xA
	jal	spr_set_color
	.word	0x2407000A	# addiu       $a3, $zero, 0xA
	jal	obj_get_sprite
	.word	0x26040064	# addiu       $a0, $s0, 0x64
	.word	0x3C098009	# lui         $t1, 0x8009
	.word	0x8D29AD40	# lw          $t1, -0x52C0($t1)
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x11200004	# beqz        $t1, . + 4 + (0x4 << 2)
	.word	0x24060030	# addiu       $a2, $zero, 0x30
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x24060037	# addiu       $a2, $zero, 0x37
	.word	0x24060030	# addiu       $a2, $zero, 0x30
	jal	spr_set_size
	.word	0x24050030	# addiu       $a1, $zero, 0x30
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x2A0100D0	# slti        $at, $s0, 0xD0
	.word	0x1420FFE8	# bnez        $at, . + 4 + (-0x18 << 2)
	.word	0x00000000	# nop
	jal	obj_get_sprite
	.word	0x02202021	# addu        $a0, $s1, $zero
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x240500C8	# addiu       $a1, $zero, 0xC8
	.word	0x240600C8	# addiu       $a2, $zero, 0xC8
	jal	spr_set_color
	.word	0x240700C8	# addiu       $a3, $zero, 0xC8
	.word	0x8FA4002C	# lw          $a0, 0x2C($sp)
	jal	obj_get_sprite
	.word	0x00000000	# nop
	.word	0x3C0A8009	# lui         $t2, 0x8009
	.word	0x8D4AAD40	# lw          $t2, -0x52C0($t2)
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x11400004	# beqz        $t2, . + 4 + (0x4 << 2)
	.word	0x2406003C	# addiu       $a2, $zero, 0x3C
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x24060045	# addiu       $a2, $zero, 0x45
	.word	0x2406003C	# addiu       $a2, $zero, 0x3C
	jal	spr_set_size
	.word	0x2405003C	# addiu       $a1, $zero, 0x3C
	.word	0x3C0B8009	# lui         $t3, 0x8009
	.word	0x8D6BAD84	# lw          $t3, -0x527C($t3)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x2D6C0001	# sltiu       $t4, $t3, 0x1
	.word	0xAC2CAD84	# sw          $t4, -0x527C($at)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC31AEBC	# sw          $s1, -0x5144($at)
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x8FB0001C	# lw          $s0, 0x1C($sp)
	.word	0x8FB10020	# lw          $s1, 0x20($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0040	# addiu       $sp, $sp, 0x40
	.end	cdp_highlight_transport_button
	.set	reorder
