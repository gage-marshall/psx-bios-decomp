/*
 * cdp_highlight_transport_button: NON_MATCHING in src/shell/cdplayer.c; its words as the ROM has them (eu30).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cdp_highlight_transport_button 2
cdp_highlight_transport_button:
	.frame	$sp, 0, $31
	.word	0x27BDFFE0	# addiu       $sp, $sp, -0x20
	.word	0x3C0E8007	# lui         $t6, 0x8007
	.word	0x8DCE7B00	# lw          $t6, 0x7B00($t6)
	.word	0xAFB10018	# sw          $s1, 0x18($sp)
	.word	0x00808821	# addu        $s1, $a0, $zero
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0x162E0004	# bne         $s1, $t6, . + 4 + (0x4 << 2)
	.word	0xAFB00014	# sw          $s0, 0x14($sp)
	.word	0x240100CC	# addiu       $at, $zero, 0xCC
	.word	0x1621002A	# bne         $s1, $at, . + 4 + (0x2A << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x241000C9	# addiu       $s0, $zero, 0xC9
	.word	0x12110007	# beq         $s0, $s1, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	jal	obj_get_sprite
	.word	0x26040064	# addiu       $a0, $s0, 0x64
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x24050030	# addiu       $a1, $zero, 0x30
	jal	spr_set_size
	.word	0x24060018	# addiu       $a2, $zero, 0x18
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x2A0100D0	# slti        $at, $s0, 0xD0
	.word	0x1420FFF5	# bnez        $at, . + 4 + (-0xB << 2)
	.word	0x00000000	# nop
	jal	ptr_debug_stub_3
	.word	0x26240064	# addiu       $a0, $s1, 0x64
	.word	0x3C0F8007	# lui         $t7, 0x8007
	.word	0x8DEF79B4	# lw          $t7, 0x79B4($t7)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x2DF80001	# sltiu       $t8, $t7, 0x1
	.word	0xAC3879B4	# sw          $t8, 0x79B4($at)
	.word	0x241000C9	# addiu       $s0, $zero, 0xC9
	.word	0x12110007	# beq         $s0, $s1, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	jal	obj_get_sprite
	.word	0x26040064	# addiu       $a0, $s0, 0x64
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x24050030	# addiu       $a1, $zero, 0x30
	jal	spr_set_size
	.word	0x24060018	# addiu       $a2, $zero, 0x18
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x2A0100D0	# slti        $at, $s0, 0xD0
	.word	0x1420FFF5	# bnez        $at, . + 4 + (-0xB << 2)
	.word	0x00000000	# nop
	.word	0x3C198007	# lui         $t9, 0x8007
	.word	0x8F3979B4	# lw          $t9, 0x79B4($t9)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x2F280001	# sltiu       $t0, $t9, 0x1
	.word	0xAC2879B4	# sw          $t0, 0x79B4($at)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC317B00	# sw          $s1, 0x7B00($at)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x8FB00014	# lw          $s0, 0x14($sp)
	.word	0x8FB10018	# lw          $s1, 0x18($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0020	# addiu       $sp, $sp, 0x20
	.end	cdp_highlight_transport_button
	.set	reorder
