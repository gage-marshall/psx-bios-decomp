/*
 * cdp_highlight_transport_button: NON_MATCHING in src/shell/cdplayer.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cdp_highlight_transport_button 2
cdp_highlight_transport_button:
	.frame	$sp, 0, $31
	.word	0x27BDFFC0	# addiu       $sp, $sp, -0x40
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCE9FC0	# lw          $t6, -0x6040($t6)
	.word	0xAFB10020	# sw          $s1, 0x20($sp)
	.word	0x00808821	# addu        $s1, $a0, $zero
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0x162E0004	# bne         $s1, $t6, . + 4 + (0x4 << 2)
	.word	0xAFB0001C	# sw          $s0, 0x1C($sp)
	.word	0x240100CC	# addiu       $at, $zero, 0xCC
	.word	0x16210052	# bne         $s1, $at, . + 4 + (0x52 << 2)
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x241000C9	# addiu       $s0, $zero, 0xC9
	.word	0x1211000E	# beq         $s0, $s1, . + 4 + (0xE << 2)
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
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x24050030	# addiu       $a1, $zero, 0x30
	jal	spr_set_size
	.word	0x24060030	# addiu       $a2, $zero, 0x30
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x2A0100D0	# slti        $at, $s0, 0xD0
	.word	0x1420FFEE	# bnez        $at, . + 4 + (-0x12 << 2)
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
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x2405003C	# addiu       $a1, $zero, 0x3C
	jal	spr_set_size
	.word	0x2406003C	# addiu       $a2, $zero, 0x3C
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEF9E64	# lw          $t7, -0x619C($t7)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x2DF80001	# sltiu       $t8, $t7, 0x1
	.word	0xAC389E64	# sw          $t8, -0x619C($at)
	.word	0x241000C9	# addiu       $s0, $zero, 0xC9
	.word	0x1211000E	# beq         $s0, $s1, . + 4 + (0xE << 2)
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
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x24050030	# addiu       $a1, $zero, 0x30
	jal	spr_set_size
	.word	0x24060030	# addiu       $a2, $zero, 0x30
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x2A0100D0	# slti        $at, $s0, 0xD0
	.word	0x1420FFEE	# bnez        $at, . + 4 + (-0x12 << 2)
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
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x2405003C	# addiu       $a1, $zero, 0x3C
	jal	spr_set_size
	.word	0x2406003C	# addiu       $a2, $zero, 0x3C
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F399E64	# lw          $t9, -0x619C($t9)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x2F280001	# sltiu       $t0, $t9, 0x1
	.word	0xAC289E64	# sw          $t0, -0x619C($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC319FC0	# sw          $s1, -0x6040($at)
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x8FB0001C	# lw          $s0, 0x1C($sp)
	.word	0x8FB10020	# lw          $s1, 0x20($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0040	# addiu       $sp, $sp, 0x40
	.end	cdp_highlight_transport_button
	.set	reorder
